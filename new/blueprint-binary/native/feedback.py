"""Legal rows of the divisor-three subnetwork, before routing the free outputs."""
from pathlib import Path

HERE = Path(__file__).resolve().parent
FIELDS = 'unit W E M L B H J A linkBit isRoot Y Z U low carry midBit high top N1 N0 D'
CIRCUIT = """
# W names the disjoint test component. B is the layer. A is the actual letter.
# E M L = node. 000 is the root, 001 feeds back, 010 has no wired output.
# W=0 receives three unit wires, W=1 receives four. H J = source copy.
read linkBit = other(B,A)
read isRoot = change(other(unit,E),other(unit,L))
read Y = change(isRoot,linkBit)
read Z = change(isRoot,other(unit,linkBit))
# Feedback copies precede the unit wires in the incoming list at the root.
read U = other(unit,W)
read low = other(L,U)
read carry = change(L,U)
read midBit = other(carry,W)
read high = other(M,midBit)
read top = change(M,midBit)
read N1 = change(E,top)
read N0 = other(change(E,high),change(other(unit,E),H))
read D = other(change(E,low),change(other(unit,E),J))
prove force(E,1,linkBit,0)
prove force(linkBit,1,isRoot,1)
prove force(W,0,N1,0)
refute covers([W,A,Y,Z,N1,N0],[E,M,L,B,H,J])
prove covers([W,A,Y,Z,N1,N0,D],[E,M,L,B,H,J])
prove covers([W,E,M,L,B,A],[Y,Z])
refute covers([W,E,M,L,B,A],D)
"""


def rows():
    for w in range(2):
        t=3+w
        a=b=1
        while (a,b)!=((b+t+1)//2,(a+1)//2):
            a,b=(b+t+1)//2,(a+1)//2
        assert (a,b)==(2+w,1+w) and 3*b==3+3*w
        for s in [0,1,*range(4,4+t)]:
            for layer in [0,1]:
                for c in range(a if s==0 else b if s==1 else 1):
                    for linkBit in range(2 if s==0 else 1):
                        target=1+linkBit if s==0 else 0
                        k=c if s<4 else s-4+b
                        z=(s%4)+b
                        yield (1,w,s//4,s//2%2,s%2,layer,c//2,c%2,layer^linkBit,
                               linkBit,int(s==0),target//2,target%2,1-w,z%2,
                               (s%2)*(1-w),int(w or (s%2)),z//2%2,z//4,k//4,k//2%2,k%2)


def program():
    cols=list(zip(*rows()))
    cases=','.join('v'+str(i) for i in range(len(cols[0])))
    reads=['read '+name+' = ['+','.join(map(str,col))+']' for name,col in zip(FIELDS.split()[:9],cols)]
    return 'model Feedback { case ['+cases+'] }\n'+'\n'.join(reads)+'\n'+CIRCUIT


if __name__=='__main__':
    print(program(),end='')
