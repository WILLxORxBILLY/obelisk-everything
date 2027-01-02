"""Generate the time-separated affine code from the actual receiver image."""
from pathlib import Path
import itertools, json, struct, sys, os, functools
here=Path(__file__).resolve().parent
last=here.parent/'blueprint-demand33'
out=Path(os.getenv("TARGET34",here));(out/'generated').mkdir(parents=True,exist_ok=True)
def save(f,v):(out/f).write_text(json.dumps(v,separators=(',',':'))+'\n')
def parity(x):return x.bit_count()&1
def pack(xs):return sum(a<<i for i,a in enumerate(xs))
def indices(m):
    while m:
        b=m&-m;m-=b;yield b.bit_length()-1
def linear(M,x):return pack(parity(m&x) for m in M)
def matrix(n,k,f):return [pack((f(1<<i)>>j)&1 for i in range(n)) for j in range(k)]
def syndrome(H,x):return functools.reduce(int.__xor__,(H[i] for i in indices(x)),0)
def encode(H,x):
    k=len(H)-max(H).bit_length()
    assert x<1<<k
    return x|(syndrome(H,x)<<k)
def corr(H,y):
    s=syndrome(H,y)
    if s==0:return y
    return y^(1<<H.index(s))
def cols(m,r):return [i for i in range(1,1<<r) if i.bit_count()>1][:m-r]+[1<<i for i in range(r)]
H1=cols(15,4);H2=cols(20,5)
def wave(x):return encode(H2,encode(H1,x<<8))
def change(y):return ((y>>8)&7)
def strip(y):
    x=change(y);w=y^wave(x)
    return (w&255)|((w>>11)<<8)|(x<<17)
def merge(u):
    return (u&255)^((u>>8&511)<<11)^wave(u>>17)
def frame(n=20,d=3):
    # Find the least local prefix and a suffix satisfying all time-locality constraints.
    r=1
    while (1<<r)<n+d+r+1:r+=1
    p=1
    while (1<<p)<d+p+1:p+=1
    m=n+d+r;b=d+p
    assert n-d>=p and r>=p and m<=2**r-1
    # Pre columns span p, suffix has a basis. If unused low labels collide, skip them.
    pre=cols(b,p);postBasis=[1<<p]+[(1<<p)^(1<<j) for j in range(p)]+[1<<j for j in range(p+1,r)]
    assert r>p and len(postBasis)==r
    post=postBasis+[i for i in range(1,1<<r) if i not in pre+postBasis][:m-b-r]
    H=pre+post
    offset={syndrome(postBasis,x):x for x in range(1<<r)}
    assert len(offset)==1<<r and len(H)==m and len(set(H))==m
    def f(j):
        k=j&((1<<(n-d))-1);x=j>>(n-d)&((1<<d)-1);z=j>>n
        a=encode(pre,x)^((k&((1<<p)-1))<<d)
        v=((k>>p)|(z<<(n-d-p)))<<r
        return a|((v^offset[syndrome(post,v)^(k&((1<<p)-1))])<<b)
    def g(w):
        x=w&((1<<d)-1);v=w>>(b+r)
        return syndrome(pre,w&((1<<b)-1))|(v&((1<<(n-d-p))-1))<<p|x<<(n-d)|(v>>(n-d-p))<<n
    send=matrix(n+d,m,f);recv=matrix(m,n+d,g)
    assert all(not syndrome(H,f(1<<i)) and g(f(1<<i))==1<<i for i in range(n+d))
    assert all(x>>n==0 for x in send[:b]) and all(x>> (n-d)&((1<<d)-1)==0 for x in send[b:])
    return H,send,recv
def derive():
    src=Path(os.getenv("D33",last/'generated'))
    vals=struct.unpack('<8192Q',(src/'derived.bin').read_bytes())
    F=json.loads((src/'sender.json').read_text())
    K=[x for x in range(1024) if any(v!=x<<48 for v in vals[x*8:x*8+8])]
    labels=[linear(F[:8],x)^((parity(F[8]&x)&parity(F[9]&x))<<7) for x in K]
    H,A,C=frame()
    v=dict(live=labels,H1=H1,H2=H2,H=H,fromRaw=matrix(20,20,strip),toRaw=matrix(20,20,merge),send=A,recv=C)
    assert len(set(labels))==231 and all(merge(strip(1<<i))==1<<i for i in range(20))
    save('generated/bridge.json',v)
    print('old live labels',len(labels),'raw cosets',len(labels)*16*21,'paired exposures',len(labels)*16*21*64)
    print('tower increments',list(map(wave,range(1,8))),'weights',[wave(i).bit_count() for i in range(1,8)])
    print('check columns',H,'send row weights',[m.bit_count() for m in A])
    print('receiver row weights',[m.bit_count() for m in C])
    return v
if __name__=='__main__':derive()
