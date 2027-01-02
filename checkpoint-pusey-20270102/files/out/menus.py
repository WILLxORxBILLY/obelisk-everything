# every menu of two-cell words: does a value table exist on its closure? compare with: silence transitive off the all-silent words
import itertools,random
def setup(n):
    V=[v for v in range(1,4**n)]
    X=lambda v:v&(2**n-1); Z=lambda v:v>>n
    B=lambda v,w:(bin(X(v)&Z(w)).count('1')+bin(Z(v)&X(w)).count('1'))%2
    # hermitian word P(v)=i^{x.z} X^x Z^z ; for silent v,w: P(v)P(w)=s P(v^w)
    def s(v,w):
        ph=(bin(X(v)&Z(v)).count('1')+bin(X(w)&Z(w)).count('1')+2*bin(Z(v)&X(w)).count('1')-bin(X(v^w)&Z(v^w)).count('1'))%4
        assert ph in(0,2); return ph//2
    return V,B,s
def closure(S,B):
    S=set(S);todo=list(S)
    while todo:
        a=todo.pop()
        for b in list(S):
            if a!=b and not B(a,b) and (a^b) not in S: S.add(a^b);todo.append(a^b)
    return S
def table(S,B,s):
    # GF(2) solve x_v+x_w+x_{v^w}=s
    idx={v:i for i,v in enumerate(sorted(S))};piv={}
    for a,b in itertools.combinations(sorted(S),2):
        if not B(a,b) and a^b>b:
            r=(1<<idx[a])|(1<<idx[b])|(1<<idx[a^b]);c=s(a,b)
            while r:
                h=r.bit_length()-1
                if h not in piv: piv[h]=(r,c);break
                r^=piv[h][0];c^=piv[h][1]
            else:
                if c: return False
    return True
def trans(S,B):
    R=[a for a in S if any(B(a,b) for b in S)]
    return all(not(not B(a,b) and not B(a,c) and B(b,c)) for a in R for b,c in itertools.combinations(R,2) if a!=b and a!=c)
V,B,s=setup(2);ok=0;cl=0;big=0;sizes={}
for m in range(1,2**15):
    S=[V[i] for i in range(15) if m>>i&1]; t=table(closure(S,B),B,s);tr=trans(S,B);ok+=t==tr;cl+=t
    if t: big=max(big,len(S))
print('two cells: menus',2**15-1,'| rule agrees on',ok,'| classical menus',cl,'| largest classical menu',big)
V,B,s=setup(3);random.seed(1);ok=0;cl=0;N=6000
for _ in range(N):
    S=random.sample(V,random.choice([3,4,5,6,7,8]));
    if random.random()<.5: # bias to structured menus: a few all-silent words plus cliques
        z=random.choice(V);S=[z]+[v for v in S if not B(v,z)]
    t=table(closure(S,B),B,s);tr=trans(S,B);ok+=t==tr;cl+=t
print('three cells: sampled',N,'| rule agrees on',ok,'| classical',cl)
