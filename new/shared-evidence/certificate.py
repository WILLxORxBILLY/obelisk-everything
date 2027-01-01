"""Exact residual costs. Occurrence identifiers are supplied by the test boundary."""
from slices import *
import struct
def debit(T,profile,shared):
    return tuple(min(T+1,n+sum(v[i] for v in shared.values())) for i,n in enumerate(profile))
def join(t,a,b):
    if a is None or b is None:return None
    x,A=a;y,B=b
    if any(A[i]!=B[i] for i in A.keys()&B.keys()):return None
    c=tuple(min(t+1,p+q) for p,q in zip(x,y))
    C=A|B
    return None if min(debit(t,c,C))>t else (c,C)
def claims():
    T=1
    x=(0,0)
    A=(x,{5:(1,0)})
    assert join(T,A,A)==A
    assert join(T,A,(x,{5:(0,1)})) is None
    assert debit(T,x,{5:(1,0),7:(1,0)})==(2,0)
    # Two shared slots; distinguishable issued responses have distinct debit vectors here.
    ST=[]
    for a,b in itertools.product(range(3),repeat=2):
        D={i:((1,0) if k==1 else (0,1)) for i,k in enumerate([a,b]) if k}
        for v in itertools.product(range(3),repeat=2):
            if min(debit(T,v,D))<=T:ST.append((v,D))
    def key(s):
        if not s:return None
        return (debit(T,*s),tuple(sorted(s[1].items())))
    for a,b,c in itertools.product(ST,repeat=3):
        assert key(join(T,join(T,a,b),c))==key(join(T,a,join(T,b,c)))
    # Test all feasible private profiles, arbitrary replays, compulsory slots.
    def answer(a,b):
        s=join(T,a,b)
        return None if not s or len(s[1])!=2 else tuple(i for i,n in enumerate(debit(T,*s)) if n<=T)
    extensions=ST+[None]
    assert len(set(tuple(answer(a,b) for b in extensions) for a in extensions))==len(set(map(key,extensions)))
    print('tiny merge raw states, semantic states incl refusal',len(ST)+1,len(set(map(key,extensions))))
def chart(r):
    if r==6:
        a=json.loads((LIB/'source/small.json').read_text())['six']
        return [a['frames'][str(i)] for i in range(32)],a
    return json.loads((LIB/'data/menu.json').read_bytes())
def census(r,T):
    # Each level is a separate contract. Stopped paths do not need a next query.
    A,Q=chart(r)
    if r==8:
        tree=(LIB/f'data/t{T}.bin').read_bytes()
    else:
        L=Q['one'] if T else axes(5)
    @cache
    def column(x,y,z):
        return pack(cube(f,x,y,z) for f in A)
    depth=([5,9,12] if r==6 else [13,17,20])[T]
    profiles=[set() for _ in range(depth+1)]
    counts=[0]*(depth+1);leaves=counts.copy();used=set()
    def visit(p,j,h,S):
        m=total(S)
        if not m:return
        counts[p]+=1
        # Collision-free encoding: explicit plane and frame index of every survivor.
        if m.bit_count()>18:
            key=b'P'+b''.join(v.to_bytes(len(A)//8,'little') for v in S)
        else:
            key=b'S'+b''.join((i+5000*k).to_bytes(2,'little') for k,w in enumerate(S) for i in bits(w))
        profiles[p].add(key)
        if r==8:
            code=struct.unpack_from('<h',tree,2*j)[0]
            leaf=code<0
            if leaf:assert code<=-2 and m==1<<(-2-code)
            else:q=Q[code]
        elif T==2:
            node=Q['nodes'][j];leaf='stop' in node
            if leaf:assert m==1<<h
            else:v=node['mask'];q=Q['masks'][str(v)]
        else:
            leaf=p==len(L)
            if not leaf:q=Q['masks'][str(L[p])]
        if leaf:
            assert not m&(m-1);leaves[p]+=1
            return
        col=column(*q)
        used.add(tuple(q))
        for answer in (0,1):
            agreement=col if answer else ~col
            U=tuple((a&agreement)|((S[i-1]&~agreement) if i else 0) for i,a in enumerate(S))
            if r==8:
                k=2*j+(answer^dot(q[0]&q[1],q[2]));l=0
            elif T==2:
                k,a=node['next'][answer^dot(q[0]&q[1],q[2])^dot(h,v)];l=h^a
            else:k=l=0
            visit(p+1,k,l,U)
    visit(0,int(r==8),0,((1<<len(A))-1,)+(0,)*T)
    assert leaves[-1]>0
    states=list(map(len,profiles))
    print('rank, flips, peak classes, peak bits, reached leaves',r,T,max(states),(max(states)-1).bit_length(),sum(leaves))
    return dict(r=r,t=T,states=states,prefixes=counts,terminal=leaves,triples=len(used))
if __name__=='__main__':
    claims()
    D=[census(r,t) for r in (6,8) for t in range(3)]
    Path('data/profiles.json').write_text(json.dumps(D,indent=1)+'\n')
