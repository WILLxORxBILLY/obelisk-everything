"""A single advance bit fakes every perfect correlation of the button experiment."""
from math import log2
from ground_trial import plan,pull,ticket
from bank import V,B
from collections import Counter

assert __debug__
allsettings=set(range(14))
def solve(J):
    # First 112 bits are Alice's bytes. Other bits are Bob's raw sign table.
    basis={}
    for j in sorted(J):
        for slot,x,m,b in plan['alice'][j]['table']:
            row=(m<<(8*j))^(1<<(112+256*slot+x))
            while row:
                k=row.bit_length()-1
                if k not in basis:
                    basis[k]=row,b
                    break
                u,v=basis[k]
                row^=u
                b^=v
            if not row and b:return None
    a=0
    for k in sorted(basis):
        row,b=basis[k]
        a|=(b^((a&row).bit_count()&1))<<k
    return a

def test():
    assert all(solve(allsettings-{j}) is None for j in allsettings)
    charts=[{0,1},allsettings-{0,1}]
    for color,J in enumerate(charts):
        a=solve(J)
        assert a is not None
        print('color',color,'Alice static bytes',[(i,(a>>(8*i))&255) for i in sorted(J)])
        for j in sorted(J):
            row=plan['alice'][j]
            byte=(a>>(8*j))&255
            for r,(s,x,m,b) in enumerate(row['table']):
                raw=(a>>(112+256*s+x))&1
                assert raw==b^((byte&m).bit_count()&1)
                for w in ['','a','c','aa','ca','c'*12]:
                    t=ticket(w,j,r)
                    v=(0,6)
                    for ch in reversed(t['word']):v=pull[v]['ac'.index(ch)]
                    u,y=v
                    result=((a>>(112+256*u+y%256))&1)^(y//256)
                    assert result==t['flip']^((byte&m).bit_count()&1)
            # Two shared random grade labels add b(t,x) to every
            # prediction. Uniform independent nibble shifts are sufficient.
            for s,basis in enumerate(row['basis']):
                lifts=[sum(B(t,x)<<i for i,x in enumerate(basis)) for t in V]
                assert Counter(lifts)=={v:16 for v in range(16)}
                for slot,x,m,b in row['table']:
                    if slot!=s:continue
                    assert all(((lifts[t]&(m>>(4*s))).bit_count()&1)==B(t,x) for t in V)
    print('all 14 deletions impossible, 2+12 pass, 420 predictions, 28 uniform nibble laws')
    print('advance message entropy bits',log2(7)-6*log2(6)/7)
if __name__=='__main__':test()
