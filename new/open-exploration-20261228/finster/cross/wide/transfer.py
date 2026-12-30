"""Additional spread reserve for the split transfer only."""
from check import *
if not __debug__:raise SystemExit('enable assertions')
for name,p in [('Hlo',H-2*D**4),('Hhi',Q(12,5)*D**4-H),
               ('Zlo',Z-Q(17,10)*D**4),('Zhi',Q(21,10)*D**4-Z),
               ('angle',D-4*l),('positive',l),('clip',k*D**5/2-Q(11,10)*(H*D/3+Z*l))]:
    certify(name,p)
for a,h in [(-470,-300),(-300,-150),(-150,0),(0,None)]:
    certify('reserve'+str(a),-f*D**2-Q(11,10)*F*(l-m*D)**2,a,h)
    certify('rise'+str(a),k*3*q*r/5*D**4-Q(22,10)*F*(l-m*D),a,h)
print('\n'.join(rows))
