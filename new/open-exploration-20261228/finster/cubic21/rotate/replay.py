from fractions import Fraction as Q
import csv
assert __debug__
k=Q(40,49)
with open('turns.csv') as f:
 rows=csv.reader(f);next(rows)
 for n in range(100,1600,10):
    b=Q(2*n,n*n+1);d=b/n
    assert b*b+(1-d)**2==1
    h=b*(3+b)/10;l=d*(3+d)/10
    w=3*h+l
    assert 2*w>3*h*h+l*l+w*w
    # q1=1/16-h*q0, r=(1-q0-q1)/14
    u=2*h+l
    x=(Q(1,16)*(1-h)-Q(15,224)*u)/(1-h*h+(h-1)*u/14)
    y=Q(1,16)-h*x;r=(1-x-y)/14
    assert x+h*y+u*r==Q(1,16)
    e=k*(x*x+y*y+14*r*r-Q(1,16)+2*x*(h*y+u*r))
    z=k*Q(15,16)-e
    assert list(map(Q,next(rows)))==[n,Q(1,5)+2*b/5,x,y,r,e,z,5+z//e]
    if n==1500:
        assert (99988-5)*e<=z<(99989-5)*e
 assert next(rows,None)==None
print('150 direct Schur complements and scalar row solutions')
print('actual 1500 control accepted through exactly 99988')
