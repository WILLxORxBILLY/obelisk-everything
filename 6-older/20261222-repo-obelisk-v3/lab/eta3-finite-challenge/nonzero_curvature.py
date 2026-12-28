"""Strong concavity of the exact-root 3-mode envelope on the entire 4-mode residual projection."""
from pathlib import Path
import runpy
from mpmath import iv


def check():
    z=runpy.run_path(str(Path(__file__).with_name('stationary.py')))
    r,y=z['Z'][:2]; H=z['H']; ff=z['fun']([H.diff(r,2),H.diff(r,y),H.diff(y,2)],iv)
    for i in range(8):
        for j in range(8):
            b=iv.mpf('.002')+iv.mpf('.012')*(i+iv.mpf([0,1]))/8
            w=iv.mpf('1.48')+iv.mpf('.02')*(j+iv.mpf([0,1]))/8
            a,c,d=ff(b,w,*z['box'][2:]);assert a<-32 and abs(c)<4 and d<-10
    print('64 boxes: Hessian <= -6 I. Exact value and gradient zero at stationary root, so H <= -3 ||(b,y)-(r*,y*)||².')


if __name__=='__main__':check()
