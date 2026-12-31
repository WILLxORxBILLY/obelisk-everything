"""Exact symbolic isometries and a complete repeated-letter dilation."""
import sympy as s
from sympy import sqrt,Rational as Q,eye,zeros
from echo import save
def listed(A):return [[str(z)for z in row]for row in A.tolist()]
def eq(A,B):assert (A-B).applyfunc(s.simplify)==zeros(*A.shape)
def optimum():
    D=eye(8);a=sqrt(3)/2;t=Q(1,2)
    A,B,P,Q0=[D[:,i:i+2] for i in range(0,8,2)]
    x,y,z=eye(3).columnspace()
    def side(A,B,P,x,y):
        r=[]
        for j,h in enumerate([1,-1]):
            U=A[:,j]*(a*x+h*t*z).T
            U+=((B[:,0]+B[:,1])/sqrt(2)+h*P[:,0])*y.T/sqrt(2)
            U+=((B[:,0]-B[:,1])/sqrt(2)+h*P[:,1])*(-h*t*x+a*z).T/sqrt(2)
            r.append(U.applyfunc(s.simplify))
        return r
    V=[side(A,B,P,x,y),side(B,A,Q0,y,x)]
    E=s.diag(Q(1,3),Q(1,3),Q(2,3),Q(2,3),0,0,1,1)
    Z=[]
    for i,pair in enumerate(V):
        U=s.Matrix.hstack(*pair);eq(U.T*U,eye(6))
        for r in pair:eq(r.T*(E if not i else D-E)*r,eye(3)/3)
        Z.append((pair[0]+pair[1])/sqrt(2))
    eq(Z[0].T*Z[1],a*eye(3))
    K=(Z[0]+Z[1]).T*(Z[0]+Z[1])/8
    eq(K,(2+sqrt(3))*eye(3)/8)
    game=zeros(8);w=Q(16,25)
    for i,pair in enumerate(V):
        low,high=(A,B) if i==0 else (B,A)
        for j,T in enumerate(pair):
            line=low[:,j]
            G=T*T.T
            # In each high/private pair G has half-diagonal and half-cross terms.
            hv=high*high.T
            J=eye(8)+(sqrt(1-w)-1)*hv
            effect=w*line*line.T+J*(G-line*line.T)*J
            eq(T.T*effect*T,w*eye(3))
            game+=effect
    eq(game,eye(8))
    print('Four-name adversarial interrupt, complete POVM and 16/25 on each payload')
    for L in (1,2):
        d=15+8*L;M=eye(d);b0=M[:,:3];last=M[:,-12:]
        # A cyclic shift of successive 6-frames, identity on the complement.
        def cycle(frames):
            U=M.copy()
            for f,g in zip(frames,frames[1:]+frames[:1]):U+=(g-f)*f.T
            U=U.applyfunc(s.simplify)
            eq(U.T*U,M)
            for f,g in zip(frames,frames[1:]+frames[:1]):eq(U*f,g)
            return U
        gates=[]
        for i,pair in enumerate(V):
            frames=[M[:,k:k+8]*s.Matrix.hstack(*pair) for k in range(3,d-12,8)]
            frames.append(last[:,6*i:6*(i+1)])
            U=cycle(frames)
            gates.append(U)
            for j in range(2):
                C=cycle([b0,frames[0][:,3*j:3*j+3]])
                gates.append(C)
                word=C*b0
                for k in range(L):word=U*word
                eq(word,last[:,6*i+3*j:6*i+3*j+3])
        levels=[0]*3+sum(([k+1]*8 for k in range(L)),[])+[L+1]*12
        for U in gates+[M]:
            assert all(levels[i]<=levels[j]+1 for i,j in U.todok())
        print('Exact full gates for L',L,'D',d,'payload basis and failure filtration verified')
    return dict(isometries=[[listed(r) for r in pair] for pair in V],
                effect=listed(E),returnBlocks=[listed(s.Matrix.hstack(*pair).T) for pair in V],
                overlap=str(a),survival=str((2+sqrt(3))/8))
if __name__=='__main__':save('extremal',optimum())
