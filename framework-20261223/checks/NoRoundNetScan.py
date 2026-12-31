"""Step 214, second road. Links are steps of light with whole numbers (t, x, y), x^2 + y^2 = t^2. 1. Take all of them with t up to T: how many kinds of links, the first ray (1 + n^2, 1 - n^2, 2n) that no sum of them
reaches, and how much of the round cone they cover (a slice at one time: a polygon in a circle). 2. The same for N kinds of links set evenly. Python standard library only. Agent-written, Dec 31, 2026."""
from math import gcd,atan2,pi,sin,cos,isqrt
def rays(T):
    s=set()
    for t in range(1,T+1):
        for x in range(-t,t+1):
            y=isqrt(t*t-x*x)
            if y*y==t*t-x*x:
                for z in {y,-y}:
                    g=gcd(gcd(t,abs(x)),abs(z)); s.add((t//g,x//g,z//g))
    return sorted(s,key=lambda v:atan2(v[2],v[1]))
def reached(v,R):      # is the ray v a sum of rays in R with weights 0 or more? A ray lies on the edge, so only if it is one of them
    g=gcd(gcd(v[0],abs(v[1])),v[2]); return (v[0]//g,v[1]//g,v[2]//g) in R
def area(R):           # the slice at t = 1: a polygon with its corners on the circle
    p=[(x/t,y/t) for t,x,y in R]; return sum(a[0]*b[1]-a[1]*b[0] for a,b in zip(p,p[1:]+p[:1]))/2/pi
for T in (1,5,13,25,65,200):
    R=rays(T); S=set(R); n=next(n for n in range(10**6) if not reached((1+n*n,1-n*n,2*n),S))
    print('all light steps with t up to %3d: %3d kinds of links; first ray missed n = %2d, that is (%d, %d, %d); they cover %.4f of the round cone'%(T,len(R),n,1+n*n,1-n*n,2*n,area(R)))
print('N kinds set evenly cover:',[(N,'%.5f'%(N/(2*pi)*sin(2*pi/N))) for N in (3,4,6,12,24,96)])
