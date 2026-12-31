import Std

namespace Boundary
theorem fibre {W R : Type} (obs : W → R) (good : W → Bool)
    (w v : W) (same : obs w = obs v) (gap : good w ≠ good v) :
    ¬ ∃ decide : R → Bool, ∀ u, decide (obs u) = good u := by
  rintro ⟨d,h⟩
  exact gap ((h w).symm.trans ((congrArg d same).trans (h v)))

theorem duplicate (prior x : Bool) : (prior ^^ x ^^ x) = prior := by
  cases prior <;> cases x <;> rfl

-- Once the two orthogonal dimensions and the triangular block have
-- been supplied, compare to the total excess of the two installations.
theorem excess (r l shared n a b block : Nat) (span : r ≤ l+shared)
    (quotient : 2*l+block ≤ n) (sizes : n+2*shared = r+a+(r+b)) :
    block ≤ a+b := by omega

-- Square lower-triangular tests over Bool separate every nonempty
-- XOR of columns, by evaluating on the least selected row.
def eval (entry : Nat → Nat → Bool) (p : Nat) (cols : List Nat) :=
  cols.foldr (fun j b => entry p j ^^ b) false
theorem triangular (entry : Nat → Nat → Bool) (p : Nat) (cols : List Nat)
    (diag : entry p p = true) (zero : ∀ j, p < j → entry p j = false)
    (least : ∀ j ∈ cols, p < j) : eval entry p (p :: cols) = true := by
  have tail : eval entry p cols = false := by
    induction cols with
    | nil => rfl
    | cons a t ih =>
      have z := zero a (least a (by simp))
      have v := ih (by intro j hj; exact least j (by simp [hj]))
      change (entry p a ^^ eval entry p t) = false
      rw [z,v]; rfl
  change (entry p p ^^ eval entry p cols) = true
  rw [diag,tail]; rfl

-- Finite reversible monitors. 'bad' is one actual extra unqualified commit.
variable {S X : Type}
def pad (bad : X → X) : Nat → X → X
  | 0, x => x
  | i+1, x => bad (pad bad i x)
theorem cancelPad (bad : X → X) (inj : Function.Injective bad)
    (a b : Nat) (x y : X) (le : b ≤ a)
    (hit : pad bad a x = pad bad b y) : pad bad (a-b) x = y := by
  induction b generalizing a with
  | zero => simpa [pad] using hit
  | succ b ih =>
    cases a with
    | zero => omega
    | succ a =>
      simp only [pad] at hit
      simpa only [Nat.succ_sub_succ_eq_sub] using ih a (by omega) (inj hit)

-- 'base s' is reached by the good letters in subset s. 'finish t'
-- appends all missing letters of t and reads the decision. The law
-- asks correctness only on the displayed words of length at most n+h.
theorem lower (n h : Nat) (size : S → Nat) (small : ∀ s, size s ≤ n)
    (base : S → X) (bad : X → X) (inj : Function.Injective bad)
    (finish : S → X → Bool)
    (law : ∀ s t k, size s + k + (n-size t) ≤ n+h →
      (finish t (pad bad k (base s)) = true ↔ s = t ∧ k = 0)) :
    Function.Injective (fun p : S × Fin (h+1) =>
        pad bad (n + p.2.val - size p.1) (base p.1)) := by
  have sep : ∀ (s t : S) (i j : Fin (h+1)),
      n+j.val-size t ≤ n+i.val-size s →
      pad bad (n+i.val-size s) (base s) = pad bad (n+j.val-size t) (base t) →
      (s,i) = (t,j) := by
    intro s t i j le eq
    have hs := small s
    have ht := small t
    have e := cancelPad bad inj _ _ _ _ le eq
    have ok := (law t t 0 (by omega)).mpr ⟨rfl,rfl⟩
    change finish t (base t) = true at ok
    rw [← e] at ok
    obtain ⟨same,count⟩ := (law s t _ (by omega)).mp ok
    subst t
    have ij : i = j := Fin.ext (by omega)
    rw [ij]
  rintro ⟨s,i⟩ ⟨t,j⟩ eq
  by_cases le : n+j.val-size t ≤ n+i.val-size s
  · exact sep s t i j le eq
  · exact (sep t s j i (by omega) eq.symm).symm

theorem noWrap (m h length : Nat) (lo : m ≤ length) (hi : length ≤ m+h)
    (same : length % (h+1) = m % (h+1)) : length = m := by
  have e := Nat.mod_add_div length (h+1)
  have f := Nat.mod_add_div m (h+1)
  rcases Nat.lt_trichotomy (length/(h+1)) (m/(h+1)) with lt|eq|gt
  · have a := Nat.mul_le_mul_left (h+1) lt
    rw [Nat.mul_succ] at a
    omega
  · rw [eq] at e
    omega
  · have a := Nat.mul_le_mul_left (h+1) gt
    rw [Nat.mul_succ] at a
    omega

#print axioms fibre
#print axioms duplicate
#print axioms excess
#print axioms triangular
#print axioms cancelPad
#print axioms lower
#print axioms noWrap
end Boundary
