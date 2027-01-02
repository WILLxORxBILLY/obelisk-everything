import itertools, sys
sys.path.insert(0,'../64-phase')
exec(open('../64-phase/gen10.py').read().split('# ---------- Model Braid')[0])
# H: triangle of contacts on parents x=0,y=1,z=2, all other
C=anti(3); res={}
for s in itertools.product((1,-1),repeat=6):
    a0,b0,a1,b1,a2,b2=s
    U={'0':contact(0,a0,1,b0),'1':contact(1,a1,2,b1),'2':contact(0,a2,2,b2)}
    w1,w2='0102','2010'
    assert act(w1,U,C,3)==act(w2,U,C,3)
    W1,W2=word(w1,U,C),word(w2,U,C)
    lam=0 if key(W1)==key(W2) else 1 if key(W1)==key(neg(W2)) else None
    hol=(-a0*b0)*(-a1*b1)*(-a2*b2)   # candidate
    h2=a0*b0*a1*b1*a2*b2
    loop=act('012012',U,C,3)==act('',U,C,3)
    res.setdefault((hol,loop),set()).add(lam)
print(res)
out={}
for s in itertools.product((1,-1),repeat=6):
    a0,b0,a1,b1,a2,b2=s
    U={'0':contact(0,a0,1,b0),'1':contact(1,a1,2,b1),'2':contact(0,a2,2,b2)}
    hol=(-a0*b0)*(-a1*b1)*(-a2*b2)
    idA=act('',U,C,3)
    for L in ('012','021','102'):
        k=next(k for k in range(1,13) if act(L*k,U,C,3)==idA)
        out.setdefault((hol,L),set()).add(k)
print(out)
