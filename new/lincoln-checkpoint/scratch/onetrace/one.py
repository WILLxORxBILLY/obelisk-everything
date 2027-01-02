# One trace, one question: carry y through a word of acts by start items AND by y itself, then ask "is y other to what it became?"
import itertools, sys, numpy as np
def frame(n,E):
    adj=[0]*n
    for i,j in E: adj[i]|=1<<j; adj[j]|=1<<i
    N=2**n
    return [[sum(bin(adj[i]&v).count('1') for i in range(n) if u>>i&1)&1 for v in range(N)] for u in range(N)]
def rank(B,n):
    rows=[sum(B[1<<i][1<<j]<<j for j in range(n)) for i in range(n)]; b=[]
    for v in rows:
        for x in b: v=min(v,v^x)
        if v: b.append(v)
    return len(b)
def joined(n,E):
    c=list(range(n))
    for _ in range(n):
        for i,j in E: c[i]=c[j]=min(c[i],c[j])
    return len(set(c))==1
def run(n,E,cap,want=None):
    """layers of words; a state is what every y (1..N-1) has become, 4 bits each"""
    B=frame(n,E); N=2**n; T=np.array([[x^(a if B[a][x] else 0) for x in range(N)] for a in range(N)],dtype=np.uint64); BB=np.array(B,dtype=np.uint64)
    ys=range(1,N); st=np.array([sum(y<<(4*(y-1)) for y in ys)],dtype=np.uint64); seen=st.copy(); Q=set(); depth=0; words=None; hist=[]
    def ask(s):
        q=np.zeros(len(s),dtype=np.uint64)
        for y in ys: q|=BB[y][((s>>np.uint64(4*(y-1)))&np.uint64(15)).astype(np.int64)]<<np.uint64(y-1)
        return q
    while True:
        new=np.unique(ask(st)); Q.update(new.tolist()); hist.append(len(Q))
        if len(Q)==2**(N-1) or len(st)==0 or len(seen)>cap: return len(Q),depth,hist,len(st)==0
        nx=[]
        for L in range(n+1):
            t=np.zeros_like(st)
            for y in ys:
                x=((st>>np.uint64(4*(y-1)))&np.uint64(15)).astype(np.int64); a=y if L==n else 1<<L
                t|=T[a][x]<<np.uint64(4*(y-1))
            nx.append(t)
        st=np.setdiff1d(np.unique(np.concatenate(nx)),seen,assume_unique=True); seen=np.union1d(seen,st); depth+=1
if __name__=='__main__':
    print('one pair: questions one trace can ask, longest word needed:',run(2,[(0,1)],10**6))
    prs=list(itertools.combinations(range(4),2)); out={}; done=0
    for k in range(7):
        for E in itertools.combinations(prs,k):
            B=frame(4,E)
            if rank(B,4)<4: continue
            j=joined(4,E); r=run(4,E,3_000_000); key=('joined' if j else 'two separate pairs',r[0]); out.setdefault(key,[]).append(r[1])
    for k,v in out.items(): print(k,'of 32768 | tables',len(v),'| acts needed at most',max(v))
