"""Trusted atomic differences. Enumerate every external fault word, including idle."""
from edge import product,save,Path,F
from math import comb
from collections import Counter
from itertools import permutations

def bit(i):return (1<<(i-1)) if i else 0
def states(w):
    x=0;n=0
    for i in w:
        x^=bit(i);n+=int(i!=0)
        yield x,n
def flags(w):
    x,n=list(states((0,*w)))[-1]
    return x,n>0
def size(m,t):
    return sum(comb(m,i)*(1+(t-i)//2) for i in range(min(m,t)+1))
def mincut(m,t,n):
    a=sum(comb(m,i) for i in range(min(t,n-t,m)+1))
    return a+int(min(m,t)>n-t)
def check(m,n):
    W=list(product(range(m+1),repeat=n))
    for t in range(n+1):
        U=set(w[:t] for w in W);V=set(w[t:] for w in W)
        assert len({tuple(flags(a+b)[0]==0 for b in V) for a in U})==mincut(m,t,n)
        assert len({tuple(flags(a+b) for b in V) for a in U})==sum(comb(m,i) for i in range(min(m,t)+1))+int(t>=2)
        st={list(states((0,*a)))[-1] for a in U}
        assert len(st)==size(m,t)
        if t<n:
            for i in range(m+1):
                assert len({(x^bit(i),k+(i!=0)) for x,k in st})==len(st)
    if n>=2:
        for i,j in permutations(range(m+1),2):
            assert flags([i,i])[0]==0 and flags([j,i])[0]!=0
    return len(W)
def cov(w,m):
    n=len(w);p=[F(w.count(i),n) for i in range(m+1)]
    def matrix(u):return [1-2*(x==i) for x in u for i in range(m+1)]
    X=list(map(matrix,set(permutations(w))))
    rows=list(zip(*X))
    a=[sum(y)*F(1,len(y)) for y in rows]
    D=[[sum(i*j for i,j in zip(x,y))*F(1,len(x))-u*v for y,v in zip(rows,a)] for x,u in zip(rows,a)]
    for i,row in enumerate(D):
        t,j=divmod(i,m+1)
        for l,x in enumerate(row):
            s,k=divmod(l,m+1)
            assert x==4*F(n*(t==s)-1,n-1)*p[j]*((j==k)-p[k])
    return dict(word=w,m=m,K=D,rank=(n-1)*(len(set(w))-1))
def native():
    # u turns v into w, leaving the visible copy unchanged after two turns.
    v=['v','w'];turn=lambda x:'turn(u,'+x+')'
    pre=v*2;mid=list(map(turn,pre));end=list(map(turn,mid[:2]))+mid[2:]
    p=['model Return {',' port [u,v]',' compare = [[0,1],[1,0]]','}','w = other(u,v)']
    for k,r in [('pre',pre),('mid',mid),('end',end),('profile',list(map(turn,mid)))]:
        p+=['case s'+k+' = ['+','.join(r)+']','read '+k+'bit = compare(v,s'+k+')']
    p+=['read active = other(midbit,endbit)','read error = other(prebit,endbit)',
        'read zero = other(prebit,prebit)','prove force(zero,0,other(prebit,profilebit),0)',
        'prove force(zero,0,other(prebit,midbit),1)','prove force(zero,0,other(active,error),1)',
        'refute covers([prebit,midbit,profilebit],error)','refute covers(endbit,error)',
        'prove covers(active,error)','prove covers([midbit,active],endbit)']
    Path('native/Return.obl').write_text('\n'.join(p)+'\n')
    R=[]
    for w in product(range(3),repeat=3):
        x,y=flags(w)
        R.append(dict(first=w[0],middle=w[1],last=w[2],net=x,clean=int(not y),total=sum(bool(i) for i in w),
            support=sum(bit(i) for i in set(w)),left=w.count(1),right=w.count(2),restored=int(not x)))
    p=['model Journal { case 27 }']+[f'read {k} = {[r[k] for r in R]}' for k in R[0]]
    p+=['prove covers([first,middle,last],net)','refute covers([first,middle],restored)',
        'refute covers(support,restored)','prove covers([left,right],net)',
        'refute covers([left,right],first)','refute covers(net,clean)','prove covers(support,clean)',
        'prove covers(net,restored)','refute covers(restored,net)']
    Path('native/Journal.obl').write_text('\n'.join(p)+'\n')
if __name__=='__main__':
    count=sum(check(m,n) for m in range(1,5) for n in range(1,7))
    cuts=[]
    for m in range(1,9):
        T=2*m
        for t in range(T+1):
            cuts.append(dict(m=m,T=T,t=t,binary=mincut(m,t,T),joint=sum(comb(m,i) for i in range(min(m,t)+1))+int(t>=2),perm=size(m,t),full=(m+1)**t))
    K=[cov(w,2) for w in [(0,1,2),(0,1,1),(1,2,1,2),(1,0,0,2,1),(0,0,0)]]
    save('receipts',dict(cuts=cuts,loss=K))
    native()
    print(count,'fault words, 24 suffix tests at every cut, 5 conditional loss matrices')
