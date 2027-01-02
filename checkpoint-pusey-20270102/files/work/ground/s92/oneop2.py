p='/tmp/claude-0/s/503938981348/scratchpad/work/ground/s92/OneOpposite.lean'; s=open(p,encoding='utf8').read(); assert 'signR' not in s
new='''/-! ## The demand is met in every frame: by the sign -/
/-- a frame with its charge q, and a rule β that gives the sign that order leaves (step 100: every frame has one) -/
structure Signed where
  V : Type
  add : V → V → V
  B : V → V → Bool
  q : V → Bool
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  back : ∀ a b, add (add a b) b = a
  Bsymm : ∀ x y, B x y = B y x
  Badd : ∀ x y w, B (add x y) w = xor (B x w) (B y w)
  Bself : ∀ x, B x x = false
  charge : ∀ x y, q (add x y) = xor (xor (q x) (q y)) (B x y)
  β : V → V → Bool
  l : ∀ x y w, β (add x y) w = xor (β x w) (β y w)
  r : ∀ x y w, β w (add x y) = xor (β w x) (β w y)
  cmp : ∀ x y, xor (β x y) (β y x) = B x y
  sq : ∀ x, β x x = q x
variable (W : Signed)
/-- the charged meanings, each with a sign -/
def Signed.T : Type := { p : W.V × Bool // W.q p.1 = true }
def Signed.fire (s t : W.T) : W.T :=
  if o : W.B s.1.1 t.1.1 = true then ⟨(W.add s.1.1 t.1.1, xor (xor s.1.2 t.1.2) (W.β s.1.1 t.1.1)), by show W.q (W.add _ _) = true; rw [W.charge, s.2, t.2, o]; rfl⟩ else s
theorem Signed.fire_val (s t : W.T) (o : W.B s.1.1 t.1.1 = true) : (W.fire s t).1 = (W.add s.1.1 t.1.1, xor (xor s.1.2 t.1.2) (W.β s.1.1 t.1.1)) := by
  unfold Signed.fire; rw [dif_pos o]
def Signed.reading : Reading where
  V := W.V
  add := W.add
  B := W.B
  comm := W.comm
  back := W.back
  Bsymm := W.Bsymm
  Badd := W.Badd
  Bself := W.Bself
  S := W.T
  m := fun s => s.1.1
  op := W.fire
  m_op := fun s t o => congrArg Prod.fst (W.fire_val s t o)
/-- **5.** The sign meets the demand in every frame, from both sides. -/
theorem the_sign_meets_it : W.reading.Carries := by
  have add4 : ∀ p r a, W.add (W.add p a) (W.add r a) = W.add p r := fun p r a => by
    rw [W.comm r a, ← W.assoc, W.back]
  have add4' : ∀ p r a, W.add (W.add a p) (W.add a r) = W.add p r := fun p r a => by rw [W.comm a p, W.comm a r, add4]
  have swap : ∀ p r a, W.add (W.add p a) r = W.add (W.add p r) a := fun p r a => by rw [W.assoc, W.comm a r, ← W.assoc]
  constructor
  · intro c s t (o : W.B s.1.1 t.1.1 = true)
    have cc := W.sq c.1.1; rw [c.2] at cc
    have x1 := W.cmp t.1.1 c.1.1
    have st : (W.fire s t).1 = _ := W.fire_val s t o
    have mst : W.B (W.fire s t).1.1 c.1.1 = xor (W.B s.1.1 c.1.1) (W.B t.1.1 c.1.1) := by rw [st]; exact W.Badd _ _ _
    unfold Reading.turn; apply Subtype.ext
    show (if W.B (W.fire s t).1.1 c.1.1 = true then W.fire (W.fire s t) c else W.fire s t).1 =
      (W.fire (if W.B s.1.1 c.1.1 = true then W.fire s c else s) (if W.B t.1.1 c.1.1 = true then W.fire t c else t)).1
    cases a : W.B s.1.1 c.1.1 <;> cases b : W.B t.1.1 c.1.1
    · rw [if_neg (by rw [mst, a, b]; decide), if_neg (by decide), if_neg (by decide)]
    · have n : W.B (W.fire s t).1.1 c.1.1 = true := by rw [mst, a, b]; rfl
      have n' : W.B s.1.1 (W.fire t c).1.1 = true := by rw [W.fire_val t c b]; show W.B _ (W.add _ _) = _; rw [W.Bsymm, W.Badd, W.Bsymm t.1.1, o, W.Bsymm c.1.1, a]; rfl
      rw [if_pos n, if_neg (by decide), if_pos rfl, W.fire_val _ _ n, W.fire_val _ _ n', st, W.fire_val t c b]
      refine Prod.ext (W.assoc _ _ _) ?_
      show xor (xor (xor (xor s.1.2 t.1.2) (W.β s.1.1 t.1.1)) c.1.2) (W.β (W.add s.1.1 t.1.1) c.1.1) = xor (xor s.1.2 (xor (xor t.1.2 c.1.2) (W.β t.1.1 c.1.1))) (W.β s.1.1 (W.add t.1.1 c.1.1))
      rw [W.l, W.r]
      cases s.1.2 <;> cases t.1.2 <;> cases c.1.2 <;> cases W.β s.1.1 t.1.1 <;> cases W.β s.1.1 c.1.1 <;> cases W.β t.1.1 c.1.1 <;> rfl
    · have n : W.B (W.fire s t).1.1 c.1.1 = true := by rw [mst, a, b]; rfl
      have n' : W.B (W.fire s c).1.1 t.1.1 = true := by rw [W.fire_val s c a]; show W.B (W.add _ _) _ = _; rw [W.Badd, o, W.Bsymm c.1.1, b]; rfl
      rw [if_pos n, if_pos rfl, if_neg (by decide), W.fire_val _ _ n, W.fire_val _ _ n', st, W.fire_val s c a]
      refine Prod.ext (swap _ _ _).symm ?_
      show xor (xor (xor (xor s.1.2 t.1.2) (W.β s.1.1 t.1.1)) c.1.2) (W.β (W.add s.1.1 t.1.1) c.1.1) = xor (xor (xor (xor s.1.2 c.1.2) (W.β s.1.1 c.1.1)) t.1.2) (W.β (W.add s.1.1 c.1.1) t.1.1)
      rw [W.l, W.l]; rw [b] at x1; revert x1
      cases s.1.2 <;> cases t.1.2 <;> cases c.1.2 <;> cases W.β s.1.1 t.1.1 <;> cases W.β s.1.1 c.1.1 <;> cases W.β t.1.1 c.1.1 <;> cases W.β c.1.1 t.1.1 <;> decide
    · have n' : W.B (W.fire s c).1.1 (W.fire t c).1.1 = true := by
        rw [W.fire_val s c a, W.fire_val t c b]; show W.B (W.add _ _) (W.add _ _) = _
        rw [W.Badd, W.Bsymm s.1.1, W.Bsymm c.1.1, W.Badd, W.Badd, W.Bsymm t.1.1 s.1.1, o, W.Bsymm c.1.1 s.1.1, a, b, W.Bself]; rfl
      rw [if_neg (by rw [mst, a, b]; decide), if_pos rfl, if_pos rfl, W.fire_val _ _ n', st, W.fire_val s c a, W.fire_val t c b]
      refine Prod.ext (add4 _ _ _).symm ?_
      show xor (xor s.1.2 t.1.2) (W.β s.1.1 t.1.1) = xor (xor (xor (xor s.1.2 c.1.2) (W.β s.1.1 c.1.1)) (xor (xor t.1.2 c.1.2) (W.β t.1.1 c.1.1))) (W.β (W.add s.1.1 c.1.1) (W.add t.1.1 c.1.1))
      rw [W.l, W.r, W.r, cc]; rw [b] at x1; revert x1
      cases s.1.2 <;> cases t.1.2 <;> cases c.1.2 <;> cases W.β s.1.1 t.1.1 <;> cases W.β s.1.1 c.1.1 <;> cases W.β t.1.1 c.1.1 <;> cases W.β c.1.1 t.1.1 <;> decide
  · intro c s t (o : W.B s.1.1 t.1.1 = true)
    have cc := W.sq c.1.1; rw [c.2] at cc
    have x1 := W.cmp s.1.1 c.1.1
    have st : (W.fire s t).1 = _ := W.fire_val s t o
    have mst : W.B (W.fire s t).1.1 c.1.1 = xor (W.B s.1.1 c.1.1) (W.B t.1.1 c.1.1) := by rw [st]; exact W.Badd _ _ _
    unfold Reading.turnFirst; apply Subtype.ext
    show (if W.B (W.fire s t).1.1 c.1.1 = true then W.fire c (W.fire s t) else W.fire s t).1 =
      (W.fire (if W.B s.1.1 c.1.1 = true then W.fire c s else s) (if W.B t.1.1 c.1.1 = true then W.fire c t else t)).1
    cases a : W.B s.1.1 c.1.1 <;> cases b : W.B t.1.1 c.1.1
    · rw [if_neg (by rw [mst, a, b]; decide), if_neg (by decide), if_neg (by decide)]
    · have b' : W.B c.1.1 t.1.1 = true := by rw [W.Bsymm]; exact b
      have n : W.B (W.fire s t).1.1 c.1.1 = true := by rw [mst, a, b]; rfl
      have n2 : W.B c.1.1 (W.fire s t).1.1 = true := by rw [W.Bsymm]; exact n
      have n' : W.B s.1.1 (W.fire c t).1.1 = true := by rw [W.fire_val c t b']; show W.B _ (W.add _ _) = _; rw [W.Bsymm, W.Badd, W.Bsymm t.1.1, o, W.Bsymm c.1.1, a]; rfl
      rw [if_pos n, if_neg (by decide), if_pos rfl, W.fire_val _ _ n2, W.fire_val _ _ n', st, W.fire_val c t b']
      refine Prod.ext (show W.add c.1.1 (W.add s.1.1 t.1.1) = W.add s.1.1 (W.add c.1.1 t.1.1) by rw [← W.assoc, W.comm c.1.1 s.1.1, W.assoc]) ?_
      show xor (xor c.1.2 (xor (xor s.1.2 t.1.2) (W.β s.1.1 t.1.1))) (W.β c.1.1 (W.add s.1.1 t.1.1)) = xor (xor s.1.2 (xor (xor c.1.2 t.1.2) (W.β c.1.1 t.1.1))) (W.β s.1.1 (W.add c.1.1 t.1.1))
      rw [W.r, W.r]; rw [a] at x1; revert x1
      cases s.1.2 <;> cases t.1.2 <;> cases c.1.2 <;> cases W.β s.1.1 t.1.1 <;> cases W.β s.1.1 c.1.1 <;> cases W.β c.1.1 s.1.1 <;> cases W.β c.1.1 t.1.1 <;> decide
    · have a' : W.B c.1.1 s.1.1 = true := by rw [W.Bsymm]; exact a
      have n : W.B (W.fire s t).1.1 c.1.1 = true := by rw [mst, a, b]; rfl
      have n2 : W.B c.1.1 (W.fire s t).1.1 = true := by rw [W.Bsymm]; exact n
      have n' : W.B (W.fire c s).1.1 t.1.1 = true := by rw [W.fire_val c s a']; show W.B (W.add _ _) _ = _; rw [W.Badd, o, W.Bsymm c.1.1, b]; rfl
      rw [if_pos n, if_pos rfl, if_neg (by decide), W.fire_val _ _ n2, W.fire_val _ _ n', st, W.fire_val c s a']
      refine Prod.ext (W.assoc _ _ _).symm ?_
      show xor (xor c.1.2 (xor (xor s.1.2 t.1.2) (W.β s.1.1 t.1.1))) (W.β c.1.1 (W.add s.1.1 t.1.1)) = xor (xor (xor (xor c.1.2 s.1.2) (W.β c.1.1 s.1.1)) t.1.2) (W.β (W.add c.1.1 s.1.1) t.1.1)
      rw [W.r, W.l]
      cases s.1.2 <;> cases t.1.2 <;> cases c.1.2 <;> cases W.β s.1.1 t.1.1 <;> cases W.β c.1.1 s.1.1 <;> cases W.β c.1.1 t.1.1 <;> rfl
    · have a' : W.B c.1.1 s.1.1 = true := by rw [W.Bsymm]; exact a
      have b' : W.B c.1.1 t.1.1 = true := by rw [W.Bsymm]; exact b
      have n' : W.B (W.fire c s).1.1 (W.fire c t).1.1 = true := by
        rw [W.fire_val c s a', W.fire_val c t b']; show W.B (W.add _ _) (W.add _ _) = _
        rw [W.Badd, W.Bsymm c.1.1, W.Bsymm s.1.1, W.Badd, W.Badd, W.Bself, b, a', W.Bsymm t.1.1 s.1.1, o]; rfl
      rw [if_neg (by rw [mst, a, b]; decide), if_pos rfl, if_pos rfl, W.fire_val _ _ n', st, W.fire_val c s a', W.fire_val c t b']
      refine Prod.ext (add4' _ _ _).symm ?_
      show xor (xor s.1.2 t.1.2) (W.β s.1.1 t.1.1) = xor (xor (xor (xor c.1.2 s.1.2) (W.β c.1.1 s.1.1)) (xor (xor c.1.2 t.1.2) (W.β c.1.1 t.1.1))) (W.β (W.add c.1.1 s.1.1) (W.add c.1.1 t.1.1))
      rw [W.l, W.r, W.r, cc]; rw [a] at x1; revert x1
      cases s.1.2 <;> cases t.1.2 <;> cases c.1.2 <;> cases W.β s.1.1 t.1.1 <;> cases W.β s.1.1 c.1.1 <;> cases W.β c.1.1 s.1.1 <;> cases W.β c.1.1 t.1.1 <;> decide
/-- **6.** And there the opposite is no other thing with the same name: [s, t] and [t, s] are two, with one meaning. -/
theorem opposite_is_another (s t : W.T) (o : W.B s.1.1 t.1.1 = true) : (W.fire s t).1.1 = (W.fire t s).1.1 ∧ W.fire s t ≠ W.fire t s := by
  have o' : W.B t.1.1 s.1.1 = true := by rw [W.Bsymm]; exact o
  refine ⟨by rw [W.fire_val s t o, W.fire_val t s o']; exact W.comm _ _, fun e => ?_⟩
  have k : (W.fire s t).1.2 = (W.fire t s).1.2 := by rw [e]
  rw [W.fire_val s t o, W.fire_val t s o'] at k
  have x := W.cmp s.1.1 t.1.1; rw [o] at x
  have k' : xor (xor s.1.2 t.1.2) (W.β s.1.1 t.1.1) = xor (xor t.1.2 s.1.2) (W.β t.1.1 s.1.1) := k
  revert k' x; cases s.1.2 <;> cases t.1.2 <;> cases W.β s.1.1 t.1.1 <;> cases W.β t.1.1 s.1.1 <;> decide
end OneOpposite
'''
assert s.count("end OneOpposite\n")==1
s=s.replace("end OneOpposite\n",new).rstrip('\n')+"\n#print axioms OneOpposite.the_sign_meets_it\n#print axioms OneOpposite.opposite_is_another\n"
open('/tmp/claude-0/s/503938981348/scratchpad/work/ground/s92/One2.lean','w',encoding='utf8').write(s)
