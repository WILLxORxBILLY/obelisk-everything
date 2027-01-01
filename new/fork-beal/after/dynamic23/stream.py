"""Uniform wire compiler and bit-string output machine. No incidence input."""
import pathlib,sys
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from history import *
def start(b):return tuple(1<<i for i in range(b))
def advance(D,x):
    v=mix(D,x)
    if not v:return D,0
    low=v&-v
    return tuple(z^v if z&low else z for z in D),1
def positions(b):return [(i,j)for i in range(b)for j in range(i+1)]
def flatten(D):return [D[j]>>i&1 for i,j in positions(len(D))]
def width(b):return b*(b+1)//2
def circuit(b):
    # Wire IDs start with D (triangular rows), then x, then gate results.
    pairs=positions(b);idx={p:i for i,p in enumerate(pairs)}
    r=len(pairs);gates=[]
    def gate(A,B):
        g=[r+b+len(gates)];gates.append([A,B]);return g
    v=[sum((gate([idx[i,j]],[r+j])for j in range(i+1)),[]) for i in range(b)]
    p=[v[0]]
    for i in range(1,b):p.append(v[i]+gate(v[i],sum(p,[])))
    h=[p[j]+sum((gate(p[i],[idx[i,j]])for i in range(j+1,b)),[])for j in range(b)]
    outputs=[[idx[i,j]]+(p[i]if i==j else gate(v[i],h[j]))for i,j in pairs]+[sum(p,[])]
    assert len(gates)==(3*b*b+b-2)//2
    return dict(b=b,gates=gates,outputs=outputs)
def evaluate(program,bits):
    a=bits[:]
    def linear(m):return reduce(xor,(a[i] for i in m),0)
    for L,R in program['gates']:a.append(linear(L)&linear(R))
    return [linear(v)for v in program['outputs']]
def sizes(b):
    u={(0,f):1 for f in range(b+1)}
    for k in range(1,b+1):
        for f in range(b-k+1):u[k,f]=u[k-1,f+1]+(u[k-1,f]<<f)
    return u
def pack(D,U):
    F=[];k=0;shift=0
    for j in reversed(range(len(D))):
        if D[j]==1<<j:F.append(j)
        else:
            a=sum((D[j]>>i&1)<<l for l,i in enumerate(F))
            k+=(U[j,len(F)+1]+a)<<shift;shift+=len(F)
    return k
def unpack(b,k,U):
    assert 0<=k<U[b,0]
    F=[];D=[0]*b
    for j in reversed(range(b)):
        f=len(F);limit=U[j,f+1]
        if k<limit:
            D[j]=1<<j;F.append(j)
        else:
            k-=limit
            D[j]=sum((k>>l&1)<<i for l,i in enumerate(F));k>>=f
    assert k==0
    return tuple(D)
def encode(b,commands):
    assert b>=1
    def block(x):
        assert 0<=x<1<<b
        return ''.join('1'if W[x>>i&1][t]==a else '0' for t in range(9)for i in range(b+1)for a in abc)
    return '1'*b+'0'+block(0)+''.join(map(block,commands))
def parse(bits):
    b=bits.find('0')
    if b<=0 or bits[:b]!='1'*b:raise ValueError('invalid size')
    n=b+1;l=45*n
    if not bits[n:]or len(bits[n:])%l:raise ValueError('length')
    for k in range(n,len(bits),l):
        x=0
        for i in range(n):
            w=''
            for t in range(9):
                u=k+5*(t*n+i)
                q=bits[u:u+5]
                if q.count('0')!=4 or q.count('1')!=1:raise ValueError('non-one-hot')
                w+=abc[q.index('1')]
            if w not in W or ((i==b or k==n) and w!=W[0]):raise ValueError('outside block promise')
            x|=W.index(w)<<i
        yield b,x
def lane(w):
    ans=[];r=128
    for a in w:
        i=abc.index(a)
        val=execute(net,r+(1<<(12+i)))
        assert val>>12&1
        r=val&4095;g=r&255
        if a=='E':continue
        h=pair(36,g)*(g^36)
        ans.append((mix(form,h),pair(36,h)))
    return ans
def machine(bits):
    stream=parse(bits)
    try:
        b,z=next(stream)
        D=start(b);p=circuit(b)
        head=lane(W[0])
        out='1'+''.join(str(int(Span([r[j]for r in head[:i]]).add(row[j])))for j in [1,0]for i,row in enumerate(head))
        for _,x in stream:
            rows=[lane(W[x>>i&1])for i in range(b+1)]
            y=sum(t[0][1]<<i for i,t in enumerate(rows))
            assert y==x
            val=evaluate(p,flatten(D)+[y>>i&1 for i in range(b)])
            D,d=advance(D,y)
            assert val==flatten(D)+[d]
            out+=str(d)+'0000000'+str(d)*2+'000000'
        return out+''.join(map(str,flatten(D)))
    except (ValueError,StopIteration):return '0'
if __name__=='__main__':
    if sys.argv[1]=='run':print(machine(sys.stdin.read().strip()))
    elif sys.argv[1]=='compile':print(json.dumps(circuit(int(sys.argv[2])),separators=(',',':')))
    elif sys.argv[1]=='encode':print(encode(int(sys.argv[2]),map(int,sys.argv[3:])))
