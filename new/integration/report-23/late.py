"""One clean adaptive joint upper. Charge the panel as late as possible."""
from gate import *
K=[1,2,3,4,4,5,6,7]
Q=[(j,r,sum((w['mask'][k]&r).bit_count()%2<<i for i,w in enumerate(W)))for j,k in enumerate(K)for r in [1,2,4,8,9]]
@lru_cache(None)
def go(g,j,b,m):
    h=1+m
    if g.bit_count()==1:
        if b<5*(1-m):return
        return (8-j)*h,None
    if b<4*(1-m) or g.bit_count()>1<<(b-4*(1-m)):return
    best=None
    for i,r,q in Q:
        if i<j:continue
        x=q&g
        if not x or x==g:continue
        use=int(r==9 and K[i]%2)
        if use and m:continue
        c=b-1-4*use
        u=go(x,i,c,m+use)
        if u is None:continue
        v=go(g-x,i,c,m+use)
        if v is None:continue
        z=(i-j)*h+u[0]+v[0]
        if best==None or z<best[0]:
            best=z,(i,r,u[1],v[1])
    return best
def check(x):
 widths=[set()for _ in K];length=0
 for w,layout,z in it.product(W,O+[v['final']for v in L],Z0):
    R=roster(layout,z);a=int(layout not in O)
    u,t,b,c=[B(H[i]^z,R[j])for i,j in [(0,a),(0,4),(1,3),(3,2)]]
    p=t&(1^(b if u else c))
    tr=x;hist='';label=None;spent=0
    for j,k in enumerate(K):
        g=w['g'][k]^((k%2)*z)
        while tr and tr[0]==j:
            _,r,l,d=tr
            if r==9:
                if k%2:
                    assert label==None
                    label=p;spent+=4
                    bit=B(g,16)^t^1
                else:bit=B(g,16)
            else:
                i=r.bit_length()-1
                bit=B(g,H[i]^z)^int(i in (0,2))^(k%2)
            assert bit==(w['mask'][k]&r).bit_count()%2
            hist+=str(bit);tr=l if bit else d;spent+=1
        widths[j].add((hist,label))
    assert not tr and p==(z==0)
    length=max(length,spent+5*(label==None))
 return length,list(map(len,widths))
out=[]
for b in [9,10,11]:
 a=go((1<<44)-1,0,b,0)
 if not a:continue
 q,v=check(a[1])
 assert q<=b and sum(v)==a[0]
 print('adaptive upper',q,v,sum(v),1069+2*sum(v))
 out.append(dict(q=q,widths=v,tree=a[1],states=1069+2*sum(v)))
assert out[0]['q']==10
save('late',out)
