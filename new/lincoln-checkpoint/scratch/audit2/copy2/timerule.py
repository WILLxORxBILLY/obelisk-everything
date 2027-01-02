# How may rounds be spread over time? Round n gets weight a_n(t). Evolution(t) = sum a_n(t) (ad/2)^n, ad = commutator with S = iH.
import numpy as np, itertools
from math import factorial
P=[np.eye(2,dtype=complex),np.array([[0,1],[1,0]],complex),np.array([[0,-1j],[1j,0]]),np.diag([1,-1]).astype(complex)]
rng=np.random.default_rng(5)
def rand_system(r):
    H=np.zeros((2**r,2**r),complex)
    for w in itertools.product(range(4),repeat=r):
        if any(w):
            m=np.eye(1); 
            for k in w: m=np.kron(m,P[k])
            H+=rng.integers(-2,3)*m
    return H*.25
N=60
def coeffs_exp(g,t):          # power series of exp(t g(x)), g given by its coefficients g[1], g[2], ...
    G=np.zeros(N); G[:len(g)]=np.array(g)*t; out=np.zeros(N); out[0]=1; term=out.copy()
    for k in range(1,N): term=np.convolve(term,G)[:N]/k; out=out+term
    return out
rules={ 'equal weight t^n':lambda t:np.array([t**n for n in range(N)]),
 't^n/n!':lambda t:np.array([t**n/factorial(n) for n in range(N)]),
 '(2t)^n/n!, other unit':lambda t:np.array([(2*t)**n/factorial(n) for n in range(N)]),
 't^n/(n!)^2':lambda t:np.array([t**n/float(factorial(n))**2 for n in range(N)]),
 'spread, plus three-round steps':lambda t:coeffs_exp([0,1,0,.5],t),
 'two-round steps only':lambda t:coeffs_exp([0,0,.5],t),
 'one- and two-round steps':lambda t:coeffs_exp([0,1,.5],t)}
def evolve(a,H,A):
    S=1j*H; out=np.zeros_like(A); D=A.copy()
    for n in range(N): out=out+a[n]*D; D=(S@D-D@S)/2
    return out
def test(rule,r,trials=6):
    split=prod=size=True
    for _ in range(trials):
        H=rand_system(r); d=2**r; A,B=[rng.normal(size=(d,d))+1j*rng.normal(size=(d,d)) for _ in range(2)]; t,s=.2,.3
        E=lambda a,X:evolve(a,H,X)
        split&=np.allclose(E(rule(t),E(rule(s),A)),E(rule(t+s),A),atol=1e-7)
        prod&=np.allclose(E(rule(t),A@B),E(rule(t),A)@E(rule(t),B),atol=1e-7)
        X=A+A.conj().T; size&=np.isclose(np.trace(E(rule(t),X)@E(rule(t),X)),np.trace(X@X),atol=1e-6)
    return int(split),int(prod),int(size)
res={}
for name,f in rules.items():
    res[name]=(test(f,1),test(f,2)); print(f'{name:34s} one pair (no moment special, products survive, size kept): {res[name][0]} | two pairs: {res[name][1]}')
# general: rules with no special moment are exp(t g). Which g keep products? Solve for g = c1 x + ... + c6 x^6.
for r in (1,2):
    rows=[]
    for _ in range(12):
        H=rand_system(r); d=2**r; A,B=[rng.normal(size=(d,d))+0j for _ in range(2)]; S=1j*H; ad=lambda X:(S@X-X@S)/2
        cols=[]; a=A;b=B;c=A@B
        for k in range(6): a,b,c=ad(a),ad(b),ad(c); cols.append((c-a@B-A@b).flatten())
        rows.append(np.array(cols).T)
    M=np.vstack(rows); s=np.linalg.svd(np.vstack([M.real,M.imag]),compute_uv=False); print(f'{r} pair(s): free coefficients left in g up to x^6:',int((s<1e-9*s[0]).sum()))
nm=list(rules); f=lambda k,i:[res[n][k][i] for n in nm]
o=['# Ways to spread rounds over time. Columns measured by timerule.py. Force decides which rule is left.','model Rules {\n  case [equal, standard, other_unit, squared, three_steps, two_only, one_and_two]\n}',
 f'read no_special_moment = {f(1,0)}',f'read products_two_pairs = {f(1,1)}',f'read products_one_pair = {f(0,1)}','read standard_shape = [0, 1, 1, 0, 0, 0, 0]','read unit_is_one = [0, 1, 0, 0, 0, 0, 0]',
 'read both = change(no_special_moment, products_two_pairs)','prove force(both, 1, standard_shape, 1)','prove force(both, 0, standard_shape, 0)','prove force(no_special_moment, 1, standard_shape, "free")',
 'read one = change(no_special_moment, products_one_pair)','prove force(one, 1, standard_shape, "free")','prove force(both, 1, unit_is_one, "free")']
open('time_force.obl','w').write('\n'.join(o)+'\n')
