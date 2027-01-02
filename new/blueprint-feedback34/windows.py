"""Generate independent local checks and a jointly writable complement by kernel extension."""
from bridge import *
def mul(a,b):
    z=0
    for j in range(3):
        if b&1:z^=a
        a=(a<<1)^(11 if a&4 else 0);b>>=1
    return z
def spread8():
    return [[x+(mul(a,x)<<3) for x in range(1,8)] for a in range(8)]+[[i<<3 for i in range(1,8)]]
def spread4():
    def tau(x):return sum(([0,2,3,1][(x>>i)&3])<<i for i in range(0,6,2))
    return [list(t) for t in sorted({tuple(sorted([x,tau(x),tau(tau(x))])) for x in range(1,64)})]
def take(B,x,y):
    while x:
        j=x.bit_length()-1
        if j not in B:B[j]=(x,y);return None
        u,v=B[j];x^=u;y^=v
    return y
def kernel(H):
    B={};K=[]
    for i,h in enumerate(H):
        z=take(B,h,1<<i)
        if z is not None:K.append(z)
    return K
def rank(u):
    b={}
    for x in u:take(b,x,0)
    return len(b)
def groups(G,dims,common):
    H=sum(G,[]);m=len(H)
    assert len(set(H))==m and 0 not in H
    basis=[];off=0
    for group,d in zip(G,dims,strict=True):
        k=kernel(group)
        assert len(k)>=d,(group,d)
        basis += [x<<off for x in k[:d]];off+=len(group)
    b={}
    for e in basis:assert take(b,e,1) is None
    for e in kernel(H):
        if len(basis)==sum(dims)+common:break
        if take(b,e,1) is None:basis.append(e)
    assert len(basis)==sum(dims)+common and all(syndrome(H,x)==0 for x in basis)
    basis=basis[sum(dims):]+basis[:sum(dims)]
    b={}
    for j,x in enumerate(basis):assert take(b,x,1<<j) is None
    for i in range(m):take(b,1<<i,0)
    D=matrix(m,len(basis),lambda x:take(b,x,0))
    A=[pack((c>>i)&1 for c in basis) for i in range(m)]
    assert all(linear(D,c)==1<<i for i,c in enumerate(basis))
    off=0;j=0
    for g,d in zip(G,dims):
        assert all(not ((mask>>common)&~(((1<<d)-1)<<j)) for mask in A[off:off+len(g)])
        off+=len(g);j+=d
    return dict(H=H,send=A,recv=D,counts=list(map(len,G)),private=dims,common=common)
def openloop(L):
    if L==2:
        H,A,D=frame()
        return dict(H=H,send=A,recv=D,counts=[6,22],private=[3,3],common=17)
    if L==3:
        u=list(range(2,8));v=[8,9,16,17,24,25]
        return groups([u,v,[i for i in range(1,32) if i not in u+v]],[3]*3,17)
    assert 4<=L<=8
    blocks=[s[:6] for s in spread8()[:L]]
    m=max(6*L,23+3*L)
    blocks[-1]+=[x for x in range(1,64) if x not in sum(blocks,[])][:m-6*L]
    return groups(blocks,[3]*L,17)
def feedback(R):
    if R==1:return openloop(8)
    if R==2:G=[s[:5 if i==0 else 6] for i,s in enumerate(spread8()[:8])];D=[2]+[3]*7
    if R==3:G=[s[:5] for s in spread8()];D=[2]*9
    if R==4:G=[s[:3 if i==0 else 5] for i,s in enumerate(spread8())];D=[1]+[2]*8
    if R==8:G=[[]]+spread4()[:13];D=[0]+[1]*13
    return groups(G,D,17+(R-1).bit_length())
def symbol(R,x,z):
    g=(8+R-1)//R
    return z%g if z//g==x//g else g
def main():
    views=json.loads((out/"generated/views.json").read_text())
    assert len(set(sum(spread8(),[])))==63 and len(set(sum(spread4(),[])))==63
    a={L:openloop(L) for L in range(2,9)}
    g={r:feedback(r) for r in [1,2,3,4,8]}
    for L,U in a.items():
        m=len(U['H'])
        assert m>=6*L and 2**m >= (m+1)*2**(17+3*L)
        assert m==6*L or 2**(m-1)<m*2**(17+3*L)
        print('L',L,'blocks',U['counts'],'total',m,'rank',len(U['recv']),'check rank',rank(U['H']))
    for R,U in g.items():
        q=(8+R-1)//R
        for x,z in itertools.product(range(8),repeat=2):
            h=min(q,8-x//q*q)
            ix=z-x//q*q
            local=ix if 0<=ix<h else h
            cls=views[str(h)][local]
            assert cls==local and symbol(R,x,z)==(cls if cls<h else q)
            assert (symbol(R,x,z)==x%q)==(x==z)
            assert x//q<R and symbol(R,x,z)<1<<U['private'][-1]
        print('retained',R,'blocks',U['counts'],'total',len(U['H']),'payload',len(U['recv']))
    save('generated/windows.json',dict(blind=a,carry=g))
if __name__=='__main__':main()
