"""Native odd-plane contradictions and independent four-list Walsh moments."""
from itertools import combinations
from bridge import run,save,write
import numpy as np
import json
from pathlib import Path
def read(name):return json.loads(Path('data',name+'.json').read_text())
def fmt(s):return '['+','.join(map(str,s))+']'
logs=[]
for t in read('five')['high']['types']:
    L=t['cycle']+[[0,0,0]];n=len(L);name='Odd'+str(t['qmask'])
    src=[f'model {name} {{ case {n} }}','read demand = '+fmt([1]*(n-1)+[0])]
    for r in range(5):
        for j,letter in enumerate('ab'):
            src.append(f'read {letter}{r} = '+fmt((row[j]>>r)&1 for row in L))
    cols=[]
    for i,j in combinations(range(5),2):
        k=f'p{i}{j}';cols.append(k)
        src.append(f'read {k} = other(change(a{i},b{j}),change(a{j},b{i}))')
    src+=['prove cancel('+fmt(cols)+','+fmt(range(n))+')','refute cancel([demand],'+fmt(range(n))+')']
    code='\n'.join(src)+'\n';save(name+'.obl',code)
    _,log=run(name,code,True);logs.append(log)
# Four complex lists. Coordinates use 8 additional sign bits, labeled as X+256Z.
P=read('triple')['pauli']
def label(a,b):return a+(b<<8)
F=[[label(a,b)for a,b in row]for row in P[:3]]
# A deliberately deficient fourth list, add X tags only and check the obstruction.
F.append([x+128*(i&1)for i,x in enumerate(F[0])])
def bit(x,y):return (((x&(y>>8)).bit_count()+(y&(x>>8)).bit_count())%2)
def audit(U):
    T=np.arange(65536)
    parity=np.array([i.bit_count()%2 for i in range(65536)])
    ww=[]
    for row in U:
        assert row[0]==0 and all(bit(a,b)for a,b in combinations(row[1:],2))
        ww.append(sum(parity[(x&255)&(T>>8)]^parity[(x>>8)&T] for x in row))
    w=np.array(ww);ff=np.array([1,0,-1,0])[w%4]
    moments=[[int(ff[list(s)].prod(axis=0).sum())for s in combinations(range(4),d)]for d in range(1,5)]
    assert max(moments[0])<=512 and min(moments[1])>=0 and max(map(abs,moments[2]))<=2048 and moments[3][0]>=-32768
    missing=int(np.all(w!=8,axis=0).sum());mass=int((1-ff).prod(axis=0).sum())
    assert missing>=1408 and mass>=22528
    x=np.array([0])
    for row in U:x=(x[:,None]^np.array(row)).ravel()
    freq=np.bincount(x,minlength=65536)
    collisions=int(freq@(freq-1))
    assert collisions>=96 and collisions%16==0 and ((16-2*w).prod(axis=0)[1:]**2).sum()==65536*collisions
    return dict(missing=missing,mass=mass,collisions=collisions,moments=moments)
vals=[audit(F)]
rng=np.random.default_rng(3201)
for i in range(32):
    U=[]
    for j in range(4):
        row=F[0].copy()
        if (j+i)%2:row[-1]^=128
        for a in rng.integers(1,65536,size=22).tolist():
            row=[x^a*bit(x,a)for x in row]
        U.append(row)
    vals.append(audit(U))
print('Walsh four-panel tests',len(vals),'fewest uncovered',min(x['missing']for x in vals))
write('checks',dict(walsh=vals,cycles=logs))
