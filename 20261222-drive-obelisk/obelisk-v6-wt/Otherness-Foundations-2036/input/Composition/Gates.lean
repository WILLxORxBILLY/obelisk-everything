import Root


/-! Two quarter-turns in the same comparison algebra. The two choices
are distinct on every witness. Only the reversed choice commutes with
both chosen generators. Juxtaposition of maps acts right to left. -/
set_option autoImplicit false
namespace Response.Algebra
variable {W : Type} (B : Algebra W) {a b d t : W}

def shear (d b t : W) := if B.test t b then B.join t d else t

theorem step_read (d a b t p : W) :
    B.test (B.step d a b t) p =
      ((B.test t p ^^ B.test a p) ^^ (B.test t b && B.test d p)) := by
  cases e : B.test t b <;> simp [step,e,B.law]

theorem shear_read (d b t p : W) :
    B.test (B.shear d b t) p = (B.test t p ^^ (B.test t b && B.test d p)) := by
  cases e : B.test t b <;> simp [shear,e,B.law]

theorem shear_closed (b : W) (h : B.Sees d t) : B.Sees d (B.shear d b t) := by
  unfold Sees at *
  cases e : B.test t b <;> simp [shear,e,B.second,h,B.diag d]

theorem add_closed (ha : B.test d a = false) (h : B.Sees d t) :
    B.Sees d (B.join t a) := by
  unfold Sees at *
  rw [B.second,h,ha]
  rfl

theorem shear_twice (hb : B.test d b = false) (t : W) :
    B.shear d b (B.shear d b t) = t := by
  cases h : B.test t b <;> simp [shear,h,B.law,hb,B.cancel]

theorem step_factor (d a b t : W) :
    B.step d a b t = B.join (B.shear d b t) a := by
  apply B.sep
  intro p
  rw [B.step_read,B.law,B.shear_read]
  exact Bool.xor_right_comm _ _ _

theorem order_bit (ab : B.test a b = true) (d t : W) :
    B.shear d b (B.join t a) = B.join (B.step d a b t) d := by
  rw [B.step_factor]
  cases h : B.test t b
  · simp [shear,B.law,h,ab]
  · apply B.sep
    intro p
    simp only [B.law,B.shear_read,h,ab]
    cases B.test t p <;> cases B.test a p <;> cases B.test d p <;> rfl

/-- For X(t)=t+a and Z(t)=t+B(t,b)d, reversing the parameters gives
a root of J commuting with both generators on exactly the same register. -/
theorem scalar_turn (ha : B.test d a = false) (hb : B.test d b = false)
    (ab : B.test a b = true) (t : W) :
    B.step d b a (B.step d b a t) = B.join t d ∧
    B.step d b a (B.join t a) = B.join (B.step d b a t) a ∧
    B.step d b a (B.shear d b t) = B.shear d b (B.step d b a t) := by
  refine ⟨B.step_squared ha ((B.sym b a).trans ab) t,?_,?_⟩
  · apply B.sep
    intro p
    simp only [B.law,B.step_read,B.diag a,Bool.xor_false]
    cases B.test t p <;> cases B.test a p <;> cases B.test b p <;>
      cases B.test t a <;> cases B.test d p <;> rfl
  · apply B.sep
    intro p
    simp only [B.shear_read,B.step_read,ha,hb,B.diag b,Bool.and_false,Bool.xor_false]
    cases B.test t p <;> cases B.test t b <;> cases B.test b p <;>
      cases B.test t a <;> cases B.test d p <;> rfl

/-- I R = R I is the third involution. -/
theorem product_axis (hb : B.test d b = false) (a t : W) :
    B.step d a b (B.step d b a t) = B.step d (B.join a b) (B.join a b) t := by
  apply B.sep
  intro p
  simp only [B.step_read,B.law,B.second,B.diag b,hb,Bool.and_false,Bool.xor_false]
  generalize B.test t p = i
  generalize B.test b p = j
  generalize B.test t a = k
  generalize B.test d p = l
  generalize B.test a p = u
  generalize B.test t b = v
  revert i j k l u v
  decide +kernel

theorem axis_twice (hc : B.test d a = false) (t : W) :
    B.step d a a (B.step d a a t) = t := by
  apply B.sep
  intro p
  simp only [B.step_read,hc,B.diag a,Bool.and_false,Bool.xor_false]
  cases B.test t p <;> cases B.test a p <;> cases B.test t a <;> cases B.test d p <;> rfl

theorem third_axis (ha : B.test d a = false) (hb : B.test d b = false)
    (ab : B.test a b = true) (t : W) :
    let Y := B.step d (B.join a b) (B.join a b)
    Y (Y t) = t ∧ Y (B.join t a) = B.join (B.join (Y t) a) d ∧
    Y (B.shear d b t) = B.join (B.shear d b (Y t)) d := by
  have hc : B.test d (B.join a b) = false := by rw [B.second,ha,hb]; rfl
  refine ⟨B.axis_twice hc t,?_,?_⟩
  · apply B.sep
    intro p
    simp only [B.step_read,B.law,B.second,B.diag a,ab]
    generalize B.test t p = i
    generalize B.test a p = j
    generalize B.test b p = k
    generalize B.test t a = l
    generalize B.test t b = u
    generalize B.test d p = v
    revert i j k l u v
    decide +kernel
  · apply B.sep
    intro p
    simp only [B.shear_read,B.step_read,B.law,B.second,ha,hb,ab,B.diag b]
    generalize B.test t p = i
    generalize B.test a p = j
    generalize B.test b p = k
    generalize B.test t a = l
    generalize B.test t b = u
    generalize B.test d p = v
    revert i j k l u v
    decide +kernel

end Response.Algebra
#print axioms Response.Algebra.order_bit
#print axioms Response.Algebra.scalar_turn
#print axioms Response.Algebra.product_axis
#print axioms Response.Algebra.third_axis

namespace Response.Algebra
variable {W : Type} (B : Algebra W) {a b d t : W}

theorem flip_read (v t p : W) :
    B.test (B.flipAt v t) p = (B.test t p ^^ (B.test t v && B.test v p)) := by
  cases h : B.test t v <;> simp [flipAt,h,B.law]

/-- Two native comparison flips around one join by a fixed nonwitness.
The formula contains no extra test, temporary copy or external bit. -/
theorem flip_join_flip (ha : B.test d a = false) (hb : B.test d b = false)
    (ab : B.test a b = true) (ht : B.Sees d t) :
    B.flipAt (B.join b d) (B.join (B.flipAt b t) a) = B.step d a b t := by
  have td := (B.sym t d).trans ht
  have ad := (B.sym a d).trans ha
  have bd := (B.sym b d).trans hb
  apply B.sep
  intro p
  simp only [B.flip_read,B.step_read,B.law,B.second,ad,bd,td,ab,B.diag b]
  generalize B.test t p = i
  generalize B.test t b = j
  generalize B.test a p = k
  generalize B.test b p = l
  generalize B.test d p = u
  revert i j k l u
  decide +kernel

/-- Each intermediate state stays in the original family. -/
theorem witness_stages (ha : B.test d a = false) (hb : B.test d b = false)
    (ht : B.Sees d t) : B.Sees d (B.flipAt b t) ∧ B.Sees d (B.join (B.flipAt b t) a) := by
  have hs : B.Sees d (B.flipAt b t) := by
    unfold Sees at *
    cases h : B.test t b <;> simp [flipAt,h,B.second,ht,hb]
  exact ⟨hs,B.add_closed ha hs⟩

/-- A circuit of joins and constants with at most one physical flip has
this form, with choices of whether the two summands are present. -/
def oneFlipShape (v w e : W) (linear used : Bool) (t : W) : W :=
  let base := if linear then B.join t v else v
  if used && B.test (B.join t w) e then B.join base e else base

theorem one_read (v w e : W) (l u : Bool) (t p : W) :
    B.test (B.oneFlipShape v w e l u t) p =
     ((B.test v p ^^ (l && B.test t p)) ^^
       (u && (B.test t e ^^ B.test w e) && B.test e p)) := by
  cases l <;> cases u <;> cases i : B.test t e <;> cases j : B.test w e <;>
    simp [oneFlipShape,B.law,i,j,Bool.xor_comm]

private theorem delta_input (v l x y u p q w e : Bool) :
    (((v ^^ (l && (x ^^ y))) ^^ (u && ((p ^^ q) ^^ w) && e)) ^^
     ((v ^^ (l && x)) ^^ (u && (p ^^ w) && e))) =
    ((l && y) ^^ (u && q && e)) := by
  revert v l x y u p q w e
  decide +kernel

private theorem delta_output (x y z a b c : Bool) :
    ((((x ^^ y) ^^ z) ^^ ((a ^^ b) && c)) ^^ ((x ^^ z) ^^ (a && c))) =
    (y ^^ (b && c)) := by
  revert x y z a b c
  decide +kernel

theorem two_flips_needed (ha : B.test d a = false) (hb : B.test d b = false)
    (ab : B.test a b = true) (hd : B.Active d) (v w e : W) (l u : Bool) :
    ¬ ∀ t, B.Sees d t → B.oneFlipShape v w e l u t = B.step d a b t := by
  obtain ⟨t,ht⟩ := hd
  intro same
  have delta (c : W) (hc : B.test d c = false) (p : W) :
      ((l && B.test c p) ^^ (u && B.test c e && B.test e p)) =
      (B.test c p ^^ (B.test c b && B.test d p)) := by
    have h := same (B.join t c) (B.add_closed hc ht)
    have h' := same t ht
    have eq : (B.test (B.oneFlipShape v w e l u (B.join t c)) p ^^ B.test (B.oneFlipShape v w e l u t) p) =
        (B.test (B.step d a b (B.join t c)) p ^^ B.test (B.step d a b t) p) := by rw [h,h']
    simp only [B.one_read,B.step_read,B.law] at eq
    rw [delta_input,delta_output] at eq
    exact eq
  have lin : l = true := by
    have h := delta d (B.diag d) e
    have hd' := delta d (B.diag d) t
    rw [B.diag,hb] at h
    rw [ht,hb] at hd'
    cases l <;> cases u <;> cases i : B.test d e <;> cases j : B.test e t <;>
      rw [i] at h <;> rw [i,j] at hd' <;> first | contradiction | rfl
  have ae : B.test a e = false := by
    have h := delta a ha a
    have hd' := delta a ha t
    rw [B.diag,B.sym e a,ha,ab] at h
    rw [ht,ab] at hd'
    rw [lin] at h hd'
    cases u <;> cases i : B.test a e <;> cases j : B.test a t <;> cases m : B.test e t <;>
      rw [i] at h <;> rw [i,j,m] at hd' <;> first | rfl | contradiction
  have contra := delta a ha t
  rw [lin,ht,ab,ae] at contra
  cases z : B.test a t <;> simp [z] at contra

end Response.Algebra
#print axioms Response.Algebra.flip_join_flip
#print axioms Response.Algebra.two_flips_needed
