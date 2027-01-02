"""Step 108. Python standard library only. Agent-written, Dec 28, 2026.
A rule reads a made thing [u, v] as W(u) + W(v) + b(meaning u, meaning v). Step 106: of the order it reads the sign or nothing. What is left is a function f on charge
planes {p, r, p + r}. A function c of the meaning ("names") adds c(p) + c(r) + c(p + r) to f, and changes no comparison of two things with one meaning.
(a) f singles out nothing: after every turn by a charged item it is the same, up to names. How many bits beyond names?
(b) The turn carries firing to firing: [[p, a], [r, a]] is answered as [p, r], for p, r, a each other to the other two. How many bits beyond names?
Every type of frame is run: k pairs, of the two kinds (step 98), with silent members, all uncharged or half of them charged; (a) up to six independent items, (b) up to eight."""
import itertools
def ins(D,v):
    while v:
        h=v.bit_length()-1
        if h in D: v^=D[h]
        else: D[h]=v; return True
    return False
def frame(n,E,Q):
    row=[0]*n
    for i,j in E: row[i]^=1<<j; row[j]^=1<<i
    Bv=[0]*(1<<n); q=[0]*(1<<n)
    for v in range(1,1<<n): i=v.bit_length()-1; r=v^(1<<i); Bv[v]=Bv[r]^row[i]; q[v]=q[r]^Q[i]^(Bv[r]>>i&1)
    B=lambda a,b: bin(Bv[a]&b).count('1')&1
    ch=[v for v in range(1,1<<n) if q[v]]; pl=sorted({tuple(sorted((p,r,p^r))) for p in ch for r in ch if B(p,r)}); ix={P:i for i,P in enumerate(pl)}
    return B,Bv,q,ch,pl,ix
def pieces(ch,B):
    left=set(ch); n=0
    while left:
        st=[left.pop()]; had=0
        while st:
            p=st.pop()
            for r in [r for r in left if B(p,r)]: left.discard(r); st.append(r); had=1
        n+=had
    return n
def names(ch,pl,ix):
    C={}
    for a in ch: ins(C,sum(1<<i for i,P in enumerate(pl) if a in P))
    return C
def singles_none(ch,pl,ix,B,C):
    C=dict(C)
    for h in sorted(C):
        for k in C:
            if k!=h and C[k]>>h&1: C[k]^=C[h]
    piv=sum(1<<h for h in C)
    def red(v):
        x=v&piv
        while x: v^=C[x.bit_length()-1]; x=v&piv
        return v
    perm=[[ix[tuple(sorted((v^a if B(v,a) else v) for v in P))] for P in pl] for a in ch]; m=len(pl); D={}; rk=0
    for i in range(m): rk+=ins(D,sum(red((1<<i)^(1<<g[i]))<<(j*m) for j,g in enumerate(perm)))
    return m-rk-len(C)
def carries(ch,pl,ix,B,C):
    at=lambda p,r: ix[tuple(sorted((p,r,p^r)))]; Z={}
    for a in ch:
        O=[p for p in ch if B(p,a)]
        for p in O:
            for r in O:
                if p<r and B(p,r) and p^r!=a: ins(Z,(1<<at(p,r))^(1<<at(p^a,r^a))^(1<<at(p,a))^(1<<at(r,a)))
    return len(pl)-len(Z)-len(C)
def types(n):
    """every frame on n independent items in which something fires, one for each type"""
    for k in range(1,n//2+1):
        s=n-2*k; E=[(2*i,2*i+1) for i in range(k)]
        for last in ((1,1),(0,0)):
            Q=[1,1]*(k-1)+list(last)
            if k==1 and last==(0,0): Q=[0,0]
            yield f'{k} pair(s), '+('all bare' if last==(1,1) else 'one with a meaning singled out')+f', {s} silent item(s), uncharged',n,E,Q+[0]*s
        if s: yield f'{k} pair(s), {s} silent item(s), one charged',n,E,[1,1]*k+[0]*(s-1)+[1]
if __name__=='__main__':
    tot=[0,0]
    for n in range(2,9):
        for name,n_,E,Q in types(n):
            B,Bv,q,ch,pl,ix=frame(n_,E,Q)
            if not pl: continue
            C=names(ch,pl,ix); s=sum(1 for u in range(1<<n) if Bv[u]==0 and not q[u]).bit_length()-1; k=pieces(ch,B); b=carries(ch,pl,ix,B,C); assert b==0; tot[1]+=1; line=f'{name}: {len(ch)} charged, linked pieces {k}, independent silent uncharged members {s};'
            if n<=6: a=singles_none(ch,pl,ix,B,C); assert a==k*(s+s*(s-1)//2+s*(s-1)*(s-2)//6); tot[0]+=1; line+=f' (a) extra bits {a};'
            print(line+f' (b) extra bits {b}')
    print(f'(a) in all {tot[0]} types of up to six independent items: with d independent silent uncharged members, d + d(d-1)/2 + d(d-1)(d-2)/6 extra bits in each linked piece (1, 3, 7, 14 for d = 1 to 4)')
    print(f'(b) in all {tot[1]} types of up to eight independent items: no extra bit')
