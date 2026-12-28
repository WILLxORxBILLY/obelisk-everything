import Span
import Gates

/-! The Shared Scalar Theorem. A finite list of translations and a finite
list of controls can be arbitrary, including empty or dependent.
Only restrictions of f to the witness family are used. -/
set_option autoImplicit false
namespace Response.Algebra
variable {W : Type} (B : Algebra W) {d : W} {xs zs : List W}

def Shares (d : W) (xs zs : List W) (f : W → W) : Prop :=
  (∀ t, B.Sees d t → B.Sees d (f t)) ∧
  (∀ t, B.Sees d t → f (f t) = B.join t d) ∧
  (∀ a ∈ xs, ∀ t, B.Sees d t → f (B.join t a) = B.join (f t) a) ∧
  (∀ b ∈ zs, ∀ t, B.Sees d t → f (B.shear d b t) = B.shear d b (f t))

private theorem group_sum (x y z : W) :
    B.join x (B.join y z) = B.join (B.join x y) z := by
  apply B.sep
  intro p
  simp only [B.law,Bool.xor_assoc]

private theorem commute_span (hx : B.Silent xs d)
    {f : W → W} (hf : B.Shares d xs zs f) {u : W} (hu : B.InSpan (d :: xs) u) :
    B.test d u = false ∧ ∀ t, B.Sees d t → f (B.join t u) = B.join (f t) u := by
  obtain ⟨keep,sq,moves,_⟩ := hf
  apply hu (fun a => B.test d a = false ∧
    ∀ t, B.Sees d t → f (B.join t a) = B.join (f t) a)
  · intro y h
    have empty (t : W) : B.join t y = t := by
      apply B.sep
      intro p
      rw [B.law,h,Bool.xor_false]
    exact ⟨(B.sym d y).trans (h d), fun t _ => by rw [empty,empty]⟩
  · intro y hy
    rcases List.mem_cons.mp hy with rfl|m
    · refine ⟨B.diag _,?_⟩
      intro t ht
      rw [← sq t ht,sq (f t) (keep t ht)]
    · exact ⟨(B.sym d y).trans (hx y m),moves y m⟩
  · rintro y z ⟨ey,cy⟩ ⟨ez,cz⟩
    refine ⟨by rw [B.second,ey,ez]; rfl,?_⟩
    intro t ht
    rw [B.group_sum,B.group_sum,cz _ (B.add_closed ey ht),cy t ht]

/-- Every displacement of an arbitrary commuting root is a usable
direction for a root built by a single step. -/
theorem shared_displacement (hx : B.Silent xs d) (hz : B.Silent zs d)
    {f : W → W} (hf : B.Shares d xs zs f) {t : W} (ht : B.Sees d t) :
    B.Silent (d :: zs) (B.join t (f t)) ∧ ¬B.InSpan (d :: xs) (B.join t (f t)) := by
  have keep := hf.1
  have sq := hf.2.1
  have zero (b) (m : b ∈ zs) (w) (hw : B.Sees d w) (off : B.test w b = false) :
      B.test (f w) b = false := by
    have e := hf.2.2.2 b m w hw
    cases j : B.test (f w) b
    · rfl
    · simp only [shear,off,j,Bool.false_eq_true,ite_false,ite_true] at e
      exact False.elim ((B.mate (keep w hw)).2.2.1 e.symm)
  constructor
  · intro b mb
    rw [B.second]
    rcases List.mem_cons.mp mb with rfl|m
    · rw [show B.test b t = true from ht,show B.test b (f t) = true from keep t ht]
      rfl
    · rw [B.sym b t,B.sym b (f t)]
      cases i : B.test t b
      · rw [zero b m t ht i]; rfl
      · cases j : B.test (f t) b
        · have bad := zero b m _ (keep t ht) j
          rw [sq t ht,B.law,i,B.sym d b,hz b m] at bad
          contradiction
        · rfl
  · intro h
    have wrong := (B.commute_span hx hf h).2 t ht
    have toF : B.join t (B.join t (f t)) = f t := by
      apply B.sep
      intro p
      rw [B.law,B.law]
      cases B.test t p <;> cases B.test (f t) p <;> rfl
    have back : B.join (f t) (B.join t (f t)) = t := by
      apply B.sep
      intro p
      rw [B.law,B.law]
      cases B.test t p <;> cases B.test (f t) p <;> rfl
    rw [toF,back,sq t ht] at wrong
    exact (B.mate ht).2.2.1 wrong

theorem shared_step (hz : B.Silent zs d) {u v : W}
    (hu : B.Silent (d :: zs) u) (hv : B.Silent (d :: xs) v)
    (hit : B.test u v = true) : B.Shares d xs zs (B.step d u v) := by
  have ud := hu d (by simp)
  have vd := hv d (by simp)
  refine ⟨fun _ h => B.step_closed ud v h,fun t _ => B.step_squared vd hit t,?_,?_⟩
  · intro a m t _
    have e := hv a (List.mem_cons.mpr (.inr m))
    apply B.sep
    intro p
    simp only [B.step_read,B.law,e,Bool.xor_false]
    cases B.test t p <;> cases B.test a p <;> cases B.test u p <;>
      cases B.test t v <;> cases B.test d p <;> rfl
  · intro b m t _
    have e := (B.sym u b).trans (hu b (List.mem_cons.mpr (.inr m)))
    have db := (B.sym d b).trans (hz b m)
    apply B.sep
    intro p
    simp only [B.shear_read,B.step_read,vd,db,e,Bool.and_false,Bool.xor_false]
    cases B.test t p <;> cases B.test t b <;> cases B.test u p <;>
      cases B.test t v <;> cases B.test d p <;> rfl

/-- Existence of any common square root reduces to one span test. -/
theorem shared_scalar (hd : B.Active d) (hx : B.Silent xs d) (hz : B.Silent zs d) :
    (∃ f, B.Shares d xs zs f) ↔
    ∃ u, B.Silent (d :: zs) u ∧ ¬B.InSpan (d :: xs) u := by
  constructor
  · rintro ⟨f,hf⟩
    obtain ⟨t,ht⟩ := hd
    exact ⟨_,B.shared_displacement hx hz hf (t := t) ht⟩
  · rintro ⟨u,hu,out⟩
    obtain ⟨v,hv,hit⟩ := B.witness_outside out
    exact ⟨_,B.shared_step hz hu hv hit⟩

end Response.Algebra
#print axioms Response.Algebra.shared_displacement
#print axioms Response.Algebra.shared_step
#print axioms Response.Algebra.shared_scalar
