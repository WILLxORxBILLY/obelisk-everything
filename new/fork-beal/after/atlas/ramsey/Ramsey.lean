import Mathlib.Order.Filter.Ultrafilter.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fin.Tuple.Basic

/- Infinite Ramsey theorem for increasing tuples of natural numbers.
   The strengthened induction maintains a large allowed set after each
   bound on the points already chosen. -/
namespace TupleRamsey
open Filter
set_option autoImplicit false

def bound (s : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | n+1 => s n

theorem below {s : ℕ → ℕ} (hs : StrictMono s) {i j : ℕ} (h : i < j) :
    s i ≤ bound s j := by
  cases j with
  | zero => omega
  | succ j => exact hs.monotone (Nat.le_of_lt_succ h)

abbrev Large (A : ℕ → ℕ → Prop) :=
  ∀ b, ∀ᶠ n in hyperfilter ℕ, A b n

theorem chain (A : ℕ → ℕ → Prop) (h : Large A) :
    ∃ s : ℕ → ℕ, StrictMono s ∧ ∀ i, A (bound s i) (s i) := by
  have pick (b : ℕ) : ∃ n, b < n ∧ A b n :=
    (((eventually_gt_atTop b).filter_mono Nat.hyperfilter_le_atTop).and (h b)).exists
  choose f hf using pick
  let s : ℕ → ℕ := Nat.rec (motive:=fun _ => ℕ) (f 0) (fun _ a => f a)
  refine ⟨s,strictMono_nat_of_lt_succ (fun i => (hf (s i)).1),?_⟩
  intro i
  cases i with
  | zero => exact (hf 0).2
  | succ i => exact (hf (s i)).2

def extend {m : ℕ} (v : Fin m → ℕ) (n : ℕ) : Fin (m+1) → ℕ :=
  Fin.snoc (α:=fun _ => ℕ) v n

variable {m : ℕ} {C : Type} [Fintype C]

theorem strong (color : (Fin m → ℕ) → C)
    (A : ℕ → ℕ → Prop) (h : Large A) :
    ∃ (s : ℕ → ℕ) (c : C), StrictMono s ∧ (∀ i, A (bound s i) (s i)) ∧
       ∀ u : Fin m → ℕ, StrictMono u → color (s ∘ u) = c := by
  induction m generalizing A with
  | zero =>
    obtain ⟨s,hs,ha⟩ := chain A h
    exact ⟨s,color (fun _ => 0),hs,ha,fun u _ => congrArg color (funext fun i => Fin.elim0 i)⟩
  | succ m ih =>
    have pick (v : Fin m → ℕ) : ∃ d, ∀ᶠ n in hyperfilter ℕ, color (extend v n) = d :=
      Ultrafilter.eventually_exists_iff.mp (Eventually.of_forall fun _ => ⟨_,rfl⟩)
    choose f hf using pick
    let B := fun b n => A b n ∧ ∀ w : Fin m → Fin (b+1),
      color (extend (fun i => (w i).val) n) = f (fun i => (w i).val)
    have hb : Large B := fun b => (h b).and (eventually_all.mpr fun _ => hf _)
    obtain ⟨s,d,hs,ok,stable⟩ := ih f B hb
    refine ⟨s,d,hs,fun i => (ok i).1,?_⟩
    intro u hu
    let j := u (Fin.last m)
    let t : Fin m → ℕ := u ∘ Fin.castSucc
    have ht : StrictMono t := hu.comp Fin.strictMono_castSucc
    let w : Fin m → Fin (bound s j + 1) := fun i =>
      ⟨s (t i),Nat.lt_succ_of_le (below hs (hu (Fin.castSucc_lt_last i)))⟩
    have eq : s ∘ u = extend (s ∘ t) (s j) := by
      funext i
      cases i using Fin.lastCases <;> simp [extend,t,j]
    rw [eq]
    exact ((ok j).2 w).trans (stable t ht)

theorem homogeneous (color : (Fin m → ℕ) → C) :
    ∃ (s : ℕ → ℕ) (c : C), StrictMono s ∧
      ∀ u : Fin m → ℕ, StrictMono u → color (s ∘ u) = c := by
  obtain ⟨s,d,hs,_,p⟩ := strong color (fun _ _ => True)
    (fun _ => Eventually.of_forall fun _ => trivial)
  exact ⟨s,d,hs,p⟩

#print axioms chain
#print axioms strong
#print axioms homogeneous
end TupleRamsey
