"""Six-bin PairFold. Exact integer walks, stationary schedules and ambiguity controls."""
from fractions import Fraction as Q
from itertools import combinations,product
from math import lcm
from pathlib import Path
import json,sys
HERE=Path(__file__).resolve().parent
n=6
slots=[(i,j) for i in range(n) for j in range(i,n)]
bands=list(combinations(range(1,n),2))
def tick(x):
    # 4 I + sealedL (on masses).
    W=dict(zip(slots,x))
    def heat(i,j):return W[i,j]*(1+(i==j))
    def net(i,j):
        neighbours=[(a,b) for a,b in [(i-1,j),(i+1,j),(i,j-1),(i,j+1)] if (a,b) in W]
        return sum(heat(a,b)-heat(i,j) for a,b in neighbours)
    return [4*W[i,j]+net(i,j) for i,j in slots]
def margins(x):
    return [sum(a for (i,j),a in zip(slots,x) if i==k) for k in range(n)]+[
            sum(a for (i,j),a in zip(slots,x) if j==k) for k in range(n)]
def observe(x,T):
    out=[]
    for t in range(T):
        x=tick(x)
        out.append([sum(a for (i,j),a in zip(slots,x) if j<k) for k in range(1,n)])
    return out
def sq(a,b):
    J={(a-1,b-1):1,(a-1,b):-1,(a,b-1):-1,(a,b):1}
    return [J.get(v,0) for v in slots]
def transpose(A):return list(map(list,zip(*A)))
def apply(A,z):return [sum(x*y for x,y in zip(row,z,strict=True)) for row in A]
def mul(A,B):return transpose([apply(A,z) for z in transpose(B)])
def ident(n):return [[int(i==j) for j in range(n)] for i in range(n)]
def reduce(A):
    m,n=len(A),len(A[0])
    u=[list(map(Q,row+idrow)) for row,idrow in zip(A,ident(m))]
    det=Q(1)
    r=0
    piv=[]
    for j in range(n):
        i=next((i for i in range(r,m) if u[i][j]),None)
        if i is None:continue
        if i!=r:
            u[i],u[r]=u[r],u[i]
            det=-det
        a=u[r][j]
        det*=a
        u[r]=[v/a for v in u[r]]
        for k in range(m):
            if k!=r and u[k][j]:
                b=u[k][j]
                u[k]=[x-b*y for x,y in zip(u[k],u[r])]
        piv.append(j)
        r+=1
        if r==m:break
    if r==n==m:
        return r,int(det),[row[n:] for row in u]
    return r,0,None
def scaled(A):
    d=lcm(*(u.denominator for row in A for u in row))
    return d,[[int(d*u) for u in row] for row in A]
def vector(x,S,T=5):
    return margins(x)[:-1]+[r[i-1] for r in observe(x,T) for i in S]
def system(S):
    return transpose([vector(x,S) for x in ident(21)])
def casepair(S):
    A=system(S)
    B=mul(A,transpose([sq(*z) for z in bands]))[11:]
    rank,d,N=reduce(B)
    out=dict(taps=S,rank=rank,det=d,rows=B)
    if rank<10:return out
    r,det,R=reduce(A)
    assert r==21 and abs(det)==abs(d) and mul(A,R)==ident(21)
    q,V=scaled(R)
    assert mul(V,A)==[[q*c for c in row] for row in ident(21)]
    out.update(inverse=V,divide=q,omissions=[])
    for j,col in enumerate(transpose(R)[11:]):
        den,v=scaled([col])
        p=[int(max(x,0)) for x in v[0]]
        m=[int(max(-x,0)) for x in v[0]]
        a,b=vector(p,S),vector(m,S)
        assert [i for i,(u,w) in enumerate(zip(a,b)) if u!=w]==[11+j]
        assert a[11+j]-b[11+j]==den and sum(p)==sum(m)>0
        out['omissions'].append(dict(slot=j,tick=j//2+1,cut=S[j%2],mass=sum(p),left=p,right=m,
                                     margins=margins(p),first=a[11:],second=b[11:],gap=den))
    return out
def select(mask):
    first=1 if mask[0] else 5 if mask[4] else 0
    second=2 if mask[1] else 4 if mask[3] else 0
    return (first,second) if first and second else ()

def solve(plan,profile,samples):
    if len(profile)!=12 or len(samples)!=10 or sum(profile[:6])!=sum(profile[6:]):return None
    if any(type(t)!=int or t<0 for t in profile+samples):return None
    if sum(profile[:6])==0:return None
    if plan['rank']!=10:return None
    w=apply(plan['inverse'],profile[:-1]+samples)
    d=plan['divide']
    if any(x<0 or x%d for x in w):return None
    z=[x//d for x in w]
    if margins(z)!=profile or vector(z,plan['taps'])[11:]!=samples:return None
    return z

def quota(v,banks):
    # Require every bank to fail. A missing bit may still take either value.
    assert len(v)<=5*banks
    total=1
    for j in range(banks):
        m=v[5*j:5*j+5]
        G=1
        for group in [(0,4),(1,3),(2,)]:
            a=sum(i>=len(m) for i in group)
            down=0 if any(i<len(m) and m[i]=='1' for i in group) else 1
            G*=2**a-(down if len(group)>1 else 0)
        total*=2**(5-len(m))-G
    return total

def prefixes(banks):
    def go(v):
        z=quota(v,banks)
        if len(v)==5*banks:
            assert z == int(all(not select(tuple(map(int,v[i:i+5]))) for i in range(0,len(v),5)))
        else:assert z==go(v+'0')+go(v+'1')
        return z
    assert go('')==14**banks
    walk=[]
    v=''
    while len(v)<5*banks:
        a,b=quota(v+'0',banks),quota(v+'1',banks)
        walk.append(dict(prefix=v,U=a+b,left=a,right=b))
        v+='0' if a<2**(5*banks-len(v)-1) else '1'
    assert quota(v,banks)==0
    return dict(banks=banks,U=14**banks,budget=32**banks//4,visits=2**(5*banks+1)-1,word=v,walk=walk)

def check():
    for x in ident(21):
        assert min(tick(x))>=0 and sum(tick(x))==4
    pairs=[casepair(s) for s in combinations(range(1,6),2)]
    assert [p['rank'] for p in pairs]==[10,9,10,9,9,7,10,9,9,10]
    assert {p['taps'] for p in pairs if p['rank']==10}=={(1,2),(1,4),(2,5),(4,5)}
    masks=[]
    for bits in product((0,1),repeat=5):
        A={i+1 for i,b in enumerate(bits) if b}
        good=[set(p['taps']) for p in pairs if p['rank']==10 and set(p['taps'])<=A]
        sel=select(bits)
        assert (set(sel) in good) if good else sel==()
        masks.append(dict(bits=bits,sel=sel))
    chosen=[casepair(s) for s in [(1,2),(1,4),(5,2),(5,4)]]
    fixtures=[]
    for p in chosen:
        for w in p['omissions']:
            a,b=w['first'],w['second']
            j=w['slot']
            sub=a.copy()
            sub[j]=b[j]
            assert solve(p,w['margins'],a)==w['left']
            assert solve(p,w['margins'],sub)==w['right']!=w['left']
            assert solve(p,w['margins'],a[:j]+a[j+1:]) is None
        x=[(7*j+3)%9 for j in range(21)]
        raw=vector(x,p['taps'])
        z=margins(x)
        assert solve(p,z,raw[11:])==x
        assert solve(p,z,[10**9]+raw[12:]) is None
        assert solve(p,z[:-1]+[z[-1]+1],raw[11:]) is None
        assert solve(p,[0]*12,[0]*10) is None
        fixtures.append(dict(taps=p['taps'],cells=x,margins=z,all=observe(x,5),sampled=raw[11:]))
    # All stationary subsets. A single increasing basis gives the first T at each rank.
    raw=[observe(sq(*z),11) for z in bands]
    frontier=[]
    for k in range(1,6):
        for S in combinations(range(1,6),k):
            rows=[];r=0;pos=[];ranks=[]
            for t in range(11):
                for i in S:
                    v=[a[t][i-1] for a in raw]
                    if r<10 and reduce(rows+[v])[0]>r:
                        r+=1;rows.append(v);pos.append([t+1,i])
                ranks.append(r)
            frontier.append(dict(taps=S,ranks=ranks,greedy=pos))
    first=[min(row['ranks'].index(10)+1 for row in frontier if len(row['taps'])==k and 10 in row['ranks']) for k in range(1,6)]
    assert first==[11,5,4,4,4]
    print('stationary rank and signed determinant',[(u['taps'],u['rank'],u['det']) for u in pairs])
    print('PASS 32 masks, 18 feasible, 4 plans, 40 one-coordinate substitutes and omissions')
    print('earliest ticks for 1..5 sensors',first,'denominators',[p['divide'] for p in chosen])
    return dict(slots=slots,bands=bands,pairs=pairs,chosen=chosen,masks=masks,frontier=frontier,fixtures=fixtures,quotas=[prefixes(1),prefixes(2)])

if __name__=='__main__':
    data=json.dumps(check(),separators=(',',':'))+'\n'
    path=HERE/'pair.json'
    if '--write' in sys.argv:path.write_text(data)
    assert path.read_text()==data
    print('PASS',len(data),'bytes')
