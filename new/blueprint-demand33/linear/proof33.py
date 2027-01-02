"""Synthesize measurement plans from the admitted physical labels. No lookup of replies."""
import functools
from collections import Counter
def audit(keys):
    K=sorted(keys);assert len(K)==len(set(K))==231 and min(K)>=0 and max(K)<1024
    g=set(range(1024))-{x^y for x in K for y in K}
    assert len(g)==104 and g.isdisjoint({x^y for x in g for y in g})
    assert max(sum((x^(1<<j)) in K for j in range(10)) for x in K)==9
    return sorted(g)
def minimum(h,affine=False):
    # q check bits after h systematic payload readings.
    q=0
    while (1<<q)<(512 if affine else 231)*(q+h+1):q+=1
    return q+h
def fixed(K,h):
    # Drop one safe pivot, then shorten the one-error Hamming code.
    x=audit(K)[0];j=x.bit_length()-1
    cols=[1<<k for k in range(h)]+[(1<<i|((x>>i&1)<<j))<<h for i in range(10) if i!=j]
    r=minimum(h,True)-len(cols)
    labels=[i for i in range(1,1<<r) if i.bit_count()>=2][:len(cols)]
    checks=[]
    for bit in range(r):
        z=0
        for mask,t in zip(cols,labels):
            if t>>bit&1:z^=mask
        checks.append(z)
    return cols+checks

# Search a normalized short continuation. b[0] is a prior key-reading fault.
# b[1:] are distinct error locations among the first l systematic bits.
def search(K,l,width):
 d,maxc=12,3
 ALL=(1<<len(K))-1
 M=sorted([q for q in range(0,1024) if q.bit_count()<=maxc],key=int.bit_count)
 Q=[sum(1<<i for i,x in enumerate(K) if (x&q).bit_count()%2) for q in M]
 fail=0;backs=0
 @functools.cache
 def v(a,b,h):
    nonlocal fail,backs

    n=a.bit_count()
    counts=[x.bit_count() for x in b]
    w=n*(h+1)+sum(counts)
    if n+sum(counts)==1:
        if n:return ((a.bit_length()-1)<<l)
        p=next(i for i,r in enumerate(b) if r)
        return ((b[p].bit_length()-1)<<l) | ((1<<(p-1)) if p else 0)
    assert h>0 and w<=1<<h
    cand=[];dup=set();hit=0
    for j,q in enumerate(Q):
       x=a&q;ys=[u&q for u in b]
       if width and M[j].bit_count()>width:break
       # sign independently chosen on all location except 0.
       base=n+(h-1)*x.bit_count()+ys[0].bit_count()
       opts={0:0}
       for i,y in enumerate(ys[1:],1):
           if not counts[i]:continue
           new={}
           m=y.bit_count()
           for z,c in opts.items():
               for r,bad in [(m,0),(counts[i]-m,1<<(i-1))]:
                   if width and (c|bad).bit_count()+M[j].bit_count()>width:continue
                   if z+r not in new or new[z+r].bit_count()>c.bit_count()+bool(bad):new[z+r]=c|bad
           opts=new
       for z,c in opts.items():
          amount=z+base;score=abs(w-2*amount)
          if amount<=0 or amount>=w or score>2**h-w:continue
          yr=(ys[0]|(a^x),)+tuple(y^(b[i+1] if c>>i&1 else 0) for i,y in enumerate(ys[1:]))
          yf=tuple(u^k for u,k in zip(b,yr))
          yf=(yf[0]^a,)+yf[1:]
          if (x,yr) in dup:continue
          dup.add((x,yr));dup.add((a^x,yf))
          cand.append((score,c.bit_count()+M[j].bit_count(),j,c,x,yr,yf))
          if score<=w%2:hit+=1
       if hit>=3:break
    for score,wt,j,c,x,yr,yf in sorted(cand):
       u=v(x,yr,h-1)
       if u is not None:
           z=v(a^x,yf,h-1)
           if z is not None:return (M[j]<<l)|c,z,u
       backs+=1
    fail+=1
    return None
 g=v(ALL,(0,)+(ALL,)*l,d)
 assert g is not None
 v.cache_clear()
 return g,fail,backs

def split(n,r,d,margin):
 # n indexed by prior offset, d signs, r aiming sum d_i(2z_i - n_i)
 u=sum(m for m,c in zip(n,d) if abs(c)==1)
 v=sum(m for m,c in zip(n,d) if abs(c)==2)
 if abs(r)>u+2*v+margin:return 
 # choose number z contributing +2, z' contributing +1; get score near target
 opts=[]
 for j in sorted({i for t in [2*v,2*v+r,2*v+r+u,2*v+r-u,0,4*v] for i in range(max(0,t//4-1),min(v+1,t//4+3))}):
   i=max(0,min(u,(r-2*(2*j-v)+u)//2))
   for j1 in [i,i+1]:
      if j1<=u:
       e=abs(2*j1-u+2*(2*j-v)-r)
       if e<=margin:opts.append((e,abs(2*j1-u)+abs(2*j-v),j1,j))
 if not opts:return
 _,_,b,c=min(opts)
 z=[m//2 for m in n]
 for inc,count in [(1,b),(2,c)]:
    nodes=[j for j,t in enumerate(d) if abs(t)==inc]
    sign=count-sum(z[j] for j in nodes)
    while sign:
       if sign>0:
           j=min((j for j in nodes if z[j]<n[j]),key=lambda i:2*z[i]-n[i])
           z[j]+=1;sign-=1
       else:
           j=max((j for j in nodes if z[j]>0),key=lambda i:2*z[i]-n[i])
           z[j]-=1;sign+=1
    for j in nodes:
      if d[j]<0:z[j]=n[j]-z[j]
 return z

# A verifiable witness. No response columns or packet labels are stored here.
D=[17,34,576,193,322,264,68,128,2]

def fibers(K):
    X=[sum(1<<j for j,q in enumerate(D) if (q&k).bit_count()%2) for k in K]
    assert len(set(X))==231
    size=[Counter(x%(1<<p) for x in X) for p in range(10)]
    delta=[[size[i+1][j]-size[i+1][j+(1<<i)] for j in range(1<<i)]for i in range(9)]
    assert all(1 in map(abs,row) and max(map(abs,row))<=2 for row in delta)
    return size,delta,dict(zip(X,K))
def large(n,d,r):
    # Uniform splitter for q>=24. Pair sign contributions, then tune one odd cell.
    z=[m//2 for m in n];total=0
    for i,t in enumerate(d):
        if n[i]%2:
            if total*t<=0:z[i]+=1;total+=t
            else:total-=t
    i=next(i for i,x in enumerate(d) if abs(x)==1)
    z[i]+=((r-total)//2)*d[i]
    return z
def plan(K,q):
    assert q>=13
    size,delta,decoder=fibers(K);program={}
    def rec(n,i,y):
        S=size[i]
        w=(q-i+1)*S[y]+sum(m*S[z] for z,m in enumerate(n))
        assert w<=2**(q-i)
        if i==9:return
        d=delta[i]
        err=(q-i-1)*d[y]
        z=split(n,-err,d,2**(q-i)-w) if q<24 else large(n,d,-err)
        assert z is not None and all(0<=a<=m for m,a in zip(n,z))
        program[i,y]=z
        b=[m-a for m,a in zip(n,z)]
        p=z+b;p[y+(1<<i)]+=1;rec(p,i+1,y)
        p=b+z;p[y]+=1;rec(p,i+1,y+(1<<i))
    rec([(1<<q)//231-q-1],0,0)
    return program,decoder

def short_read(K,h,policy,ask):
    # ask(mask,offset) returns one possibly corrupted affine bit.
    prefix=sum(ask(1<<j,0)<<j for j in range(h))
    node=policy
    while isinstance(node,tuple):
        mask,lo,hi=node
        node=hi if ask(mask,(prefix&mask).bit_count()%2) else lo
    return (K[node>>h]<<h)|(prefix^(node% (1<<h)))
def long_read(h,q,policy,ask):
    # Cost on demand only. Unused location labels correspond to known-zero padding.
    plan,decoder=policy
    loc=[0]*((1<<q)//231-q-1)
    # Each discrepancy is stored symbolically as a packed affine form in (key,payload,one).
    forms=[]
    def read(aff):
        z=ask(aff>>1,aff&1);forms.append(aff^z);return z
    for j in range(h):read(2<<j)
    forms.extend([0]*(len(loc)-h))
    y=0
    for i,mask in enumerate(D):
        budgets=plan[i,y].copy();new=[];query=mask<<(h+1)
        for j,l in enumerate(loc):
            if budgets[l]:
                budgets[l]-=1;new.append(l)
            else:
                query^=forms[j];new.append(l+(1<<i))
        bit=read(query)
        loc=[l^(bit<<i) for l in new]+[y+((1^bit)<<i)]
        y+=bit<<i
    # All surviving spent-lie locations now carry at most one message each.
    clean=y in decoder
    codes=iter(x for x in range(1<<(q-9)) if not clean or x.bit_count()>=2)
    words={next(codes):j for j,k in enumerate(loc) if k in decoder}
    answer=0
    for i in range(q-9):
        mask=0
        for code,j in words.items():
            if code>>i&1:mask^=forms[j]
        answer+=read(mask)<<i
    prefix=sum((forms[j]&1)<<j for j in range(h))
    if clean and answer.bit_count()<=1:key=y
    else:
        j=words[answer];key=loc[j]
        if j<h:prefix^=1<<j
    return (decoder[key]<<h)|prefix

def compile_reader(keys,h):
    """Callable consumes ask(mask,offset) on (key<<h)|payload and returns that original integer."""
    K=sorted(keys);audit(K)
    assert h>=0
    q=minimum(h)-h
    if q>12:
        P=plan(K,q)
        return lambda ask:long_read(h,q,P,ask)
    u=3 if h in (1,2) else h
    P=search(K,u,{0:2,3:3,4:None}[u])[0]
    def read(ask):
        def padded(mask,offset):
            if mask in [1<<j for j in range(h,u)]:return offset
            return ask((mask>>u)<<h|mask% (1<<h),offset)
        x=short_read(K,u,P,padded)
        return ((x>>u)<<h)|x% (1<<h)
    return read
