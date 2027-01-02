"""Rational bounds for the frame comparison lemma. Angles in radians unless specified."""
from fractions import Fraction as R
# 3.14 < pi < 22/7
x=R(2401,10000);y=R(27,100);z=R(104,10)*R(314,100)/180
assert R(55,720)*R(22,7)<x
assert x-x**3/6+x**5/120+x*x/2 < y-y**3/6
assert (1-x*x/8)*(1-y*y/8)>1-z*z/2+z**4/24
assert 4*R(208,10)<90 and 3*R(208,10)+R(55,2)<90
print('55 degrees, corner <20.8, square <83.2, triangle plus line <89.9')
