from ghost_model import *
from scipy.linalg import expm, block_diag
import time
t0=time.time(); rng=np.random.default_rng(7)
cr=lambda *s: rng.normal(size=s)+1j*rng.normal(size=s)
# --- A. random algebras that ARE positive by construction, hidden by a random Krein-unitary
def hide(gens,G):
    H=cr(len(G),len(G)); H=(H+adj(H,G)); H*=.35/np.linalg.norm(H,2); U=expm(-1j*H); return [U@g@adj(U,G) for g in gens]
bad=0;worst=0;tot=0;nulls=0
for tr in range(300):
    blocks=[];Gs=[]
    for _ in range(rng.integers(1,4)):
        n=rng.integers(1,3); kind=rng.integers(0,3)
        if kind==0: g=np.diag(rng.choice([-1.,1],size=rng.integers(1,3))); ext=None
        else: g=np.diag([1.,-1]); ext=(1j*X+Z) if kind==1 else None
        blocks.append((n,g,ext)); Gs.append(np.kron(np.eye(n),g))
    G=block_diag(*Gs).astype(complex)
    if len(G)<2 or len(G)>8: continue
    gens=[]
    for r in range(2):
        gens.append(block_diag(*[np.kron(cr(n,n),np.eye(len(g))) for n,g,_ in blocks]))
    gens.append(block_diag(*[np.kron(np.eye(n),e if e is not None else np.zeros((len(g),)*2)) for n,g,e in blocks]))
    if np.linalg.norm(gens[-1])<1e-9: gens.pop()
    d=decide(hide(gens,G),G,seed=tr); tot+=1
    if d['verdict']!='POSITIVE' or d['err']>1e-4 or d['pos']<=0: bad+=1; print(tr,len(G),d['verdict'],d.get('err'),d.get('prob'))
    else: worst=max(worst,d['err']); nulls+=d['null']>0
print('A. hidden positive algebras: ghost parity rebuilt in',tot-bad,'of',tot,'| with a null part:',nulls,'| worst residual %.1e'%worst)
# --- B. random generic: negative with a witness
bad=0
for tr in range(200):
    N=int(rng.integers(2,6)); g=np.diag(np.r_[1,-1,rng.choice([-1,1],size=N-2)]).astype(complex); a=cr(N,N); d=decide([a+adj(a,g)]*1+[cr(N,N)],g); bad+=not(d['verdict']=='NEGATIVE' and prob(d['witness'],g)<0)
print('B. generic algebras: no negative witness in',bad,'of 200')
# --- C. stabiliser world: allowed turns and allowed yes/no words are exactly the silent ones
for n in (1,2,3):
    W=words(n)[1:]; ok=True
    for k in W:
        G=word(k)
        for a in W:
            wa=word(a); U=(np.eye(2**n)+1j*wa)/np.sqrt(2); P=(np.eye(2**n)+wa)/2
            ok&=(np.allclose(adj(U,G)@U,np.eye(2**n))==(B(a,k)==0)) and (np.allclose(adj(P,G),P)==(B(a,k)==0))
    print('C. n=',n,'turn allowed <=> question allowed <=> silent to kappa:',ok)
# --- D. turn against push
for w,k in (((0,1),(0,1)),((1,0),(0,1))):
    G=PAULI[k];th=.7;H=PAULI[w]*(1 if B((w,),(k,))==0 else 1j);U=expm(-1j*th*H)
    c=[np.trace(PAULI[v].conj().T@U)/2 for v in PAULI]; s={v:(-1)**B((v,),(k,))*abs(x)**2 for v,x in zip(PAULI,c)}
    print('D.',w,'other' if B((w,),(k,)) else 'silent','weights',{v:round(x,4) for v,x in s.items() if abs(x)>1e-9},'sum',round(sum(s.values()),9),'sin^2 %.4f sinh^2 %.4f'%(np.sin(th)**2,np.sinh(th)**2))
# --- E. one time law
def direct(q,r,tau):
    T={1:Z,0:Z+1j*X,-1:1j*X}[q]; E=np.diag([0,1.]); H=np.kron(E,I2+r*T); G=np.kron(I2,Z); U=expm(-1j*tau*H)
    p=np.ones((2,2))/2; o=np.array([[1,-1],[-1,1]])/2; A=np.kron(o,I2)@U@np.kron(p,I2); return prob(A,G)/2
law=lambda q,r,t:(1-np.cos(t)*{1:np.cos(r*t),0:1,-1:np.cosh(r*t)}[q])/2
print('E. law (1-cos t * c(rt))/2 against matrices, max error %.1e'%max(abs(direct(q,r,t)-law(q,r,t))/max(1,abs(law(q,r,t))) for q in (1,0,-1) for r in (.01,.1,.4,1,1.7) for t in np.linspace(0,9,40)))
from scipy.optimize import brentq
f=lambda r,t:1-np.cos(t)*np.cosh(r*t)
for r in (.01,.05,.1,.2,.5,1): 
    ts=np.linspace(1e-2,2*np.pi,20000); v=f(r,ts); i=np.where(v<0)[0][0]; print('   r=%.2f first negative at t=%.4f of 2pi=6.2832'%(r,brentq(lambda t:f(r,t),ts[i-1],ts[i])))
# --- F. many momenta, random packets: exterior/boundary never, interior always
for q in (1,0,-1):
    T={1:Z,0:Z+1j*X,-1:1j*X}[q]; neg=0;mn=9
    for tr in range(200):
        K=4;e=rng.uniform(0,5,K);r=rng.uniform(-.3,.3,K);H=np.kron(np.diag(e),I2)+np.kron(np.diag(r),T);G=np.kron(np.eye(K),Z);m=9
        for t in rng.uniform(0,30,40):
            p=np.linalg.qr(cr(K,2))[0]; A=np.kron(p[:,1:]@p[:,1:].conj().T,I2)@expm(-1j*t*H)@np.kron(p[:,:1]@p[:,:1].conj().T,I2); m=min(m,prob(A,G)/2)
        neg+=m<-1e-7; mn=min(mn,m)
    print('F. T^2 sign',q,': fields that go negative',neg,'of 200, lowest %.3g'%mn)
print(round(time.time()-t0,1),'s')
