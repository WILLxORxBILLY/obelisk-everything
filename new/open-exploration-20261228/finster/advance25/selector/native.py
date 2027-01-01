import tempfile,runpy
from pathlib import Path
from fractions import Fraction as F
assert __debug__
actors=runpy.run_path('../../../beal/Native.py')['actors']
check=runpy.run_path('../../frames/native.py')['check']
with tempfile.TemporaryDirectory() as a,tempfile.TemporaryDirectory() as b:
    check(actors(Path(a)),Path(b))
P=[[10,6,0],[8,6,2],[0,12,4]]
def apply(x):return [sum(F(x[i]*P[i][j],16) for i in range(3)) for j in range(3)]
A=apply([0,0,1])
B=apply(A)
assert [8*b-a for a,b in zip(A,B)]==[3,3,1]
print('Signed two-count control verified against native rows')
