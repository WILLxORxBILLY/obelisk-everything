"""Exact four-turn price and synthesis from a validated two-call switch tape."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'bank24'))
from four import *
sys.path.insert(0,str(Path(__file__).resolve().parent))
from colors import coloring
from math import prod as multiply

# Sign-preserving retraction. Choose the coordinates on the section first.
star=(0,5,13,12,14,10)
pi=list(range(16))
outside=iter((0,5,12,14,10))
for z in range(16):
    if z not in star:pi[z]=13 if cell['signs'][z] else next(outside)
assert [cell['signs'][i] for i in pi]==cell['signs']
def pull(f):return pack(f>>a&1 for a in pi)
def section(f):return pack(f>>a&1 for a in star)
V=Span([pull(f) for f in A]+B.cols)
assert len(V)==13 and all(B.reduce(u)[0]==0 for u in V.cols)
assert rank([section(u) for u in A])==4
assert section(F[0])==4 and len({x^y for x,y in combinations(star,2)})==15
align=[B.get(u)for u in V.cols]

def supports(C,r):return chain([()],subsets(C,r))
def pure_keys(C,r,d):
    for S in supports(C,r):
        for f in product(range(d),repeat=len(S)):yield S,f

def prices(path):
    C,R=scan(path)
    r=len(R);m=len(C);M=Counter(C);types=list(M)
    b=d=0
    for S in supports(types,r):
        w=multiply(M[types[i]]for i in S)<<(r-len(S))
        b+=w*13**len(S);d+=w*4**len(S)
    k,l=sorted(list(M.values())+[0],reverse=True)[:2]
    lo=k-1+int(l>=3)
    hi=int(k>1)+sum(max(0,n-2)for n in M.values())
    if r==2:
        assert len(M)==2
        hi=min(hi,k+(l+1)//2-2)
    if coloring(C,R,Span,pack) is not None:hi=k
    assert lo<=hi
    return b,d,b-1-4*m,lo,hi

def vv(vs,mask):
    out=0
    while mask:
        i=mask&-mask
        out^=vs[i.bit_length()-1]
        mask^=i
    return out

def kernel(cols):
    """Yield a basis of all coefficient relations. Each has a new leading bit."""
    piv={}
    for j,v in enumerate(cols):
        x=1<<j
        while v:
            i=v.bit_length()-1
            if i not in piv:
                piv[i]=v,x
                break
            y,z=piv[i];v^=y;x^=z
        else:yield x

def grow(P,Q,C,stats):
    # Retain only actual products whose residual inside C is new to the bank.
    X=Span(P);ops=[]
    def keep(i,j,v):
        if X.add(v):
            ops.append((i,j));return True
        return False
    while any(X.reduce(q)[0] for q in Q):
        if len(X)==len(C):raise AssertionError('baseline outside cap')
        s=len(X)
        # Cheap shortcut. These pairs alone need not give closure.
        for i,j in combinations(range(s),2):
            w=X.cols[i]&X.cols[j]
            if not C.reduce(w)[0]:keep(1<<i,1<<j,w)
        if len(X)>s:continue
        # For each first factor solve all legal second factors together.
        for i in range(1,1<<s):
            u=vv(X.cols,i)
            stats['kernel scans']+=1
            col=[u&v for v in X.cols]
            for j in kernel(C.reduce(w)[0] for w in col):
                keep(i,j,vv(col,j))
            if len(X)>s:break
        if len(X)==s:return X,None
    # Finish the entire demand inside C by the caller's quotient recurrence.
    return X,ops

def child_residues(X,C):
    # No table of future candidates. First try products of basis vectors.
    for i,j in combinations(X.cols,2):
        z=C.reduce(i&j)[0]
        if z:yield z
    for i in range(1,1<<len(X)):
        u=vv(X.cols,i)
        for j in range(1,i):
            if not (i&(i-1) or j&(j-1)):continue
            z=C.reduce(u&vv(X.cols,j))[0]
            if z:yield z

def synth(P,W,Q,budget,stats):
    # Explicit DFS stack, allowing repeated nodes to bound working space.
    def visit(C):
        stats['caps']+=1
        X,ops=grow(P,Q,C,stats)
        if ops is not None:return (C,X,ops)
        if len(C)<len(W)+budget:
            for z in child_residues(X,C):yield Span(C.cols+[z])
    stack=[visit(W)]
    while stack:
        try:stack.append(visit(next(stack[-1])))
        except StopIteration as e:
            if e.value is not None:return e.value
            stack.pop()
    return None

def data(C,R):
    """Truth vectors on the six actual cells, least significant digit at site 0."""
    m=len(C);r=len(R);N=6**m
    unit=(1<<N)-1
    local=[[pack(f>>(star[j//(6**i)%6])&1 for j in range(N))
            for f in A+[F[0]]] for i in range(m)]
    Q=[vv([t[-1]for t in local],row)for row in R]
    W=Span();P={}
    for S,f in pure_keys(C,r,4):
        v=reduce(int.__and__,(local[i][j] for i,j in zip(S,f)),unit)
        P[S,f]=v
        a=[v]
        for t in basis(R,S):
            q=vv([z[-1]for z in local],t)
            a+=[x&q for x in a]
        for w in a:assert W.add(w)
    return P,W,Q

def plan(path,force=False):
    C,R=scan(path)
    b,d,L,lo,hi=prices(path)
    stats={'kernel scans':0,'caps':0}
    if not force and lo==hi:return L+hi,None,stats
    P,W,Q=data(C,R)
    assert len(W)==d
    for t in range(0 if force else lo,hi+int(force)):
        result=synth(P.values(),W,Q,t,stats)
        if result is not None:
            cap,X,ops=result
            assert len(cap)==len(W)+t and t>=lo
            return L+t,(P,X,ops),stats
    assert not force
    return L+hi,None,stats

def diagonals(C,R):
    """Yield (site set, mask on r baseline rows) for an analytic upper bill."""
    groups=sorted(([i for i,u in enumerate(C) if u==v]for v in dict.fromkeys(C)),
                  key=len,reverse=True)
    special=coloring(C,R,Span,pack)
    if special is not None:
        yield from special
        return
    h=[pack(row>>g[0]&1 for row in R) for g in groups]
    if len(R)==2:
        # Positions labelled A, B, A+B. Disjoint recoveries per target.
        a,b=groups;k,l=len(a),len(b)
        if l==1:
            # With one B site use k direct A slots, then A+(A+B) to recover B.
            if k==1:
                yield [a[0]],h[0];yield [b[0]],h[1];return
        f=l//2
        slots=[[] for _ in range(k+(l+1)//2)]
        aa=list(range(k-f));bb=list(range(k-f,k));ab=list(range(k,len(slots)))
        # B gets f direct and ceil(l/2) pairs. A gets k-f direct, f pairs.
        for sites,jobs in ((a,[(j,)for j in aa]+list(zip(bb,ab))),
                           (b,[(j,)for j in bb]+list(zip(aa,ab)))):
            for i,J in zip(sites,jobs,strict=True):
                for j in J:slots[j].append(i)
        for J,u in zip(slots,[h[0]]*len(aa)+[h[1]]*len(bb)+[h[0]^h[1]]*len(ab)):
            yield J,u
        return
    many=[g[0]for g in groups if len(g)>=2]
    if many:yield many,(1<<len(R))-1
    for g,u in zip(groups,h):
        for i in g[2:]:yield [i],u
    for j,row in enumerate(R):
        yield [g[row>>g[0]&1] if len(g)>1 else g[0] for g in groups
               if len(g)>1 or row>>g[0]&1],1<<j

def emit(path,force=False):
    """Each operand is a bit mask on [unit, raw bits, earlier products]."""
    price,res,stats=plan(path,force)
    C,R=scan(path);m=len(C);r=len(R)
    gates=[]
    def gate(x,y):
        assert x and y and max(x,y).bit_length()<=1+4*m+len(gates)
        gates.append((x,y))
        return 1<<(4*m+len(gates))
    raw=[];local=[];alignV=[]
    for i in range(m):
        a=[1<<(1+4*i+j)for j in range(4)]
        raw.append(a)
        b=a.copy()
        for x,y in net:b.append(gate(vv(b,x),vv(b,y)))
        local.append(b)
        alignV.append([vv(b,k)for k in align])
    pure={((),()):1}
    for S in subsets(C,r):
        for f in product(range(13),repeat=len(S)):
            p=alignV[S[-1]][f[-1]]
            pure[S,f]=p if len(S)==1 else gate(pure[S[:-1],f[:-1]],p)
    def pairbit(i,j):
        return pure[(i,j),(4,7)] if i<j else pure[(j,i),(7,4)]
    # The retained original coordinates occupy slots 4 through 7.
    assert V.cols[4:8]==A
    if res is None:
        H=[0]*r
        for J,u in diagonals(C,R):
            assert len(set(C[i]for i in J))==len(J)>0
            t=gate(vv([raw[i][0]for i in J],(1<<len(J))-1),
                   vv([raw[i][3]for i in J],(1<<len(J))-1))
            for i,j in combinations(J,2):t^=pairbit(i,j)^pairbit(j,i)
            for i in J:t^=vv(local[i],c)
            for j in indices(u):H[j]^=t
    else:
        P,X,ops=res
        lifted=[pure[k]for k in P]
        for x,y in ops:lifted.append(gate(vv(lifted,x),vv(lifted,y)))
        _,W,Q=data(C,R)
        H=[vv(lifted,X.get(q))for q in Q]
    rows=Span(R);out=[]
    for S in supports(C,r):
        K=basis(R,S)
        h=[vv(H,rows.get(k))for k in K]
        for f in product(range(13),repeat=len(S)):
            words=[pure[S,f]]
            live=res is not None and all(j<4 for j in f)
            if live:values=[P[S,f]]
            if S:out.append(words[0])
            for t in range(1,1<<len(h)):
                b=t&(t-1);j=(t^b).bit_length()-1
                if live:
                    z=values[b]&vv(Q,rows.get(K[j]));values.append(z)
                    if X.add(z):lifted.append(gate(words[b],h[j]))
                    a=vv(lifted,X.get(z))
                elif not S and not b:a=h[j]
                else:a=gate(words[b],h[j])
                words.append(a);out.append(a)
    assert len(out)==prices(path)[0]-1 and len(gates)==price
    if res is not None:assert len(X)==len(W)+price-prices(path)[2]
    return gates,out,stats

def target(C,R,z):
    for S,f,K,t in codes(C,R):
        v=1
        for i,j in zip(S,f):v&=V.cols[j]>>z[i]&1
        for j in indices(t):v&=reduce(xor,(F[0]>>z[i]&1 for i in indices(K[j])))
        yield v

def run_cli(args):
    path=input()
    if args==['bounds']:print(*prices(path))
    elif args==['price']:print(plan(path)[0])
    elif args==['run']:
        try:z=ingest(path,input())
        except ValueError:print(0);return
        print('1'+''.join(map(str,target(*scan(path),z))))
    elif args==['compile']:
        G,Y,_=emit(path)
        print('raw',4*len(columns(path)),'products',len(G),'outputs',len(Y))
        for x,y in G:print('change',format(x,'x'),format(y,'x'))
        for a in Y:print('xor',format(a,'x'))
    else:raise ValueError('use bounds, price, compile or run')

if __name__=='__main__':run_cli(sys.argv[1:])
