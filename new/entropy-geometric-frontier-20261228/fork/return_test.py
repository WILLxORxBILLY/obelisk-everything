"""Audit the existing return expression and both statistics of its single output."""
from pathlib import Path
from fractions import Fraction as F
from itertools import product
import sys
if not __debug__: raise RuntimeError('Enable assertions')
root=Path(__file__).resolve().parent
examples=['ReturnRead']
src=(root.parent/'native'/'Return.obl').read_text()
def build():
    return src+'''
# Specialize v=1, observe both u settings. Compare the two readings.
read idle = flipped
read active = other(other(one,bothSplit),flipped)
read fixed = other(one,other(idle,active))
read aligned = change(other(one,other(a,c)),other(one,other(b,d)))
prove force(zero,0,other(fixed,bothSplit),0)
prove force(aligned,1,other(fixed,ab),0)
prove force(aligned,1,other(active,other(one,ab)),0)
prove force(fixed,1,active,0)
refute covers([answer,u,v],[bothSplit])
refute derive([active],bothSplit)
prove derive([idle,active],bothSplit)
refute covers([fixed],[ab])
prove force(fixed,0,ab,"free")
'''
def verify(name,v):
    assert (root/(name+'.obl')).read_text()==build()
    results={}
    for i,(a,b,c,d,u,w) in enumerate(product([0,1],repeat=6)):
        assert [v[k][i] for k in 'abcduv']==[a,b,c,d,u,w]
        results[a,b,c,d,u,w]=(-1)**v['answer'][i]
        assert v['fixed'][i]==((a!=b) and (c!=d))
        if (a,b)==(c,d):assert v['active'][i]==(a==b)
    print('Endpoint laws from the actual answer column')
    # Product law of the two records and the two independent conditional pairs.
    for name,law in [('packet',[(F(269,294),F(1)),(F(17,294),F(-1)),(F(8,294),F(0))]),
                     ('midnight',[(F(1,2),F(0)),(F(1,2),F(1))]),
                     ('upper',[(F(3,5),F(5,7)),(F(2,5),F(-5,7))]),
                     ('cone',[(F(1,2),F(1)),(F(1,2),F(-1))])]:
        U=sum(p*(1-x*x) for p,x in law)
        d=sum(p*x for p,x in law)
        M=Z=0
        for p,x in law:
            zrow=0
            for q,y in law:
                m=z=0
                for (a,b,c,h,u,w),sign in results.items():
                    mass=(1+(-1)**a*x)*(1+(-1)**b*x)*(1+(-1)**c*y)*(1+(-1)**h*y)/64
                    m+=sign*mass
                    z+=sign*2*w*mass
                assert m==F(1,2)-(x-y)**2/4 and z==(1-x*x)*(1-y*y)/4
                M+=p*q*m
                Z+=p*q*z
                zrow+=q*z
            assert zrow==(1-x*x)*U/4
            if name=='packet':assert 4*zrow/U==int(x==0)
        print(name,'M Z',M,Z,'shell residual',1024*Z-9*M**4)
        assert 2*M==d*d+U and 4*Z==U*U
        assert (1024*Z==9*M**4)==(64*U==3*(d*d+U)**2)
if __name__=='__main__':
    if sys.argv[1:]==['--write']:(root/'ReturnRead.obl').write_text(build())
    assert (root/'ReturnRead.obl').read_text()==build()
