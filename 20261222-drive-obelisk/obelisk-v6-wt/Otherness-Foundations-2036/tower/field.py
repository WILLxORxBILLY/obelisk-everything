"""GF(16) as GF(2)[t]/(t^4+t+1). Bit i gives coefficient of t^i."""
def mul(x,y):
    r=0
    for _ in range(4):
        if y&1:r ^= x
        x=(x<<1)^(19 if x&8 else 0)
        y>>=1
    return r

def trace(x):
    r=0
    for _ in range(4):
        r^=x
        x=mul(x,x)
    return r

def dual(e):
    return [next(y for y in range(1,16) if all(trace(mul(y,z))==int(i==j)
             for j,z in enumerate(e))) for i in range(4)]

OMEGA=6
E=[1,OMEGA,2,mul(2,OMEGA)]
F=dual(E)
if __name__=='__main__':print('omega, E, F',OMEGA,E,F)
