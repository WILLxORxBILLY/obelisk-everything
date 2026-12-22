"""Synthetic exact diagnostics only; no empirical data or adopted Obelisk laws."""
from pathlib import Path
import json
import sympy as s

ROOT=Path(__file__).resolve().parent
h,theta=s.symbols('h theta',real=True)
alpha,eps=s.symbols('alpha eps',positive=True)
b=s.symbols('b',real=True)
results=[]
def record(name, claims):
    results.append({'name':name,'scope':'synthetic diagnostic of explicit mathematical premises, not empirical theory validation','results':claims})

# Whole straight radial profile with the baseline's fixed shared rim and apex.
m,q=s.symbols('m q',real=True)
sol=s.solve([q-1,m+q],(m,q))
assert sol=={m:-1,q:1}
record('affine_profile_with_shared_endpoints',{'equations':['R(h)=m*h+q','R(0)=1','R(1)=0'],'unique_solution':str(sol),'gap_from_cone':str(s.simplify((m*h+q).subs(sol)-(1-h))),'limit':'No positive-gap scaffold can be globally affine in height at every azimuth while keeping these same endpoints. This does not refute approximate/local linearity, curved symmetry, or a different founder meaning.'})

# Common apex alone imposes no larger lower-level movement.
D=h*(1-h)/4
move=h**4*(1-h)/8
assert s.simplify(move/D)==h**3/2
low=s.simplify(move.subs(h,s.Rational(1,4)))
high=s.simplify(move.subs(h,s.Rational(3,4)))
assert high>low
record('shared_apex_does_not_force_lower_larger_movement',{'initial_gap':str(D),'inward_displacement':str(move),'displacement_fraction_of_gap':str(move/D),'lower_at_quarter':str(low),'upper_at_three_quarters':str(high),'shared_rim_and_apex':True,'gap_remains_positive_on_open_height_interval':True,'scope':'Profiles R0=1-h+D and R1=R0-move are within the cylinder. R0<=1 since D<=h/4; R1>=cone since move/D=h^3/2<=1/2. Extra straightness/alignment hypotheses are needed for a larger-lower displacement theorem.'})

# In contrast, for a separately assumed straight ray from apex, movement
# scales with distance below apex; no shared-rim/cylinder transfer is claimed.
delta=s.symbols('delta',positive=True)
ray_move=delta*(1-h)
ratio=s.simplify(ray_move.subs(h,s.Rational(1,4))/ray_move.subs(h,s.Rational(3,4)))
assert ratio==3
record('conditional_straight_ray_displacement',{'law':str(ray_move),'lower_to_upper_displacement_ratio':str(ratio),'limit':'This ray family generally moves the base rim and is not a global positive-gap witness of the installed shared-rim family.'})

# Full 3D profiles: squared radius F=(1-h)^2+alpha*h*(1-h)^2*(1+eps*cos(k theta)).
# alpha=1/2, eps<=1/2 ensures cone<=R<=cylinder; angular variation is not collapsed.
F0=h*(1-h)**2
volume=s.simplify(s.integrate(s.integrate(alpha*F0*(1+eps*s.cos(theta))/2,(theta,0,2*s.pi)),(h,0,1)))
assert volume==s.pi*alpha/12
J=[]
for k in [1,4]:
    F=(1-h)**2+alpha*F0*(1+eps*s.cos(k*theta))
    j=s.simplify(s.integrate(s.integrate(s.diff(F,theta)**2,(theta,0,2*s.pi)),(h,0,1)))
    assert j==k*k*s.pi*alpha**2*eps**2/105
    J.append({'angular_frequency':k,'angular_variation_diagnostic':str(j)})
assert s.simplify(1-(1-h)**2*(1+2*h))==h**2*(3-2*h)
record('same_installed_volume_different_full_3D_shapes',{'squared_radius':'(1-h)^2 + alpha*h*(1-h)^2*(1+eps*cos(k*theta))','volume':str(volume),'volume_independent_of_eps_and_integer_frequency':True,'profiles':'alpha=1/2; 0<=eps<=1/2; k positive integer. Smooth lateral profiles, shared apex and rim, positive interior gap. eps=0 axisymmetric; eps>0 lopsided/oscillatory.','bounds_certificate':'1-h <= R; R^2 <= (1-h)^2*(1+2*h) <=1 on [0,1].','angular_checks':J,'limit':'G here is the installed exterior VOLUME, not a choice of what founder means by envelope AREA. J is an illustrative diagnostic, not the adopted stability functional. Differentiability alone does not distinguish a smooth low-frequency shape from smooth high-frequency ripples.'})

# Identical localized progress can smooth one initial angular profile and roughen another.
e=s.Rational(1,4);d=s.Rational(1,8)
changes=[]
for sign in [1,-1]:
    before=sign*e
    after=sign*e-d
    Jbefore=s.pi*alpha**2*before**2/105
    Jafter=s.pi*alpha**2*after**2/105
    changes.append({'initial_angular_coefficient':str(before),'after_coefficient':str(after),'mean_before':'1','mean_after':str(1-d),'variation_before':str(Jbefore),'variation_after':str(Jafter),'change':str(s.simplify(Jafter-Jbefore))})
assert changes[0]['after_coefficient']=='1/8'
assert changes[1]['after_coefficient']=='-3/8'
record('same_uneven_progress_opposite_shape_effects',{'initial_squared_radius':'(1-h)^2 + alpha*h*(1-h)^2*(1 +/- cos(theta)/4)','same_removed_squared_radius':'alpha*h*(1-h)^2*(1+cos(theta))/8','same_removed_volume':str(s.pi*alpha/96),'results':changes,'limit':'All shapes preserve the shared boundaries; both changes are everywhere nonnegative inward work. This establishes the founder correction about initial-versus-final shape for this diagnostic, not stability itself.'})

# Old effort-allocation example conflicts as a bridge, not as conditional algebra.
E,T,a=s.symbols('E T a',positive=True)
old=E*T*(1-a)
record('legacy_effort_law_sign',{'historical_C3_allocation':str(old),'derivative_in_activation':str(s.diff(old,a)),'limit':'Negative derivative for positive E,T. The theorem remains valid under its old assumptions, but this cannot silently serve as the new all-else-equal increasing activation-to-effort bridge.'})

# Divergent marginal cost does not select infinite total work.
u,lower=s.symbols('u lower',positive=True)
integrals={str(p):str(s.simplify(s.integrate(u**(-p),(u,lower,1)))) for p in [s.Rational(1,2),s.Integer(1),s.Integer(2)]}
record('last_mile_exponent_not_selected',{'cost':'c(g)=g^(-p), explicitly illustrative','integrals_from_epsilon_to_one':integrals,'limit':'Every p>0 has divergent cost per unit near0, but total work is finite for p<1. No exponent or physical-energy interpretation is adopted; different measures need their own Jacobians.'})

# Same full3D symmetric state and aggregate volume, opposite stability under
# two different explicit admissible angular dynamics; no empirical assertion.
angular_growth=b*(s.Rational(1,4)-b*b)
angular_decay=-angular_growth
assert s.diff(angular_growth,b).subs(b,0)==s.Rational(1,4)
assert s.diff(angular_decay,b).subs(b,0)==-s.Rational(1,4)
assert angular_growth.subs(b,s.Rational(1,2))==0
assert angular_growth.subs(b,-s.Rational(1,2))==0
record('geometry_alone_does_not_select_angular_stability',{'family':'R^2=(1-h)^2+alpha*h*(1-h)^2*(1+b*cos(theta)), alpha=1/2, |b|<=1/2','same_reference_state':'b=0','law_one':str(angular_growth),'law_two':str(angular_decay),'linearization_at_symmetric_state':['+1/4: repelling angular perturbations','-1/4: restoring angular perturbations'],'bounds':'Both laws leave [-1/2,1/2] invariant, preserving the same cone/cylinder/rim/apex family.','aggregate_volume':'pi*alpha/12 for every b in either trajectory','limit':'Shape descriptors and aggregate net motion alone do not determine dynamical stability without a governing law. This is non-entailment from the current unconstrained interface, not a refutation of the founder hypothesis once a shape/cost/allocation coupling is supplied.'})

(ROOT/'parent-diagnostics.json').write_text(json.dumps({'status':'PASS','checks':results},indent=2)+'\n')
print(json.dumps({'status':'PASS','diagnostic_count':len(results),'output':str(ROOT/'parent-diagnostics.json'),'results':results},indent=2))
