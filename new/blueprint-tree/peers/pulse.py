def hit(a,x):return ((((a&5)<<1)|((a&10)>>1))&x).bit_count()%2
def turn(a,x):return x^a if hit(a,x) else x
def shortest(k,bound=10):
    palette=[3,5,8]
    m=2**k
    S=bytes([1,2]*m)
    T=S[:-2]+b'\x02\x01'
    ops={str(j):[j]*2*m for j in palette}
    ops.update({a:[1+((i>>j)&1) for i in range(m) for _ in range(2)] for j,a in enumerate('xy'[:k])})
    def move(s,p):return bytes(turn(a,x) for x,a in zip(s,ops[p]))
    A,B={S:''},{T:''}
    a,b=[S],[T]
    for t in range(1,25):
        aa=[]
        for s in a:
            for p in ops:
                x=move(s,p)
                if x in A or len(set(x))>bound:continue
                A[x]=A[s]+p
                if x in B:
                    return A[x]+B[x][::-1] if t%2 else B[x]+A[x][::-1]
                aa.append(x)
        a,b=b,aa;A,B=B,A

from itertools import product
from functools import lru_cache
import json
from pathlib import Path

fixed={str(i):i for i in [3,5,8]}
pins='xyzuvwrs'
def actor(k,n):return fixed[k] if k in fixed else 1+(n>>pins.index(k)&1)
def walk(n,x,w):
    for k in w:x=turn(actor(k,n),x)
    return x

# K5. Products in execution order.
I=bytes(range(5))
def pair(i,j):return bytes(j if a==i else i if a==j else a for a in I)
def mul(p,q):return bytes(q[i] for i in p)
def inv(p):return bytes(p.index(i) for i in I)
def comm(p,q):return mul(mul(p,q),mul(inv(p),inv(q)))
@lru_cache(None)
def objects():
    edges=[1,3,5,8]
    label={}
    for i in range(4):
        x=0
        for j in range(i+1,5):
            x^=edges[j-1]
            label[i,j]=x
    assert len(set(label.values()))==10
    for ij,a in label.items():
        for kl,b in label.items():
            c=pair(*ij)
            assert turn(a,b)==label[tuple(sorted(c[i] for i in kl))]
    return {v:pair(*k) for k,v in label.items()}
def perm(w,n):
    M=objects()
    p=I
    for k in w:p=mul(p,M[actor(k,n)])
    return p
def single():
    base='x5x5'
    q=perm(base,1)
    assert perm(base,0)==I
    G={I:''}
    queue=[I]
    for p in queue:
        for i,k in enumerate('358',1):
            v=mul(p,pair(i,i+1))
            if v not in G:
                G[v]=G[p]+k
                queue.append(v)
    assert len(G)==24
    D={I:''}
    for p,w in G.items():
        t=mul(mul(p,q),inv(p))
        s=w+base+w[::-1]
        for v,r in [(t,s),(inv(t),s[::-1])]:
            if v not in D or len(D[v])>len(r):D[v]=r
    while True:
        n=0
        for (a,u),(b,v) in product(list(D.items()),repeat=2):
            c=mul(a,b)
            if c not in D or len(D[c])>len(u)+len(v):
                D[c]=u+v
                n+=1
        if not n:break
    assert len(D)==60
    assert all(perm(w,0)==I and perm(w,1)==p for p,w in D.items())
    return D
@lru_cache(None)
def instructions():
    D=single()
    pairs={p:[] for p in D}
    for a,b in product(D,repeat=2):pairs[comm(a,b)].append((a,b))
    assert all(pairs.values())
    return D,pairs
@lru_cache(None)
def conjunction(p,k):
    D,W=instructions()
    if p==I:return ''
    if k==1:return D[p]
    i=k//2
    u,v=min(((conjunction(a,i),conjunction(b,k-i)) for a,b in W[p]),key=lambda r:sum(map(len,r)))
    v=v.translate(str.maketrans(pins[:k-i],pins[i:k]))
    return u+v+u[::-1]+v[::-1]
@lru_cache(None)
def toggle(k):
    if k<=2:return shortest(k)
    return conjunction(mul(pair(1,2),pair(3,4)),k)

def word_eval(word,n,w):
    mask=(1<<(1<<n))-1
    const={k:[mask if (x>>i)&1 else 0 for i in range(4)] for k,x in fixed.items()}
    inp=[sum(((i>>r)&1)<<i for i in range(1<<n)) for r in range(n)]
    L=[[v^mask,v,0,0] for v in inp]
    for target,ctrl in word:
        assert target not in ctrl and len(set(ctrl))==len(ctrl)
        pattern=mask
        for i in ctrl:pattern&=L[i][1]
        e=L[target][1]^pattern
        for k in w[len(ctrl)]:
            a=const[k] if k in const else L[ctrl[pins.index(k)]]
            x=L[target]
            g=(x[0]&a[1])^(x[1]&a[0])^(x[2]&a[3])^(x[3]&a[2])
            L[target]=[t^(u&g) for t,u in zip(x,a)]
        assert L[target]==[e^mask,e,0,0]
    return [sum((v[1]>>i&1)<<r for r,v in enumerate(L)) for i in range(1<<n)]
def chart():
    T=Path('../../operational/packet/winner.txt').read_text().strip()
    return [sum(int(T[(j+i)%512])<<i for i in range(9)) for j in range(512)]
def packet():
    import sys
    sys.path.insert(0,'../../operational/packet')
    from packet import coefficients
    Q=chart()
    assert sorted(Q)==list(range(512))
    S=coefficients([q&1 for q in Q],Q)
    circ=[(0,[i+1 for i in range(8) if j>>i&1]) for j in S]
    for i in range(8):circ.extend([(i,[i+1]),(i+1,[i]),(i,[i+1])])
    assert len(circ)==159
    return circ
if __name__=='__main__':
    w={i:toggle(i) for i in range(9)}
    assert [len(w[i]) for i in range(3)]==[1,14,17]
    assert all(walk(n,t,z)==(3-t if n==(1<<i)-1 else t)
        for i,z in w.items() for n in range(1<<i) for t in [1,2])
    circ=packet()
    F=word_eval(circ,9,w)
    R=word_eval(circ[::-1],9,{i:p[::-1] for i,p in w.items()})
    Q=chart()
    assert [F[q] for q in Q]==Q[1:]+Q[:1] and [R[q] for q in Q]==Q[-1:]+Q[:-1]
    cost=sum(len(w[len(c)]) for _,c in circ)
    print('Templates',list(map(len,w.values())),'packet turns',cost)
    print('Shortest words',w[0],w[1],w[2])
    data=dict(names=fixed,words=w,circuit=circ,turns=cost)
    Path('program.json').write_text(json.dumps(data,separators=(',',':'))+'\n')
