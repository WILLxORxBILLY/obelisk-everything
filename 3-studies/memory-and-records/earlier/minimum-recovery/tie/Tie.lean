import Balance

/-! Binary difference alone, self-comparison, the actual crossed experiment,
and an exact symmetry criterion. No matrix or probability law for the
direct reader is used. -/
namespace Tie
open Balance Pooled Forcing
noncomputable section

/-- For all ordered pairs of positions including the diagonal. -/
theorem counting (a b : ℕ) : 2*a*b = a^2 + b^2 ↔ a = b := by
  constructor
  · intro h
    have e : 2*(a:ℤ)*b = (a:ℤ)^2 + (b:ℤ)^2 := by exact_mod_cast h
    have z : ((a:ℤ)-b)^2 = 0 := by nlinarith
    exact_mod_cast sub_eq_zero.mp (sq_eq_zero_iff.mp z)
  · rintro rfl
    ring

/-- Independent copies of the very same binary observation. -/
theorem self (p : ℝ) : p*(1-p)+(1-p)*p = 1/2 ↔ p = 1/2 := by
  constructor
  · intro h
    have z : (2*p-1)^2 = 0 := by nlinarith
    linarith [sq_eq_zero_iff.mp z]
  · rintro rfl
    norm_num

theorem same_charge (s : Raw) :
    Balance.mismatch fair s s = 1/2 ↔ s.x = 0 ∧ s.y = 0 ∧ s.z = 0 := by
  have h := contrast_formula fair s s
  unfold contrast at h
  simp only [fair] at h
  constructor
  · intro e
    change Balance.mismatch fair s s = 1/2 at e
    have k : s.x^2+s.y^2+s.z^2 = 0 := by
      change 1 - 2 * Balance.mismatch fair s s = _ at h
      linarith
    exact ⟨by nlinarith [sq_nonneg s.y,sq_nonneg s.z],
      by nlinarith [sq_nonneg s.x,sq_nonneg s.z],by nlinarith [sq_nonneg s.x,sq_nonneg s.y]⟩
  · rintro ⟨x,y,z⟩
    norm_num [Balance.mismatch,fair,other,x,y,z]

/-- R records relabellings that preserve an answer. rev exchanges its names.
An equivariant probability is forced to tie at x exactly when a
relabelling takes x to its reversal. No probability formula is assumed. -/
theorem symmetry {A : Type} (R : A → A → Prop) (eqv : Equivalence R)
    (rev : A → A) (inv : Function.Involutive rev)
    (congr : ∀ a b, R a b → R (rev a) (rev b)) (x : A) :
    (∀ p : A → ℝ, (∀ y, 0 ≤ p y ∧ p y ≤ 1) →
      (∀ a b, R a b → p a = p b) → (∀ y, p (rev y) = 1 - p y) → p x = 1/2)
      ↔ R x (rev x) := by
  classical
  constructor
  · intro force
    by_contra miss
    let p : A → ℝ := fun y => if R x y then 1 else if R (rev x) y then 0 else 1/2
    have bounded : ∀ y, 0 ≤ p y ∧ p y ≤ 1 := by
      intro y
      unfold p
      split_ifs <;> norm_num
    have respects : ∀ a b, R a b → p a = p b := by
      intro a b e
      have transport (z : A) : R z a ↔ R z b :=
        ⟨fun f => eqv.trans f e,fun f => eqv.trans f (eqv.symm e)⟩
      simp only [p,transport x,transport (rev x)]
    have opposite : ∀ y, p (rev y) = 1 - p y := by
      intro y
      have flip (a b : A) : R a (rev b) ↔ R (rev a) b := by
        constructor
        · intro f
          simpa only [inv b] using congr a (rev b) f
        · intro f
          simpa only [inv a] using congr (rev a) b f
      have disjoint (e : R x y) (f : R (rev x) y) := miss (eqv.trans e (eqv.symm f))
      simp only [p,flip x y,flip (rev x) y,inv x]
      split_ifs <;> norm_num1
      grind
    have z := force p bounded respects opposite
    simp [p,eqv.refl x] at z

  · intro e p _ keep flip
    linarith [keep x (rev x) e, flip x]

def s : Raw := ⟨2/3,1/3,-2/3⟩
def n : Raw := ⟨1/3,2/3,2/3⟩

theorem crossed :
    dot s s = 1 ∧ dot n n = 1 ∧
    other s.x n.x = 7/18 ∧ other s.y n.y = 7/18 ∧ other s.z n.z = 13/18 ∧
    Balance.mismatch fair s n = 1/2 := by
  norm_num [s,n,dot,other,Balance.mismatch,fair]

/-- Two possible off-axis comparison rules. On the full finite system
the axes use the same calibrations in both tables. -/
def common (u v : ℝ) : ℝ := if u*v > 0 then 1 else 0
def accept (b : Bool) (u v : Raw) : ℝ :=
  if u.x = v.x ∧ u.y = v.y ∧ u.z = v.z then 1 else
  if u.x = -v.x ∧ u.y = -v.y ∧ u.z = -v.z then 0 else
  if b then (1/2 + (common u.x v.x + common u.y v.y + common u.z v.z)/3)/2 else 1/2

theorem outcomes : accept false s n = 1/2 ∧ accept true s n = 7/12 := by
  norm_num [accept,s,n,common]

/-- The retained record even includes the two entire bias triples. -/
def record (_ : Bool) := (s,n,Balance.mismatch fair s n)
def target (b : Bool) := accept b s n = 1/2

theorem missing : ¬ Recovers record target := by
  apply (split_iff _ _).mp
  apply split_of_witness
  refine ⟨false,true,rfl,?_⟩
  intro e
  have h : accept true s n = 1/2 := Eq.mp e outcomes.1
  linarith [outcomes.2]

end
end Tie
#print axioms Tie.counting
#print axioms Tie.self
#print axioms Tie.same_charge
#print axioms Tie.symmetry
#print axioms Tie.crossed
#print axioms Tie.outcomes
#print axioms Tie.missing
