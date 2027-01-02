"""Load a minimum ternary carrier from original bit pins by monomial discovery."""
from carrier import *
from live import gate

def invert(keys,d,base=3):
    # covector pivot -> normalized row of evaluations and its monomial expression
    n=len(keys);pool={};masks=[]
    for h in sorted(range(1<<d),key=lambda x:(x.bit_count(),x)):
        if any((h^(1<<j)) not in masks for j in range(d) if h>>j&1):continue
        a=[int(k&h==h) for k in keys]
        b=[0]*n;b[len(masks)]=1
        for i in sorted(pool):
            if a[i]:
                r,v=pool[i];c=a[i]
                a=[(x-c*y)%base for x,y in zip(a,r)]
                b=[(x-c*y)%base for x,y in zip(b,v)]
        if not any(a):continue
        p=next(i for i,x in enumerate(a) if x)
        if a[p]==2:a=[-x%base for x in a];b=[-x%base for x in b]
        for i,(r,v) in pool.items():
            c=r[p]
            if c:pool[i]=([(x-c*y)%base for x,y in zip(r,a)],[(x-c*y)%base for x,y in zip(v,b)])
        pool[p]=(a,b);masks.append(h)
        if len(masks)==n:break
    assert len(masks)==n and all(pool[i][0]==[int(i==j) for j in range(n)] for i in range(n))
    return masks,[[(h,x) for h,x in enumerate(pool[j][1]) if x] for j in range(n)]

def inputs():
    f=(Path(__file__).resolve().parents[1]/'raw.bin').read_bytes()
    Y=struct.unpack('<8192Q',f)
    L=[x for x in range(1024) if any(t!=(x<<48) for t in Y[8*x:8*x+8])]
    return [8*k+j for k in L for j in range(8)]
def build(ids):
    N=len(ids);M=N-2
    k,ki=invert([x>>3 for x in ids[::8]],10)
    r,ri=invert(list(range(8)),3)
    masks=[(a<<3)|b for a in k for b in r]
    assert len(masks)==N and all(s in masks for s in [0]+[1<<j for j in range(13)])
    assert any(sum(x>>j&1 for x in ids)%3 for j in range(13))
    index={s:i for i,s in enumerate(masks)}
    G=[]
    for t,h in enumerate(masks):
        if h.bit_count()<=1:continue
        k=h&-h
        a,b=index[k],index[h^k]
        assert a<t and b<t
        G+=gate('change',t,a,b)
    def emit(t,j):
        # t <- t + delta_j. Each term contributes +/- from one monomial role.
        word=[]
        for x,c in ki[j>>3]:
            for y,e in ri[j&7]:
                s=(8*x+y,t);z=(-1,t)
                word.extend([s,z] if c*e%3==1 else [z,s])
        return word
    last=N+M;D=emit(last,N-1)
    body=[]
    for j in range(M):body.extend(emit(N+j,j)+[(-1,N+j),(last,N+j)])
    word=G+D+body+D[::-1]+G[::-1]
    S=source();basis,neg,spot=tuned(S['R'])
    word.extend((a+N if a>=0 else a,t+N) for a,t in basis)
    print('binary monomial degrees',[(j,sum(h.bit_count()==j for h in masks)) for j in range(14) if any(h.bit_count()==j for h in masks)])
    print('products',len(G)//9,'physical slots incl unit',last+1,'basis production',len(G),'last indicator',len(D),'gauge',len(body),'tune',len(basis))
    print('E,U loader turns',len(word),sum(1 for _ in unfold('U',word)),'sha',sha(word))
    return index,word,basis
@lru_cache(None)
def indicator(phase):
    """Shortest target-only bit toggle controlled by equality to an F3 symbol."""
    a=(1,1,2,2,3,3);start=(1,2,1,2,1,2)
    goal=tuple(z^3 if c==phase+1 else z for c,z in zip(a,start))
    frozen={-1-i:(1<<i,)*6 for i in path()}|{0:a}
    V=[i*32+j for i in range(2) for j in range(8)]
    T={a:{b:turn(a,b) for b in V} for a in V}
    p={start:()};q=[start];g={goal:()};r=[goal]
    for d in range(1,16):
        entries=[]
        for c in q:
            for k,x in frozen.items():
                y=tuple(T[i][j] for i,j in zip(x,c))
                if y in p:continue
                p[y]=p[c]+(k,);entries.append(y)
                if y in g:
                    ans=p[y]+g[y][::-1]
                    return ans[::-1] if d%2==0 else ans
        q,r,p,g=r,entries,g,p
    raise ValueError('predicate not available')

def discharge(ids,index,basis):
    n=len(ids);m=n-2
    fix=[(n+a if a>=0 else a,n+z) for a,z in basis]
    w=fix[::-1]
    for b in range(13):
        t=index[1<<b]
        if ids[m]>>b&1:w+=complement(t)
        for i in [*range(m),m+1]:
            if (ids[i]^ids[m])>>b&1:
                ctrl=0 if i==m+1 else i
                phase=2 if i==m+1 else 1
                w.extend((j if j<0 else n+ctrl,t) for j in indicator(phase))
    return w+fix

def clean():
    ids=inputs();N=len(ids);M=N-2;mask=(1<<N)-1
    index,w,basis=build(ids)
    z=(mask,0,0,0)
    blank=[z]*(N+M+1);blank[index[0]]=(0,mask,0,0)
    def seats(P):
        inp=blank.copy()
        for j,col in enumerate(four_columns([ids[i] for i in P],13)):inp[index[1<<j]]=col
        return inp
    def code(P):
        enc=apply(two_columns(P),basis,N)
        return blank[:N]+[v+(0,0) for v in enc]+[z]
    initial=list(range(N))
    t=apply(seats(initial),w,N)
    assert t==seats(initial)[:N]+code(initial)[N:]
    q=discharge(ids,index,basis)
    loaded=apply(t,q,N)
    assert loaded==code(initial)
    print('discharge indicator words',indicator(1),indicator(2))
    print('E,U discharge turns',len(q),sum(1 for _ in unfold('U',q)),'sha',sha(q))
    g=source();tune,neg,spot=tuned(g['R'])
    y=initial
    for tag in 'RAB':
        p=g[tag]
        c=neg if tag=='R' else tune[::-1]+two(p)+tune
        loaded=apply(loaded,((a+N if a>=0 else a,t+N) for a,t in c),N)
        y=[p[j] for j in y]
        assert loaded==code(y)
        assert apply(apply(loaded,q[::-1],N),w[::-1],N)==seats(y)
    print('all',N,'live raw inputs cleanly packed, R then A then B, fresh raw output at each cut by inverse')

def keyloader(rows,targets,src,dest):
    masks,inv=invert(rows,len(src),2);nodes=[None]*len(rows)
    assert len(set(src+dest))==len(src)+len(dest)
    ptr=max(src+dest)+1
    G=[];H=[]
    for k,s in enumerate(masks):
        if s==0:continue
        if s.bit_count()==1:nodes[k]=src[s.bit_length()-1];continue
        low=s&-s
        G+=gate('change',ptr,src[low.bit_length()-1],nodes[masks.index(s^low)])
        nodes[k]=ptr;ptr+=1
    for i,t in enumerate(dest):
        M=0
        for h,key in enumerate(targets):
            if key>>i&1:
                M^=sum(1<<j for j,c in inv[h] if c)
        for j,m in enumerate(nodes):
            if M>>j&1:H+=add(m,t) if j else complement(t)
    print('map',len(src),'to',len(dest),'products',len(G)//9,'write turns',len(H),'complete',len(H)+2*len(G))
    return ptr,G+H+G[::-1]

def compact_load():
    ids=inputs();N=len(ids)
    G=source();slots,R,_=compact(G['R'])
    old=[k>>3 for k in ids[::8]];new=[k>>3 for k in slots[::8]]
    p=list(range(3,13));q=list(range(13,21))
    d,w=keyloader(old,new,p,q)
    e,v=keyloader(new,old,q,p)
    t=max(d,e);w+=v
    print('binary slots incl raw and scratch',t,'E,U loader turns',len(w),sum(1 for _ in unfold('U',w)),sha(w))
    zero=(((1<<N)-1),0,0,0)
    def orig(P):return four_columns([ids[k] for k in P],13)+[zero]*(t-13)
    def packed(P):return four_columns([s&7|((s>>3)<<13) for s in (slots[k] for k in P)],t)
    I=list(range(N))
    x=apply(orig(I),w,N)
    assert x==packed(I)
    def sw(i,j):return add(i,j)+add(j,i)+add(i,j)
    fixed={'R':R,'A':complement(0),'B':sw(1,2)+sw(0,1)+add(0,1)}
    roles=[0,1,2]+q
    for k in 'RAB':
        I=[G[k][j] for j in I]
        y=((roles[a] if a>=0 else a,roles[b]) for a,b in fixed[k])
        x=apply(x,y,N)
        assert x==packed(I) and apply(x,w[::-1],N)==orig(I)
    print('11-bit loader, all 1848 rows, R then A then B, literal current packet at every cut by inverse')
if __name__=='__main__':clean();compact_load()
