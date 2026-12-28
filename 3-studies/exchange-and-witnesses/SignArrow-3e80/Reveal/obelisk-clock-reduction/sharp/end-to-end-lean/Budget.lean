import Coin
open Module LinearMap Submodule
open scoped InnerProductSpace
namespace ConfinementClock.Device
noncomputable section
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} (M : Device H d)
def test (b : Bool) : ℕ → ℕ → Space H
| _,0 => ⊤
| 0,_+1 => ⊤
| n+1,k+1 => ker ((M.T (!b)).comp (M.T b)) ⊓
    (test b n (k+1)).comap (M.cycleOp b) ⊓ (test b (n+1) k).comap (M.cycleOp (!b))
lemma rule {b n k x} : x ∈ M.test b (n+1) (k+1) ↔
    M.T (!b) (M.T b x) = 0 ∧ M.cycleOp b x ∈ M.test b n (k+1) ∧
    M.cycleOp (!b) x ∈ M.test b (n+1) k := by simp [test,and_assoc]
lemma weaker (b n k) : M.test b (n+1) k ≤ M.test b n k := by
  induction k generalizing n with
  | zero => simp [test]
  | succ k ih =>
    induction n with
    | zero => simp [test]
    | succ n j =>
      intro x hx
      obtain ⟨e,r,o⟩ := M.rule.mp hx
      exact M.rule.mpr ⟨e,j r,ih _ o⟩

variable {M} {i : V} {b : Bool} {S D : Space H}
namespace Pair
variable (f : M.Pair i b S D) (g : M.Pair (step i b) b D S)
include f g in
lemma drop {n k x} (h : x ∈ S) (p : x ∈ M.test b n k) (q : x ∉ M.test b n (k+1)) :
    finrank ℂ (M.sideSpace b S ⊓ M.test b n k : Space H) + k ≤ finrank ℂ (M.sideSpace b S) := by
  induction k generalizing n x with
  | zero => exact Submodule.finrank_mono inf_le_left
  | succ k ih =>
    induction n generalizing x with
    | zero => simp [test] at q
    | succ n j =>
      obtain ⟨a,r,o⟩ := M.rule.mp p
      by_cases u : M.cycleOp b x ∈ M.test b n (k+1+1)
      · have v : M.cycleOp (!b) x ∉ M.test b (n+1) (k+1) := fun e => q (M.rule.mpr ⟨a,u,e⟩)
        have t := ih (f.bounce _ h) o v
        have dec (n k) : M.test b n (k+1) ≤ M.test b n k := by
          induction k generalizing n with
          | zero => simp [test]
          | succ k ik =>
            induction n with
            | zero => simp [test]
            | succ n it =>
              intro y hy
              obtain ⟨e,w,z⟩ := M.rule.mp hy
              exact M.rule.mpr ⟨e,it w,ik _ z⟩
        have s := Submodule.finrank_lt_finrank_of_lt
          (lt_of_le_not_ge (inf_le_inf (le_refl (M.sideSpace b S)) (dec (n+1) k))
            (fun z => v (show M.cycleOp (!b) x ∈ M.sideSpace b S ⊓ M.test b (n+1) (k+1)
              from z (show M.cycleOp (!b) x ∈ M.sideSpace b S ⊓ M.test b (n+1) k from
                ⟨⟨x,h,rfl⟩,o⟩)).2))
        omega
      · have t := j (g.across _ (f.across _ h)) r u
        exact le_trans (Nat.add_le_add_right (Submodule.finrank_mono
          (inf_le_inf le_rfl (M.weaker _ _ _))) _) t

include f g in
lemma saturate {n k x} (h : x ∈ M.sideSpace b S) (p : x ∈ M.test b n k)
    (cap : finrank ℂ (M.sideSpace b S) ≤ k) : ∀ j, x ∈ M.test b n j := by
  have grow {l} (t : k ≤ l) (r : x ∈ M.test b n l) : x ∈ M.test b n (l+1) := by
    by_contra q
    have u := f.drop g (f.ret h) r q
    have eq : finrank ℂ (M.sideSpace b S ⊓ M.test b n l : Space H) = 0 := by omega
    have v : x ∈ (⊥ : Space H) := (Submodule.finrank_eq_zero.mp eq).le ⟨h,r⟩
    exact q (by rw [show x = 0 from v];exact zero_mem _)
  have dec (a l) : M.test b a (l+1) ≤ M.test b a l := by
    induction l generalizing a with
    | zero => simp [test]
    | succ l ik =>
      induction a with
      | zero => simp [test]
      | succ a it =>
        intro y hy
        obtain ⟨e,w,z⟩ := M.rule.mp hy
        exact M.rule.mpr ⟨e,it w,ik _ z⟩
  intro j
  rcases le_total j k with e|e
  · exact antitone_nat_of_succ_le (dec n) e p
  induction j,e using Nat.le_induction with
  | base => exact p
  | succ j e ih => exact grow e ih
#print axioms saturate
