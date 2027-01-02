"""Two different 16-dimensional spaces (hidden tori): lattice E8+E8 and lattice D16+.  Which questions tell them apart?"""
import numpy as np, itertools
def d_roots(n): 
    L=[]
    for i,j in itertools.combinations(range(n),2):
        for a,b in itertools.product((2,-2),repeat=2): v=[0]*n; v[i]=a; v[j]=b; L.append(v)
    return L
half=[v for v in itertools.product((1,-1),repeat=8) if np.prod(v)==1]; e8=np.array(d_roots(8)+[list(v) for v in half])      # doubled coordinates
A=np.zeros((480,16),int); A[:240,:8]=e8; A[240:,8:]=e8; B=np.array(d_roots(16)); 
def series(kind,K=9):                              # number of vectors of length^2 = 2k, through theta constants
    N=2*K+1; M=8*N; th=lambda f:np.array(f)
    import sympy as sp
    t3=[0]*(N*8); t4=[0]*(N*8); t2=[0]*(N*8)       # powers of q^(1/8): theta3=sum q^(n^2/2)
    for n in range(-40,41):
        if 4*n*n<N*8: t3[4*n*n]+=1; t4[4*n*n]+=(-1)**n
        k=(2*n+1)**2
        if k<N*8: t2[k]+=1
    def pw(a,m):
        r=[0]*(N*8); r[0]=1
        for _ in range(m): r=[int(x) for x in np.convolve(np.array(r,object),np.array(a,object))[:N*8]]
        return r
    s=lambda m:[(x+y+z)//2 for x,y,z in zip(pw(t2,m),pw(t3,m),pw(t4,m))]
    r=s(16) if kind=='D16' else [int(x) for x in np.convolve(np.array(s(8),object),np.array(s(8),object))[:N*8]]
    return [r[8*k] for k in range(K)]
a,b=series('E8E8'),series('D16'); print('1. vectors of each length, E8+E8:',a[:7]); print('                           D16+ :',b[:7],' equal to length 16:',a==b)
G=[x@x.T//4 for x in (A,B)]; vals=(-2,-1,0,1,2)
def stats(g):
    s1=tuple((g[0]==v).sum() for v in vals); s2={}; s3={}
    X={v:(g==v).astype(np.int64) for v in vals}; s={v:X[v][0] for v in vals}
    for p,q,r in itertools.product((-1,0,1),repeat=3): s2[p,q,r]=int(s[p]@X[r]@s[q])           # first wave fixed; <12>=p,<13>=q,<23>=r
    for p1,p2,p3 in itertools.combinations_with_replacement((-1,0,1),3):
        for r12,r13,r23 in itertools.product((-1,0,1),repeat=3):
            U=X[r12][np.ix_(s[p1]>0,s[p2]>0)]; V=X[r23][np.ix_(s[p2]>0,s[p3]>0)]; W=X[r13][np.ix_(s[p1]>0,s[p3]>0)]; s3[p1,p2,p3,r12,r13,r23]=int(((U@V)*W).sum())
    return s1,s2,s3
S=[stats(g) for g in G]
print('2. questions about 2 of the 480 shortest vectors at a time: equal',S[0][0]==S[1][0],S[0][0]); print('   3 at a time: equal',S[0][1]==S[1][1],'(%d kinds)'%len(S[0][1]))
d=[(k,S[0][2][k],S[1][2][k]) for k in S[0][2] if S[0][2][k]!=S[1][2][k]]; print('   4 at a time: %d of %d kinds differ; example: all four at right angles: %d against %d'%(len(d),len(S[0][2]),S[0][2][0,0,0,0,0,0],S[1][2][0,0,0,0,0,0]))
