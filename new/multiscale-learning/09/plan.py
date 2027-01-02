"""Nominal millimetres. Counterclockwise as viewed from +Z. No time constants."""
import math
from math import sin,cos,radians,pi,hypot
R=254
D=8          # stroke
pin=2.5      # radius
width=9
centers=[108,148,202]
# first angle, span of stroke, radial datum, signed motion, plate thickness above deck
cams={'zeroN':(1,16,108,-1),'zeroR':(1,16,202,-1),
      'pair':(25,18,148,1),'pending':(25,18,202,1),'target':(58,16,202,-1)}
ports={'E':21,'P':51,'F':82}
program=[(0,0),(0,1),(1,0),(1,1)]
def layout():
    for j,(y,t) in enumerate(program):
        for key in cams:
            if (key=='pair' and not y) or (key=='target' and t):continue
            yield j,key
def polar(r,a):return (r*cos(radians(a)),r*sin(radians(a)))
def turn(p,a):
    c,s=polar(1,a)
    x,y=p
    return (x*c-y*s,x*s+y*c)
def center(key,u):
    # cycloidal profile, continuous through zero velocity and acceleration at each end
    start,span,base,sign=cams[key]
    f=u-sin(2*pi*u)/(2*pi)
    r=base+(D+3 if sign<0 else -3)+sign*(D+3)*f
    dr=sign*(D+3)*(1-cos(2*pi*u))/radians(span)
    return r,dr,start+u*span
def guide(key):
    # Parallel envelope of a round follower. Offset toward material.
    start,span,base,sign=cams[key]
    edge=[];back=[]
    def add(r,dr,a):
        speed=hypot(r,dr)
        for line,d in [(edge,pin),(back,pin+width)]:
            line.append(turn((r-sign*d*r/speed,sign*d*dr/speed),a))
    for j in range(81):add(*center(key,j/80))
    r,_,a=center(key,1)
    for j in range(1,11):add(r,0,a+2*j/10)
    holes=[]
    for i in (13,72):
        holes.append(tuple((x+y)/2 for x,y in zip(edge[i],back[i])))
    return edge+back[::-1],holes
def panel(az=0):
    return {k:([turn(v,az) for v in p],[turn(v,az) for v in h]) for k in cams for p,h in [guide(k)]}
if __name__=='__main__':
    import json
    print(json.dumps(panel(),indent=1))
