import numpy as np, itertools, collections, time
rng=np.random.default_rng(250); h=3**.5/2; six=np.array([(1,0),(.5,h),(-.5,h),(-1,0),(-.5,-h),(.5,-h)]); vec=np.array([(1,0),(1,1),(0,1),(-1,0),(-1,-1),(0,-1)])
def push(C): n=C.shape[1]; return np.array([(np.outer(c,c)-np.eye(n)/n).ravel() for c in C])
def assign(Q,steps):      # permutation of the rows with the least sum of Q[i].Q[p[i]], by changing two at a time until nothing helps
    m=len(Q); G=Q@Q.T; best=None
    for _ in range(steps):
        p=rng.permutation(m) if _ else np.argsort(np.argsort(-Q[:,0]))[np.argsort(np.argsort(Q[:,0]))] ; ch=True
        while ch:
            ch=False
            for i in range(m):
                d=G[i,p]+G[:,p[i]]-G[i,p[i]]-G[np.arange(m),p]      # change if i and j change over
                j=int(d.argmin())
                if d[j]<-1e-12: p[i],p[j]=p[j],p[i]; ch=True
        v=G[np.arange(m),p].sum()
        if best is None or v<best-1e-12: best=v
    return best
def rate(C,V,b,steps=6):
    """b seats for each way, all half taken: every state alike likely. The greatest rate at which an act that keeps number and direction can wear the push down (2 would be: turned over at every place)"""
    N=len(C); P=push(C); cl=collections.defaultdict(list)
    for s in itertools.product(range(2**b),repeat=N): k=[bin(x).count('1') for x in s]; cl[(sum(k),)+tuple(np.array(k)@V)].append(k)
    num=den=0.
    for g in cl.values(): Q=np.array(g)@P; den+=(Q**2).sum(); num+=assign(Q,steps) if len(g)>1 else (Q**2).sum()
    return 1-num/den
t=time.time(); r=rate(six,vec,1); print('six ways, one seat each: best rate %.4f, damping %.4f | own turn 0.75, %.4f'%(r,(1/r-.5)/8,(1/.75-.5)/8),'%.0fs'%(time.time()-t),flush=True)
r=rate(six,vec,2,1); print('six ways, two seats each: best rate %.4f, damping %.4f'%(r,(1/r-.5)/8),'%.0fs'%(time.time()-t),flush=True)
# own turn ("all of it", odd ones silent) with b seats for each way: rate, by numbers
def own(b,M=400000):
    k=rng.binomial(b,.5,(M,6)); a=k[:,:3]+k[:,3:]; P=push(six); Q=k@P; odd=a%2; one=odd.sum(1)==1; w=odd.argmax(1); q=k.copy()
    SW={0:(2,1,5,4),1:(0,5,2,3),2:(0,1,3,4)}
    for j in range(3):
        m=one&(w==j)
        for x,y in ((SW[j][0],SW[j][1]),(SW[j][2],SW[j][3])): q[m,x],q[m,y]=k[m,y],k[m,x]
    return 1-(Q*(q@P)).sum()/(Q**2).sum(),np.abs((q-k)@vec).sum(1).astype(bool).mean()
for b in (1,2,4,16): print('own turn, %d seats'%b,'rate %.3f; direction not kept in %.3f of the places'%own(b))
src=open('/home/user/obelisk-everything/framework-20261223/checks/ThreeWaysScan.py',encoding='utf8').read(); ns={}; exec("import numpy as np\nimport itertools\n"+src[src.index("def start("):src.index("def rules(")],ns)
G3,V3=ns['start'](3,[(0,1),(1,2)]); C3=V3@np.linalg.cholesky(G3/2.); t=time.time(); r=rate(C3,V3,1,2); print('twelve ways, one seat each: best rate (mean over the sorts of push) at least %.4f'%r,'%.0fs'%(time.time()-t))
