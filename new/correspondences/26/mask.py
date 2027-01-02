import functools,sys,json
from collections import Counter,defaultdict
from pathlib import Path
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
 return K
def see(k,m):
 T=Counter()
 for h,b in k.items():T[h&m]+=b
 return not any(T.values())

def solve(n,write=False):
    classes={}
    switches={}
    @functools.lru_cache(None)
    def ok(r,m):
        if r[0]=="1":r=r.translate(str.maketrans('01','10'))
        K=ker(r)
        classes[r]=len(K)
        return all(see(k,m) for k in K)
    @functools.lru_cache(None)
    def win(r,m):
        if len(r)==n:return ok(r,m)
        if not all(win(r+t,2*m)for t in '01'):return False
        for t in '01':
            if win(r+t,2*m+1):
                switches[r+'/'+format(m,'0%db'%len(r))]=t
                return True
        return False
    success=win('',0)
    print('deadline',n,'paired simulation strategy',success,'classes',len(classes))
    print('kernel histogram',sorted(Counter(classes.values()).items()))
    assert success and len(classes)==1<<(n-1)
    # Follow all reachable forced/marked choices at the policy.
    def walk(r,m):
        if len(r)==n:
            assert ok(r,m)
            return Counter({m.bit_count():1})
        t=switches[r+'/'+format(m,'0%db'%len(r))]
        return walk(r+'0',2*m)+walk(r+'1',2*m)+walk(r+t,2*m+1)
    print('policy histories grouped by number of marks',sorted(walk('',0).items()))
    if write:
        return [n,classes,switches]
if __name__=='__main__':
    n=8
    policy=solve(n,True)
    payload=json.dumps(policy,sort_keys=True,separators=(',',':'))
    if '--write'in sys.argv:Path('policy.json').write_text(payload)
    assert payload==Path('policy.json').read_text()
