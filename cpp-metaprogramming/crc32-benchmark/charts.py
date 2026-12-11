from pathlib import Path
import matplotlib.pyplot as plt
import numpy as np
from experiment import OUT,NAMES,DISTS

LABEL=['Побитовый','Runtime-таблица','Constexpr-таблица']
COLORS=['#31527c','#cf681c','#008475']
MARK=['o','s','x']

def save(fig,file):
    path=OUT/file
    fig.savefig(path,dpi=180,bbox_inches='tight',facecolor='white')
    plt.close(fig)
    return path

def draw(s,builds):
    files=[]
    steady=s[(s.cc=='g++')&(s['mode']=='steady')&s.n.isin([10**k for k in range(2,9)])]
    for perbyte in (False,True):
        fig,axes=plt.subplots(2,3,figsize=(12,6.6),sharex=True,sharey=True,layout='constrained')
        for row,opt in enumerate(['O2','O3']):
            for col,dist in enumerate(DISTS):
                ax=axes[row,col]
                for i,name in enumerate(NAMES):
                    g=steady[(steady.opt==opt)&(steady.dist==dist)&(steady.name==name)].sort_values('n')
                    denom=g.n if perbyte else 1e6
                    ax.plot(g.n,g['median']/denom,color=COLORS[i],marker=MARK[i],
                            linestyle=['-','--',':'][i],linewidth=1.6,ms=[4,6,5][i],
                            markerfacecolor='none',label=LABEL[i])
                    ax.fill_between(g.n,g.q1/denom,g.q3/denom,color=COLORS[i],alpha=.14)
                ax.set_xscale('log')
                if not perbyte:ax.set_yscale('log')
                ax.set_title(f'GCC -{opt} · {dist}')
                ax.grid(alpha=.22)
        fig.supxlabel('Размер одного сообщения, байты')
        fig.supylabel('Время на байт, нс' if perbyte else 'Время на сообщение, мс')
        fig.legend(*axes[0,0].get_legend_handles_labels(),loc='outside upper center',ncols=3)
        files.append(save(fig,'per_byte.png' if perbyte else 'total.png'))
    # Independent init, steady and total measurements, no inferred stacked bars.
    g=s[(s.cc=='g++')&(s.opt=='O3')&(s.dist=='uniform')]
    fig,axes=plt.subplots(1,3,figsize=(12,4),layout='constrained')
    for ax,mode,title in zip(axes,['init','steady','total'],['Вызов подготовки','Готовый калькулятор','Подготовка + сообщение']):
        lengths=[0] if mode=='init' else [8,64,256,1024]
        x=np.arange(len(lengths))
        for i,name in enumerate(NAMES):
            t=g[(g['mode']==mode)&(g.name==name)&g.n.isin(lengths)].sort_values('n')
            ax.bar(x+.24*(i-1),t['median'],width=.22,color=COLORS[i],label=LABEL[i])
            ax.errorbar(x+.24*(i-1),t['median'],yerr=[t['median']-t.q1,t.q3-t['median']],fmt='none',color='#192731',capsize=2)
        ax.set_xticks(x,['без сообщения'] if mode=='init' else lengths)
        ax.set_title(title);ax.set_yscale('log');ax.grid(axis='y',alpha=.2)
        if mode!='init': ax.set_xlabel('Длина, байты')
    fig.supylabel('Наносекунды на один цикл, лог. шкала')
    fig.legend(*axes[0].get_legend_handles_labels(),loc='outside upper center',ncols=3)
    files.append(save(fig,'initialization.png'))
    configs=list(builds[['cc','opt']].drop_duplicates().sort_values(['cc','opt']).itertuples(index=False,name=None))
    for metric,title,filename in [('build_ms','Сборка с линковкой, мс','build.png'),('elf_bytes','Полный размер ELF, байты','size.png')]:
        fig,ax=plt.subplots(figsize=(8,4),layout='constrained')
        x=np.arange(len(configs))
        for i,name in enumerate(NAMES):
            groups=[builds[(builds.cc==cc)&(builds.opt==opt)&(builds.name==name)][metric] for cc,opt in configs]
            mid=np.array([v.median() for v in groups]);yerr=[mid-[v.quantile(.25) for v in groups],[v.quantile(.75) for v in groups]-mid]
            ax.bar(x+(i-1)*.25,mid,.235,color=COLORS[i],label=LABEL[i],yerr=yerr if metric=='build_ms' else None,capsize=3)
        ax.set_xticks(x,[f'{cc} -{opt}' for cc,opt in configs]);ax.set_ylabel(title);ax.grid(axis='y',alpha=.20)
        fig.legend(*ax.get_legend_handles_labels(),loc='outside upper center',ncols=3)
        files.append(save(fig,filename))
    return files

