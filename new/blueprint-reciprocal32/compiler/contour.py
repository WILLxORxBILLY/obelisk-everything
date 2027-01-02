"""Build the return permutation directly from the raw field. Words in execution order."""
import struct,sys,math
from pathlib import Path
from collections import Counter
from itertools import product
def data(raw):
    Y=struct.unpack('<8192Q',raw);live=[s for s in range(1024) if any(y!=s<<48 for y in Y[8*s:8*s+8])]
    ids=[8*s+a for s in live for a in range(8)]
    R=[]
    for i,y in enumerate(Y):
        j=y>>48&1023
        if j==i//8:R.append(i);continue
        match,=[k for k in range(j*8,j*8+8) if Y[k]>>48&1023==i//8]
        R.append(match)
    assert all(R[v]==i for i,v in enumerate(R))
    return Y,live,ids,R
def contour(ids,R,c=(1,2,3,4,5,6,7,0)):
    x=ids[0];order=[]
    while True:
        order.append(x);z=R[x];x=(z&~7)|c[z&7]
        if x==ids[0]:break
        assert len(order)<len(ids)
    assert sorted(order)==ids
    index={x:i for i,x in enumerate(order)}
    return order,[index[R[x]] for x in order]
def cycles(W):
    seen=set();ans=[]
    for j in range(len(W)):
        if j in seen:continue
        c=[]
        while j not in seen:c.append(j);seen.add(j);j=W[j]
        if len(c)>1:ans.append(c)
    return ans
def blocks(f):
    n=len(f)
    return [m for m in range(2,n) if n%m==0 and all((f[i]-f[i%m])%m==0 for i in range(m,n))]
def cert(R):
    n=len(R)
    for k in range(1,19):
        w=[(R[(R[j]+k)%n]-k)%n for j in range(n)]
        cs=cycles(w)
        m=math.lcm(*map(len,cs))
        for e in range(1,min(m,120)):
            if m%e:continue
            s=[c for c in cs if e%len(c)]
            if sum(map(len,s))>130:continue
            p={j:c[(i+e)%len(c)] for c in s for i,j in enumerate(c)}
            for d,cnt in Counter((x-y)%n for x in p for y in p).items():
                if cnt!=1:continue
                i=next(j for j in p if (j-d)%n in p)
                j=p[i];z=(p[(i-d)%n]+d)%n
                if math.gcd(n,i-j,i-z)==8:return k,e,d,i,j,z,len(p)
    return [0]*7

def main():
    from itertools import permutations
    Y,l,ids,r=data(Path(__file__).resolve().parents[1].joinpath('raw.bin').read_bytes())
    h=Counter()
    print("cycle,k,e,d,i,j,z,support,sign,rank")
    for perm in permutations(range(1,8)):
        a=(0,)+perm
        c=[a[(a.index(i)+1)%8] for i in range(8)]
        o,p=contour(ids,r,c)
        u=0
        for i,j in enumerate(p):
            assert i%8==j%8
            if j>i:u^=1<<(i%8)
        b={0}
        for i in range(8):
            v=(u<<i|u>>(8-i))&255
            b|={x^v for x in b}
        rank=len(b).bit_length()-1
        q=cert(p);h[rank,bool(q[0])]+=1
        print(''.join(map(str,a)),*q,u,rank,sep=',')
    print(h,file=sys.stderr)
if __name__=='__main__':main()
