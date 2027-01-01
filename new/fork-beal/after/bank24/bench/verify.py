"""Independent S4 and HC4 finite arithmetic, including shared-gate and moment controls."""
import sys,re,hashlib
from pathlib import Path
from collections import Counter
from itertools import permutations,combinations
sys.path.insert(0,str(Path(__file__).resolve().parent))
from sources import archive,save
text=archive(sys.argv[1])
def masks(n,k):
    return [sum(1<<i for i in js)for js in combinations(range(n),k)]
def indices(x):return [i for i in range(x.bit_length())if x>>i&1]
def dot(x,y):return (x&y).bit_count()&1
def rank(words):
    B={}
    for x in words:
        while x and x.bit_length()in B:x^=B[x.bit_length()]
        if x:B[x.bit_length()]=x
    return len(B)
def spectrum(y):
    a=[1-2*b for b in y];n=len(a)
    assert n&(n-1)==0
    z=1
    while z<n:
        for i in range(0,n,2*z):
            for j in range(i,i+z):
                u,v=a[j],a[j+z]
                a[j]=u+v;a[j+z]=u-v
        z*=2
    assert sum(x*x for x in a)==n*n
    return a
def anf(y):
    a=list(y);n=len(a)
    for j in range(n.bit_length()-1):
        for i in range(n):
            if (i>>j)&1:a[i]^=a[i^(1<<j)]
    return [i for i,y in enumerate(a)if y]
def flatten(n,a,k):
    col=masks(n,k);top=set(t for t in a if t.bit_count()==2*k)
    return rank(sum(1<<j for j,v in enumerate(col)if not x&v and (x|v)in top)for x in col)
def v2(n):
    assert n
    return (n&-n).bit_length()-1

def hc4():
    edges=list(permutations(range(4),2))
    tours=[(0,)+p+(0,)for p in permutations([1,2,3])]
    ms=[sum(1<<edges.index(e)for e in zip(t,t[1:]))for t in tours]
    src=text['ObeliskV6.Analysis.Complexity.HC4Nine']
    declared=re.search(r'def cycles .*? := \[([0-9,]+)\]',src)[1]
    assert ms==list(map(int,declared.split(',')))
    assert 'theorem noEight' in src and 'theorem noSevenTwo' in src
    # Read the actual triangular Hermes row masks, ignoring Lean proof syntax.
    src=text['HC4Fourteen'];gates=[]
    def mask(s):
        acc=0
        for t in s.split(' + '):
            a,b=t.split();j=int(b)
            assert a in ('x','y') and 0<=j<(12 if a=='x' else len(gates))
            acc^=1<<(j if a=='x' else j+12)
        return acc
    for j,a,b in re.findall(r'\| ⟨(\d+), _⟩\s*=> \(([^,]+), ([^)]+)\)',src):
        assert int(j)==len(gates);gates.append((mask(a),mask(b)))
    assert len(gates)==14 and 'theorem hc4_in_14_ands' in src
    assert 'd := 0' in src and 'e := 0' in src
    def weights(k):
        return list(map(int,re.search(r'private def '+k+r'Vec .*? := !\[([^\]]+)\]',src)[1].split(',')))
    out=sum(z<<i for i,z in enumerate(weights('p')+weights('b')))
    def evaluate(x):
        for i,(a,b)in enumerate(gates):
            x|=(dot(x,a)&dot(x,b))<<(12+i)
        return dot(x,out)
    cycles=[sum(x&m==m for m in ms)for x in range(4096)]
    y=[z%2 for z in cycles]
    assert all(evaluate(x)==w for x,w in enumerate(y))
    assert cycles[-1]==6 and y[-1]==0
    W=spectrum(y)
    assert {v2(z) for z in W}=={4} and sum(y)==968 and W[0]==2160
    D=[z//16 for z in W];delta=[z>>1&1 for z in D]
    H=[((z-1+2*d)//4)&1 for z,d in zip(D,delta)]
    assert all((z-(-1)**d-4*h)%8==0 for z,d,h in zip(D,delta,H))
    low,high=anf(delta),anf(H)
    assert max(x.bit_count()for x in low)==2 and max(x.bit_count()for x in high)==4
    ranks=[flatten(12,low,1),flatten(12,high,2)]
    assert ranks==[6,30]
    # Two authentic nine-gate controls in the archived HC4 report. The second reuses z_1 z_2.
    masks0=[512,128,8,2048,64,1024,516,144,9,2304,66,1056]
    assert ' '.join(map(str,masks0))in text['HC4'] and rank(masks0)==12
    def fake(x,k):
        a,b,c,d,e,f,p,q,r,s,t,u=[dot(x,m)for m in masks0]
        ab=a*b
        return ab^(c*d)^(e*f)^int(not (p|q|r|s|t|u))^(ab*t if k else p*s)
    rivals=[]
    for k in (0,1):
        f=[fake(x,k)for x in range(4096)]
        T=spectrum(f)
        J=[i for i,(u,v)in enumerate(zip(T,W))if (u-v)%128]
        assert all((u-v)%64==0 for u,v in zip(T,W)) and len(J)==1636
        x=next(i for i in range(4096)if f[i]!=y[i])
        j=J[0];rivals.append(dict(case=x,wrongAnswers=sum(z!=w for z,w in zip(y,f)),
                target=y[x],rival=f[x],frequency=j,targetW=W[j],rivalW=T[j],badMod16=len(J)))
    print('HC4 cycles',ms,'odd',sum(y),'W(0)',W[0],'p',12-v2(W[0]))
    print('HC4: 4096/4096 parsed fourteen-gate answers, signed ranks',ranks,'nine-gate controls',rivals)
    return dict(arcs=edges,cycles=ms,odd=sum(y),counts=dict(Counter(cycles)),walsh=dict(Counter(W)),
                polarAndPairRanks=ranks,phaseTerms=low,carryTerms=high,gates=gates,out=out,rivals=rivals)

def s4():
    clauses=list(combinations(range(4),3));n=32;e=(1<<n)-1
    C=[sum(1<<(8*i+sum(((x>>j)&1)<<k for k,j in enumerate(t)))for i,t in enumerate(clauses))for x in range(16)]
    assert len(set(C))==16 and all(c.bit_count()==4 for c in C)
    union=[0];mass=0;miss=Counter()
    for s in range(1,1<<16):
        a=s&-s;u=union[s-a]|C[a.bit_length()-1];union.append(u)
        mass+=(1 if s.bit_count()&1 else -1)<<(32-u.bit_count())
        miss[e^u]+=1
    def coeff(d):
        y=miss[0];z=d
        while z:y^=miss[z];z=(z-1)&d
        return y&1
    layer=[[d for d in masks(n,j)if coeff(d)]for j in range(4)]
    count=list(map(len,layer));W=(1<<32)-2*mass
    assert count==[1,0,432,1504] and v2(W)==1
    H=[sum(1<<j for j in range(n)if i!=j and coeff((1<<i)|(1<<j)))for i in range(n)]
    def apply(x):return sum(dot(u,x)<<i for i,u in enumerate(H))
    assert all((u.bit_count(),apply(u))==(27,1<<i)for i,u in enumerate(H))
    assert rank(h^(1<<i) for i,h in enumerate(H))==16
    # Deterministic orthonormal pair basis for this H. Orthogonal projection off earlier pairs.
    B=[];ones=e
    for j in range(16):
        for i in range(n):
            x=1<<i
            for y in B:
                if dot(x,y):x^=y
            z=apply(x)
            if dot(x,x) and (j==15 or x^z!=ones):
                B.extend([x,z]);ones^=x^z;break
        assert len(B)==2*j+2
    assert all(dot(x,y)==int(i==j)for i,x in enumerate(B)for j,y in enumerate(B))
    assert not ones
    # Principal coefficient by syndromes on the omitted variables D.
    def rival(d):
        L=[0]*(1<<d.bit_count());L[0]=1;k=indices(d)
        def part(u):return sum((u>>j&1)<<i for i,j in enumerate(k))
        for x,z in zip(B[::2],B[1::2]):
            a,b=part(x),part(z)
            L=[L[i]^L[i^a]^L[i^b]for i in range(len(L))]
        return L[0]
    diff=[[d for d in masks(n,j)if coeff(d)!=rival(d)]for j in range(4)]
    assert diff[:3]==[[],[],[]]and diff[3]
    def g(x):return int(any(dot(x,u)&dot(x,v)for u,v in zip(B[::2],B[1::2])))
    def f(x):return int(any(not (x&c)for c in C))
    at=next(x for x in range(1,50000)if f(x)!=g(x))
    d=diff[3][0]
    print('S4 mass',mass,'W(0)',W,'p',32-v2(W),'layers',count)
    print('S4: 31-gate rival, first three layers match, triple differences',len(diff[3]),
          'first',indices(d),coeff(d),rival(d),'answer collision',at,f(at),g(at))
    return dict(variables=clauses,violated=C,mass=mass,walshZero=W,counts=count,H=H,frame=B,
        tripleDifferences=len(diff[3]),firstOmission=[indices(d),coeff(d),rival(d)],case=[at,f(at),g(at)])
def check():
    assert 'hBoundOfCancel' in text['GlobalWalshTwoAdic']
    y=[x==7 for x in range(8)]
    assert spectrum(y)[0]==6 and anf(y)==[7]
    print('Tail control: abc, two products, direct mask (0,1), Walsh(0)=6, cannot delete gate 0')
    save('data.json',dict(hc4=hc4(),s4=s4()))
check()
