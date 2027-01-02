"""Which matter is allowed?  Heterotic worlds built from three groups of loop bits: q (8 right-moving), a and b (16 + 16 left-moving fermions).
Each group picks one even refinement (theta2, theta3, theta4).  Signs c(q,a,b) must not change when the donut is turned.
Then: one graviton, whole nonnegative numbers of bosons and of fermions at every level."""
import numpy as np, itertools
N=26                                                  # powers of q^(1/2)
def th():                                             # theta_k^4 , theta_k^8 as series in x=q^(1/2) ; theta2 carries q^(1/8) each
    t3=np.zeros(N,object); t4=np.zeros(N,object); t2=np.zeros(N,object)
    for n in range(-6,7):
        if n*n<N: t3[n*n]+=1; t4[n*n]+=(-1)**n        # q^(n^2/2)
        k=n*n+n
        if 0<=k<N: t2[k]+=1                           # q^((n+1/2)^2/2 - 1/8) = q^(k/2)
    return {2:t2,3:t3,4:t4}
def mul(a,b): return np.convolve(a,b)[:N]
def pw(a,k):
    r=np.zeros(N,object); r[0]=1
    for _ in range(k): r=mul(r,a)
    return r
T=th(); shift=lambda a,k:np.r_[np.zeros(k,object),a][:N]
T4={k:pw(T[k],4) for k in T}; T4[2]=shift(T4[2],1)    # q^(4/8)=q^(1/2)
T8={k:pw(T[k],8) for k in T}; T8[2]=shift(T8[2],2)    # q^1
p=np.zeros(N,object); p[0]=1
for n in range(1,N):
    if 2*n<N:
        f=np.zeros(N,object); f[0]=1; f[2*n]=-1; p=mul(p,f)
def inv(a):
    r=np.zeros(N,object); r[0]=1
    for i in range(1,N): r[i]=-sum(a[j]*r[i-j] for j in range(1,i+1))
    return r
E12=pw(inv(p),12); E24=pw(inv(p),24)                  # 1/eta^12 = q^(-1/2) E12 , 1/eta^24 = q^-1 E24
ev=(2,3,4); S={2:4,3:3,4:2}; Tn={2:2,3:4,4:3}; tsign={2:1,3:-1,4:-1}  # turns: tau->-1/tau , tau->tau+1 ; sign only from theta^4/eta^12
trip=list(itertools.product(ev,repeat=3)); seen={}; orb=[]
for t in trip:
    if t in seen: continue
    seen[t]=(len(orb),1); st=[t]; ok=True
    while st:
        u=st.pop(); o,s=seen[u]
        for v,sg in ((tuple(S[i] for i in u),1),(tuple(Tn[i] for i in u),tsign[u[0]])):
            if v in seen: ok&=(seen[v]==(o,s*sg)) 
            else: seen[v]=(o,s*sg); st.append(v)
    orb.append((t,ok))
if __name__=='__main__':
    print('families of bit patterns under the turns:',[(o[0],'consistent' if o[1] else 'impossible') for o in orb])
    # sign of the pattern (3,*,*) with positive leading coefficient fixes the rest
    names=['all three equal','a=b, q different','q=a, b different','q=b, a different','all different']; key=[(3,3,3),(3,4,4),(3,3,4),(3,4,3),(3,2,4)]; idx=[seen[k][0] for k in key]; found=[]
    right={k:mul(T4[k],E12) for k in ev}; left={(a,b):mul(mul(T8[a],T8[b]),E24) for a in ev for b in ev}
    for co in itertools.product((-1,0,1),repeat=5):
        if co[0]==0 and all(c==0 for c in co): continue
        M={2:0,34:0}                                   # matrix [left power][right power]
        for t in trip:
            o,s=seen[t]; j=idx.index(o); c=co[j]*s*seen[key[j]][1]
            if c: k=2 if t[0]==2 else 34; M[k]=M[k]+c*np.outer(left[t[1],t[2]],right[t[0]])
        B=M[34]; F=M[2]
        if isinstance(B,int) : continue
        g=B[0,1]                                       # left vacuum q^-1 with right q^0 : graviton multiplet 8v (first oscillator adds 8x8)
        if g<=0: continue
        K=8/g if True else 0
        from fractions import Fraction as Fr
        z=Fr(8,int(g)); b=np.array([[z*x for x in r] for r in B[:8,:6]]); f=np.array([[-z*x for x in r] for r in (F[:8,:6] if not isinstance(F,int) else np.zeros((8,6),object))])
        fl=lambda m:all(x.denominator==1 and x>=0 for r in m for x in [Fr(y) for y in r])
        if not (fl(b) and fl(f)): continue
        if b[0,0]>1: continue
        tach=b[1,0]                                    # left q^-1/2 , right q^-1/2
        vac=b[0,0]
        found.append((co,int(vac),int(tach),int(b[2,1]),int(f[2,1]),b,f))
    print('allowed worlds: coefficients (%s)'%', '.join(names))
    for co,v,ta,mb,mf,_,_ in found: print('  ',co,' tachyons %4d  massless bosons %5d  fermions %5d  balance %+d'%(ta,mb,mf,mb-mf),'' if v==0 else '(no-force vacuum)')
