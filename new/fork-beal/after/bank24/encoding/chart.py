"""Compressed ordered CNFs. No input chart in the answer command. Bits are textual 0/1."""
import sys,json

def lg(x):return (x-1).bit_length()
def gamma(x):return '0'*(x.bit_length()-1)+bin(x)[2:]
def params(n,k):
    assert n>=1 and k>=1
    l=max(0,n.bit_length()-2)
    d=1<<l
    H=(1<<n)//d
    U=sum(1<<(1<<j)for j in range(1,l+1))
    L0=1<<d
    p=(-(k+n+1+(2+U-L0)))%L0
    G=U+k*(H-1)
    V=n+3+p+G
    C=n+p+3+4*G
    r=lg(V)
    L=sum(len(gamma(z))for z in (n,k,V,C))+2*C+(r+1)*(n+p+4+12*G)
    return dict(n=n,k=k,l=l,d=d,H=H,U=U,p=p,G=G,V=V,C=C,r=r,L=L)
def layout(n,k,x,D):
    v=params(n,k);l,d,H=v['l'],v['d'],v['H']
    assert len(D)==k<<n and x in range(1<<n)and set(D)<={'0','1'}
    # Internally use signed one-based literals. Serialize index zero-based.
    z=[k+1+i for i in range(n)]
    C=[(u if x>>i&1 else -u,)for i,u in enumerate(z)]
    count=k+n
    def fresh():
        nonlocal count
        count+=1
        return count
    e=fresh(); C.append((e,-e))
    for i in range(v['p']):C.append((-fresh(),))
    def mux(t,a,b,y):
        C.extend(((t,-a,y),(t,a,-y),(-t,-b,y),(-t,b,-y)))
        return y
    T=[fresh(),fresh()]
    C.extend(((-T[0],),(T[1],)))
    for j in range(l):
        m=len(T)
        T=[mux(z[j],T[i%m],T[i//m],fresh())for i in range(m*m)]
    assert (T[0]-1)%len(T)==0
    fields=[]
    for o in range(k):
        level=[T[sum(int(D[(j*d+i)*k+o])<<i for i in range(d))]for j in range(H)]
        for j in range(l,n):
            if j==l:
                fields.extend(len(C)+2*r for r in range(H))
            level=[mux(z[j],level[r],level[r+1],o+1 if j==n-1 else fresh())for r in range(0,len(level),2)]
    assert len(C)==v['C'] and count==v['V']
    return v,C,fields
def serialize(v,C):
    s=''.join(gamma(v[k])for k in ['n','k','V','C'])
    r=v['r']
    s+=''.join(format(len(row),'02b')+''.join(str(int(t<0))+format(abs(t)-1,f'0{r}b')for t in row)for row in C)
    assert len(s)==v['L']
    return s
def emit(n,k,x,D):
    v,C,_=layout(n,k,x,D)
    return serialize(v,C)
def inspect(s):
    # Validate on the whole bit domain. Refuse before allocating a huge purported chart.
    if not set(s)<={'0','1'}:raise ValueError
    i=0
    def read(r):
        nonlocal i
        i+=r
        if i>len(s):raise ValueError
        return int(s[i-r:i],2)
    n,k,V,c=(read(2*(s.index('1',i)-i)+1)for _ in range(4))
    if n>=len(s).bit_length() or k>len(s)>>n:raise ValueError
    v=params(n,k)
    if (V,c,len(s))!=(v['V'],v['C'],v['L']):raise ValueError
    r=v['r'];C=[]
    for _ in range(c):
        C.append(tuple((1-2*read(1))*(1+read(r))for _ in range(read(2))))
    if i!=len(s)or any(not a for a in C):raise ValueError
    x=sum((C[j][0]>0)<<j for j in range(n))
    H,d=v['H'],v['d']
    fields=layout(n,k,0,'0'*(k<<n))[2]
    if any(len(C[j])!=3 for j in fields):raise ValueError
    D=['0']*(k<<n)
    for q,j in enumerate(fields):
        o,m=divmod(q,H)
        z=abs(C[j][1])-1
        for i in range(d):D[k*(m*d+i)+o]=str(z>>i&1)
    D=''.join(D)
    if emit(n,k,x,D)!=s:raise ValueError
    return n,k,x,D
def answer(s):
    try:n,k,x,D=inspect(s)
    except ValueError:return '0'
    return '1'+D[x*k:x*k+k]

def split(k,N,w):
    if w<=0:return 0
    lo,hi=0,N+1
    while lo+1<hi:
        m=(lo+hi)//2
        if m+lg((m+k-1)//k)<=w:lo=m
        else:hi=m
    return lo
def compile_bank(n,k,w,goal):
    """Wire IDs start at zero for x bits (LSB first), then data in address-major order.
    Each gate [a,b,c] appends b XOR (a AND (b XOR c)). A product gate [a,b] is an AND."""
    N=1<<n
    assert goal in ['omit','read','joint'] and w>=(1 if goal=='omit'else k)
    m=split(k,N if goal=='omit'else k*N,w) if goal!='joint'else k
    h=lg((m+k-1)//k)
    wires=[];outputs=[];kinds=[]
    def put(g):
        wires.append(g)
        return n+k*N+len(wires)-1
    def tree(S,j):
        if len(S)==1:return n+k*S[0]+j
        a=(S[0]^S[-1]).bit_length()-1
        A=[z for z in S if not(z>>a&1)]
        B=[z for z in S if z>>a&1]
        return put([a,tree(A,j),tree(B,j)])
    def partition(c,G):
        groups=[[]for _ in range(c)]
        for i,S in enumerate(G):groups[i%c].extend(S)
        return groups
    buckets=[list(range(i*(N>>h),(i+1)*(N>>h)))for i in range(1<<h)]
    if goal=='omit' and k>1:
        for i,S in enumerate(buckets):
            cnt=m//len(buckets)+(i<m%len(buckets))
            for j,A in enumerate(partition(cnt,[[z]for z in S])):
                outputs.append(tree(A,j));kinds.append([j,[i]])
    else:
        for j in range(k):
            cnt=m//k+(j<m%k)
            # Dyadic partition, so the residual decoder needs exactly cnt-1 muxes.
            sets=[list(range(len(buckets)))]
            while len(sets)<cnt:
                L=max(sets,key=len)
                sets.remove(L)
                sets.extend((L[:len(L)//2],L[len(L)//2:]))
            for ids in sets:
                outputs.append(tree([z for i in ids for z in buckets[i]],j));kinds.append([j,ids])
    assert len(wires)==k*N-m if goal!='omit'else len(wires)==N-m
    if goal=='joint':
        out={}
        for mask in range(1,1<<k):
            b=mask&-mask
            z=outputs[b.bit_length()-1]
            out[mask]=z if b==mask else put([z,out[mask^b]])
        outputs=list(out.values());kinds=[]
    return dict(gates=wires,output=outputs+list(range(n-h,n)),h=h,decoder=kinds,goal=goal)
def evaluate(net,n,k,x,D):
    d=[x>>i&1 for i in range(n)]+list(map(int,D))
    for g in net['gates']:
        if len(g)==3:
            a,b,c=(d[j]for j in g);d.append(b^(a&(b^c)))
        else:d.append(d[g[0]]&d[g[1]])
    r=[d[j]for j in net['output']]
    if net['goal']=='joint':return tuple(r),r
    b=x>>(n-net['h'])
    assert b==sum(val<<j for j,val in enumerate(r[len(net['decoder']):]))
    y=[0]*k
    for v,(j,ids) in zip(r,net['decoder']):
        if b in ids:y[j]=v^(net['goal']=='omit')
    return tuple(r),y
if __name__=='__main__':
    args=sys.argv[1:]
    if args[0]=='emit':print(emit(*map(int,args[1:4]),args[4]))
    elif args[0]=='answer':print(answer(sys.stdin.read().rstrip('\n')))
    elif args[0]=='compile':print(json.dumps(compile_bank(*map(int,args[1:4]),args[4])))
    else:raise ValueError('emit, answer or compile')
