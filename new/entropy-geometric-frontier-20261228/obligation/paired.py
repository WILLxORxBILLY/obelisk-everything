"""Exhaustive projected-table audit and stepwise replay of two controllers.
The menu permits every (flat,profile,shift). A check of a coefficient of
the hidden rank is valid for every initial rank by XOR translation.
"""
from collections import Counter
from itertools import pairwise
from pathlib import Path
from runpy import run_path
import sys

if not __debug__:
    raise RuntimeError("Enable assertions")
F,C,Q,K,H=286,8,512,9216,36
base=run_path(str(Path(__file__).resolve().parent.parent/'persistence'/'circulation.py'))
layer=list(base['layer'](H))
def high(u):return (u&448).bit_count()%2
def sigma(p):
    a,b=divmod(p,16)
    return 16*b+(a^b)
def twist(k):
    p=k//H
    return p^(256*high(p))
def index(i,p,j):
    return H*(sigma(p) if i>=F and j==0 else p)+j

assert sorted(sigma(p) for p in range(256))==list(range(256))
assert sorted(p^sigma(p) for p in range(256))==list(range(256))
assert all(high(twist(k))==0 for k in range(K))
loc=[[] for _ in range(294)]
jlist=[]
for t,i in enumerate(layer):
    jlist.append(len(loc[i]))
    loc[i].append(t)
assert all(len(l)==H for l in loc)
inv=[0]*256
for p in range(256):inv[sigma(p)]=p

def successor(i,k):
    b,j=divmod(k,H)
    p=inv[b] if i>=F and j==0 else b
    t=loc[i][j]
    assert index(i,p,j)==k
    q=p+int(t+1==len(layer))
    t=(t+1)%len(layer)
    dest=layer[t]
    l=index(dest,q%256,jlist[t])
    if dest==i:
        # Same idle actor in both programs, incident to another flat.
        assert i<F and twist(k)==twist(l) and p==q
        actor=((i+1)%F,F,0)
        return l,actor,actor
    f,v=min(i,dest),max(i,dest)
    assert f<F<=v
    return l,(f,v,p^q),(f,v,p^q^twist(k)^twist(l))

def step(i,u,actor):
    f,v,d=actor
    assert 0<=f<F<=v<294 and 0<=d<Q
    if i==f:return v,u^d
    if i==v:return f,u^d
    return i,u

def test():
    i,k,x,y=F,0,0,0
    flat=[0]*F
    left=[[0]*Q for _ in range(C)]
    right=[[0]*Q for _ in range(C)]
    marker=bytearray(294*K)
    changes=edits=z=0
    near=[[0]*Q for _ in range(C)]
    for t in range(2*294*K):
        assert x==t//len(layer) and y==x^twist(k)
        assert high(z)==high(x)
        key=K*i+k
        assert marker[key]==int(t>=294*K)
        marker[key]+=1
        if i>=F:
            near[i-F][z]+=1
            left[i-F][x]+=1
            right[i-F][y]+=1
        else:flat[i]+=1
        l,a,b=successor(i,k)
        changes+=int(a!=b)
        single=(i==F+7 and k==0)
        if single:
            assert a==(7,F+7,0)
            edits+=1
        edge=(a[0],a[1],a[2]^int(single))
        m1,z=step(i,z,edge)
        j,r=step(i,x,a)
        assert m1==j
        m,s=step(i,y,b)
        assert j==m and r^s==twist(l) and high(r)==high(s)
        i,k,x,y=j,l,r,s
        if t==294*K-1:assert (i,k,x,y,z)==(F,0,256,256,257)
    assert (i,k,x,y)==(F,0,0,0)
    assert z==0 and edits==2
    for row in near:
        assert row[0]==row[257]==37 and row[1]==row[256]==35
        assert Counter(row)==Counter({35:2,36:508,37:2})
    print('One altered address, uses',edits,'signed histogram',sorted(Counter(near[0]).items()))
    assert set(marker)=={2} and set(flat)=={2*K}
    assert set(sum(left,[]))=={36}
    for row in right:
        assert [j for j,z in enumerate(row) if z==8961]==[0,256]
        assert Counter(row)==Counter({1:510,8961:2})
        assert all(sum(z for j,z in enumerate(row) if high(j)==c)==K for c in [0,1])
    print('Projected addresses',len(marker),'ticks per return',sum(marker),'different actor names',changes)
    print('Flat',flat[0],'by signed count in each profile',sorted(Counter(left[0]).items()),
          sorted(Counter(right[0]).items()))
    # At k=0 both curve 0 and curve 1 have reference rank zero.
    # Flat 0 at k=0 is the first tick after the first curve, at zero too.
    for i in [0,F,F+1]:
        assert index(i,0,0)==0
    actor=(0,F,1)
    assert step(F,0,actor)==(0,1) and step(F+1,0,actor)==(F+1,0)
    # After the intervention the two offsets are 1 and 0. All masks have
    # seven whole flats plus the indicated curve except for rank zero.
    profiles=list(range(8))+[0]*285
    scores=Counter((8*2*K-right[v][1],8*2*K-right[v][0]) for v in profiles)
    assert len(scores)==1 and all(a!=b for a,b in scores)
    print('One actor, yes counts after interruption and number of failures',sorted(scores.items()))
    assert len({twist(k) for k in range(K)})==256
    print('PASS')

print('Python',sys.version.split()[0])
test()
