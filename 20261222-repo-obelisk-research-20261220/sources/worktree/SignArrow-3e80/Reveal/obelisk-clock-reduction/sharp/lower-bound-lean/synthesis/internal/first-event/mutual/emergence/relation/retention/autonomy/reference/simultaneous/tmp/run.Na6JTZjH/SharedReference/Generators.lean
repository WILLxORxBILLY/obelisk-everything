namespace Generators
open Obelisk.One RefFrame RationalPorts
noncomputable section
variable {P : Type} {H : Op P} {A : Set P}

inductive has (H : Op P) (A : Set P) : P → Prop where
  | seed {x} : x ∈ A → has H A x
  | use {a b x} : has H A a → has H A b → has H A x → has H A (s H a b x)

def total (H : Op P) (A : Set P) := ∀ x, has H A x
theorem map {f : P → P} (e : preserves H f) {B : Set P} (k : ∀ x ∈ A, f x ∈ B)
    {x} (r : has H A x) : has H B (f x) := by
  induction r with
  | seed t => exact .seed (k _ t)
  | use _ _ _ i j l => rw [e];exact .use i j l
theorem unique {f g : P → P} (u : preserves H f) (v : preserves H g)
    (k : ∀ x ∈ A, f x = g x) {x} (r : has H A x) : f x = g x := by
  induction r with
  | seed t => exact k _ t
  | use _ _ _ i j l => rw [u,v,i,j,l]
theorem locks (k : total H A) : rigid H A :=
  fun e h x => unique e.property (g:=id) (fun _ _ _ => rfl) h (k x)

def std : Set Pt := {none,some 0,some 1}
theorem pole : has op std none := .seed (by simp [std])
theorem zero : has op std (some 0) := .seed (by simp [std])
theorem unit : has op std (some 1) := .seed (by simp [std])
theorem negate {x : ℚ} (k : has op std (some x)) : has op std (some (-x)) := by
  have e := has.use pole zero k
  simpa [affine] using e
theorem reciprocate {p : ℚ} (e : p ≠ 0) (u : has op std (some p)) :
    has op std (some p⁻¹) := by
  have k : s op (some 1) (some (-1)) (some p) = some p⁻¹ := by
    rw [harmonic (by norm_num)]
    simp only [form,det];field_simp;ring
  rw [← k];exact .use unit (negate unit) u
theorem scaleNat {p : ℚ} (j : p ≠ 0) (g : has op std (some p)) (n : ℕ) :
    has op std (some (n*p)) := by
  induction n with
  | zero => simpa using zero
  | succ n ih =>
    have v := has.use pole (has.use zero g pole) (has.use pole zero ih)
    rw [← Coordinates.step,Concrete.stepQ _ _ j] at v
    simpa [add_mul] using v
theorem scaleInt {p : ℚ} (j : p ≠ 0) (g : has op std (some p)) (n : ℤ) :
    has op std (some (n*p)) := by
  cases n with
  | ofNat n => simpa using scaleNat j g n
  | negSucc n =>
    have u := negate (scaleNat j g (n+1))
    convert u using 2
    push_cast;ring
theorem rational : total op std := by
  rintro (_|q)
  · exact pole
  have d : (q.den:ℚ) ≠ 0 := by exact_mod_cast q.den_ne_zero
  have v : has op std (some (q.den:ℚ)) := by simpa using scaleNat one_ne_zero unit q.den
  have k := scaleInt (inv_ne_zero d) (reciprocate d v) q.num
  rwa [← div_eq_mul_inv,Rat.num_div_den] at k
theorem triple {a b c : Pt} (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    total op {a,b,c} := by
  obtain ⟨g,h,l,m,n⟩ := TripleLoss.normalize ab ac bc
  intro x
  have k (y : Pt) (p : y ∈ std) : g.symm y ∈ ({a,b,c}:Set Pt) := by
    simp only [std,Set.mem_insert_iff,Set.mem_singleton_iff] at p ⊢
    rcases p with p|p|p
    · exact Or.inl (g.symm_apply_eq.mpr (p.trans l.symm))
    · exact Or.inr (Or.inl (g.symm_apply_eq.mpr (p.trans m.symm)))
    · exact Or.inr (Or.inr (g.symm_apply_eq.mpr (p.trans n.symm)))
  simpa using map (H:=op) (f:=g.symm) (natural (undo h)) k (rational (g x))
end
end Generators
