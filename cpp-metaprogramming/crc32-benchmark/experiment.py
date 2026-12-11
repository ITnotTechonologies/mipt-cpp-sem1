"""Linux benchmark runner, launched by benchmark.ipynb from this directory."""
from pathlib import Path
import itertools
import json
import math
import os
import platform
import random
import re
import shutil
import subprocess
import time

import numpy as np
import pandas as pd
from test_crc import POLY, verify

NAMES = ['bitwise','runtime_table','constexpr_table']
DISTS = ['uniform','zero','repeat']
OUT = Path('results')
ROUNDS = 10

def configs():
    if not shutil.which('g++'):
        raise RuntimeError('g++ is required')
    return [('g++','O2'),('g++','O3')] + ([('clang++','O3')] if shutil.which('clang++') else [])

def setup():
    OUT.mkdir(exist_ok=True)
    env = dict(os=platform.platform(),cpu=next(line.split(':',1)[1].strip()
        for line in Path('/proc/cpuinfo').read_text().splitlines() if line.startswith('model name')),
        compilers={cc:subprocess.check_output([cc,'--version'],text=True).splitlines()[0] for cc,_ in configs()},
        cpu_id=min(os.sched_getaffinity(0)),perf=shutil.which('perf'),numpy=np.__version__,pandas=pd.__version__)
    governor=Path(f"/sys/devices/system/cpu/cpu{env['cpu_id']}/cpufreq/scaling_governor")
    if governor.exists(): env['governor']=governor.read_text().strip()
    (OUT/'environment.json').write_text(json.dumps(env,indent=2))
    return env

def pin():
    os.sched_setaffinity(0,{min(os.sched_getaffinity(0))})

def binary(directory,cc,opt,name):
    return str(Path(directory).resolve()/f'{cc}-{opt}-{name}')

def compile_program(directory,cc,opt,name):
    flags=['-std=c++20','-'+opt]
    # Some Clang installations need the host GCC library directory for linking.
    if cc=='clang++':
        lib=Path(subprocess.check_output(['g++','-print-file-name=libstdc++.so'],text=True).strip())
        if lib.is_absolute(): flags+=['-L'+str(lib.parent)]
    args=[cc,*flags,'driver.cpp',name+'.cpp','-o',binary(directory,cc,opt,name)]
    start=time.perf_counter_ns()
    subprocess.run(args,check=True,preexec_fn=pin)
    return (time.perf_counter_ns()-start)/1e6

def test_all(directory):
    for cc,opt in configs():
        for name in NAMES: compile_program(directory,cc,opt,name)
        verify([binary(directory,cc,opt,n) for n in NAMES])
    print('zlib, streaming, data generation, final xor and batch checks passed.')

def builds(directory):
    rows=[];rng=random.Random(9217)
    for rep in range(5):
        jobs=[(cc,opt,name) for cc,opt in configs() for name in NAMES];rng.shuffle(jobs)
        for cc,opt,name in jobs:
            ms=compile_program(directory,cc,opt,name)
            exe=binary(directory,cc,opt,name)
            sizes=subprocess.check_output(['size','-A',exe],text=True)
            section=lambda key:int(re.search(r'^'+re.escape(key)+r'\s+(\d+)',sizes,re.M)[1])
            rows.append(dict(cc=cc,opt=opt,name=name,rep=rep,build_ms=ms,
                             elf_bytes=Path(exe).stat().st_size,text=section('.text'),rodata=section('.rodata')))
    pd.DataFrame(rows).to_csv(OUT/'builds.csv',index=False)
    for cc,opt in configs():
        for name in NAMES:
            exe=binary(directory,cc,opt,name)
            listing=[]
            for symbol in ['update_crc','prepare_crc']:
                listing.append(subprocess.check_output(['objdump','-d','-M','intel','--disassemble='+symbol,exe],text=True))
            symbols=subprocess.check_output(['nm','-SC',exe],text=True)
            listing += [x for x in symbols.splitlines() if re.search(r'\b(lookup|prepare_crc|update_crc)$',x)]
            (OUT/f'{cc}-{opt}-{name}.asm').write_text('\n'.join(listing).replace(exe,Path(exe).name))
    if shutil.which('perf'):
        probe=subprocess.run(['perf','stat','-e','cycles,instructions,branches,branch-misses,cache-misses',
            binary(directory,'g++','O3','runtime_table'),'steady','1000000','uniform','123','100',POLY],
            stderr=subprocess.PIPE,text=True,stdout=subprocess.DEVNULL,preexec_fn=pin)
        (OUT/'perf.txt').write_text(probe.stderr.replace(str(Path(directory).resolve()),'.'))
    return pd.DataFrame(rows).groupby(['cc','opt','name']).median(numeric_only=True)

def measure(directory,cc,opt,name,mode,n,dist,seed,batches):
    args=[binary(directory,cc,opt,name),mode,str(n),dist,str(seed),str(batches),POLY]
    ns,b,total,warm=map(int,subprocess.check_output(args,preexec_fn=pin).split(b','))
    assert ns>0 and b==batches and total%b==0
    return dict(elapsed_ns=ns,batches=b,checksum=total,warm=warm,ns_message=ns/b)

def measurements(directory):
    rng=random.Random(1717)
    jobs=[]
    for cc,opt in configs():
        sizes=[10**k for k in range(2,9)] if cc=='g++' else [10**6,10**7]
        jobs += [(cc,opt,'steady',n,d) for n in sizes for d in DISTS]
        jobs += [(cc,opt,'total',n,'uniform') for n in [8,64,256,1024]]
        jobs += [(cc,opt,'init',0,'uniform')]
        jobs += [(cc,opt,'steady',n,'uniform') for n in [8,64,256,1024]]
    batch={}
    for cc,opt,mode,n,d in jobs:
        if mode=='init': b=10000  # real table build; empty hooks are also timed
        elif n>=1000000:b=1
        else:
            pilot=max(1,math.ceil(32768/n))
            sample=measure(directory,cc,opt,'constexpr_table',mode,n,d,7219,pilot)
            b=min(250000,max(1,math.ceil(1000000/sample['ns_message'])))
        batch[cc,opt,mode,n,d]=b
    rows=[]
    for rep in range(ROUNDS):
        rng.shuffle(jobs)
        for j,(cc,opt,mode,n,d) in enumerate(jobs):
            seed=8971+997*rep
            # Rotate and reverse in a six-round cycle per configuration.
            shift=(rep+int(n)+DISTS.index(d))%3
            order=NAMES[shift:]+NAMES[:shift]
            if rep%2:order=order[::-1]
            group=[]
            for pos,name in enumerate(order):
                obs=measure(directory,cc,opt,name,mode,n,d,seed,batch[cc,opt,mode,n,d])
                group.append((obs['checksum'],obs['warm']))
                rows.append(dict(cc=cc,opt=opt,name=name,mode=mode,n=n,dist=d,rep=rep,
                                 seed=seed,position=pos,bytes=n*obs['batches'],**obs))
            assert len(set(group))==1,(cc,opt,mode,n,d,rep)
        pd.DataFrame(rows).to_csv(OUT/'raw.csv',index=False)
    return pd.DataFrame(rows)

def summarize(raw):
    keys=['cc','opt','mode','n','dist']
    v=raw.groupby(keys+['name']).ns_message
    s=v.agg(median='median',q1=lambda x:x.quantile(.25),q3=lambda x:x.quantile(.75)).reset_index()
    lengths=s.n.replace(0,np.nan)
    s['ns_byte']=s['median']/lengths;s['mib_s']=lengths*1e9/(2**20*s['median'])
    s.to_csv(OUT/'summary.csv',index=False)
    p=raw.pivot(index=keys+['rep'],columns='name',values='ns_message')
    ratios=pd.DataFrame({'bit_over_const':p.bitwise/p.constexpr_table,
                        'runtime_over_const':p.runtime_table/p.constexpr_table}).stack().rename('ratio')
    ratios.index=ratios.index.set_names([*keys,'rep','comparison'])
    r=ratios.groupby(level=[*keys,'comparison']).agg(median='median',q1=lambda x:x.quantile(.25),q3=lambda x:x.quantile(.75))
    r.to_csv(OUT/'ratios.csv')
    return s,r

