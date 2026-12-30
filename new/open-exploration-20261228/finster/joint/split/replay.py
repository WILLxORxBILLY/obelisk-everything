"""Exact rational verifier for Report 22. Only the Python standard library is needed."""
import hashlib,json
from pathlib import Path
from fractions import Fraction as F
from itertools import product

class Ledger:
    def __init__(self):
        self.boxes=self.cells=self.btests=self.atests=0
        self.bmin=self.amin=F(1)
        self.output=[]

    @staticmethod
    def cap(A):
        return min(F(23,40)*(A-1),F(49,20)+A/8)

    def check(self,node,low,high,left,right):
        # A in [low,high], s/cap(A) in [left,right].
        if node[0]=='A':
            _,m,x,y=node
            m=F(m)
            assert low<m<high
            self.check(x,low,m,left,right)
            self.check(y,m,high,left,right)
            return
        if node[0]=='s':
            _,m,x,y=node
            m=F(m)
            assert left<m<right
            self.check(x,low,high,left,m)
            self.check(y,low,high,m,right)
            return
        assert not low<F(121,18)<high
        l,h,L,H,proof=node
        assert list(map(F,[l,h,L,H]))==[low,high,left,right]
        D,dual,X,mixes=proof
        assert all(type(y)==int for y in [D,*dual,X]) and D>0 and X>0 and len(mixes)>0
        p,q,r,t,u=(F(y,D) for y in dual)
        assert r<=0
        self.boxes+=1
        n=len(mixes)
        self.cells+=n
        step=F(X,10000*n)
        amin=bmin=F(1)
        for A,intercept in [(low,t),(high,u)]:
            top=self.cap(A)
            for s in (left*top,right*top):
                assert (n*step)**2>=2*(A+1-s)
                a=p*2*(A+1-s)/5+q*3*s/5+r*56*s/125+intercept-F(47,50)
                assert a>0
                amin=min(a,amin)
                self.atests+=1
            U=right*top
            for i,row in enumerate(mixes):
                assert all(type(v)==int and v>=0 for v in row) and sum(row)==D
                P,Q,R,O=(F(v,D) for v in row)
                for w,d in [(F(0),F(0)),(U,F(0)),(U,U)]:
                    def polynomial(x):
                        h=(1+x)**2
                        B=2*w-F(283,200)*d
                        value=(P*7*h/50+Q*(18*(h+B)-11*A)/50
                            +R*(57*(1+x*x)+86*x-43*A+50*B)/100
                            +O*(1+x*x-43*A/50+2*w))
                        return value-p*x*x-q*w-r*d-intercept
                    a=polynomial(i*step)
                    c=polynomial((i+1)*step)
                    b=2*polynomial((i+F(1,2))*step)-(a+c)/2
                    assert min(a,b,c)>0
                    bmin=min(a,b,c,bmin)
                    self.btests+=3
        self.bmin=min(self.bmin,bmin)
        self.amin=min(self.amin,amin)
        self.output.append([low,high,left,right,n,bmin,amin])

if __name__=='__main__':
    if not __debug__: raise RuntimeError('Do not disable assertions')
    path=Path(__file__).resolve().parent
    blob=(path/'joint.json').read_bytes()
    print('joint.json sha256',hashlib.sha256(blob).hexdigest())
    cert=Ledger()
    cert.check(json.loads(blob),F(7,5),F(18),F(0),F(1))
    print('complete [7/5,18] x [0,1]',cert.boxes,'rectangles',cert.cells,'x intervals')
    print(cert.btests,'Bernstein coefficients checked. Least slack',cert.bmin)
    print(cert.atests,'average constraints checked. Least slack',cert.amin)
    assert cert.bmin+cert.amin>F(1,10**6)
    print('Certified excess > 1/1000000 under the two cap restrictions.')
    csv='Amin,Amax,ratioMin,ratioMax,xIntervals,leastBernstein,leastAverage\n'
    csv+=''.join(','.join(map(str,row))+'\n' for row in cert.output)
    (path/'ledger.csv').write_text(csv)
