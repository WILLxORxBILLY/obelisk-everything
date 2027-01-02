from geom import *
H=sp.symbols('H',positive=True); a=-1/(H*t)
A=sp.Function('A')(t,z); P=sp.Function('P')(t,z); h=sp.Function('h')(t,z)
import sys,pickle
which=sys.argv[1]
if which=='scalar':
    f=lambda s:[s**2*(1+2*e*A)]+[-s**2*(1-2*e*P)]*3; sg=lambda s:s**4*sp.sqrt((1+2*e*A)*(1-2*e*P)**3)
else:
    f=lambda s:[s**2,-s**2*sp.exp(e*h),-s**2*sp.exp(-e*h),-s**2]; sg=lambda s:s**4
C=build(f(1),True)[1]; R=build(f(a),False)[0]; Rf=build(f(sp.Integer(1)),False)[0]
g=sg(a); o={'C2':C,'R0':sp.simplify(R.subs(e,0)),'R1':order(R,1),'sR':order(g*R,2),'sR2':order(g*R**2,2),'s':order(g,2),'fR':order(sg(1)*Rf,2),'fR1':order(Rf,1)}
for k,v in o.items(): print(k,'=',v)
pickle.dump({k:sp.srepr(v) for k,v in o.items()},open(which+'.pkl','wb'))
