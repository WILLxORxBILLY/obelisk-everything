# Is every small quantum system a start of the process? Items one by one, on r pairs, sign rule "every word squares to -1".
import numpy as np, itertools, random
from collections import Counter
from math import factorial
P=dict(I=np.eye(2,dtype=complex),X=np.array([[0,1],[1,0]],complex),Y=np.array([[0,-1j],[1j,0]]),Z=np.diag([1,-1]).astype(complex))
def mat(w):
    m=np.eye(1,dtype=complex)
    for c in w: m=np.kron(m,P[c])
    return m
one={('X','Y'):(1,'Z'),('Y','Z'):(1,'X'),('Z','X'):(1,'Y'),('Y','X'):(-1,'Z'),('Z','Y'):(-1,'X'),('X','Z'):(-1,'Y')}
def prod(u,v):                                   # letters: product = i^k * word ; returns (k mod 4, word)
    k=0; w=''
    for a,b in zip(u,v):
        if a=='I': w+=b
        elif b=='I': w+=a
        elif a==b: w+='I'
        else: s,c=one[(a,b)]; k+=1 if s==1 else 3; w+=c
    return k%4,w
def other(u,v): return sum(a!=b and a!='I' and b!='I' for a,b in zip(u,v))%2==1
def trace(p,q):                                  # word iU times word iV, for an other pair: = -(UV) = -(i^k)W, k odd -> +-(iW)
    k,w=prod(p[0],q[0]); assert k%2==1
    return (w,(p[1]+q[1]+(1 if k==1 else 0))%2)
def run(start,n):
    cur=Counter(start); out=[cur]
    for _ in range(n):
        new=Counter(start)
        for (p,a),k in cur.items():
            for (q,b),l in cur.items():
                if other(p[0],q[0]): new[(trace(p,q),b)]+=k*l
        cur=new; out.append(cur)
    return out
def tot(c,part,r):
    m=np.zeros((2**r,2**r),dtype=object)
    d=Counter()
    for (p,a),k in c.items():
        if part is None or a==part: d[p[0]]+=-k if p[1] else k
    return {w:v for w,v in d.items() if v}
def op(d,r): return sum((float(v)*1j*mat(w) for w,v in d.items()),np.zeros((2**r,2**r),complex))
rnd=random.Random(11); worst=0; n_ok=0; items=[]
def evo(H,A,t):
    w,V=np.linalg.eigh(H); U=V@np.diag(np.exp(1j*w*t/2))@V.conj().T; return U@A@U.conj().T
for trial in range(40):
    r=rnd.choice((1,2,2,3)); words=[''.join(w) for w in itertools.product('IXYZ',repeat=r) if set(w)!={'I'}]
    Hw=rnd.sample(words,min(len(words),rnd.randint(2,4))); H={w:rnd.choice((-2,-1,1,2)) for w in Hw}; A=rnd.choice(words)
    start=[((w,0 if h>0 else 1),'H') for w,h in H.items() for _ in range(abs(h))]+[((A,0),'A'),((A,1),'notA')]
    n=5; R=run(start,n); T=[tot(x,'A',r) for x in R]
    D=[op(T[0],r)]+[op(T[i+1],r)-op(T[i],r) for i in range(n)]
    Hm=sum(h*mat(w) for w,h in H.items()); S=1j*Hm; exact=[1j*mat(A)]
    for _ in range(n): exact.append((S@exact[-1]-exact[-1]@S)/2)
    ok=all(np.allclose(D[i],exact[i]) for i in range(n+1)) and tot(R[-1],None,r)=={w:h for w,h in H.items()}
    n_ok+=ok; items.append(sum(R[-1].values()))
    t=.05; ser=sum(t**i/factorial(i)*D[i] for i in range(n+1)); worst=max(worst,np.abs(ser-1j*evo(Hm,mat(A),t)).max())
print(f'random whole-number systems on 1 to 3 pairs, with a probe A and its opposite: {n_ok}/40 match the quantum evolution term by term, 5 rounds')
print(f'first 5 rounds added up at t = 0.05: largest difference from the exact evolution {worst:.1e} | items in the largest run: {max(items):.2e}')
# a known interaction: the exchange (Heisenberg) coupling of two pairs swaps what each carries
H=['XX','YY','ZZ']; st=[((w,0),'H') for w in H]+[(('ZI',0),'A'),(('ZI',1),'notA')]; R=run(st,6); T=[tot(x,'A',2) for x in R]
print('exchange coupling, probe Z on the first pair, new by round:'); 
for i in range(6): d=Counter(T[i+1]); d.subtract(Counter(T[i])); print('  ',{w:v for w,v in d.items() if v})
Hm=sum(mat(w) for w in H); E=evo(Hm,mat('ZI'),np.pi/2)
print('at t = pi/2 the probe sits on the second pair:',np.allclose(E,mat('IZ')))
