"""Prefix-optimal alignment of noisy binary receipts and sharp streaming costs."""
from collections import Counter
from itertools import product
from fractions import Fraction as Q
from pathlib import Path
import sys,json

if not __debug__:raise RuntimeError('use assertions')
def weight(v,a,b):return a**sum(v)*(b-a)**(len(v)-sum(v))
def flip(v):return tuple(1-x for x in v)
def words(k):return product((0,1),repeat=k)
def height(v):return len(v)-2*sum(v)
def reflect(v):
    i=max(i for i in range(len(v)+1)if height(v[:i])==0)
    return v[:i]+flip(v[i:])
def coupling(n,a,b):
    C=Counter()
    for w in words(n):
        p=weight(w,a,b);q=weight(flip(w),a,b)
        C[w,w]+=min(p,q)
        if p>q:C[w,reflect(w)]+=p-q
    return C
def rank(v):
    rows={}
    for row in v:
        while row and row.bit_length() in rows:row^=rows[row.bit_length()]
        if row:rows[row.bit_length()]=row
    return len(rows)
def rr(M):
    rows={}
    for r in M:
        while any(r):
            p=next(i for i,x in enumerate(r)if x)
            if p in rows:r=[a-r[p]*b for a,b in zip(r,rows[p])]
            else:
                rows[p]=[Q(x,r[p])for x in r];break
    return len(rows)

def step(state,a,b):
    # Signed height when common. Positive height on the first path otherwise.
    mode,d=state
    p=Q(b-a,b);q=Q(a,b);r=q/p
    if mode=='D':
        up=p*(1-r**(d+1))/(1-r**d)
        yield 0,1,('D',d+1),up
        if d>1:yield 1,0,('D',d-1),1-up
    elif not d:
        yield 0,0,('C',1),q
        yield 1,1,('C',-1),q
        yield 0,1,('D',1),p-q
    else:
        yield 0,0,('C',d+1),q if d>0 else p
        yield 1,1,('C',d-1),p if d>0 else q

def check(k,a,b):
    full=coupling(k,a,b)
    states={((),()):(('C',0),Q(1))}
    report=[]
    for j in range(1,k+1):
        table=coupling(j,a,b)
        accum=Counter()
        for (u,v),cnt in full.items():accum[u[:j],v[:j]]+=cnt
        assert accum==Counter({key:v*b**(k-j)for key,v in table.items()})
        states={(x+(u,),y+(v,)):(nxt,old*val)for (x,y),(now,old) in states.items()
                for u,v,nxt,val in step(now,a,b)}
        D=j+1+(j+1)//2
        assert len({z for z,w in states.values()})==D
        assert {k:val*b**j for k,(_,val)in states.items()}==table
        H=[Counter(),Counter()]
        slopes=set()
        for (x,y),cnt in table.items():
            H[0][x]+=cnt;H[1][y]+=cnt
            if x!=y:
                assert y==reflect(x) and reflect(y)==x
                assert height(x)>0
            slopes.add(sum((u^v)<<i for i,(u,v) in enumerate(zip(x,y))))
        for v in words(j):
            assert H[0][v]==weight(v,a,b) and H[1][v]==weight(flip(v),a,b)
        assert 0 in slopes and rank(slopes)==(j+1)//2
        m=Q(sum(val for (u,v),val in table.items()if u==v),b**j)
        assert m==Q(sum(min(H[0][v],H[1][v])for v in H[0]),b**j)
        fresh=Q(2*a,b)**j
        wave=Q(4*a*(b-a),b*b)**j
        assert fresh<=m and m*m<wave
        assert (m==fresh)==(j==1)
        report.append(dict(replies=j,seed=b**j,independent=str(fresh),preissued=str(m),
                           coherent_squared=str(wave),products=rank(slopes),states=D))
    return report

def witnesses(t,a,b):
    # Square transfer minor at cut t. Common signals drive one side to a tie.
    f=t+2*(t//2)
    ds=list(range(-t,t+1,2));pos=[d for d in ds if d>0]
    p=Q(b-a,b);q=1-p;r=q/p
    A=[[r**(abs(i-j)//2)for j in ds]for i in ds]
    # Explicit common suffixes realize this minor up to one common scalar.
    C=[]
    for j in ds:
        y=int(j>=0)
        rest=(f-t-(-j-(1-2*y)*t))//2
        v=(y,)*t+(1,)*rest+(0,)*(f-t-rest)
        assert len(v)==f and height(v)==-j
        assert abs(height(v[:t]))==t
        C.append(v)
    for i,d in enumerate(ds):
        u=(1,)*((t-d)//2)+(0,)*((t+d)//2)
        assert all(Q(min(weight(u+v,a,b),weight(flip(u+v),a,b)),b**(f+t))==
                   (p*q)**((t+f)//2)*cell for v,cell in zip(C,A[i]))
    # D rows restricted to first path, summed over every unequal second past.
    # Each column goes down to zero from all smaller d.
    D=[]
    for d in pos:
        row=[]
        for h in pos:
            v=(1,)*(h-1)+(0,)*(f-h+1)
            z=d;mass=Q(1)
            for y in v:
                if not z:break
                branches=list(step(('D',z),a,b))
                val=sum(m for x,_,_,m in branches if x==y)
                mass*=val;z+=1-2*y
            assert (mass>0)==(d>=h)
            row.append(mass)
        D.append(row)
    assert rr(A)+rr(D)==t+1+len(pos)
    return len(A)+len(D)
out={}
for a,b in ((1,5),(1,4),(2,5)):
    key=str(Q(a,b))
    out[key]=check(10,a,b)
    for t in range(1,17):assert witnesses(t,a,b)==t+1+(t+1)//2
    print(key,'through 10 replies, all prefix laws and slope costs. Exact transfer minors for cuts 1..16.')
    print('Coincidence at 1..5:',*[v['preissued']for v in out[key][:5]])
src=Path(__file__).resolve().with_name('coupling.json')
if '--build' in sys.argv:src.write_text(json.dumps(out,indent=2)+'\n')
assert src.read_text()==json.dumps(out,indent=2)+'\n'
