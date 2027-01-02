p='/tmp/claude-0/s/503938981348/scratchpad/work/ground/s92/ReadByARule.lean'; s=open(p,encoding='utf8').read()
def rep(a,b):
    global s
    assert s.count(a)==1,(s.count(a),a[:80]); s=s.replace(a,b)
rep("""    simp only [rd, iu, iv, mean]
    revert o; generalize mean u = p; generalize mean v = r; intro o
    generalize b p r = c; generalize rd b u = e; generalize rd b v = f
    cases p <;> cases r <;> first | exact absurd rfl o | (cases c <;> cases e <;> cases f <;> cases k <;> rfl)
""","""    have key : ∀ (p r : M) (c e f : Bool), p ≠ r →
        xor (xor (xor e (k && decide (p = z))) (xor f (k && decide (r = z)))) (xor c k) = xor (xor (xor e f) c) (k && decide (third p r = z)) := by
      intro p r c e f o
      cases p <;> cases r <;> first | exact absurd rfl o | (cases c <;> cases e <;> cases f <;> cases k <;> rfl)
    simp only [rd, iu, iv, mean]; exact key _ _ _ _ _ o
""")
rep("""/-- a rule singles out no meaning when changing the names of the three gives the same rule, up to the name of "+" (4). The two changes make all six. -/
def NoneSingled (b : M → M → Bool) : Prop :=
  (∃ k, ∀ p r, p ≠ r → b (nx p) (nx r) = xor (b p r) k) ∧ ∃ k, ∀ p r, p ≠ r → b (sw p) (sw r) = xor (b p r) k
""","""/-- the rule stays the same, up to the name of "+" (4), when the three meanings change names by g -/
def Same (g : M → M) (b : M → M → Bool) : Prop := ∃ k, ∀ p r, p ≠ r → b (g p) (g r) = xor (b p r) k
""")
rep("""/-- **5. Forced.** A rule that singles out no meaning reads nothing, or it is the sign, up to the name of "+". -/
theorem it_is_the_sign (b : M → M → Bool) (h : NoneSingled b) :""","""/-- **5. Forced.** A rule that singles out no meaning reads nothing, or it is the sign, up to the name of "+". Only the round is needed. -/
theorem it_is_the_sign (b : M → M → Bool) (h : Same nx b) :""")
rep("  obtain ⟨⟨k, a⟩, l, c⟩ := h\n","  obtain ⟨k, a⟩ := h\n")
rep("  have c1 := c x y (by decide); have c2 := c y z (by decide); have c3 := c z x (by decide)\n","")
rep("  simp only [nx, sw] at a1 a2 a3 a4 a5 a6 c1 c2 c3\n","  simp only [nx] at a1 a2 a3 a4 a5 a6\n")
rep("""/-- the sign does single out none -/
theorem the_sign_singles_none : NoneSingled sign :=""","""/-- the sign stays the same under the round and under the swap, and those two make all six changes of names -/
theorem the_sign_singles_none : Same nx sign ∧ Same sw sign :=""")
open(p,'w',encoding='utf8').write(s)
# .obl
import itertools
nxt={1:2,2:3,3:1}; P=[(1,2),(2,3),(3,1),(2,1),(3,2),(1,3)]; nm=['xy','yz','zx','yx','zy','xz']; R=list(itertools.product((0,1),repeat=6))
L=['# Step 104. All 64 rules on one pair: a rule gives one bit for each two meanings that fire, first maker first. Each case is a rule, named by its bits on xy, yz, zx, yx, zy, xz.',
'# Changing names by the round x to y to z to x must give the same rule, up to one constant bit: c1 to c5 are then 0.','model Rules {','  case ['+', '.join('r'+''.join(map(str,r)) for r in R)+']','}']
for i,n in enumerate(nm): L.append(f'read b_{n} = '+str([r[i] for r in R]))
rot={n:nm[P.index((nxt[p],nxt[q]))] for n,(p,q) in zip(nm,P)}
for n in nm: L.append(f'd_{n} = other(b_{n}, b_{rot[n]})')
for i,n in enumerate(nm[1:],1): L.append(f'c{i} = other(d_xy, d_{n})')
E='[c1, c2, c3, c4, c5]'
L+=['tells = other(b_xy, b_yx)','f2 = other(b_xy, b_yz)','f3 = other(b_xy, b_zx)','g2 = other(b_yx, b_zy)','g3 = other(b_yx, b_xz)','# such a rule is one bit along the round and one bit against it']
L+=[f'prove force({E}, 0, {v}, 0)' for v in('f2','f3','g2','g3')]
L+=['# so what is left is whether it tells, and a constant',f'prove force({E}, 0, tells, "free")',f'prove force({E}, 0, b_xy, "free")','# without that demand a rule may tell xy from yx and not yz from zy','t2 = other(b_yz, b_zy)','refute covers([tells], t2)']
D='/tmp/claude-0/s/503938981348/scratchpad/work/ground/s92/'; open(D+'40a.obl','w').write('\n'.join(L)+'\n')
def mean(d): return {'x':1,'y':2}[d] if isinstance(d,str) else mean(d[0])^mean(d[1])
def only(t,d): return 0 if isinstance(d,str) else only(t,d[0])^only(t,d[1])^(d==t)
def sg(d): return 0 if isinstance(d,str) else sg(d[0])^sg(d[1])^(mean(d[0])==nxt[mean(d[1])])
T=['x','y']
for _ in range(3): T=['x','y']+[(u,v) for u in T for v in T if mean(u)!=mean(v)]
T=list(dict.fromkeys(T)); U=[u for u in T if mean(u)!=2]; t=('x','y'); s=('y','x'); print(len(T),'things at most three deep;',len(U),'can fire with y')
fire=[(u,'y') for u in U]
L=[f'# Step 104. All {len(U)} things at most three deep, from one x and one y, that can fire with y. W reads [x, y] alone and V reads [y, x] alone, and both add up everywhere else.',
'# The question: do the answers on a thing u give the answers on [u, y]?','model Again {','  case ['+', '.join(f'u{i}' for i in range(len(U)))+']','}',
'read means_z = '+str([int(mean(u)==3) for u in U]),'read w = '+str([only(t,u) for u in U]),'read v = '+str([only(s,u) for u in U]),'read sign = '+str([sg(u) for u in U]),
'read w_next = '+str([only(t,u) for u in fire]),'read v_next = '+str([only(s,u) for u in fire]),'read sign_next = '+str([sg(u) for u in fire]),
'# the two readers do not last','refute covers([means_z, w, v], w_next)','# the sign does, by itself','prove covers([means_z, sign], sign_next)','# and the two readers do not give the sign','refute covers([means_z, w, v], sign)']
open(D+'40b.obl','w').write('\n'.join(L)+'\n')
