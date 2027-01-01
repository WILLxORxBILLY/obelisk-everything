"""Regenerate the kernel derivative with both rational tensor implementations."""
from pathlib import Path
from fractions import Fraction as Q
import subprocess as sp,sys
assert __debug__ and Q(float.fromhex('0x1.47ae147ae147cp-8'))>Q(1,200)
p=Path(sys.argv[1]);origin=Path(sys.argv[2]).resolve()
for name,a,b in [('tensors','(P,U,1-t)','(P,U,-t)'),('coefficients','(t,1-t)','(t,-t)')]:
    s=Path('../interval/'+name+'.py').read_text()
    assert s.count(a)==1
    f=p/(name+'.py');f.write_text(s.replace(a,b))
    cmd=[sys.executable,'-B',f,origin];out=p/'diff'
    if name=='tensors':
        with out.open('wb') as fp:sp.run(cmd+['1/2'],stdout=fp,check=True)
    else:sp.run(cmd+[out,'1/2'],check=True)
