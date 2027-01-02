#!/usr/bin/env python3
"""Independent recomputations for the parent-proof adversarial review."""
import json, math, time
from pathlib import Path

started = time.time()
a, k, Q = 0.5, 2.0, 1.0
types = (
    (0.10, 0.0, 1.0, 0.10, 0.0),
    (0.25, 0.5, 0.7, 0.10, 0.0),
    (0.25, 1.0, 1.4, 0.15, 0.0),
    (0.40, 3.0, 1.0, 0.20, 0.0),
)

def sig(z):
    return 1/(1+math.exp(-z)) if z >= 0 else math.exp(z)/(1+math.exp(z))

def S(t,q):
    return sum(w*sig(beta*(v*q-slope*t)+b) for w,beta,v,slope,b in types)

def rhs(t, state):
    q, W, J = state
    s = S(t,q)
    reopening = a*q*(1-q/Q)
    removal = k*s*q
    return (reopening-removal, k*s, a*(1-q/Q))

def rk4(t,y,h):
    p1=rhs(t,y)
    y2=tuple(y[i]+h*p1[i]/2 for i in range(3)); p2=rhs(t+h/2,y2)
    y3=tuple(y[i]+h*p2[i]/2 for i in range(3)); p3=rhs(t+h/2,y3)
    y4=tuple(y[i]+h*p3[i] for i in range(3)); p4=rhs(t+h,y4)
    return tuple(y[i]+h*(p1[i]+2*p2[i]+2*p3[i]+p4[i])/6 for i in range(3))

checks=[]
def check(name, condition, details):
    if not condition:
        raise AssertionError(name)
    checks.append({'name':name,'passed':True,'details':details})

# Exact homothetic volume witness: q=7 gives lambda=2 and shell volume 8-1=7.
q_geom=7
lam=2
check('homothetic volume witness', lam**3 == 1+q_geom and lam**3-1 == q_geom,
      {'q':q_geom,'lambda':lam,'outer_volume':lam**3,'residual_volume':lam**3-1})

floor = 0.10*0.5
qstar = Q*(a-k*floor)/a
check('zero-sensitivity limit witness', abs(floor-0.05)<1e-15 and abs(qstar-0.8)<1e-15,
      {'S_inf':floor,'r':a-k*floor,'q_star':qstar})
initial_flow=0.5*(a*(1-0.5)-k*S(0,0.5))
check('initial inward direction', initial_flow < 0,
      {'S_0':S(0,0.5),'qdot_0':initial_flow})

# Integrate the actual model only over [0,1], wholly inside its inward phase.
h=1e-4
y=(0.5,0.0,0.0)
t=0.0
max_flow=-float('inf')
for _ in range(round(1/h)):
    max_flow=max(max_flow,rhs(t,y)[0])
    y=rk4(t,y,h); t+=h
q1,W,J=y
log_line=math.log(0.5/q1)
# Exact differential identity: W = log(q0/q1) + integral a(1-q/Q)dt.
check('actual cumulative work identity with reopening', max_flow < 0 and J > 0 and abs(W-(log_line+J))<2e-11,
      {'interval':[0,1],'q0':0.5,'q1':q1,'max_qdot_sampled':max_flow,
       'cumulative_productive_work':W,'log_net_removal_line_integral':log_line,
       'reopening_over_q_integral':J,'identity_error':W-(log_line+J)})
check('literal log-work equality fails for executed inward dynamics', abs(W-log_line)>0.1,
      {'W_minus_log':W-log_line,'reason':'positive reopening term'})

out={'status':'passed','started_epoch':started,'finished_epoch':time.time(),'checks':checks}
path=Path(__file__).with_name('independent_checks.json')
path.write_text(json.dumps(out,indent=2)+'\n')
print(json.dumps(out,indent=2))
