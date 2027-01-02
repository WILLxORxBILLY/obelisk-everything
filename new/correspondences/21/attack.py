"""Attacks on the composition assumptions. Issued turns, including misses."""
import sys,pathlib
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from dual import COMMON
from event import *
def run_raw(w,g,skip=False):
    s=[1]*4
    for j,a in enumerate(w):
        if a=='S':s[0]=T(3,s[0],g);continue
        bit=1 if a=='A'else 2
        for i in (0,bit^3):
            if i and skip and j==len(w)-1:continue
            for t in COMMON:s[i|bit]=T(t or s[i],s[i|bit],g)
    return tuple(s)
for g in E,U:
    assert run_raw('SSBSBA',g)==run_raw('SASBSB',g,True)==(2,2,2,2)
    assert run_raw('SASBSB',g)==(2,2,2,1)
    assert T(1,2,g)==3
    assert bins('SSAB')[-1]==2 and bins('SSAAB')[-1]==0
    # Same menu with independently accessible roots feeding each mutable slot.
    # Source fixed root 3, reader and monitor unary contacts with unit roots.
    X=[1<<j for j in range(8)]+[3,1,1,1,1]
    P=[[]for _ in range(9)]+[[8],[9,0,2,4,5],[9,0,2,4,5],[10,11,0,2,4,5]]
    R,C=solve(X,P,g)
    assert all({1,2}<=r for r in R[-4:])
    for target in it.product([1,2],repeat=4):
        compile_word(X,P,X[:-4]+list(target),g)
    print('unrestricted monitor orbit sizes',g[0],list(map(len,R[-4:])))
    # Triangle shortcut: repeated service of every edge need never propagate.
    s=[1,2,2]
    for j in [1,1,2,2]*200:
        s[j]=T(s[j-1],s[j],g)
        assert s[-1]==2
print('PASS silent omission, broken transaction, all Boolean combinations, fair wire starvation')
# A complete tiny independent finite check of the joint product and span rules.
total=0
for X in it.product([1,2,3],repeat=4):
    for pat in range(64):
        P=[[i for i in range(j)if pat>>(j*(j-1)//2+i)&1]for j in range(4)]
        R,_=solve(X,P)
        assert set(it.product(*R))==joint(X,P)
        assert all(len(rankset(list(r)+W))==len(rankset(r))==len(W)
                   for r,W in zip(R,spans(X,P,E)))
        total+=1
print('PASS',total,'four-site joint graphs')
