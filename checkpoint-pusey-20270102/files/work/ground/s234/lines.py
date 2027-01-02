import numpy as np, itertools
src=open('/home/user/obelisk-everything/framework-20261223/checks/ThreeWaysScan.py',encoding='utf8').read(); exec(src[:src.index("print('1. and 2.')")])
def null(M,tol=1e-9):
    if M.shape[0]==0: return np.eye(M.shape[1],dtype=complex)
    u,s,vh=np.linalg.svd(M); return vh[(s>tol).sum():].conj().T
def sums(K0,steps,L):
    """sums over single things kept for ever on a ring net of L: for each wave the largest part of the amounts kept at a place (columns of K0) that going on keeps among them"""
    n=steps.shape[1]; tot=0
    for q in itertools.product(range(L),repeat=n):
        z=np.exp(2j*np.pi*(steps@np.array(q))/L); K=K0.astype(complex)
        while K.shape[1]:
            P=np.eye(len(z))-K@np.linalg.pinv(K); N=null(P@(z[:,None]*K)); K2=np.linalg.qr(K@N)[0] if N.shape[1] else K[:,:0]
            if K2.shape[1]==K.shape[1]: break
            K=K2
        tot+=K.shape[1]
    return tot
def kept(on,out,N):
    ch=((out[:,None]>>np.arange(N))&1)-on; ch=ch[(ch!=0).any(1)].astype(float); return null(ch).real
G2,V2=start(2,[(0,1)]); on2,s2,o2,*_=mutual2(G2,V2); G3,V3=start(3,[(0,1),(1,2)]); a=mutual2(G3,V3); b=mutual(G3,V3)
# step 226: six ways and a nothing, a,b <-> a+b,0 ; amounts kept: f(a)+f(b)=f(a+b)+f(0)
ring=[0,2,1,3,5,4]
V7=np.vstack([V2,[0,0]]); R=[]
for i,j in itertools.combinations(range(6),2):
    t=V2[i]+V2[j]
    for l in range(6):
        if (V2[l]==t).all(): r=np.zeros(7); r[[i,j]]=1; r[[l,6]]-=1; R.append(r)
K7=null(np.array(R)).real; four=np.array([(1,0),(0,1),(-1,0),(0,-1)]); K4=null(np.array([[1,-1,1,-1.]])).real
for L in (6,8,10,12): print(L,'step 230:',sums(kept(on2,o2,6),V2,L),'| step 226:',sums(K7,V7,L),'| square, head on:',sums(K4,four,L),'| 6L+1 =',6*L+1)
for L in (4,6): print(L,'three directions, in twos',sums(kept(a[0],a[2],12),V3,L),'| in balance',sums(kept(b[0],b[2],12),V3,L))
def slow(G,V,on,out,d,q,k=.02):
    N=len(V); C=V@np.linalg.cholesky(G/2.); n=on.sum(1); p=d**n*(1-d)**(N-n); ch=((out[:,None]>>np.arange(N))&1)-on; go=np.any(ch,1); J=(ch[go]*p[go,None]).T@(on[go]/d-(1-on[go])/(1-d)); q=np.array(q,float); q=k*q/np.linalg.norm(q); w=1j*np.log(np.linalg.eigvals(np.exp(-1j*(C@q))[:,None]*(np.eye(N)+J)))
    return sorted(round(float(-z.imag/k**2),3)+0. for z in w if abs(z.real)/k<.1 and -z.imag/k**2<5)
print('pair, slow ones, along a link',slow(G2,V2,on2,o2,.5,(1,0)),'between',slow(G2,V2,on2,o2,.5,(3**.5/2,.5)))
for nm,(on,s,out,*_) in (('in twos',a),('in balance',b)): print(nm,[slow(G3,V3,on,out,.5,q) for q in ((1,0,0),(0,0,1),(1,1,1),(1,2,3))])
