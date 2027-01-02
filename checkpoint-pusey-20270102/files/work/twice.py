import itertools, numpy as np
I=np.eye(2,dtype=complex);X=np.array([[0,1],[1,0]],complex);Z=np.diag([1,-1]).astype(complex);Y=1j*X@Z
P={'I':I,'X':X,'Y':Y,'Z':Z}; k=lambda s:P[s] if len(s)==1 else np.kron(P[s[0]],k(s[1:]))
eq=np.allclose
W=[''.join(w) for w in itertools.product('IXYZ',repeat=2)][1:]; M={w:k(w) for w in W}
U=lambda A:(np.eye(4)+1j*A)/2**.5
cj=lambda G,A:G@A@G.conj().T
other=lambda a,b:not eq(M[a]@M[b],M[b]@M[a])
same=lambda G,H:all(eq(cj(G,M[w]),cj(H,M[w])) for w in W)   # equal as actions on words
print('twice = the flip by the actor:',all(eq(cj(U(M[a])@U(M[a]),M[x]),(-1 if other(a,x) else 1)*M[x]) for a in W for x in W))
print('four times = nothing:',all(same(np.linalg.matrix_power(U(M[a]),4),np.eye(4)) for a in W))
name_exact=name_sign=braid=n=0; bad=0
lab=lambda A:next(w for w in W if eq(M[w],A) or eq(M[w],-A))
for a in W:
    for b in W:
        G=U(M[a]);H=U(M[b]); c=cj(G,M[b]); L=G@H@G.conj().T
        name_sign+=same(L,U(c)); name_exact+=same(L,U(M[lab(c)])); n+=1
        if other(a,b): braid+=same(G@H@G,H@G@H); bad+=1
print(f'name law U_a U_b U_a^-1 = U_(T_a b): with signed names {name_sign}/{n}, with these unsigned names {name_exact}/{n}')
print(f'braid law for other pairs: {braid}/{bad}')
# every choice of orientation e(b)=+-1 for the three one-cell actors: can the unsigned name law be exact?
u=lambda A:(I+1j*A)/2**.5; ax='XYZ'
def ok(e):
    act={a:u(e[a]*P[a]) for a in ax}
    for a in ax:
        for b in ax:
            c=cj(act[a],P[b]); l=next(w for w in ax if eq(P[w],c) or eq(P[w],-c))
            if not all(eq(cj(act[a]@act[b]@act[a].conj().T,P[w]),cj(act[l],P[w])) for w in ax): return False
    return True
print('one cell: orientation choices with an exact unsigned name law:',sum(ok(dict(zip(ax,e))) for e in itertools.product((1,-1),repeat=3)),'of 8')
# the sign read off after each repetition
g=Z;seq=[]
for _ in range(8):
    seq.append(0 if any(eq(g,P[w]) for w in ax) else 1); g=cj(u(X),g)
print('sign of the word under the repeated turn:',seq)
