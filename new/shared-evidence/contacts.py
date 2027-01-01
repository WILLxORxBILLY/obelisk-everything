"""Grade embeddings and exact signed arithmetic. Literal controls are never native inputs."""
import itertools,json,os
from collections import Counter
from pathlib import Path
from slices import total,bits,axes,dot,pack
from split import extend,orth,embed,coord
from certificate import chart
M={6:[36,20,11,4,2,1],8:[22,41,73,134,97,146,148,104]}
V={6:51,8:204}
def census(n):
    D=[total(M[n][i] for i in bits(v)) for v in range(1<<n)]
    B=lambda x,y:dot(D[x],y)
    W=V[n];E=axes(n);U=[14,13,11,7]+E[4:];u=total(E)
    assert D[W]==51 and len(extend(M[n]))==n
    def closure(F):
        p={x:None for x in F}
        while True:
            before=len(p)
            for x,y in itertools.combinations(list(p),2):
                if B(x,y):p.setdefault(x^y,(x,y))
            if len(p)==before:return p
    P=closure(E);assert P.keys()==closure(U).keys()
    # Require four independent grades. The two parent edges each have comparison one.
    def label(A):
        p,q,r,s=A
        return pack(B(a,b) for a in (p,q) for b in (r,s))
    def resident(f):
        C=Counter()
        for A in itertools.combinations(f,4):
            if all(B(a,b) for a,b in itertools.combinations(A,2)):C[total(A)]+=1
        return C
    X=[x for x in range(1<<n) if B(x,W)]
    R=set()
    for p,q in itertools.combinations(X,2):
        if not B(p,q) or p^q==W:continue
        A=[r for r in X if B(r,p)*B(r,q)]
        assert len(A)==1<<(n-3)
        R.update(tuple(sorted((p,q,r,p^q^r^W))) for r in A)
    assert all(total(A)==W and len(extend(A))==4 and all(B(x,y) for x,y in itertools.combinations(A,2)) for A in R)
    pos=sorted(A for A in R if set(A)<=P.keys())
    def valid(A):return all(dot(x,y)==int(x==y) for x in A for y in A) and total(A)!=u
    def best(R):
        for d in (4,3,2,1):
            for A in sorted(R):
                for J in itertools.combinations(A,d):
                    if valid(J):
                        H=orth(extend(x^embed(J,coord(J,x)) for x in E))
                        F=list(J)+H
                        assert len(F)==n and valid(F[:d]) and len(set(F)&set(A))==d
                        return dict(count=d,marks=A,residents=F)
    # A constructive test allowing complete search over all physical frame orientations.
    allow=[]
    for p in X:
        if not (dot(p,p) and dot(p,W)):continue
        L=[a for a in range(1<<n) if not(dot(a,p) or dot(a,W) or dot(a,u) or B(a,p) or B(a,W))]
        g=any(dot(a,b) for a in L for b in L)
        b=any(B(a,c) for a in L for c in L)
        allow.append([p,len(L),int(g),int(b)])
        assert not(g and b)
    C=Counter()
    for F in chart(n)[0]:
        for a in itertools.combinations(F,4):
            if total(a)==W:C[sum(B(i,j) for i,j in itertools.combinations(a,2))]+=1
    assert not C[6]
    stock=[]
    for F in (E,U):
        k,A=max((len(set(A)&set(F)),A) for A in pos)
        assert k==2
        stock.append(dict(f=F,mutual=sorted(resident(F).items()),max=k,positive=A))
    target=[]
    for p,q in ([(7,39)] if n==6 else [(7,39),(39,103),(103,71),(71,7)]):
        A=[(p,q,r,s) for K in sorted(R) if p in K and q in K for r,s in itertools.permutations(sorted(set(K)-{p,q}))]
        target.append(dict(pair=[p,q],h=[B(p,W),B(q,W)],all=len(A),positive=sum(set(a)<=P.keys() for a in A),
                           maxEU=[max([len(set(a)&set(f)) for a in A] or [0]) for f in (E,U)]))
    patterns={}
    for p,q in itertools.permutations(P,2):
        if not B(p,q):continue
        for r,s in itertools.permutations(P,2):
            if not B(r,s):continue
            A=(p,q,r,s);t=label(A)
            if t not in patterns and len(extend(A))==4:patterns[t]=A
        if len(patterns)==16:break
    assert len(patterns)==16
    patterns[15]=(39,103,32,172) if n==8 else stock[0]['positive']
    assert label(patterns[15])==15 and total(patterns[15])==W
    src=['model Positive {',' port ['+','.join('p'+str(x) for x in E)+']',' compare = '+json.dumps([[B(x,y) for x in E] for y in E])+'','}']
    made=set(E);log=[];expect=[];body=[];proof=[];history=[]
    def make(v):
        if v not in made:
            a,b=P[v];make(a);make(b)
            body.append(f'p{v} = produce(p{a},p{b})')
            history.append([v,a,b]);made.add(v)
        return 'p'+str(v)
    # Also make each optimal positive E and U extension from the same axis bank.
    for A in [s['positive'] for s in stock]:
        for v in A:make(v)
    for t in range(16):
        A=patterns[t];a,b,c,d=map(make,A)
        i='x'+str(t);j='y'+str(t)
        body.extend([f'{i} = produce({a},{b})',f'{j} = produce({c},{d})'])
        masks=[(a,b),(c,d),(a,c),(a,d),(b,c),(b,d)]
        expect.extend([1,1]+[t>>h&1 for h in range(4)])
        log.extend(f'compare({x},{y})' for x,y in masks)
        # Execute both grade orders on all installed axes, undo both, compare every coordinate.
        for h,x in enumerate(E):
            s='p'+str(x);l=f'l{t}a{h}';r=f'r{t}a{h}'
            body.extend([f'{l} = turn({i},turn({j},{s}))',f'{r} = turn({j},turn({i},{s}))',
                         f'c{l} = other(turn({j},turn({i},{l})),{s})',
                         f'c{r} = other(turn({i},turn({j},{r})),{s})'])
            u0,v0=A[0]^A[1],A[2]^A[3]
            tr=lambda y,z:z^B(y,z)*y
            for name,v in [(l,tr(u0,tr(v0,x))),(r,tr(v0,tr(u0,x))),('c'+l,0),('c'+r,0)]:
                for k in E:log.append(f'compare({name},p{k})');expect.append(B(v,k))
    for v,a,b in history:
        log.append(f'compare(p{a},p{b})');expect.append(1)
    # Compare each earned grade against all coordinates.
    for v in sorted(made):
        for k in E:log.append(f'compare(p{v},p{k})');expect.append(B(v,k))
    for i,p in enumerate(range(0,len(log),380)):
        proof.extend([f'read check{i} = ['+','.join(log[p:p+380])+']',f'prove force('+json.dumps([0]*len(log[p:p+380]))+f',0,other(check{i},'+json.dumps(expect[p:p+380])+'),0)'])
    Path(f'native/Positive{n}.obl').write_text('\n'.join(src+body+proof)+'\n')
    signs=[signed(A,B,n,t) for t,A in sorted(patterns.items())]
    data=dict(n=n,w=W,charts=len(R),positive=len(pos),closure=len(P),eligibility=allow,edges=target,
        frame_hist=sorted(C.items()),stock=stock,best=best(R),best_positive=best(pos),
        patterns=signs,construction=history,turns=128*n,reads=len(log),products=len(history)+32)
    print('contact rank, closure, marked, positive, best resident, best positive',n,len(P),len(R),len(pos),data['best']['count'],data['best_positive']['count'])
    return data

def signed(A,B,n,t):
    # First four coordinates are the chosen grades, then any extension. All generators square to +1.
    H=extend(A,axes(n));G=[pack(B(a,b) for b in H) for a in H]
    assert len(extend(G))==n
    # Ordered monomials. Common sqrt(2) factors are suppressed at equal word length.
    def mul(P,Q):
        C=Counter()
        for i,a in P.items():
            for j,b in Q.items():
                z=sum((G[k]&j&((1<<k)-1)).bit_count() for k in bits(i))%2
                C[i^j]+=a*b*(-1)**z
        return {k:v for k,v in C.items() if v}
    def reverse(P):return {i:mul({i:1},{i:1})[0]*a for i,a in P.items()}
    signed=unsigned=None
    for coeff in itertools.product((-1,1),repeat=4):
        a,b,c,d=coeff
        X={1:a,2:b};Y={4:c,8:d}
        assert mul(X,X)==mul(Y,Y)=={0:2}
        L=mul(X,Y);R=mul(Y,X)
        assert len(L)==4 and all(R[i]==v*(-1)**(t>>j&1) for j,i in enumerate([5,9,6,10]) for v in [L[i]])
        assert mul(L,reverse(L))=={0:4}
        assert (L==R)==(t==0) and (L=={k:-v for k,v in R.items()})==(t==15)
        # Correspondences 11 delayed scalar, in the same signed convention.
        rank=int(bool(t))+int(bool(((t>>3)&t&1)^((t>>1)&(t>>2)&1)))
        power={0:1}
        for exponent in range(1,7):
            power=mul(power,L)
            if set(power)=={0}:break
        assert power=={0:(-1 if rank==1 else 1)*(2**exponent)}
        assert exponent==(2 if t in (0,15) else 6 if t.bit_count()%2 else 4)
        changes=[];grade=[]
        for x in axes(n):
            P=mul(mul(L,{x:1}),reverse(L));Q=mul(mul(R,{x:1}),reverse(R))
            assert len(P)==len(Q)==1 and abs(next(iter(P.values())))==4 and abs(next(iter(Q.values())))==4
            changes.append(P!=Q);grade.append(set(P)!=set(Q))
        assert any(changes)==(0<t<15) and any(grade)==bool(t.bit_count()%2)
        signed=sum(changes);unsigned=sum(grade)
    return dict(matrix=t,rank=rank,power=exponent,parents=A,signs=16,full=signed,grade=unsigned,ratio=[(-1)**(t>>j&1) for j in range(4)])
if __name__=='__main__':
    D=[census(n) for n in (6,8)]
    Path('data/contacts.json').write_text(json.dumps(D,indent=1)+'\n')
