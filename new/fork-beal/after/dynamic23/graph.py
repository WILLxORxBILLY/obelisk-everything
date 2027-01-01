"""Pair schedule, graphical reduction, and two operational prices on native contacts."""
import sys,pathlib
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from stream import *
from fractions import Fraction as F
from collections import Counter
def schedule(n):return [(1<<i)+(1<<j)for i,j in combinations(range(n),2)]
def graph(n,mask,t,extra=0):
    # One extra zero block changes the common column multiplicity.
    assert n>=2 and 0<=mask<1<<(n*(n-1)//2) and t>=2
    return encode(n,[0]*extra+[e if mask>>j&1 else 0 for j,e in enumerate(schedule(n))for _ in range(t)])
def parallel(n,multiplicities,t,extra=0):
    assert n>=2 and t>=2 and len(multiplicities)==len(schedule(n)) and min(multiplicities)>=0
    return encode(n,[0]*extra+[e if m else 0 for e,m in zip(schedule(n),multiplicities)
                                for _ in range(t*max(1,m))])
def read_contacts(bits):
    local=[lane(w)for w in W]
    R=[]
    for n,x in parse(bits):
        vs=[local[x>>i&1]for i in range(n+1)]
        R.extend(sum(v[t][1]<<i for i,v in enumerate(vs))for t in range(8))
    return R
def extract(bits):
    # Exact fast path for the pair code. Accept explicit repeated pairs including parallel edges.
    steps=list(parse(bits))
    n=steps[0][0];d=(1<<(n+1))-1
    groups=Counter(x for _,x in steps if x)
    if any(x.bit_count()!=2 or a<2 for x,a in groups.items()):raise ValueError('pair grammar')
    H=Counter(h for h in read_contacts(bits)if h)
    assert H[d]==5*len(steps)-sum(groups.values())
    assert all(H[x]==H[x^d]==c for x,c in groups.items())
    m=sum(H.values());r=rank(list(H))
    assert r==1+rank(list(groups))
    return H,m,8**m>>r
def joint(bits):
    # Direct evaluation for small instances. A state is indexed by a canonical projection.
    H,m,c=extract(bits)
    n=max(map(int.bit_length,H))
    T={start(n):(1,1)}
    for h,k in H.items():
        U={}
        for D,(a,b)in T.items():
            E,d=advance(D,h)
            for B,u,v in [(D,a*2**k,b*6**k),(E,a*(3**k-2**k)*(1<<d),b*8**k>>d)]:
                x,y=U.get(B,(0,0))
                U[B]=(x+u,max(y,v))
        T=U
    assert max(y for x,y in T.values())==c
    return sum(x for x,y in T.values())
def reduced(n,mask,t,oracle=joint):
    a,b=[graph(n,mask,t,i)for i in [0,1]]
    m0,m1=[sum(1 for h in read_contacts(k)if h)for k in [a,b]]
    p=5*(1+t*len(schedule(n)))-t*mask.bit_count()
    delta=F(oracle(b),1<<m1)-F(oracle(a),1<<m0)
    return delta/(2*(F(3,2)**(p+5)-F(3,2)**p))
def polynomial(edges,v):
    return sum(2**rank([edges[i]for i in indices(s)])*v**s.bit_count()for s in range(1<<len(edges)))
def interpolate(n,mask,oracle=joint):
    ts=range(2,mask.bit_count()+3)
    points=[F(3,2)**(2*t)-1 for t in ts]
    ans=F(0)
    for t,v in zip(ts,points):
        term=reduced(n,mask,t,oracle)
        for u in points:
            if u!=v:term*=(F(1,2)-u)/(v-u)
        ans+=term
    return ans
def partitions(n):
    labels=[tuple()]
    for _ in range(n):
        labels=[z+(v,) for z in labels for v in range(max(z,default=-1)+2)]
    return labels
def columns_to_set(xs):
    U={0}
    for x in xs:U|={a^x for a in U}
    return U
def cut(n,order):
    # Components by union, avoiding any subspace enumeration in the cut finder.
    for k in range(len(order)+1):
        sets=[{i}for i in range(n)]
        for e in order[k:]:
            i,j=indices(e);s=sets[i]|sets[j]
            for h in s:sets[h]=s
        S=sorted(max(sets,key=len))
        if 3*len(S)<=2*n:break
    L=sorted(set(range(n))-set(S))
    assert n<=3*len(S)<=2*n
    assert all(1<<i|1<<j in order[:k]for i in S for j in L)
    return k,S,L
def families(n,order,details=False):
    k,S,L=cut(n,order)
    allp=partitions(len(S))
    choices=[]
    for p in allp:
        C=iter(L);used=[]
        for v in sorted(set(p)):
            if p.count(v)<=1:continue
            z=next(C)
            used.extend((1<<z)|(1<<i)for i,h in zip(S,p)if h==v)
        assert set(used)<=set(order[:k])
        V=columns_to_set(used)
        assert all((((1<<x)^(1<<y)) in V)==(p[i]==p[j])for i,x in enumerate(S)for j,y in enumerate(S))
        choices.append(used)
    if details:
        return dict(n=n,edges=order,cut=k,S=S,L=L,partitions=allp,choices=choices,
                    rank=rank(order[:k])+rank(order[k:])-rank(order))
    return len(choices)
def tests():
    for n in [2,3,4,5]:
        E=schedule(n)
        # Every mask at n<=4. At five, empty, first edge, cycle, complete.
        cases=range(1<<len(E))if n<=4 else [0,1,665,1023]
        for mask in cases:
            G=[E[j]for j in indices(mask)]
            for t in (2,3):
                assert reduced(n,mask,t)==polynomial(G,F(3,2)**(2*t)-1)
            assert interpolate(n,mask)==polynomial(G,F(1,2))
        print('graph vertices, instances, exact evaluations and interpolation passed',n,len(cases))
    from itertools import permutations
    for n in [2,3,4]:
        E=schedule(n)
        w=Counter(families(n,order)for order in permutations(E))
        print('All edge orders',n,sorted(w.items()))
    multi=parallel(3,[2,1,0],2)
    assert multi==encode(3,[3]*4+[5]*2+[0]*2)
    assert joint(multi)==joint(encode(3,[5]*2+[0]*2+[3]*4))
    E=schedule(8)
    order=sorted(E,key=lambda e:(set(indices(e))<=set(range(5)),e))
    # Choose a deterministic cut with a sizable surviving component.
    ex=families(8,order,True)
    n=4;mask=63;case=graph(n,mask,2);h,m,c=extract(case)
    print('example',ex['cut'],ex['S'],len(ex['partitions']),'full K4 repeated twice m N C',m,joint(case),c)
    save('graph.json',dict(cut=ex,k4=dict(bits=case,columns=read_contacts(case),m=m,N=str(joint(case)),C=str(c))))
if __name__=='__main__':
    # Output has O(input length) digits. Permit valid tapes beyond the interpreter decimal cap.
    sys.set_int_max_str_digits(0)
    if sys.argv[1]=='test':tests()
    if sys.argv[1]=='generate':print(graph(*map(int,sys.argv[2:])))
    if sys.argv[1]in ['N','C']:
        try:
            tape=sys.stdin.read().strip()
            print(joint(tape)if sys.argv[1]=='N' else extract(tape)[2])
        except ValueError:print(0)
