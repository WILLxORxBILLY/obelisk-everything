"""Compile the orbit form, the public addresses and all F18 actors. Standard library."""
from pathlib import Path
import json,os,sys
os.chdir(Path(__file__).resolve().parent)
if not __debug__:raise RuntimeError("Enable assertions")

def bit(x):return x.bit_count()&1
def unit(d):return [1<<j for j in range(d)]
def selected(x):
    while x:
        yield (x&-x).bit_length()-1
        x&=x-1
def linear(cols,x):
    v=0
    for j in selected(x):v^=cols[j]
    return v
def trans(cols,n):
    out=[0]*n
    for i,c in enumerate(cols):
        for j in selected(c):out[j]|=1<<i
    return out
def basis(cols):
    out={}
    for j,x in enumerate(cols):
        c=1<<j
        while x:
            i=x.bit_length()-1
            if i not in out:
                out[i]=(x,c);break
            y,m=out[i];x^=y;c^=m
    return out
def rank(cols):return len(basis(cols))
def express(b,x):
    v=0
    while x:
        y,c=b[x.bit_length()-1];x^=y;v^=c
    return v
def inverse(cols):
    b=basis(cols)
    return [express(b,x) for x in unit(len(cols))]
def change(H,cols):
    transpose=trans(cols,len(H))
    return [linear(transpose,linear(H,c)) for c in cols]
def alternating(H):
    assert trans(H,len(H))==H and all(not(x>>j&1) for j,x in enumerate(H))

def tail(q):
    # A tree on q-1 actors and one extra input adjacent to its last leaf.
    if not q:return [],[]
    G=[0]*q
    def link(i,j):G[i]|=1<<j;G[j]|=1<<i
    for j in range(1,q-1,2):
        link(j-1,j);link(j-1,j+1)
    link(q-2,q-1)
    assert rank(G)==q
    def advance(v):
        for j,g in enumerate(G[:-1]):
            if bit(v&g):v^=1<<j
        return v
    L=[];v=1<<(q-1)
    for _ in range(q):
        L.append(v);v^=advance(v)
    L.reverse()
    assert not v and rank(L)==q
    H=change(G,L);actors=inverse(L)[:-1]
    assert change(H,actors)==[x&((1<<(q-1))-1) for x in G[:-1]]
    return H,actors

def compile_step(k,r,q,store=False,compact=False):
    # The column coordinate i is the ith forward difference.
    assert r>=k+1 and 0<=q<=r and q%2==0
    t=r-q;h0,T=tail(q)
    H=[0]*t+[x<<t for x in h0]
    alternating(H)
    U=[x^(x>>1) for x in unit(r)]
    assert rank(H)==q and change(H,U)==H
    beta=H.copy();beta[0]^=1<<(r-1);beta[-1]^=1
    # beta now holds the required private form on the difference coordinates.
    K=[1<<(r-1)]+unit(k);private=[]
    for v in beta:
        if v and rank(private+[v])>len(private):private.append(v)
    gramsize=len(private)
    for v in unit(r):
        if rank(K+private+[v])>rank(K+private):private.append(v)
    if compact:
        assert q==2 and store
        # Half-difference is one at both residues. Their parities differ.
        a=8; b=9 if text[9]!=text[8] else 265
        diff=jets[a]^jets[b]
        assert bit(diff&1) and bit(diff>>t&1)
        private=[1|(1<<t)]+[(1<<j)^(((diff>>j)&1)<<t) for j in range(k,r) if j!=t]
        assert all(not bit(v&diff) for v in private) and rank(private+K)==r
    h=len(private)
    assert h==(r-k+1 if q==0 else r-2 if q==r else max(r-k,q))
    assert gramsize==(2 if not q else q if q<r else r-2)
    # Physical storage has h basis elements. B on them pulls back to beta.
    pcols=trans(private,r)
    right=basis(pcols)
    R=change(beta,[express(right,x) for x in unit(h)])
    assert change(R,pcols)==beta
    alternating(R)
    if not store:return h,gramsize
    assert k==9
    # 0..11 are public leaves, 12 the hub. 13..(12+h) are private.
    # A bank of dual listeners to those leaves and private coordinates follows.
    d=13+h
    B=[1<<12]*12+[4095]+[v<<13 for v in R]
    B=[x^(1<<(d+i)) if i!=12 else x for i,x in enumerate(B)]
    B+=[x if j!=12 else 0 for j,x in enumerate(unit(d))]
    # The unused listener position at the hub is kept zero in every actor.
    alternating(B)
    def raw(v,address=0):
        c=v>>(r-1)
        b=sum(bit(v&sum(1<<u for u in range(j+1) if not u&~j))<<j for j in range(9))
        x=(b>>1&63)|((b>>7)<<10)
        x|=((address*c^x^(x>>3))&7)<<6
        x|=(bit(x)^(v&1))<<9
        return x|(c<<12)|(linear(pcols,v)<<13)
    E=[raw(v) for v in unit(r)]
    assert rank(E)==r and change(B,E)==H
    # Dual readouts use address-independent leaves and total parity.
    rows=trans(E,d)
    coords=[4095,*unit(6),1024,2048,*[1<<(13+i) for i in range(h)]]
    tests=basis([linear(rows,c) for c in coords])
    word=[]
    for i in range(min(t,r-1)):
        a=E[i];b=linear(coords,express(tests,1<<(i+1)))<<d
        assert not bit(a&linear(B,b))
        word.extend([b,b^a])
    word.extend(linear(E,a<<t) for a in T)
    assert len(word)==rank(word)==2*(r-1)-max(0,q-1)
    ops=[(a,linear(B,a)) for a in word]
    def run(x,steps):
        for a,b in steps:
            if bit(b&x):x^=a
        return x
    for i,v in enumerate(E):assert run(v,ops)==linear(E,U[i])
    offsets=[raw(1<<(r-1),j)^E[-1] for j in range(8)]
    assert all(not bit(b&o) for a,b in ops for o in offsets)
    # Each of the individual pulses changes some starting case on the span.
    prefix=list(E)
    for a,b in ops:
        assert any(bit(b&x) for x in prefix)
        prefix=[x^(a if bit(b&x) else 0) for x in prefix]
    assert prefix==[linear(E,x) for x in U]
    x=raw(theta);back=ops[::-1];states=[]
    for j in range(512):
        assert x==raw(jets[j])
        states.append(x)
        assert bit(x&4095)==int(text[j])
        x=run(x,ops)
        assert run(x,back)==states[-1]
    assert x==states[0]
    assert rank(states)==r and rank([v>>13 for v in states])==h
    all_words=set()
    for a,o in enumerate(offsets):
        for j,v in enumerate(states):
            w=(v^o)&4095
            assert (w^(w>>3)^(w>>6))&7==a and bit(w)==int(text[j])
            all_words.add(w)
    assert len(all_words)==4096
    unique=len({v>>13 for v in states})
    if compact:assert unique==382
    print('q',q,'private labels',unique,'private',h,'private Gram',gramsize,'turns',len(ops),'inputs',len(all_words),'undo yes')
    return dict(q=q,h=h,compact=compact,privateRank=gramsize,privateForm=list(map(hex,R)),
                actors=list(map(hex,word)),starts=[hex(states[0]^o) for o in offsets])

def main():
    global text,theta,jets
    text=Path("winner.txt").read_text().strip()
    x=int(text[::-1],2);jets=[0]*512
    for j in range(265):
        for i in range(512):jets[i]|=(x>>i&1)<<j
        x^=(x>>1)|((x&1)<<511)
    theta=jets[0]
    assert not x and rank(jets)==265
    for k,r in [(1,2),(2,3),(3,7),(4,12),(5,21),(6,38)]:
        for q in range(0,r+1,2):compile_step(k,r,q)
    print('Every form size at optimum through k=6')
    result=[compile_step(9,265,q,True) for q in (0,2,128,256,264)]
    result.append(compile_step(9,265,2,True,True))
    content=json.dumps(result,separators=(',',':'))+'\n'
    p=Path('actors.json')
    if '--build' in sys.argv:p.write_text(content)
    assert content==p.read_text()
    print('PASS')
if __name__=='__main__':main()
