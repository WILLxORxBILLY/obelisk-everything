"""Return 30. Exact integer and rational CP audit. No floating point tests."""
import sys,json
from fractions import Fraction as Q
from pathlib import Path
import numpy as np
sys.path[:0]=['../28','../29']
from cells import even,A,O,C,E,turn,slots,L,D
def main():
    n=135
    I=np.eye(n,dtype=np.int64)
    J=np.ones_like(I)
    R=36*I-9*C+4
    assert np.array_equal(R@R,108*R) and R.trace()==50*108
    assert not (D@R).any() and (L.T@L@R==896*R).all()
    # Normalized Gram R/40. Measurement matrix R**2 /4320. Exact inverse V/189.
    Q0=R**2
    V=516*I-J-3*C
    assert (Q0@V==4320*189*I).all() and (Q0.sum(1)==4320).all()
    assert V.min()==-4 and (V.sum(1)==189).all()
    signs=1-2*A[np.ix_(even,O)]
    assert (signs.sum(0)==-9).all()
    assert (Q0@signs==1620*signs-180).all()
    for i in E:
        p=[even.index(turn(i,x)) for x in even]
        assert np.array_equal(R[np.ix_(p,p)],R)
    # Three probabilities out of 225. First columns on a fixed detector.
    b=np.array([[1,1],[104,119],[120,105]])
    true=b[:,(signs[:,0]+1)//2]
    raw=true@V
    # Secondary response also out of 225, measured via the same tight frame.
    avg=true.sum(1)//n
    assert (n*avg==true.sum(1)).all()
    q=Q(1,5)
    new=3*avg[:,None]+40*(b-avg[:,None]) # divide by 3
    assert new.min()>0 and (new.sum(0)==675).all()
    margins=[]
    for i,out in enumerate(raw):
        margin=(1-q)*int(out.min())/50-4*int(true[i].max())*q*Q(27,10)
        assert margin>0
        margins.append(str(margin/Q(189*225)))
    assert (raw.sum(0)==189*225).all()
    reset=(4*32*J+Q0) # 4*4320/135 per entry
    for j in range(3):
        # traces of prepared matrices against all second measurements
        emit=new[j,(signs+1)//2]
        second=b[j,(signs+1)//2]
        assert (reset@emit==5*4320*3*second).all()
        for i in range(3):
            z=V@(true[i,:,None]*second)
            assert z.min()>0 and (Q0@z==4320*189*true[i,:,None]*second).all()
    assert not np.array_equal(Q0@true.T,4320*true.T)
    assert np.min(3*avg[:,None]+80*(b-avg[:,None]))<0
    # A concrete negative if the diagonal padding is omitted.
    # At q=1 the return reprepare candidate is sum V_jx P_x. Test against R e_k
    # orthogonalized to R e_j, with scale 40.
    j,k=0,1
    u=40*R[k]-R[k,j]*R[j]
    assert u[j]==0 and (V[j]@(u*u))<0
    data=dict(even=even,odd=O,rows=A[E].T[E].tolist(),anchor=slots,
              comparison=A[E].tolist(),first=b.tolist(),second=new.tolist(),margin=margins,
              raw=[[int(z.min()),int(z.max())] for z in raw],
              negative=int(V[j]@(u*u)))
    Path('data/carrier.json').write_text(json.dumps(data,separators=(',',':'))+'\n')
    print('Rank 50. Three positive branches. 145800 two-output probabilities. Padding and inversion controls.')
    print('First record numerator range',data['raw'],'terminal over 675',new.tolist(),'PSD margins',margins)
if __name__=='__main__':main()
