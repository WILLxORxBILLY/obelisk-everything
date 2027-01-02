"""Check the loss when only linked triangles are used on charge one."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
sys.argv.extend(['--one','--linked'])
from cells import *
A=[code(i for i,s in f)for f in loops]
p={}
assert rank(A)==1839
print('placements, columns, boundary',len(X),len(loops),rank(A))
for group in relations():
    for r in group:
        assert not parity(A[i]for i in r)
        add(p,code(r))
    print(len(group),len(p),len(loops)-1839-len(p))
assert len(loops)-1839-len(p)==4
