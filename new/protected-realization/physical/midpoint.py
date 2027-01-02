"""Eight calibrated half-time stops, no measurements or postselection."""
from aperture import *
from sympy import Matrix,eye,sqrt,zeros,simplify
def emit():
    gray=[0,1,3,2,6,7,5,4,0]
    for g,h in zip(gray,gray[1:]):
        yield ('CX',3,2)
        yield ('stop',1)
        yield ('CX',3,2)
        yield ('CZ',3,(g^h).bit_length()-1)
        yield ('Z',3)
def check():
    # Compute all signed paths in Z[c,s], reduce via exact radicals at the end.
    j=pauli(12,8,0)
    z=[I]
    for op in emit():
        if op[0]=='stop':
            z=[np.zeros_like(I),*z]
            z=[z[i+1]+j@z[i] for i in range(len(z)-1)]+[j@z[-1]]
        else:z=[gate(op)@v for v in z]
    c2=(2+sqrt(2))/4
    s2=(2-sqrt(2))/4
    for x in range(16):
        for y in range(16):
            a=sum(int(r[y,x])*c2**((8-i)//2)*s2**(i//2)*(sqrt(2)/4 if i%2 else 1) for i,r in enumerate(z))
            assert simplify(a)==int(x==y)*(-1)**int(x&7==7)
    print('midpoint 16 x 16 CCZ tensor I; 8 stops, 16 CX, 8 CZ, 8 Z')
if __name__=='__main__':
    check()
    Path(sys.argv[1]).write_text(json.dumps(list(emit()))+'\n')
