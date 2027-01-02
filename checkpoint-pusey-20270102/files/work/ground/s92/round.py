C='/home/user/obelisk-everything/framework-20261223/checks/'; T='/tmp/claude-0/s/503938981348/scratchpad/work/ground/s92/'
s=open(C+'OneOpposite.lean',encoding='utf8').read(); assert 'all_the_way_round' not in s
a="/-! ## The demand in one line (CHAIN step 124) -/"; assert s.count(a)==1
s=s.replace(a,'''/-! ## All the way round (CHAIN step 126) -/
/-- **4c.** In every frame: any thing s, a start item too, turned four times by c, is [c, [s, c]]. That fires like s, on both sides, with everything. If s is made it is s. So going
all the way round changes nothing but this: what comes back is made. -/
theorem all_the_way_round (h : R.Carries) {s c : R.S} (o : R.ot s c = true) :
    R.turn c (R.turn c (R.turn c (R.turn c s))) = R.op c (R.op s c) ∧
    (∀ r, R.ot r s = true → R.op r (R.op c (R.op s c)) = R.op r s ∧ R.op (R.op c (R.op s c)) r = R.op s r) ∧ (R.Back s → R.op c (R.op s c) = s) := by
  have o' : R.ot c s = true := by rw [ot_symm]; exact o
  have o1 : R.ot (R.op s c) c = true := by rw [ot_op o, o, ot_self]; rfl
  have o2 : R.ot (R.op (R.op s c) c) c = true := by rw [ot_op o1, o1, ot_self]; rfl
  have oc : R.ot c (R.op s c) = true := by rw [ot_symm]; exact o1
  have cp : R.ot (R.op c (R.op s c)) c = true := by rw [ot_round o]; exact o
  refine ⟨?_, fun r n => round_alike h o r n, fun b => b c o'⟩
  -- the copy [c, [s, c]] is made, so four turns bring it back; and its first turn is that of s
  have k := (makers_swapped h oc (c := c) cp).2
  have e : R.op (R.op c (R.op s c)) c = R.op s c := (round_alike h o c o').2
  unfold turn
  rw [if_pos o, if_pos o1, if_pos o2, if_pos (show R.ot (R.op (R.op (R.op s c) c) c) c = true by rw [ot_op o2, o2, ot_self]; rfl)]
  unfold twice at k; rw [e] at k; exact k
'''+a)
b="#print axioms OneOpposite.Reading.four_times\n"; assert s.count(b)==1; s=s.replace(b,b+"#print axioms OneOpposite.Reading.all_the_way_round\n")
open(T+'One6.lean','w',encoding='utf8').write(s)
s=open(C+'TwoIsForced.lean',encoding='utf8').read(); assert 'only_that_it_happened' not in s
a="end Reading\n/-- the four: the meaning alone; with made or not; with the sign; with both -/"; assert s.count(a)==1,s.count(a)
s=s.replace(a,'''/-- **14b. All that is left of a way round (CHAIN step 126).** Take any two ways to come back from x to the meaning and the sign of x, by whatever firings, however many. They are read
alike. So a view can tell at most that x is not one of them: that something happened, and not what, how often or in which order. -/
theorem only_that_it_happened (h : R.Carries) (h' : R.CarriesFirst) (u v u' v' : Th) (md : Made (.made u v)) (me : Made (.made u' v'))
    (a : mean (.made u v) = mean .x) (a' : mean (.made u' v') = mean .x) (b : rd (.made u v) = rd .x) (b' : rd (.made u' v') = rd .x) :
    R.say (.made u v) = R.say (.made u' v') :=
  made_things_alike h h' u v u' v' md me (a.trans a'.symm) (b.trans b'.symm)
'''+a)
b="#print axioms TwoIsForced.Reading.start_item\n"; assert s.count(b)==1; s=s.replace(b,b+"#print axioms TwoIsForced.Reading.only_that_it_happened\n")
open(T+'Two6.lean','w',encoding='utf8').write(s)
nx={1:2,2:3,3:1}; op=lambda s,t:(s[0]^t[0],s[1]^t[1]^int(s[0]==nx[t[0]]),1); TH=[(1,0,0),(2,0,0)]+[(m,e,1) for m in(1,2,3) for e in(0,1)]
K=[(s,c) for s in TH for c in TH if s[0]!=c[0]]
def tr(s,c,k):
    for _ in range(k): s=op(s,c)
    return s
col=lambda f:str([f(s,c) for s,c in K])
L=[f'# Step 126. The 8 things that are left on one pair: x and y, there at the start, and six made ones. All {len(K)} ways to take a thing s and turn it four times by a c that is other to it.','model Way {','  case ['+', '.join(f'k{i}' for i in range(len(K)))+']','}','read zero = '+str([0]*len(K)),
'read was_start = '+col(lambda s,c:1-s[2]),'read meaning_moved = '+col(lambda s,c:int(tr(s,c,4)[0]!=s[0])),'read sign_moved = '+col(lambda s,c:tr(s,c,4)[1]^s[1]),'read made_moved = '+col(lambda s,c:tr(s,c,4)[2]^s[2]),
'# the meaning and the sign are back','prove force(zero, 0, meaning_moved, 0)','prove force(zero, 0, sign_moved, 0)','# what moved is that a start item is now made, and nothing else','off = other(made_moved, was_start)','prove force(zero, 0, off, 0)','# so for some things all is back, and for some not','prove force(zero, 0, made_moved, "free")']
open(T+'50a.obl','w').write('\n'.join(L)+'\n')
