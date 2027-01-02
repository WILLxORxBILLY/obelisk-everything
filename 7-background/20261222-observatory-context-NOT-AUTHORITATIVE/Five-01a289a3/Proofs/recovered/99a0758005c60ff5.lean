import OneCell

/-!
A comparison flip respects the square sign of a signed lift precisely when
its active direction has negative square. Works directly with the existing
profile algebra, in arbitrary dimension. The group extension result in the
accompanying note has a separate, written proof.
-/
set_option autoImplicit false
namespace Response.Algebra
variable {W : Type} (B : Algebra W) {q : W → Bool} {d x : W}

def RefinesComparison (q : W → Bool) : Prop :=
  ∀ a b, q (B.join a b) = xor (xor (q a) (q b)) (B.test a b)

def RespectsFlips (q : W → Bool) : Prop :=
  ∀ a t, q (B.flipAt a t) = q t

theorem flip_sign (r : B.RefinesComparison q) (hd : B.Active d) :
    (∀ t, q (B.flipAt d t) = q t) ↔ q d = true := by
  constructor
  · obtain ⟨t,h⟩ := hd
    intro keep
    have ht := keep t
    simp only [flipAt,B.sym t d,h,ite_true,r t d] at ht
    cases hq : q d
    · rw [hq] at ht
      cases e : q t <;> rw [e] at ht <;> contradiction
    · rfl
  · intro neg t
    cases h : B.test t d <;> simp [flipAt,h,r t d,neg]

theorem zero_active (u : W) (h : ¬ B.Active u) : u = B.join d d := by
  apply B.same_silent h
  rintro ⟨t,ht⟩
  simp [B.law] at ht

theorem sign_orthogonal (r : B.RefinesComparison q) (k : B.RespectsFlips q)
    {a b : W} (ha : B.Active a) (hb : B.Active b) (e : B.test a b = false) :
    a = b := by
  have neg (v : W) (hv : B.Active v) := (B.flip_sign r hv).mp (k v)
  have off : ¬ B.Active (B.join a b) := by
    intro yes
    have ht := neg _ yes
    rw [r,neg _ ha,neg _ hb,e] at ht
    contradiction
  apply B.sep
  intro t
  have h := Bool.eq_false_iff.mpr (fun z => off ⟨t,z⟩)
  rw [B.law] at h
  cases u : B.test a t <;> cases v : B.test b t <;> rw [u,v] at h <;> first | rfl | contradiction

/-- An extra profile rules out all fully flip-invariant binary square signs.
Conversely, in a single cell the sign is negative on the three active profiles. -/
theorem sign_iff_required (h : B.Sees d x) :
    (∃ f, B.RefinesComparison f ∧ B.RespectsFlips f) ↔ B.Requires d x := by
  rw [B.requires_iff h]
  unfold Sees at h
  constructor
  · rintro ⟨f,r,k⟩ t
    by_cases ht : B.Active t
    · have hd : B.Active d := ⟨x,h⟩
      have hx : B.Active x := ⟨d,(B.sym x d).trans h⟩
      cases a : B.test t d
      · exact .inr (.inl (B.sign_orthogonal r k ht hd a))
      cases b : B.test t x
      · exact .inr (.inr (.inl (B.sign_orthogonal r k ht hx b)))
      have hy : B.Active (B.join x d) := ⟨x,by rw [B.law,B.diag,h]; rfl⟩
      exact .inr (.inr (.inr (B.sign_orthogonal r k ht hy (by rw [B.second,b,a]; rfl))))
    · exact .inl (B.zero_active t ht)
  · intro all
    let f := fun a => B.test a d || B.test a x
    have ref : B.RefinesComparison f := by
      intro a b
      rcases all a with ea|ea|ea|ea <;> rcases all b with eb|eb|eb|eb <;> rw [ea,eb] <;>
        simp [f,B.law,B.second,B.diag x,B.diag d,B.sym x d,h]
    refine ⟨f,ref,?_⟩
    intro a t
    by_cases ha : B.Active a
    · apply (B.flip_sign ref ha).mpr _ t
      rcases all a with ea|ea|ea|ea <;> subst a
      · obtain ⟨u,hu⟩ := ha
        simp [B.law] at hu
      all_goals simp [f,B.law,B.sym x d,h,B.diag x,B.diag d]
    · have off : B.test t a = false := by
        rw [B.sym t a]
        exact Bool.eq_false_iff.mpr (fun z => ha ⟨t,z⟩)
      simp [flipAt,off]

end Response.Algebra
#print axioms Response.Algebra.flip_sign
#print axioms Response.Algebra.sign_orthogonal
#print axioms Response.Algebra.sign_iff_required

namespace Response.Algebra
variable {W : Type} (B : Algebra W) {d : W}

theorem flip_conjugate (a b t : W) :
    B.flipAt a (B.flipAt b (B.flipAt a t)) = B.flipAt (B.flipAt a b) t := by
  have natural (x y : W) :
      B.flipAt a (B.flipAt y x) = B.flipAt (B.flipAt a y) (B.flipAt a x) := by
    have auto := B.flip_auto a
    unfold flipAt at *
    cases h : B.test x y <;>
      simp only [auto.2 x y,h,B.respects auto x y,ite_true,Bool.false_eq_true,ite_false]
  rw [natural,B.twice]

/-- Any missing active direction is the middle flip conjugated by another
witness flip. The two chosen directions both witness the SAME d. -/
theorem witness_flips (hd : B.Active d) (v : W) (hv : B.Active v)
    (miss : ¬B.Sees d v) :
    ∃ a b, B.Sees d a ∧ B.Sees d b ∧
       ∀ t, B.flipAt a (B.flipAt b (B.flipAt a t)) = B.flipAt v t := by
  obtain ⟨s,hs⟩ := hd
  obtain ⟨z,hz⟩ := hv
  obtain ⟨a,_,da,va⟩ := B.common (P := fun _ => True) (fun _ _ _ _ => trivial)
    (x := d) (y := v) ⟨s,trivial,hs⟩ ⟨z,trivial,hz⟩
  have dv : B.test d v = false := Bool.eq_false_iff.mpr miss
  refine ⟨a,B.join v a,da,?_,?_⟩
  · unfold Sees
    rw [B.second,dv,da]
    rfl
  intro t
  have key : B.flipAt a (B.join v a) = v := by
    simp [flipAt,B.law,va,B.diag a,B.cancel]
  rw [B.flip_conjugate,key]

def WitnessStable (d : W) (q : W → Bool) :=
  ∀ a, B.Sees d a → ∀ t, q (B.flipAt a t) = q t

theorem witness_iff_all (hd : B.Active d) (q : W → Bool) :
    B.WitnessStable d q ↔ B.RespectsFlips q := by
  refine ⟨?_,fun k a _ => k a⟩
  intro k v t
  by_cases h : B.Sees d v
  · exact k _ h t
  by_cases hv : B.Active v
  · obtain ⟨a,b,ha,hb,f⟩ := B.witness_flips hd v hv h
    rw [← f,k _ ha,k _ hb,k _ ha]
  · have off : B.test t v = false := by
      rw [B.sym t v]
      exact Bool.eq_false_iff.mpr (fun z => hv ⟨t,z⟩)
    simp [flipAt,off]

/-- Direct comparison agrees with distinguishability on active profiles
exactly when one witness family permits a stable binary square sign. -/
theorem witness_sign_iff_fixed (hd : B.Active d) :
    (∃ q, B.RefinesComparison q ∧ B.WitnessStable d q) ↔ B.ActiveFixed := by
  rw [B.active_fixed_iff_cell ⟨d,hd⟩]
  constructor
  · rintro ⟨q,r,k⟩
    obtain ⟨x,hx⟩ := hd
    have hx' : B.Sees d x := hx
    exact ⟨d,x,hx,(B.requires_iff hx').mp ((B.sign_iff_required hx').mp
      ⟨q,r,(B.witness_iff_all ⟨x,hx⟩ q).mp k⟩)⟩
  · rintro ⟨a,b,ab,all⟩
    have ab' : B.Sees a b := ab
    obtain ⟨q,r,k⟩ := (B.sign_iff_required ab').mpr ((B.requires_iff ab').mpr all)
    exact ⟨q,r,(B.witness_iff_all hd q).mpr k⟩

end Response.Algebra
#print axioms Response.Algebra.witness_flips
#print axioms Response.Algebra.witness_iff_all
#print axioms Response.Algebra.witness_sign_iff_fixed

namespace Response.Algebra
variable {W : Type} (B : Algebra W) {d : W}

/-- The partner is internal to the witnesses, for every active distinction. -/
def partner (d : W) (u : B.Witnesses d) : B.Witnesses d :=
  ⟨B.join u.val d,(B.mate u.property).1⟩

theorem partner_twice (u : B.Witnesses d) :
    B.partner d (B.partner d u) = u :=
  Subtype.ext (B.cancel u.val d)

theorem partner_free (u : B.Witnesses d) :
    B.partner d u ≠ u := by
  intro eq
  exact (B.mate u.property).2.2.1 (congrArg Subtype.val eq)

def swapSlots (u : B.Witnesses d × B.Witnesses d) := (u.2,u.1)
def changeSecond (u : B.Witnesses d × B.Witnesses d) := (u.1,B.partner d u.2)
def changeBoth (u : B.Witnesses d × B.Witnesses d) := (B.partner d u.1,B.partner d u.2)

theorem paired_laws (u : B.Witnesses d × B.Witnesses d) :
    B.swapSlots (B.swapSlots u) = u ∧ B.changeSecond (B.changeSecond u) = u ∧
    B.swapSlots (B.changeSecond u) = B.changeBoth (B.changeSecond (B.swapSlots u)) ∧
    B.swapSlots (B.changeSecond (B.swapSlots (B.changeSecond u))) = B.changeBoth u ∧
    B.changeBoth (B.changeBoth u) = u ∧ B.changeBoth u ≠ u := by
  have ne : B.changeBoth u ≠ u := fun e => B.partner_free u.1 (congrArg Prod.fst e)
  exact ⟨rfl,by simp [changeSecond,B.partner_twice],
    by simp [swapSlots,changeBoth,changeSecond,B.partner_twice],
    rfl,by simp [changeBoth,B.partner_twice],ne⟩

/-- The very same first-slot probe reads opposite bits in the two orders,
yet their outputs differ only by simultaneous replacement of both partners. -/
theorem order_probe (u : B.Witnesses d × B.Witnesses d) :
    let a := B.swapSlots (B.changeSecond u)
    let b := B.changeSecond (B.swapSlots u)
    a = B.changeBoth b ∧ B.test u.2.val a.1.val = true ∧ B.test u.2.val b.1.val = false :=
  ⟨(B.paired_laws u).2.2.1,(B.mate u.2.property).2.1,B.diag _⟩

end Response.Algebra
#print axioms Response.Algebra.paired_laws
#print axioms Response.Algebra.order_probe

namespace WitnessPhase
/-- When the image of an involution is kR in the fibre of R = XZ,
commutation of that correction with R forces k² = R² if R⁴ = 1.
All group-level hypotheses used in this calculation are explicit. -/
theorem correction_square {G : Type} (mul : G → G → G) (e k R : G)
    (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c))
    (left : ∀ a, mul e a = a) (right : ∀ a, mul a e = a)
    (commutes : mul R k = mul k R)
    (fourth : mul (mul R R) (mul R R) = e)
    (lifted : mul (mul k R) (mul k R) = e) :
    mul k k = mul R R := by
  have p : mul (mul k k) (mul R R) = e := by
    rw [assoc k k,← assoc k R R,← commutes,assoc R k R,← assoc k R]
    exact lifted
  calc
    mul k k = mul (mul k k) e := (right _).symm
    _ = mul (mul k k) (mul (mul R R) (mul R R)) := by rw [fourth]
    _ = mul R R := by rw [← assoc,p,left]
end WitnessPhase
#print axioms WitnessPhase.correction_square
