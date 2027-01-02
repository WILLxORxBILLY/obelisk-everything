import itertools
C='/home/user/obelisk-everything/framework-20261223/checks/'; T='/tmp/claude-0/s/503938981348/scratchpad/work/ground/s92/'
s=open(C+'OneOpposite.lean',encoding='utf8').read(); assert 'four_times' not in s
a="end Reading\n/-! ## The demand is met in every frame: by the sign -/"; assert s.count(a)==1,s.count(a)
s=s.replace(a,'''/-- **4b. Four times is nothing, always.** In every frame, a made thing turned four times by the same item is the thing again (CHAIN step 122). -/
theorem four_times (h : R.Carries) {s c : R.S} (b : R.Back s) (o : R.ot s c = true) : R.turn c (R.turn c (R.turn c (R.turn c s))) = s := by
  have o' : R.ot c s = true := by rw [ot_symm]; exact o
  have o1 : R.ot (R.op s c) c = true := by rw [ot_op o, o, ot_self]; rfl
  have o2 : R.ot (R.op (R.op s c) c) c = true := by rw [ot_op o1, o1, ot_self]; rfl
  have o3 : R.ot (R.op (R.op (R.op s c) c) c) c = true := by rw [ot_op o2, o2, ot_self]; rfl
  have oc : R.ot c (R.op s c) = true := by rw [ot_symm]; exact o1
  -- s itself is made: s = [c, [s, c]]
  have m := makers_swapped h oc (c := c) (by rw [b c o']; exact o)
  rw [b c o'] at m
  unfold turn; rw [if_pos o, if_pos o1, if_pos o2, if_pos o3]; exact m.2
'''+a)
b="#print axioms OneOpposite.Reading.makers_swapped\n"; assert s.count(b)==1; s=s.replace(b,b+"#print axioms OneOpposite.Reading.four_times\n")
open(T+'One4.lean','w',encoding='utf8').write(s)
s=open(C+'TwoIsForced.lean',encoding='utf8').read(); assert 'twice_is_nothing' not in s
i=s.index("/-- **13. The sign is read everywhere or nowhere.**"); j=s.index("/-- **14.** If the start item x"); body=s[i:j]
new='''/-- **13. The sign is read everywhere or nowhere.** If two made things with one meaning and other signs are read alike, all made things with one meaning are read alike. -/
theorem alike_once (h : R.Carries) (h' : R.CarriesFirst) (u v u' v' : Th) (md : Made (.made u v)) (me : Made (.made u' v'))
    (mm : mean (.made u' v') = mean (.made u v)) (rr : rd (.made u' v') = !rd (.made u v))
    (same : R.say (.made u v) = R.say (.made u' v')) (d d' e e' : Th) (m1 : Made (.made d e)) (m2 : Made (.made d' e')) (a : mean (.made d e) = mean (.made d' e')) :
    R.say (.made d e) = R.say (.made d' e') := by
'''
k=body.index("  have hb := back_carries h h'"); rest=body[k:]
p='''    have mm : mean (.made v u) = mean (.made u v) := by show third _ _ = third _ _; revert o; cases mean u <;> cases mean v <;> decide
    have rr : rd (.made v u) = !rd (.made u v) := by
      show xor (xor _ _) (sign _ _) = !(xor (xor _ _) (sign _ _)); revert o; cases rd u <;> cases rd v <;> cases mean u <;> cases mean v <;> decide
'''
assert rest.count(p)==1; rest=rest.replace(p,''); q="(same.trans (sv v u me))"; assert rest.count(q)==1; rest=rest.replace(q,"(same.trans (sv u' v' me))")
old='''theorem swapped_sign (u v : Th) (o : mean u ≠ mean v) : mean (.made v u) = mean (.made u v) ∧ rd (.made v u) = !rd (.made u v) := by
  constructor
  · show third _ _ = third _ _; revert o; cases mean u <;> cases mean v <;> decide
  · show xor (xor _ _) (sign _ _) = !(xor (xor _ _) (sign _ _)); revert o; cases rd u <;> cases rd v <;> cases mean u <;> cases mean v <;> decide
/-- The same, for [u, v] and [v, u]. -/
theorem sign_all_or_none (h : R.Carries) (h' : R.CarriesFirst) (u v : Th) (md : Made (.made u v)) (me : Made (.made v u)) (o : mean u ≠ mean v)
    (same : R.say (.made u v) = R.say (.made v u)) (d d' e e' : Th) (m1 : Made (.made d e)) (m2 : Made (.made d' e')) (a : mean (.made d e) = mean (.made d' e')) :
    R.say (.made d e) = R.say (.made d' e') :=
  alike_once h h' u v v u md me (swapped_sign u v o).1 (swapped_sign u v o).2 same d d' e e' m1 m2 a
/-- **13b. Two or four (CHAIN step 122).** If one made thing turned twice by one c is read as the thing again, then no sign is read at all. So the turns come back after two for all
made things, or after four and not after two for all. -/
theorem twice_is_nothing (h : R.Carries) (h' : R.CarriesFirst) (u v c : Th) (md : Made (.made u v)) (mc : Made c) (o : mean (.made u v) ≠ mean c)
    (same : R.say (.made u v) = R.say (.made (.made (.made u v) c) c)) (d d' e e' : Th) (m1 : Made (.made d e)) (m2 : Made (.made d' e'))
    (a : mean (.made d e) = mean (.made d' e')) : R.say (.made d e) = R.say (.made d' e') := by
  have o1 : mean (.made (.made u v) c) ≠ mean c := by show third (mean (.made u v)) (mean c) ≠ _; revert o; cases mean (.made u v) <;> cases mean c <;> decide
  refine alike_once h h' u v (.made (.made u v) c) c md (.fire _ _ (.fire _ _ md mc o) mc o1) ?_ ?_ same d d' e e' m1 m2 a
  · show third (third (mean (.made u v)) (mean c)) (mean c) = _; revert o; cases mean (.made u v) <;> cases mean c <;> decide
  · show xor (xor (xor (xor (rd (.made u v)) (rd c)) (sign (mean (.made u v)) (mean c))) (rd c)) (sign (third (mean (.made u v)) (mean c)) (mean c)) = _
    revert o; cases mean (.made u v) <;> cases mean c <;> cases rd (.made u v) <;> cases rd c <;> decide
'''
s=s[:i]+new+rest+old+s[j:]
b="#print axioms TwoIsForced.Reading.sign_all_or_none\n"; assert s.count(b)==1; s=s.replace(b,b+"#print axioms TwoIsForced.Reading.twice_is_nothing\n")
open(T+'Two5.lean','w',encoding='utf8').write(s)
nx={1:2,2:3,3:1}; S=[(m,e) for m in(1,2,3) for e in(0,1)]; op=lambda s,t:(s[0]^t[0],s[1]^t[1]^int(s[0]==nx[t[0]])); K=[(s,c) for s in S for c in S if s[0]!=c[0]]
def turns(s,c,k):
    for _ in range(k): s=op(s,c)
    return s
col=lambda f:str([f(s,c) for s,c in K])
L=[f'# Step 122. One pair: three meanings, two signs. All {len(K)} ways to take a thing s and turn it by a c that is other to it, one to four times.','model Round {','  case ['+', '.join(f'k{i}' for i in range(len(K)))+']','}','read zero = '+str([0]*len(K))]
for k in(1,2,4): L+=[f'read moved{k} = '+col(lambda s,c:int(turns(s,c,k)[0]!=s[0])),f'read flipped{k} = '+col(lambda s,c:turns(s,c,k)[1]^s[1])]
L+=['# once: another meaning','prove force(zero, 0, moved1, 1)','# twice: the meaning again, and the other sign. So without the sign two turns are nothing','prove force(zero, 0, moved2, 0)','prove force(zero, 0, flipped2, 1)','# four times: the thing again','prove force(zero, 0, moved4, 0)','prove force(zero, 0, flipped4, 0)','# after one turn the sign depends on the sign of c and on the round','prove force(zero, 0, flipped1, "free")']
open(T+'48a.obl','w').write('\n'.join(L)+'\n')
