from roots import *
from bank import L
# Odd words cannot be identity on the spanning ten readers.
side=lambda g: int(len(g&L[0]) in (1,7))
for t in turns:
    assert all(side(frozenset(t[v] for v in g))!=side(g) for g in L)
for a in E:
    for sign in [0,1]:
        print(*(T(a,v)+256*(s^(B(a,v)&(coc(a,v)^sign))) for s in [0,1] for v in V))
