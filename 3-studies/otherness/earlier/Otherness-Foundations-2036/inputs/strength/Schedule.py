"""Exact lower-bound checks for the Strength Schedule Theorem. Python 3.9+, stdlib."""
from fractions import Fraction as F

N, R = 255, 175927
# Each row gives inclusive lower endpoints in thousandths in order j=2,...,8.
# None means no interval asserted. Zero includes every positive floor up to the top.
CASES = [
    (1, 10, F(1,9), [75]),
    (1, 12, F(1,5), [165,152,125]),
    (1, 12, F(1,7), [None,None,None,60]),
    (1, 14, F(1,3), [None,333,313,266,140]),
    (1, 16, F(1), [703,699,689,669,617,423,0]),
    (2, 8, F(1), [491,483,464,421,295,0,0]),
]

def excluded(x,y,s,rho,f):
    """No row with B > rho can have the floor f by the two-budget bound."""
    assert x <= y and 0 <= rho <= 1
    if x <= s*rho*rho:
        return True
    need=(N-s)*f
    if rho*rho*y <= x:
        return (need+s*rho)**2 >= x*y
    assert y > s
    return need**2 >= (x-s*rho*rho)*(y-s)

def check():
    count=intervals=special=0
    # Tests at lower endpoints suffice by monotonicity in the required floor.
    for c,G,top,bounds in CASES:
        for j,milli in enumerate(bounds,2):
            if milli is None:
                continue
            f=F(milli,1000)
            assert 0 <= f <= top
            lam=F(1,2**j-1)+(F(1,1378) if j<8 else 0)
            s=1/lam
            before=count
            for g in range(2,G):
                trials=G*R//g
                for a in range(1,g//2+1):
                    x=min(N,2**(c*a)-1)
                    y=min(N,2**(c*(g-a))-1)
                    rho=F(R-2,trials)
                    if not excluded(x,y,s,rho,f):
                        assert (G,c,j,g,a,f)==(14,1,3,13,6,F(333,1000))
                        rho=F(941,1000)
                        assert excluded(x,y,s,rho,f)
                        assert f <= F(1,3)
                        p=(rho-f)/(1-f)
                        assert trials*(p+(1-p)*f/2)+f <= R-2
                        print('triple bound',trials,'rows, expected clean count at most',
                              trials*(p+(1-p)*f/2)+f,'<',R-2)
                        special+=1
                    count+=1
            intervals+=1
            print('c',c,'j',j,'floor',f,'through',top,'width',G,'checks',count-before)
    assert special==1
    print('PASS',intervals,'certified intervals,',count,'smaller splits including',special,'triple bound')

if __name__=='__main__':
    check()
