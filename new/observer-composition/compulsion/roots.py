"""One local price table to a reflection system. Integer calculations throughout."""
import json, sys
from pathlib import Path
from itertools import combinations, permutations
from collections import Counter
import numpy as np
from sympy import Matrix
from flow.metric import BANKS, CHARGED, B, Q, ROWS, choose, T, distance, sector, normal

def save(name,data):
    path=Path('evidence')/name
    s=json.dumps(data,sort_keys=True,separators=(',',':'))+'\n'
    if '--record' in sys.argv:path.write_text(s)
    assert path.read_text()==s

def complete(D):
    # No access here to the labels, binary space or target root coordinates.
    A=np.zeros((57,57),dtype=int)
    A[:56,:56]=3-2*D
    A[56,56]=1
    assert np.array_equal(A[:56,:56]@A[:56,:56],24*A[:56,:56])
    e=np.eye(57,dtype=int)
    classes={};extra=[]
    for i,j in combinations(range(56),2):
        if D[i,j]!=1:continue
        w=e[i]-e[j];p=A@w
        key=min(tuple(p),tuple(-p))
        if key not in classes:classes[key]=[];extra.append(w)
        classes[key].append((i,j))
    assert Counter(map(len,classes.values()))=={12:63}
    M=np.array([2*e[56]]+[v+e[56] for v in e[:56]]+extra)
    G=M@A@M.T
    assert not (G%2).any()
    G//=2
    assert np.array_equal(G@G,30*G)
    assert np.trace(G)==240 and set(np.diag(G))=={2} and set(G.flatten())=={-1,0,1,2}
    lookup={tuple(s*g):s*(i+1) for i,g in enumerate(G) for s in (-1,1)}
    assert len(lookup)==240
    ref=np.array([[lookup[tuple(x)] for x in G-G[:,i,None]*G[i]] for i in range(len(G))])
    return G,ref,list(classes.values())

u=22;S=sector(u)
D=np.array([[distance(x,y,u) for y in S] for x in S])
G,REF,classes=complete(D)
labels=[u,*S]
for edges in classes:
    val={S[i]^S[j] for i,j in edges}
    assert len(val)==1
    labels.append(val.pop())
assert sorted(labels)==list(CHARGED)
index={a:i for i,a in enumerate(labels)}
def ip(x,y):return int(G[index[x],index[y]])
def eta(x,y):return sum(((x>>i)&1)*((y>>i&1)^((ROWS[i]&((1<<i)-1)&y).bit_count()%2))for i in range(8))%2

def basis(tree,path=()):
    if len(path)==8:
        if len({choose(j,path) for j in range(256)})==256:return path
        return None
    for a in CHARGED:
        if a not in path and all(B(a,v)==(tree[len(path)]==j) for j,v in enumerate(path)):
            z=basis(tree,path+(a,))
            if z:return z

LOOP=(0,1,2,4,7,5,6,3)*3
CTRL=tuple(i for i in range(6) for _ in range(4))
def trace(g,w):
    v=list(g);s=[0]*8;r=[0]*8
    ans=[[v[:],s[:],r[:]]]
    for i in w:
        x=v[i];b=s[i]
        for j,y in enumerate(v):
            if B(x,y):s[j]^=eta(y,x)^b
            r[j]^=int(REF[index[x],index[y]]<0)
            v[j]=T(x,y)
        ans.append([v[:],s[:],r[:]])
    return ans

def main():
    assert all(eta(a,a)==Q(a) and all((eta(a,b)^eta(b,a))==B(a,b) for b in range(256)) for a in range(256))
    neg=pos=0
    for i,x in enumerate(labels):
        for j,y in enumerate(labels):
            assert G[i,j]%2==B(x,y) and labels[abs(int(REF[i,j]))-1]==T(x,y)
        for a,b in combinations(sector(x),2):
            val=ip(x,a)*ip(x,b)*ip(a,b)
            assert 2*val-1==3-2*distance(a,b,x)
            assert (val<0)==(a^b==x)
            neg+=val<0;pos+=val>0
    assert neg==3360 and pos==90720
    rows={0}
    for x in G:rows|={y^sum((int(t)%2)<<i for i,t in enumerate(x)) for y in rows}
    assert len(rows)==256
    tree=basis([-1,0,0,2,0,4,5,6])
    orbit=set(tree)
    while True:
        nxt={T(a,b) for a in tree for b in orbit}|orbit
        if nxt==orbit:break
        orbit=nxt
    assert len(orbit)==120
    print('one 56 x 56 table -> 756 edges in 63 classes, 120 lines, 240 oriented roots')
    print('binary span',len(rows),'Dynkin E8 simple grades',tree,'signed triangles',neg//3,pos//3)
    p=np.array(list(permutations(range(8))),dtype=np.int16);both=np.ones(len(p),dtype=bool)
    out={}
    for n,g in BANKS.items():
        A=np.array([[ip(x,y) for x in g] for y in g])
        assert Matrix(A.tolist()).det()==1 and set(Matrix(A.tolist()).inv().diagonal())=={2}
        t=np.eye(8,dtype=np.int16);H=[]
        for i in range(8):
            h=t.copy();h[i]-=A[i];H.append(h)
        Z=np.array(H)[p[:,0]]
        for j in range(1,8):Z=Z@np.array(H)[p[:,j]]
        ok=(Z@Z@Z==-t).all(axis=(1,2));both &=ok
        logs={k:trace(g,w) for k,w in [('loop',LOOP),('control',CTRL),('double',(0,0))]}
        assert logs['loop'][-1]==[list(g),[0]*8,[1]*8]
        assert logs['control'][-1]==logs['control'][0]
        assert logs['double'][-1]==[list(g),[B(g[0],y) for y in g],[0]*8]
        out[n]=logs
        print(n,'det 1, inverse diagonal all 2, cubic geometric reversals',int(ok.sum()),'of 40320')
    assert tuple(p[both][0])==LOOP[:8]
    print(int(both.sum()),'common reversals, lexicographically first',*LOOP[:8])
    save('roots.json',dict(gram=G.tolist(),labels=labels,tree=tree,trace=out,loop=LOOP,control=CTRL))
if __name__=='__main__':main()
