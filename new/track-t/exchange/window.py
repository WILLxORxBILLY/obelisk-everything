"""Independent rational enclosures for five real-time snapshots (no jet read)."""
from decode import Decoder,H,s,here
import json
from math import factorial
Q=s.Rational
d=Decoder(H.Cone3D(2))
A,B,R=d.A,d.B,d.R
gc=Q('0.18965452456')
def norm1(M):
    return max(sum(map(abs,M[:,j])) for j in range(M.cols))
def norminf(M):
    return norm1(M.T)
assert norm1(A)==8 and norm1(B)==4
def flow(L,t):
    # round after summing the power series over Q
    X=t*L
    assert norm1(X)<10
    W=s.eye(6)
    for j in reversed(range(1,81)):
        W=s.eye(6)+X*W/j
    tail=Q(10**81,factorial(81))/(1-Q(10,82))
    assert tail+Q(6,10**24)<Q(1,10**22)
    return W.applyfunc(lambda x:Q(int(x*10**24),10**24))
def rows(U,V):
    return R.col_join((R*U)[:1,:]).col_join((R*U**2)[:1,:]).col_join(
        (R*U**3)[:1,:]).col_join((R*V*U**3)[:1,:])
U=flow(A+gc*B,Q(3,20));V=flow(A+4*B,Q(2,5))
M=rows(U,V)
G=M.inv()
assert norminf(G)<8000
k=Q(1,10**22)
assert 4*k*(1+k)**3<5*k
# Compare exact perturbed stochastic flows to unrounded nominal stochastic flows.
eg=Q(1,10**6);et=Q(1,10**7)
err=6*(5*k+4*Q(85,100)*eg+(3*9+25)*et)
assert err*8000<Q(42,100) and norminf(G)/(1-err*8000)<14000
print('nominal inverse norm',float(norminf(G)),'uniform product error',float(err*8000))
(here/'schedule.json').write_text(json.dumps({
  'nominal':str(gc),'spacing':'3/20','last':'2/5','second':4,
  'row_order':['bin 0 at start','bin 1 at start','bin 0 after dwell 1',
               'bin 0 after dwell 2','bin 0 after dwell 3','bin 0 after switch'],
  'state_order':[list(t) for t in H.Cone3D(2).sites],
  'nominal_matrix':[[str(x) for x in row] for row in M.tolist()],
  'decoder':[[str(x) for x in row] for row in G.tolist()],
  'gain_inf':float(norminf(G)), 'uniform_error':str(err)
},indent=1)+'\n')
