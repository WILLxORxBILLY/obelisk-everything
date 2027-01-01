"""Integer-only lower price from cut inequalities, no enumeration of words."""
import json,math
def run(M):
    assert M>=12 and M%4==0
    A=0;hits=0
    # Before each boundary A is a bound on its exterior S.
    for h in range(M-3,7,-1):
        m=M-h;n=(m-1)//2*2
        A=max(A,(3*(m-2)**2+1)//2)
        g=2*m-1
        base=2*n*(n-1)-2*n*h-2*M-A
        if base>0:
            # Each chosen even b gives a valid bound, hence any maximum is valid.
            a=max(2,math.isqrt(h//2)*2)
            for b in (a,2*a,4*a,8*a,16*a):
                q=(n+b-1)//b
                g=max(g,-((2*(n+M)*q-base)//(2*b+3*h+2)))
        hits+=g>2*m-1
        A+=g
    A=max(A,(3*(M-9)**2+1)//2)
    w=2*M*M-12*M+13
    assert A<=w
    return [M,(3*(M-9)**2+1)//2,A,w,hits]
if __name__=='__main__':print(json.dumps([run(2**k)for k in range(5,21)]))
