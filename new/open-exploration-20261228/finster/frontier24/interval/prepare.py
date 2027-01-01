"""Create both directed search profiles and the standalone verifier translation unit."""
from pathlib import Path
from fractions import Fraction as Q
import hashlib,sys,shutil
assert __debug__
price=Q(sys.argv[2]) if len(sys.argv)>2 else Q(3,25)
assert price in (Q(3,25),Q(23,200))
out=Path(sys.argv[1]);out.mkdir(exist_ok=True)
for name,sha in zip(('bound.h','core.h','run.cpp','build'),(
'be275cf99775b42a2da8f010ad802d7936aab61532ce12de2a65dde0e13711d3',
'f8c588333a90e21e014fd1a0561ff2fdda0e63e10e7bbada0963b8c03286d154',
'3fb56dda1d3b4fd6766a0bf9918315854b9ed66dac3d5d6b98481167bb02750e',
'a358999d0f24616e574ddcffa2a3eceaba0723d8caeddee9553cb6d6de28822e')):
    src=Path('../../residual/proof' if name=='build' else '../../consistency/bulk',name).read_bytes()
    assert hashlib.sha256(src).hexdigest()==sha
    src=src.decode()
    if name=='bound.h':
        old='0x1.c7ae147ae147ap-1,0x1.c7ae147ae147bp-1'
        new='0x1.bd70a3d70a3d7p-1,0x1.bd70a3d70a3d8p-1'
        if price==Q(23,200): new='0x1.bae147ae147adp-1,0x1.bae147ae147afp-1'
        assert src.count(old)==3
        l,h=map(float.fromhex,new.split(','))
        assert Q(l)<Q(3,4)+price<Q(h)
        src=src.replace(old,new)
    for profile in ('early','wide'):
        p=out/profile;p.mkdir(exist_ok=True)
        if profile=='wide' and name=='core.h':
            src=src.replace('.697107','.687107').replace('.717106','.727106').replace('.0099999;','.0199999;')
            assert (Q(.687107)+Q(1,50))**2>Q(1,2)>(Q(.727106)-Q(1,50))**2
            assert Q(.0199999)<Q(1,50)
        (p/name).write_text(src)
shutil.copyfile('read.cpp',out/'wide/read.cpp')
