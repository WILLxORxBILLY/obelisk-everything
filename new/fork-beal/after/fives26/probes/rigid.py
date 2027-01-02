"""Rank fourteen, no seven-product decoder. Second layout, distinct from probe.py."""
from collections import Counter
from itertools import product
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from probe import G, label, code, plus, array, run, save, effective, rank, ingest, tape, path26

def pack(i,z):
    a,b,c,d,e=map(label,z)
    x=[a[1],c[0],b[1],c[1]]
    y=d[:2]+e[:2]
    s,t=[d[2],e[2]],[0,0]
    if i:x,y,s,t=y,x,t,s
    return code([a[0],b[0]]+x+y+s+t)

def data():
    axes=[{},{}]
    for i,z in product(range(2),product(G,repeat=5)):
        p=pack(i,z)
        q=(sum(map(effective,z))%2)<<i
        if p not in axes[i]:axes[i][p]=[q,[0]*5*i+list(z)+[0]*5*(1-i)]
        assert axes[i][p][0]==q
    A,B=axes
    assert set(A)&set(B)==set(range(4)) and all(A[x][0]==B[x][0]==0 for x in range(4))
    W={**B,**A}
    assert (len(A),len(B),len(W),rank(A),rank(B),rank(W))==(1600,1600,3196,12,12,14)
    return W

def shifts(W):
    M=[0]*16384
    for a,(x,_) in W.items():
        for b,(y,_) in W.items():
            M[a^b]|=1<<(x^y)
    assert Counter(M)=={1:1,7:651,11:56,13:56,15:15620}
    assert M[0]==1 and all(u.bit_count()>=3 for u in M[1:])
    return M

def src(words,W):
    s=['model Rigid { case %d }'%len(words)]
    for i in range(14):
        s.append('read p%d = '%i+array(x>>i&1 for x in words))
    def g(a,b):
        j=len(s)-15
        s.append('read g%d = change(%s,%s)'%(j,a,b))
        return 'g%d'%j
    ans=[]
    for i in range(2):
        x,y,a,b=(2,6,10,12)if i==0 else (6,2,12,10)
        p=lambda j:'p%d'%j
        f=[]
        for j in range(2):
            r=g(p(j),p(x+2*j))
            if j==0:r=plus([r,g(p(x+1),p(x+3))])
            f+=[r,g(p(b+j),r),g(p(a+j),g(p(y+2*j),p(y+2*j+1)))]
        ans.append(plus(f))
    s+=['read zero = other(p0,p0)']
    for i,r in enumerate(ans):
        s+=['read y%d = '%i+r,'read goal%d = '%i+array(W[x][0]>>i&1 for x in words)]
    s+=['prove force(zero,0,other(y%d,goal%d),0)'%(i,i)for i in range(2)]
    s+=['prove force(zero,0,y1,"free")','prove force(zero,1,y0,"infeasible")']
    return '\n'.join(s)+'\n'
def main(exe):
    W=data()
    M=shifts(W)
    print('PASS 15552 labelled axis rows, 1600 + 1600 - 4 = 3196 probe words, ranks 12 12 14')
    print('ordered pairs',len(W)**2,'difference-set masks',sorted(Counter(M).items()))
    print('all nonzero shifts have at least three output differences')
    assert all(ingest(path26,tape(z))==z for _,z in W.values())
    words=sorted(W)
    V,rec=run(exe,'Rigid',src(words,W))
    assert rec['cost']['checker']==rec['cost']['change']==18
    for i in range(2):assert V['y%d'%i]==[W[x][0]>>i&1 for x in words]
    save('rigid.json',dict(native=rec,words=W,differences=M))

if __name__=='__main__':main(Path(sys.argv[1]).resolve())
