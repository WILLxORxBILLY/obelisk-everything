"""Exhaustive two-cell comparison with a list of all nonsingular alternating forms.
For each form use Pauli phases and label sign consistency, without sorting words.
"""
from frontier import *
def check():
    U=universe(2);assert len(U)==15 and not universe(1)
    good=bytearray(1<<15)
    forms=0
    for k in range(64):
        if rank(matrix(k,4))<4:continue
        forms+=1
        f=coordinates(matrix(k,4))
        possible=sum(1<<i for i,(a,b,c) in enumerate(U) if not (phase(f(a),f(b))&1))
        encoded=[(line_mask(t)<<1)|(phase(f(t[0]),f(t[1]))>>1) for t in U]
        s=possible
        while True:
            if 0 not in reduce_rows(encoded[i] for i in bits(s))[0]:good[s]=1
            if not s:break
            s=(s-1)&possible
    bad=Counter();edges=0
    for s,ok in enumerate(good):
        if not ok and all(good[s^(1<<i)] for i in bits(s)):bad[count(s)]+=1
        L=[U[i] for i in bits(s)]
        basis,eq,_=rows_for(L,4)
        reps,_=affine(eq,2)
        assert bool(reps)==bool(ok)
        for i in bits(32767^s):
            h,_=query(L,basis,U[i])
            assert any(not parity(h&k) for k in reps)==bool(good[s|(1<<i)])
            edges+=1
    assert bad=={6:10,10:6}
    print('Two cells',forms,'forms,',sum(good),'affordable of',len(good),'sets,',edges,'additions checked, minimal failures',dict(bad))
if __name__=='__main__':
    assert __debug__
    check()
