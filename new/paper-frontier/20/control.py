"""Ask the local relaxation itself whether the negative control passes."""
from solver import *
from witness import candidate,a,mix,weights,coeff,fs,sign,evidence,tags,tag
local_tests()
A,H,y=next(cases())
c=list(map(int,candidate))
pinned=[v(x,j)*(1 if w>>j&1 else -1) for x,w in zip(U,c)for j in range(2)]
goal=units(A,H,y)
assert s.solve(assumptions=goal+pinned)
assert tag(a)==3 and 0 in red(c,a)
r=evidence()
assert forbid(c,a,[-x for x in goal[10:20]])
assert not s.solve(assumptions=goal+pinned)
print('Witness passes the Boolean relaxation and fails its cylinder.')
