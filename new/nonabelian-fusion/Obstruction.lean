import Radial
/- A first-order consistency test recovers the separated vacuum bits
from the normalized recurrence without assuming the bracket. -/
noncomputable section
set_option autoImplicit false
open Finset
namespace Radial
open scoped Classical
variable {d : ℕ}

def spot (i : Fin d) : Multi d := fun j => if j = i then 1 else 0
theorem spotWt (i : Fin d) : wt (spot i) = 1 := by simp [spot,wt]
theorem spotHit (i : Fin d) (k j : Site d) (p : ℕ) :
    hits k j p (spot i) ↔ p = 1 ∧
      ((k = i.castSucc ∧ j = i.succ) ∨ (k = i.succ ∧ j = i.castSucc)) := by
  constructor
  · rintro ⟨h,r,e⟩
    have ne : k.val ≠ j.val := fun g => h (Fin.ext g)
    have only (n : ℕ) (a : min k.val j.val ≤ n) (b : n < max k.val j.val) :
        n = i.val ∧ p = 1 := by
      let z : Fin d := ⟨n,by omega⟩
      have v := e z a b
      unfold spot at v
      split at v
      next g => exact ⟨congrArg Fin.val g,by omega⟩
      next => omega
    have := only (min k.val j.val) le_rfl (by omega)
    have := only (max k.val j.val - 1) (by omega) (by omega)
    simp only [Fin.ext_iff,Fin.val_succ,Fin.val_castSucc]
    omega
  · rintro ⟨rfl,⟨rfl,rfl⟩|⟨rfl,rfl⟩⟩ <;>
      refine ⟨by simp [Fin.ext_iff],one_ne_zero,?_⟩ <;>
      intro z a b <;> simp only [Fin.val_castSucc,Fin.val_succ] at a b <;>
      have g : z = i := Fin.ext (by omega) <;> simp [spot,g]

theorem spotZero (i : Fin d) (k j : Site d) (h : hits k j 1 (spot i)) :
    interval k j 1 (spot i) = 0 := by
  apply zero
  have a := smaller k j 1 (spot i) h
  rw [spotWt] at a
  omega

theorem spotL (eps : ℕ → Bool) (i : Fin d) (k j : Site d)
    (h : hits k j 1 (spot i)) (f : Series d) :
    L eps 0 k f (spot i) = D eps 0 k (spot i) * f (spot i) -
      (if j < k then weight eps 0 j 0 - 2/5 else -weight eps 0 j 0)*f 0 := by
  have uniq (a : Site d) (p : ℕ) (g : hits k a p (spot i)) : a = j ∧ p = 1 := by
    have x := (spotHit ..).mp h
    have y := (spotHit ..).mp g
    simp only [Fin.ext_iff,Fin.val_succ,Fin.val_castSucc] at x y ⊢
    omega
  unfold L
  rw [sum_eq_single j, sum_eq_single 1, ite_eq_left h, spotZero _ _ _ h]
  · norm_num
  · intro p _ ne
    exact ite_eq_right (fun g => ne (uniq j p g).2)
  · simp [spotWt]
  · intro a _ ne
    apply sum_eq_zero
    intro p _
    exact ite_eq_right (fun g => ne (uniq a p g).1)
  · simp

def bit (eps : ℕ → Bool) (n : ℕ) : ℚ := if eps n then 1 else 0
def defect (eps : ℕ → Bool) (i : ℕ) : ℚ :=
  2/5 * bit eps (i+1) * (bit eps i - bit eps (i+2))

theorem single (eps : ℕ → Bool) (i : Fin d) (f : Series d) (seed : f 0 = 1) :
    D eps 0 i.castSucc (spot i) * L eps 0 i.succ f (spot i) -
    D eps 0 i.succ (spot i) * L eps 0 i.castSucc f (spot i) = defect eps i := by
  have l : hits i.castSucc i.succ 1 (spot i) := (spotHit ..).mpr ⟨rfl,.inl ⟨rfl,rfl⟩⟩
  have r : hits i.succ i.castSucc 1 (spot i) := (spotHit ..).mpr ⟨rfl,.inr ⟨rfl,rfl⟩⟩
  have a : cut 0 (spot i) i = 0 := by
    unfold cut
    split
    · rfl
    split
    · simp [spot,Fin.ext_iff]; omega
    · rfl
  have b : cut 0 (spot i) (i.val+1) = 1 := by
    simp [cut,spot,Nat.succ_le_of_lt i.isLt]
  have c : cut 0 (spot i) (i.val+2) = 0 := by
    simp [cut,spot,Fin.ext_iff]
  have z (n : ℕ) : cut 0 (0 : Multi d) n = 0 := by simp [cut]
  rw [spotL _ _ _ _ l,spotL _ _ _ _ r,seed]
  simp only [D,weight,Fin.val_castSucc,Fin.val_succ,a,b,c,z,
    Fin.castSucc_lt_succ,not_lt_of_ge (show i.castSucc < i.succ from Fin.castSucc_lt_succ).le,ite_true,ite_false,
    defect,bit,Pivot.diag,Pivot.inc]
  rcases Bool.eq_false_or_eq_true (eps i) with g|g <;>
    rcases Bool.eq_false_or_eq_true (eps (i.val+1)) with j|j <;>
    rcases Bool.eq_false_or_eq_true (eps (i.val+2)) with k|k <;>
    norm_num [g,j,k] <;> ring

theorem localRule (eps : ℕ → Bool) (n : ℕ) :
    defect eps n = 0 ↔ (eps (n+1) = true → eps n = eps (n+2)) := by
  unfold defect bit
  cases eps n <;> cases eps (n+1) <;> cases eps (n+2) <;> norm_num

def separated (eps : ℕ → Bool) (d : ℕ) :=
  ∀ n : ℕ, n ≤ d → ¬(eps n = true ∧ eps (n+1) = true)

theorem localGlobal (eps : ℕ → Bool) (start : eps 0 = false) :
    (∀ i : Fin d, defect eps i = 0) ↔ separated eps d := by
  constructor
  · intro h n hn
    induction n with
    | zero => simp [start]
    | succ n ih =>
      rintro ⟨a,b⟩
      have g := (localRule eps n).mp (h ⟨n,hn⟩) a
      exact ih (by omega) ⟨g.trans b,a⟩
  · intro h i
    apply (localRule eps _).mpr
    intro g
    have a := h i (by omega)
    have b := h (i.val+1) (by omega)
    grind

theorem necessary (eps : ℕ → Bool) (start : eps 0 = false) (f : Series d)
    (seed : f 0 = 1) (sol : ∀ k m, L eps 0 k f m = 0) : separated eps d := by
  apply (localGlobal eps start).mp
  intro i
  rw [← single eps i f seed,sol,sol]
  ring

-- Telescope a run. Bit positions are 0..d+1 and test positions are 0..d-1.
def edge (eps : ℕ → Bool) (n : ℕ) := bit eps n * bit eps (n+1)
theorem jump (eps : ℕ → Bool) (i : ℕ) :
    defect eps i = 2/5 * (edge eps i - edge eps (i+1)) := by
  unfold defect edge
  ring

theorem omitOne (eps : ℕ → Bool) (start : eps 0 = false) (stop : eps (d+1) = false)
    (a : Fin d) (h : ∀ i : Fin d, i ≠ a → defect eps i = 0) : separated eps d := by
  have sum : ∑ i : Fin d, defect eps i = 0 := by
    simp_rw [jump]
    rw [← mul_sum,Fin.sum_univ_eq_sum_range (fun i => edge eps i - edge eps (i+1)),
      sum_range_sub' (edge eps)]
    simp [edge,bit,start,stop]
  apply (localGlobal eps start).mp
  rw [sum_eq_single a (fun i _ ne => h i ne) (by simp)] at sum
  intro i
  by_cases e : i = a
  · exact e.symm ▸ sum
  · exact h i e

def run (i j n : ℕ) := decide (i < n ∧ n ≤ j+1)
theorem twoMissing (i j : Fin d) (lt : i < j) :
    let eps := run i j
    eps 0 = false ∧ eps (d+1) = false ∧ ¬ separated eps d ∧
      ∀ k : Fin d, k ≠ i → k ≠ j → defect eps k = 0 := by
  dsimp only
  refine ⟨by simp [run],by simp [run],?_,?_⟩
  · intro e
    apply e (i.val+1) (by omega)
    simp [run]
    omega
  · intro k a b
    apply (localRule _ _).mpr
    simp [run]
    grind

theorem testMenu (S : Set (Fin d)) :
    (∀ eps : ℕ → Bool, eps 0 = false → eps (d+1) = false →
      (∀ i ∈ S, defect eps i = 0) → separated eps d) ↔
      ∀ i j : Fin d, i < j → i ∈ S ∨ j ∈ S := by
  constructor
  · intro h i j lt
    by_contra bad
    obtain ⟨a,b,c,e⟩ := twoMissing i j lt
    apply c (h _ a b ?_)
    intro k hk
    exact e k (fun g => bad (.inl (g ▸ hk))) (fun g => bad (.inr (g ▸ hk)))
  · intro h eps s t f
    by_cases a : ∀ k, k ∈ S
    · exact (localGlobal eps s).mp (fun i => f i (a i))
    push Not at a
    obtain ⟨i,hi⟩ := a
    apply omitOne eps s t i
    intro k ne
    apply f
    rcases lt_or_gt_of_ne ne with e|e
    · exact (h k i e).resolve_right hi
    · exact (h i k e).resolve_left hi

-- The two equations at a violated jump in either order.
def price (x : ℝ) : ℝ := max |2*x| |3*x+1/5|
theorem floor (x : ℝ) : 2/25 ≤ price x := by
  have l := (abs_le.mp (show |2*x| ≤ price x from le_max_left _ _)).1
  have r := (abs_le.mp (show |3*x+1/5| ≤ price x from le_max_right _ _)).2
  linarith
theorem sharp : price (-1/25) = 2/25 := by norm_num [price, max_def]

#print axioms floor
#print axioms sharp
#print axioms single
#print axioms localGlobal
#print axioms necessary
#print axioms testMenu
end Radial
