"""Constructive follow-up. 80 flag slots and a four-valued routing register.
All checks are exact. Operators on the tensor product are represented by
permutations of slots and occupation strings, not by dense 4**80 matrices.
"""
from clock import flag, isolated_clock, mark, s
from verify import pairs, P
from itertools import permutations

# A flag's two orientation states at fixed mark. Even/odd sector eigenvalues.
X=flag((0,1,0))
even=s.Matrix([1,0,1,0])
odd=s.Matrix([1,0,-1,0])
meter=isolated_clock(X)
assert meter*even==s.zeros(4,1) and meter*odd==odd
assert mark(X)*even==s.zeros(4,1) and mark(X)*odd==odd
I=tuple(range(80))
def route(k):
    # Canonical 50 excited slots mapped to left prefix k, right prefix 50-k.
    target=tuple(range(k))+tuple(range(40,40+(50-k)))
    return target+tuple(i for i in I if i not in target)

def invert(a):
    return tuple(a.index(i) for i in I)

def compose(a,b):
    return tuple(a[i] for i in b)

def move(a,f):
    return tuple(f[i] for i in invert(a))

# Timing signature from the first-bank occupation in each selected routing.
# These are design parameters. They are not derived scattering kinematics.
routes={k:route(n) for k,n in zip('ABCD',[40,25,25,34])}
words={k:move(r,(1,)*50+(0,)*30) for k,r in routes.items()}

# 80 mutually orthogonal, unbiased sign columns for the full shared port.
W=s.Matrix(128,80,lambda i,j:(-1)**bin(int(i)&(int(j)+1)).count('1'))
assert W.T*W==128*s.eye(80) and s.ones(1,128)*W==s.zeros(1,80)

def measured(word):
    # On an occupation eigenword, the product of glides has a scalar shear.
    # No energy label or direction is input to this measurement.
    amplitude=W*s.Matrix(word)
    return sum(x*x for x in amplitude)/128-(sum(amplitude)/128)**2

def velocity_weight(label,word):
    left,right=pairs[label]
    return left*(sum(word[:40])/left[0])+right*(sum(word[40:])/right[0])

for k,w in words.items():
    readings=[measured(w[:40]+(0,)*40),measured((0,)*40+w[40:])]
    assert readings==[p[0] for p in pairs[k]] and sum(readings)==measured(w)==50
    assert velocity_weight(k,w)==P
    print(k,'observed gains',list(map(int,readings)),'energy by isolated odd modes',sum(w),
          'assigned momentum',list(P[1:,:]))

for i,j in permutations(routes,2):
    gate=compose(routes[j],invert(routes[i]))
    inverse=compose(routes[i],invert(routes[j]))
    assert sorted(gate)==list(I) and compose(gate,inverse)==I
    assert move(gate,words[i])==words[j]
    # A permutation conserves total occupation on every string. It need
    # not conserve momentum for arbitrary words outside the selected code.
    for k in routes:
        after=compose(routes[k],invert(routes[j]))
        assert compose(after,gate)==compose(routes[k],invert(routes[i]))
print('12 directed routes passed with exact inverses and path consistency.')
# Deliberately use an unprepared state. A->B relabels the first leg.
one=(1,)+(0,)*79
changed=move(compose(routes['B'],invert(routes['A'])),one)
assert sum(one)==sum(changed)==1
assert velocity_weight('A',one)!=velocity_weight('B',changed)
print('Outside the four-word subspace energy is conserved. Momentum counterexample:',
      list(velocity_weight('A',one)),list(velocity_weight('B',changed)))

# An extra eligibility test swaps only the two prepared code states.
# The routing label is part of the state, so B and C remain distinct.
def filtered(i,j,source,word):
    if source not in (i,j) or word!=words[source]: return source,word
    target=j if source==i else i
    return target,move(compose(routes[target],invert(routes[source])),word)
for i,j in permutations(routes,2):
    for label in routes:
        for w in (words[label],one):
            y,v=filtered(i,j,label,w)
            assert filtered(i,j,y,v)==(label,w)
            assert sum(w)==sum(v) and velocity_weight(label,w)==velocity_weight(y,v)
print('With an added occupancy test, the 2-state transpositions preserve both quantities.')
# A discrete stochastic extension. In a box of size V the count N_i equals
# V * energy_i * f_i. A pair is selected at rate w N_i N_j/(V E_i E_j).
# Its event drift agrees with the collision term exactly at a fixed state.
V=s.symbols('V',positive=True)
weights={(0,1):s.Integer(2),(1,2):s.Integer(5)}
energy=[p[0] for k in 'ABC' for p in pairs[k]]
nums=s.symbols('n:6',nonnegative=True)
f=[n/(V*e) for n,e in zip(nums,energy)]
rates=[s.Integer(0) for _ in nums]
expected=[s.Integer(0) for _ in nums]
for (i,j),w in weights.items():
    for a,b in [(i,j),(j,i)]:
        intensity=w*nums[2*a]*nums[2*a+1]/(V*energy[2*a]*energy[2*a+1])
        for r in [0,1]:
            rates[2*a+r]-=intensity
            rates[2*b+r]+=intensity
            expected[2*a+r]+=w*(f[2*b]*f[2*b+1]-f[2*a]*f[2*a+1])
assert all(s.simplify(x/V-y)==0 for x,y in zip(rates,expected))
print('Six conditional collision drifts agree exactly for symbolic counts and volume.')

