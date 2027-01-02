import itertools
P=lambda X:sum(X)%2
S=[(A,B) for A in itertools.product((0,1),repeat=4) for B in itertools.product((0,1),repeat=4) if (A[0]+A[2]+B[0]+B[1])%2==P(A)*P(B)]
flat=[A+B for A,B in S]
dele=[len({f[:i]+f[i+1:] for f in flat}) for i in range(8)]
def adaptive(A,B):
    reads=list(A)+[B[0],B[2]]
    if P(A)==0: b3=B[3]; b1=(A[0]+A[2]+B[0])%2; return (A,(B[0],b1,B[2],b3)),7
    else: b1=B[1]; b3=None
    # P(A)=1: (1) gives A0+A2+B0+B1 = P(B) = B0+B1+B2+B3, so B3 = A0+A2+B2
    b3=(A[0]+A[2]+B[2])%2; return (A,(B[0],b1,B[2],b3)),7
ad_ok=all(adaptive(A,B)[0]==(A,B) for A,B in S)
print("attainable panels:",len(S),"| answers left after deleting each position:",dele,"| adaptive 7-answer protocol recovers every panel:",ad_ok)
