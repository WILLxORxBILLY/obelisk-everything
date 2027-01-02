"""Cleared powers of sqrt(2). Fock bit j is mode j, first endpoint 2j."""
import sys,pathlib
sys.path.insert(0,str(pathlib.Path(__file__).parent.resolve()))
from inject import apply,add,Counter,mul,dagger,inj
def ket(x):return Counter({(x,0):1})
def phase(v,p):return add(apply((0,p%4),v))
def proj(v,i,j,t): # I + (-1)^t (-i gamma_i gamma_j)
    return add(v,apply(mul((1<<i,3+2*t),(1<<j,0)),v))
def norm(v):return sum(n*n for n in v.values())
def turn(v,i,j,neg):
    return add(v,apply(mul((1<<i,2*neg),(1<<j,0)),v))
def xor_join():
    even=odd=0
    for t in range(16):
        table=[]
        for a in range(2):
            for b in range(2):
                v=ket(a*15+b*240)
                for j in range(4):v=proj(v,2*j+1,8+2*j,(t>>j)&1)
                assert norm(v)==16
                table.append(v)
        flip=(85,0)
        parity=t.bit_count()%2
        if parity:
            odd+=1
            assert table[0]!=table[3]
            # Physical frame update uses an extra spectator endpoint for odd tags.
            # In the full ket include a blank spectator mode j=8.
        else:even+=1
        # Outer pairs have occupations t. Correct them.
        for j in range(4):
            assert not proj(table[0],2*j,9+2*j,1-((t>>j)&1))
        K=(sum(((t>>j)&1)<<(2*j) for j in range(4)) | (parity<<16),0)
        table=[add(apply(K,v)) for v in table]
        a,b,c,d=table
        assert a==phase(d,2*parity) and c==phase(b,2*parity)
        assert c==phase(add(apply(flip,a)),2*parity)
        for j in range(4):assert not proj(a,2*j,9+2*j,1)
        for i in range(2):
            for k in range(2):
                v=add(a,phase(b,2*k),phase(c,2*i),phase(d,2*(i+k)))
                assert norm(v)==(128 if i^k==parity else 0)
                if v:
                    assert add(apply(flip,v))==phase(v,2*(i^parity))
    print('XOR fusion: 16 tags x 4 occupations,',even,'even tags preserve both signs,',odd,'odd tags corrected with spectator and output phase')
def compare():
    good=0
    L=sum(1<<(4+2*j)for j in range(4))
    for t in range(16):
        good_branch=False
        for x in range(4):
            a=ket(x)
            v=add(a,apply((L,0),a))
            assert v==add(a,ket(x+60))
            for j in range(4):v=proj(v,j,4+2*j,(t>>j)&1)
            for j in range(4):v=turn(v,j,5+2*j,(t>>j)&1)
            # 2^4 * 4 * sqrt(2) / sqrt(8) = 32
            parity=(x.bit_count()+t.bit_count())%2
            assert v==(Counter({(x,0):32}) if parity else Counter())
            if v:good+=1;good_branch=True
            if parity:
                v=apply((1|(1<<5),0),v)
                assert v!=Counter({(x,0):32})
        assert good_branch
    print('return: 64 basis/record pairs,',good,'nonzero, common +32, all wrong-exchange controls rejected')
def local():
    for r in range(2):
        v=add(ket(r*2),ket(1+2*(1-r)))
        assert not proj(v,1,2,1)
        for h in range(2):
            w=ket(h+2*(r^h))
            F=(5,0)
            assert apply(dagger(F),apply(F,w))==w
            assert {x for x,p in apply(F,w)}=={3^(h+2*(r^h))}
            q=ket(h*3+12*(r^h))
            if r:q=apply((5<<4,2*(r^h)),q)
            assert q==ket(15*h)
    # complete sign on a discarded x via -iL0L1, -iL2L3, whose product is -L*
    for j in range(4):
        u=ket(0);v=ket(15)
        for k in range(2):
            u=proj(u,4*k,4*k+2,(j>>k)&1)
            v=proj(v,4*k,4*k+2,(j>>k)&1)
        assert v==phase(u,2*(1+j.bit_count()))
    print('both parity frames, inverse flips, Bell repair and destructive sign read')
if __name__=='__main__':
    local();xor_join();compare()
    for k in (4,6):
        for s in (0,1):inj(k,s)
