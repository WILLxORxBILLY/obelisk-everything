"""Finite decision trees. A branch entry encodes one scalar column or a leaf."""
import json, itertools, struct, hashlib
from functools import cache
from pathlib import Path
from split import axes,dot,coord,frames
from math import comb

def cube(F,x,y,z):
    return dot(coord(F,x)&coord(F,y),coord(F,z))

def bases(L,F=()):
    if len(F)==8:
        yield F
        return
    for i,a in enumerate(L):
        yield from bases([b for b in L[i+1:] if not dot(a,b)],F+(a,))

@cache
def eight():
    A=list(bases([x for x in range(256) if dot(x,x)]))
    assert len(A)==frames(8)
    # Build the 35 independent quotient columns first.
    B=list(itertools.combinations(axes(7),3))
    R=[sum(cube(f,*q)<<j for j,f in enumerate(A)) for q in B]
    Q=[]; C=[]; seen=set()
    for i in range(10000):
        q=list(v&127 for v in hashlib.sha256(str(i).encode()).digest()[:3])
        a=0
        for t,r in zip(B,R):
            if sum(all(x&y for x,y in zip(p,q)) for p in itertools.permutations(t))%2:a^=r
        if a and a not in seen:
            seen.add(a);Q.append(q);C.append(a)
            if len(Q)>=512:break
    return A,Q,C

def children(S,c):
    a,b,d=S
    return ((a&~c)|(b&c),(b&~c)|(d&c),d&~c),((a&c)|(b&~c),(b&c)|(d&~c),d&c)

def shape(S):return tuple(x.bit_count() for x in S)
def weight(s,k):
    a,b,d=s
    return a+(1+k)*b+(1+k*(k+1)//2)*d

@cache
def viable(a,b,d,k):
    if weight((a,b,d),k)>1<<k:return False
    if a+b+d<=1 or not (b+d) or k>=11:return True
    h=1<<(k-1)
    for l in sorted(range(d+1),key=lambda x:abs(2*x-d)):
        for j in sorted(range(b+1),key=lambda x:abs(2*x-b)):
            p=weight((b-j,j+d-l,l),k-1);q=weight((j,b-j+l,d-l),k-1)
            for i in range(max(0,a+q-h),min(a,h-p)+1):
                if viable(i+b-j,j+d-l,l,k-1) and viable(a-i+j,b-j+l,d-l,k-1):return True
    return False

def build(T,k):
    A,Q,C=eight()
    tree=bytearray(2*(2<<k))

    stats=[0,0,0]
    def visit(S,h,i):
        m=S[0]|S[1]|S[2]
        if not m&(m-1):
            struct.pack_into('<h',tree,2*i,-m.bit_length()-1)
            return True
        target=weight(shape(S),h)
        best=[]
        for j,c in enumerate(C):
            stats[0]+=1
            P,R=children(S,c)
            p=shape(P)
            w=weight(p,h-1)
            gap=abs(2*w-target)
            if max(w,target-w)>1<<(h-1):continue
            if h<=11 and (not viable(*p,h-1) or not viable(*shape(R),h-1)):continue
            best.append((gap,j,P,R))
            if gap<=1 or (j>=31 and len(best)>=3):break
        for gap,j,P,R in sorted(best):
            if visit(P,h-1,2*i) and visit(R,h-1,2*i+1):
                struct.pack_into('<h',tree,2*i,j)
                return True
            stats[1]+=1
        stats[2]+=1
        return False
    S=[0]*3;S[T]=(1<<len(A))-1
    assert visit(tuple(S),k,1),stats
    print('rank 8 construction',T,k,stats,flush=True)
    return tree
def run8(tree,ask):
    A,Q=json.loads(Path("data/menu.json").read_bytes());i=1
    while True:
        j=struct.unpack_from('<h',tree,2*i)[0]
        if j<0:
            assert j<-1
            return list(A[-2-j])
        x,y,z=Q[j]
        i=2*i+(ask(x,y,z)^dot(x&y,z))

def run6(T,ask):
    d=json.loads(Path('source/small.json').read_bytes())['six']
    def query(a):
        x,y,z=d['masks'][str(a)]
        return ask(x,y,z)^dot(x&y,z)
    if T==2:
        j=w=0
        while 'stop' not in (a:=d['nodes'][j]):
            v=a['mask'];j,p=a['next'][query(v)^dot(w,v)];w^=p
        assert a['stop']==0
    else:
        L=d['one'] if T else [1,2,4,8,16]
        out=[query(a) for a in L]
        w,=[i for i in range(32) if sum(dot(i,a)^b for a,b in zip(L,out))<=T]
    return d['frames'][str(w)]
if __name__=='__main__':
    for t,k in enumerate([13,17,20]):
        b=build(t,k)
        Path('data/t%d.bin'%t).write_bytes(b)
