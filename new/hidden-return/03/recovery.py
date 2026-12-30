"""Universal response dictionary and exact fault receipts. Run in 03."""
from fractions import Fraction as F
from itertools import product
from collections import defaultdict
from math import comb
import csv
import sympy as S

def write(name,rows):
    with open('data/'+name+'.csv','w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=list(rows[0]),lineterminator='\n')
        w.writeheader()
        w.writerows(rows)
def poly(D):
    x=S.Symbol('x')
    g=S.Poly(x**(D-1),x)
    for a in range(1,D+1):g*=S.Poly(S.cyclotomic_poly(a,x),x)
    return tuple(map(int,reversed(g.all_coeffs())))[:-1]

def rows(D,q,n):
    a=poly(D)
    r=[F(1)]+[F(0)]*(len(a)-1)
    out=[]
    for _ in range(n):
        out.append(r)
        r=[(1-q)*v+q*((r[i-1] if i else 0)-r[-1]*a[i]) for i,v in enumerate(r)]
    return out
def matrix(D,q,n):
    return S.Matrix(rows(D,q,n))

def dictionary():
    out=[]
    for D in range(1,6):
        d=len(poly(D))
        for q in [F(1,588),F(1,8),F(1,4),F(1,3),F(1,2)]:
            m=matrix(D,q,3*d)
            vals=[]
            for j in range(3):
                a=m[j::3,:]
                b=m[0,:]
                sol=S.linsolve((a.T,b.T))
                if not sol:
                    assert q==F(1,2) and D>=2 and j
                    out.append(dict(D=D,d=d,q=q,residue=j,cost='inf',coefficients='',joint='inf'))
                    continue
                if j==0:z=[S.Integer(1)]+[S.Integer(0)]*(d-1)
                else:z=list(next(iter(sol)))
                assert S.Matrix([z])*a==b
                v=sum(map(abs,z))
                vals.append(v)
                out.append(dict(D=D,d=d,q=q,residue=j,cost=v,coefficients=' '.join(map(str,z)),joint=''))
            cost=max(max(vals),sum(vals)/2) if len(vals)==3 else 'inf'
            for item in out[-3:]:item['joint']=cost
    write('dictionary',out)
    print("universal interpolants",len(out),'D=1..5, exact saturation coefficients')
    for r in out:
        if r['D']==2 and r['residue']==2:print('D=2 q',r['q'],'one moving pair',r['joint'])

# Integer pairs a+b sqrt(3). At the resonant q, a deterministic 12-cycle is enough.
def add(x,y):return x[0]+y[0],x[1]+y[1]
def mul(x,y):return x[0]*y[0]+3*x[1]*y[1],x[0]*y[1]+x[1]*y[0]
def exact(x):return str(x[0])+' '+str(x[1])
def resonance():
    q=(-3,2)
    h=(4,-2)
    radius=(2,-1)
    # Sequence starting from v0=1 and evaluating v[-n] after n calls.
    # v[-1]=cos(5pi/6)-sin(5pi/6)/sqrt(3)=-2sqrt(3)/3.
    v=[(3,0),(0,-2)]
    for _ in range(10):v.append(add(mul((0,-1),v[-1]),mul((-1,0),v[-2])))
    assert (sum(a for a,b in v),sum(b for a,b in v))==(0,0)
    initial=v[:]
    out=[];r=(1,0)
    for t in range(31):
        expected=mul((3*[1,0,-1,-1,0,1][t%6],0),r)
        assert v[0]==expected and (v[0]==(0,0))==(t%3==1)
        out.append(dict(t=t,three_f=exact(v[0]),rotated_cut='UVZ'[t%3],three_observed=exact(v[0] if t%3==1 else (0,0))))
        r=mul(r,radius)
        v=[add(mul(h,x),mul(q,y)) for x,y in zip(v,v[1:]+v[:1])]
    write('resonance',out)
    write('phase',[dict(i=i,three_v=exact(initial[-i]),K=int(i!=0)) for i in range(12)])
    print('resonance checked directly on 12 phases in Z[sqrt(3)] to tick 30')

def channels(Smap,q,t):
    # Linear maps on two sign rows with the same initial phase 0.
    d=len(Smap)//2
    state={(i*d,i,0,0,0):F(1) for i in range(2)}
    for _ in range(t):
        nxt=defaultdict(F)
        for (x,i,flags,miss,attempts),w in state.items():
            for status,p in enumerate((1-2*q,q,q)):
                if not p:continue
                y=Smap[x] if status==2 else x
                ok=int(status==1 or x//d!=y//d)
                nxt[y,i,2*flags+ok,miss or int(status!=0),attempts^(status==2)]+=p*w
        state=nxt
    totals=[defaultdict(F) for _ in range(6)]
    for (x,i,flags,hit,attempts),w in state.items():
        k=x//d
        for h,label in enumerate([0,flags,int(flags>0),hit,i^k,attempts]):
            totals[h][k,label]+=(-1)**i*w
    return [sum(map(abs,a.values()))/2 for a in totals]
def receipts():
    sample=[]
    for q in [F(1,8),F(1,4),F(1,2)]:
        for t in range(1,5):
            sets=[channels(Smap,q,t) for Smap in product(range(4),repeat=4)]
            best=list(map(min,zip(*sets)))
            assert best[1:5]==[(1-2*q)**t]*3+[1]
            assert best[0]>=max(0,2*(1-q)**t-1)
            if 2*(1-q)**t>=1:assert best[0]==2*(1-q)**t-1
            sample.append(dict(q=q,t=t,erased=best[0],flags=best[1],any_success=best[2],
                               any_match=best[3],actual=best[4],attempt=best[5]))
    write('receipts',sample)
    print('all 256 four-state call maps, fixed initial phase, 12 laws and six receipt interfaces')
    # Unknown phase weights, one-shot switch on the first call.
    out=[]
    for q in [F(1,588),F(1,8),F(1,4),F(1,3),F(1,2)]:
        for t in range(1,13):
            a=(1-q)**t
            z=min(1,1/(2*(1-a)))
            u=abs(1-2*z*(1-a))
            assert u==max(0,2*a-1)
            out.append(dict(q=q,t=t,weight=z,erased=u,success=(1-2*q)**t,actual=1))
    write('bounds',out)
def trajectories():
    out=[]
    for q in [F(1,588),F(1,8),F(1,4),F(1,3),F(1,2)]:
        for mode,act in [('ideal',(1,0)),('idle',(0,1)),('once',(3,1,1,3)),('delayed',(1,2,3,0))]:
            for t in range(7):
                d=len(act)//2
                # Ordered initial configurations 0 and d carry opposite signs.
                def sign(n):
                    x=0
                    for _ in range(n):x=act[x]
                    return (-1)**(x//d)
                f=sum(comb(t,n)*q**n*(1-q)**(t-n)*sign(n) for n in range(t+1))
                e,l,o,m,r,b=channels(act,q,t)
                assert e==abs(f) and r==1
                out.append(dict(q=q,model=mode,t=t,f=f,raw=e,status=o,miss=m,move=r,command=b))
    write('signals',out)
if __name__=='__main__':
    dictionary()
    resonance()
    receipts()
    trajectories()
