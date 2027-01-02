"""Second method: count the pairs.  Split the box^2 field into a normal part (mass 0, length +) and a ghost (mass m, length -),
each with strength 1/m^2.  A gravitational pulse of energy^2 = s makes pairs; signed probabilities add up; then m -> 0."""
import sympy as sp
m,s,a,e=sp.symbols('m s a e',positive=True)
def rate(x,y):                                    # x,y = squared masses.  (momentum)^5/sqrt(s) x vertex^2
    lam=(s-x-y)**2-4*x*y; p=sp.sqrt(lam)/(2*sp.sqrt(s)); return p**5/sp.sqrt(s)*(x+y+a*s/2)**2
full=(rate(0,0)-2*rate(0,m)+rate(m,m))/m**2/1      # m stands for the squared mass; two 1/m^2 factors, one per leg, squared amplitudes: (1/m)^2
L=sp.limit(sp.simplify(full.subs(s,1)),m,0,'+'); ref=(rate(0,0).subs(a,2)/1).subs(s,1)   # ordinary scalar: vertex 1 -> (2*a*s/4)^2=1 at a=2
print('signed rate / ordinary scalar rate as m->0:',sp.expand(sp.simplify(L/ref)))
c=sp.expand(120*(a**2/48-a/12+sp.Rational(1,60))); print('from the loop method, c(a)*120         :',c); print('same:',sp.simplify(L/ref-c)==0)
for A in (0,2):
    f=[sp.N((w*rate(x*m,y*m)/m**2/ref).subs({s:1,a:A,m:sp.Rational(1,100)}),5) for w,x,y in ((1,0,0),(-2,0,1),(1,1,1))]
    print('a=%d, m^2=s/100: normal pair %s, mixed pair %s, ghost pair %s, total %s'%(A,*f,sum(f)))
