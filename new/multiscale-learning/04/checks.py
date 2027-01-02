"""Independent discrete checks, finite budgets and scale-level response diagnostics."""
import itertools,json
from fractions import Fraction as F
from pathlib import Path
import numpy as np
from scipy.stats import poisson
def read(p):return json.loads(Path(p+'.json').read_text())
a=read('audit')
t=read('counter')['table']
for i,j in itertools.product(range(1,32),range(2)):assert t[f'u{i}b{j}']==i+2*j-1
rows=read('chain')['rows']
native=read('native')['turns']
assert len(rows)==len(native)==8
for x,y,z,n,d,r in rows:
    assert [x,y,z,d,r]==native[f'{x}{y}{z}'] and n==x*y and d==z^n and r==z
energy=0.
for item in a['history']:
    u,v=item['inputs']
    signs=[1 if bit=='1' else -1 for bit in item['marks'][32:]]
    scores=np.cumsum(signs)
    assert max(abs(scores[:-1]))<16 and scores[-1]==16*(2*item['decision']-1)
    nor=item['operation']=='NOR'
    assert item['decision']==(int(not(u or v)) if nor else (u^v))
    amp2=(4.15*(u+v))**2+18**2+3.25**2 if nor else sum((22 if x else 3.25)**2 for x in (u,v))
    energy+=item['time']*(120*amp2+(6*.83+6/.83*.0315)*.43**2)
# Exact recurrence for a least favorable clean race with positive steps three times as likely.
def win(i):return (1-F(1,3**i))/(1-F(1,3**32))
def cost(i):return 2*(32*win(i)-i)
for i in range(1,32):
    assert win(i)==(3*win(i+1)+win(i-1))/4
    assert cost(i)==1+(3*cost(i+1)+cost(i-1))/4
assert 1-win(16)==F(1,1+3**16)
# The constant-wiring binary panel has exactly one missing independent function.
aff={tuple((a*x)^(b*y)^c for x,y in itertools.product(range(2),repeat=2))
     for a,b,c in itertools.product(range(2),repeat=3)}
assert len(aff)==8 and all(sum(w)%2==0 for w in aff)
assert len(aff|{(1-w[0],*w[1:]) for w in aff})==16
# Minimal fixed number of tap-only events at each depth for error allowance 1e-10.
budgets=[]
for d in range(1,65):
    mean=d*8*(6/.83)*.45**2*(1.1*.0315+.001)
    m=1
    while poisson.sf(m-1,mean)>1e-10:m+=1
    budgets.append([d,mean,m,float(poisson.sf(m-1,mean))])
assert budgets[0][2]==10 and budgets[2][2]==14
# Nominal diagonal response for plotting, not the controller.
g,h=[complex(*x) for x in read('certificate')['diag']]
curve=[]
for z in np.linspace(-2,2,401):
    q=np.tanh(z)/6
    response=(g/(1-g*q)+h/(1+h*q))/2
    dist=abs(response-.83)
    curve.append([z,dist**2,.9*max(0,dist-.06)**2,1.1*(dist+.06)**2+.001])
print(json.dumps(dict(cleanRisk=str(1-win(16)),cleanClicks=float(cost(16)),fluxIntegral=energy,
    duration=sum(r['time'] for r in a['history']),budgets=budgets,curve=curve),separators=(',',':')))
