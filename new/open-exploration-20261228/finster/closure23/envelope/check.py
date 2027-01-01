from fractions import Fraction as Q
import csv
assert __debug__
def seven(h):
 q=Q(1)
 return max([Q(7,50)*h*h+Q(43,50)*b for b in (0,(h-q)*(3*q-h),(-h-q)*(3*q+h),h*h-2,(h*h-1)/2)]+[Q(7,50),Q(32,75)*h*h-Q(43,150)])
with open('loss.csv','w') as file:
 w=csv.writer(file,lineterminator='\n');w.writerow(['t','actualExcess','discountedExcess','matchedEdge'])
 for j in range(1,101):
    t=Q(j,10000);s=2*t/(1+t*t);c=(1-t*t)/(1+t*t)
    h=1+2*c
    assert seven(h)==h*h-Q(43,25)
    e=(h*h-9)/200+((1+2*s)**2-1)/100
    assert e==t*(2+t+2*t*t-t**3)/(25*(1+t*t)**2)
    e0=e-Q(43,10000)
    assert e>0>e0
    w.writerow([t,e,e0,h*h-Q(43,50)])
print('one-edge audit, 100 rational laws, t = 1/100 excess',e,'discounted',e0)
E=Q(7,50)+Q(8,11)-Q(47,50)
T=E+Q(12,121)*Q(472,100)
assert E<0<T
print('six-direction envelope excess',E,'actual excess',T)
