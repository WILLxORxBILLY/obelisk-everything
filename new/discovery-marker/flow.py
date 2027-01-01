"""A symmetric edge compiler for an arbitrary rooted prefix tree."""
from route import *
def build(rows,keys,T,mode):
    n=len(rows)
    # One coordinate per nonroot state. Zero represents the root.
    net=Net(n-1+3)
    def mul(x,y):return net.op('change',x,y)
    def add(x,y):return net.op('other',x,y)
    def par(it):return net.parity(list(it))
    S=[0]+list(range(2,n+1))
    S[0]=add(1,par(S[1:]))
    req=[1]
    for q in range(n+1,n+4):
        h=[mul(q,t) for t in req[1:]];h=[par([q]+h)]+h
        req=[add(t,u) for t,u in zip(req,h)]+h
    assert net.cost()==4
    F=[0];col=[[] for a in range(5)]
    for i,r in enumerate(rows[1:],1):
        p=r['parent'];a=r['last']
        if mode=='cross':
            v=mul(add(S[p],req[5]),add(S[i],req[a]))
        else:v=add(mul(S[p],req[a]),mul(S[i],req[5]))
        F.append(v);col[a].append(v)
    def moved(i):
        return par([S[i],F[i]]+[F[j] for j in rows[i]['next'] if j>=0])
    ans=[par(s for k,s in zip(keys,S) if T[k]>>j&1) for j in range(47)]
    nxt=[moved(i) for i in range(1,n)]
    pulse=[par(group) for group in col]
    pins=[par(s for s,k in zip([add(1,par(nxt))]+nxt,keys) if k>>j&1) for j in range(10)]
    net.roots=ans+[par(pulse)]+pins+pulse+[mul(req[5],add(S[0],1))]+nxt
    return net.result()
def check(rows,K,T,g):
    n=len(rows);N=n*8
    A=[0,(1<<N)-1]+[255<<(8*i) for i in range(1,n)]+[pack(x>>j&1 for x in range(N)) for j in range(3)]
    depth=[0]*len(A)
    for op,a,b in g['nodes']:
        A.append(A[a]^A[b] if op=='other' else A[a]&A[b])
        depth.append(1+max(depth[a],depth[b]))
    ref=[]
    for i,r in enumerate(rows):
        for a in range(8):
            j=r['next'][a] if a<5 else r['parent'] if a==5 else -1
            hit=j>=0
            z=(1<<(a if a<5 else r['last'])) if hit else 0
            if not hit:j=i
            ref.append(T[K[i]]|(int(hit)<<47)|(K[j]<<48)|(z<<58)|(int(hit and a==5)<<63)|((1<<(63+j)) if j else 0))
    assert len(g['roots'])==64+n-1
    for j,w in enumerate(g['roots']):
        assert A[w]==pack(y>>j&1 for y in ref),j
    return dict(change=g['ands'],other=len(g['nodes'])-g['ands'],depth=max(depth),
                rows=N,width=len(g['roots']))
def main():
    c=Core();_,T,info=finite_source(c);c.close()
    R,K,_,_=meta();n=len(R)
    assert all(r['parent']<j for j,r in enumerate(R))
    report={}
    for m in ['separate','cross']:
        g=build(R,K,T,m);report[m]=check(R,K,T,g)
        dump(m+'.json',g)
    # Discrete mixed differences vs root and idle, in state-major order.
    mixed=[]
    for i,r in enumerate(R[1:],1):
        p=r['parent'];a=r['last']
        t=(1<<(8*i+5))^(1<<(8*p+a))
        mixed.append(t^((t&255)*sum(1<<(j*8) for j in range(n))))
    pop=sum(1<<(8*j+5) for j in range(1,n))
    def top(t):return pack(((t>>(8*i))&255).bit_count()%2 for i in range(n))
    assert len(Span(mixed+[pop]))==231
    assert len(Span(map(top,mixed)))==230
    report.update(mixed=231,top=230)
    # Finite native factor test with all legal combinations of endpoint
    # and request incidence including both inactive cases.
    data=[]
    for x,y in itertools.product(range(3),repeat=2):
        p,c=x==1,x==2;a,b=y==1,y==2
        data.append([p,c,a,b,(p and a) or (c and b)])
    src=H+''.join(f'read {k} = {column(pack(v),9)}\n' for k,v in zip(['ancestor','child','push','pop','goal'],zip(*data)))
    native('Edge',src+'''read zero = other(ancestor,ancestor)
read flux = change(other(ancestor,pop),other(child,push))
prove force(zero,0,other(flux,goal),0)
prove covers(flux,goal)
prove derive(flux,goal)
''')
    print(report);dump('summary.json',report)
if __name__=='__main__':main()
