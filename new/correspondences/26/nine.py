import itertools as it,math,functools
from collections import Counter,defaultdict
from fractions import Fraction as F
@functools.lru_cache(None)
def ker(r):
 n=len(r)
 groups=defaultdict(list)
 for h in range(1<<n):groups[(h.bit_count(),(h&int(r,2)).bit_count())].append(h)
 K=[]
 for words in groups.values():
    if len(words)==1:continue
    P={}
    for w in words:
        R=Counter()
        a0=(int(r,2)|w);pats=[(0,0)]
        for j in range(n):
            base=((w>>j&1)+2*int(r[-1-j]))*16
            pats=[(b,k+(1<<(base+4*a+8*b))) for a,k in pats for b in ((0,1) if a0>>j&1 else (a,))]
        R.update(k for b,k in pats)
        A={w:1}
        while R:
            c=min(R)
            if c not in P:P[c]=(R,A);break
            V,B=P[c]
            a=R[c]//V[c] if R[c]%V[c]==0 else F(R[c],V[c])
            for U,Y in ((R,V),(A,B)):
                for j,b in Y.items():
                    t=U.get(j,0)-a*b
                    if t:U[j]=t
                    elif j in U:del U[j]
        else:K.append(A)
 assert all(k[max(k)]==1 and all(max(k) not in t for t in K if k is not t)for k in K)
 return K
def see(k,m):
 T=Counter()
 for h,b in k.items():T[h&m]+=b
 return not any(T.values())
if __name__=='__main__':
 @functools.lru_cache(None)
 def check(r,m):
    if len(r)<n:return True
    if r[0]=="1":return check(r.translate(str.maketrans("01","10")),m)
    K=ker(r)
    if K and len(K)<=12 and all(all(isinstance(v,int) or v.denominator==1 for v in k.values()) for k in K):
        assert all(all(isinstance(v,int) or v.denominator==1 for v in k.values()) for k in K)
        V=[0]
        for k in K:
            a=sum((int(x)%2)<<i for i,x in k.items())
            V += [u^a for u in V]
        if all(t.bit_count().bit_count()!=1 for t in V[1:]):return True
    return all(see(k,m)for k in K)
 for n in [9]:
    @functools.lru_cache(None)
    def win(r,m):
        if not check(r,m):return False
        if len(r)==n:return True
        return all(win(r+t,2*m) for t in '01') and any(win(r+t,2*m+1) for t in '01')
    print(n,win('',0),flush=True)
    assert win('',0)
    print('PASS 9 contacts, normalized free columns and winning root')
