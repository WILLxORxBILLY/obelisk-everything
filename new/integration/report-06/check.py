"""Integer certificates. No real-valued root solver or fitting."""
import json,sys
from math import isqrt,comb
from pathlib import Path
from fractions import Fraction as F
from itertools import product

def ceildiv(x,y):return -(-x//y)
def bits(x):return (x-1).bit_length()
def root(x):return 1+isqrt(x-1)
def dump(name,value):
    path=Path("certificates/"+name+".json")
    raw=json.dumps(value,sort_keys=True,separators=(',',':'))+'\n'
    if "--write" in sys.argv:path.write_text(raw)
    assert raw==path.read_text()
assert 4**1000<3**1000*2**416
def row(t,L):
    T=2**t
    n=(T-1)//3
    det=9+ceildiv(416*T,1000)
    # Rational weakening of the Hellinger certificate (a >= 1/5 for L>=2).
    a=F(7,10)-F(2,2**min(L,32))
    hel=a*a*isqrt(n)/56
    gain=min(n//4,isqrt(n*L)) if L>=32 else 0
    cLo=max(hel,F(gain,65536),F(1))
    qLo=max(hel,F(1))
    k=root(ceildiv(7*T*L,10))
    cList=2*k+bits(128*(T+1))+L+4*bits(T+2)+2
    assert k*k*10>=7*T*L and k<=T
    cUp=min(det,cList)
    # m >= 3 T 2^j / (4K), m*j >= L pays for all tape overflow.
    best=None
    for j in range(1,t+1):
        for b in range(t+1):
            K=1<<b
            m=max(ceildiv(3*T*(1<<j),4*K),ceildiv(L,j))
            if m>T:continue
            w=m-1
            if w>T//2:continue
            width=bits(ceildiv(3*T,w)) if w else 0
            budget=5+6*bits(T+2)+K+w*width
            candidate=(budget,K,m,j,width)
            if best is None or candidate<best:best=candidate
    budget,K,m,j,width=best
    assert (3*T<<j)<=4*K*m and m*j>=L and (m-1)*(1<<width)>=3*T
    assert cLo<=cUp and qLo<=min(budget,cUp)
    return dict(t=t,L=L,det=det,cl=cLo.numerator//cLo.denominator,ql=qLo.numerator//qLo.denominator,
                kc=k,plans=bits(128*(T+1))+L,cu=cUp,qu=min(budget,cUp),weak=budget,K=K,m=m,j=j,width=width)
grid=[]
for t in range(8,41,4):
    for l in range(1,t+1):
        grid.append(row(t,2**l))
huge=row(120,2**60)
assert huge["qu"]*10<huge["cl"]
print('Explicit strict separation',huge)
dump('phase',dict(rows=grid,large={k:str(v) for k,v in huge.items()}))

# Independent exact expansion. Route the preceding qubit on legal histories.
graph=json.loads(Path('../report-05/data/graphs.json').read_text())['banks']['2']['graph']
print('letters',graph["0L0"])
def routed(v,depth,word,pending,junk,kept,log):
    global nodes
    nodes+=1
    if v not in ('u','v'):
        assert pending==int(v[2]) and all(i==int(v[1]=='R') for i in kept)
        assert (log[-1] if log else 0)==int(v[0])
        N=len(junk)
        # z=1/16. K=3, w=1. Sum all signed product amplitudes squared.
        num=sum(15**(N-sum(vs)) for vs in product(range(2),repeat=N) if sum(vs)>1)
        assert num==sum(comb(N,i)*15**(N-i) for i in range(2,N+1))
        assert F(num,16**N)<=F(comb(N,2),256)
        if len(kept)==3:assert 2*7**6<8**6
    if not depth or len(kept)==3:return
    for a,w in graph[v].items():
        c=a.startswith('c')
        g=a.startswith('g')
        routed(w,depth-1,word+[a],0 if len(w)<3 else int(w[-1]),
               junk+([pending] if c else []),kept+([pending] if g else []),log+([int(a[1])] if g else []))
nodes=0
routed('u',7,[],0,[],[],[])
print(nodes,'legal histories including early freezes')
gram=[]
for k in range(1,17):
    z=F(1,16)
    overlap=sum(comb(k,i)*(-z)**i*(1-z)**(k-i) for i in range(k+1))
    assert overlap==F(7,8)**k and (2*overlap**2<=1)==(k>=3)
    gram.append([k,str(overlap),str(2*overlap**2)])
# Exact two-sided Jensen/cancellation stencil for x,y on the 1/16 grid.
for i,j in product(range(-16,17),repeat=2):
    x,y=F(i,16),F(j,16)
    for p in (F(1,512),F(1,1024),F(1,4096)):
        e=p/(1-p)
        assert (1-p)*(-e*x+e*y)+p*(x-y)==0
        assert 8*((1-p)*e**2+p)<9*p
        assert F(3,16)*128*p-9*p>=128*p/10
        assert F(3,64)>F(1,32)
# n positions, fixed subset: count misses both ways.
for t in range(1,23):
    for k,q in product(range(t+1),repeat=2):
        assert comb(t,k)*comb(t-k,q)==comb(t,q)*comb(t-q,k)
        assert comb(t-k,q)*t**q<=comb(t,q)*(t-k)**q
# Generate the exact common-return graph family.
def family(k):
    if k==2:return (graph,{'0L0':'A','0L1':'A','1R0':'B','1R1':'B'})
    child,target=family(k-1)
    data={}
    ans={}
    for side,root,want in [('L','u','A'),('R','v','B')]:
        data[root]={str(k)+'a0':'u',str(k)+'a1':'v',str(k)+'x':side+'0'}
        for i in '01':
            z=data[side+i]={str(k)+'c'+j:side+j for j in '01'}
            if i==str(int(side=='R')):z[str(k)+'launch']=side+'/u'
        for v,row in child.items():
            z=data[side+'/'+v]={a:side+'/'+w for a,w in row.items()}
            z.update({str(k)+'y'+j:side+j for j in '01'})
            if target.get(v)==want:ans[side+'/'+v]=want
    return data,ans
graphs={}
for k in range(2,8):
    graphk,target=family(k)
    assert len(graphk)==16*2**(k-2)-6
    reach={'u':[]}
    while True:
        n=len(reach)
        for q,path in list(reach.items()):
            for a,d in graphk[q].items():reach.setdefault(d,path+[a])
        if n==len(reach):break
    assert set(reach)==set(graphk) and set(target.values())=={'A','B'}
    assert F(k-1,k)==(F(1,2) if k==2 else 1/(2-F(k-2,k-1)))
    for name,q in target.items():
        assert name.startswith(('L/' if q=='A' else 'R/')*(k-2))
    graphs[k]=dict(n=len(reach),a=min((reach[v] for v in target if target[v]=='A'),key=len),
                   b=min((reach[v] for v in target if target[v]=='B'),key=len),targets=target)
    if k<=4:graphs[k]['edges']=graphk
dump('controls',dict(nodes=nodes,gram=gram,family=graphs))
print(len(grid),'phase cells, 16 signed Gram controls, 3267 cancellations, 6 nested graphs')
