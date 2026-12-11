"""Independent byte-level checks. python test_crc.py path/to/executable [...]"""
import random
import subprocess
import sys
import zlib

POLY = 'edb88320'

def verify(executables):
    rng = random.Random(1903)
    cases = [b'', b'123456789', bytes(range(256))]
    cases += [bytes([v]) for v in range(256)]
    cases += [rng.randbytes(n) for n in (3, 7, 17, 127, 256, 511, 4097, 16381)]
    expected = [zlib.crc32(data) for data in cases]
    assert expected[:2] == [0, 0xcbf43926]
    lines = ''.join(data.hex()+'\n' for data in cases).encode()
    for exe in executables:
        for chunk in (1, 7, 256, 100000):
            got = subprocess.check_output([exe,'check',str(chunk)],input=lines)
            assert list(map(int,got.splitlines())) == expected, (exe,chunk)
    for n in (0, 33, 2**20+37):
        for dist in ('uniform','zero','repeat'):
            args = [str(n),dist,'43217','3',POLY]
            buf = subprocess.check_output([executables[0],'input',*args])
            assert len(buf)==min(n,2**20)
            crc = zlib.crc32(buf)
            if n>len(buf): crc=zlib.crc32(buf[:n-len(buf)],crc)
            for exe in executables:
                assert subprocess.check_output([exe,'input',*args])==buf
                for mode in ('steady','total','init'):
                    ns,batches,total,warm=map(int,subprocess.check_output([exe,mode,*args]).split(b','))
                    assert batches==3 and warm==zlib.crc32(buf)
                    assert total==(0 if mode=='init' else 3*crc)
    return len(cases)

if __name__=='__main__':
    print(verify(sys.argv[1:]),'messages checked for each executable')

