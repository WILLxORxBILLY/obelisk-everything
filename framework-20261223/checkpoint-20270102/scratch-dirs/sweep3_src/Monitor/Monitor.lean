import Profile
import Mathlib.Analysis.Matrix.Order
open Matrix
open scoped MatrixOrder ComplexOrder
noncomputable section
namespace Monitor
set_option autoImplicit false
set_option maxHeartbeats 2000000
abbrev Op (d : ℕ) := Matrix (Fin d) (Fin d) ℂ
variable {d : ℕ}
def mass (X : Op d) := X.trace.re
theorem trMono {X Y : Op d} (h : X ≤ Y) : mass X ≤ mass Y := by
  have z := (Complex.nonneg_iff.mp (Matrix.nonneg_iff_posSemidef.mp (sub_nonneg.mpr h)).trace_nonneg).1
  rw [Matrix.trace_sub,Complex.sub_re] at z
  exact sub_nonneg.mp z
theorem trAdd (X Y : Op d) : mass (X+Y) = mass X + mass Y := by
  simp [mass]
theorem trOne : mass (1 : Op d) = d := by simp [mass]
def branch (L : Op d →ₗ[ℝ] Op d) (s : Op d) (k : ℕ) := (⇑L)^[k] s
def pile (L : Op d →ₗ[ℝ] Op d) (s : Op d) (n : ℕ) :=
  ∑ j ∈ Finset.range n, branch L s j
theorem shift (L : Op d →ₗ[ℝ] Op d) (s : Op d) (n : ℕ) :
    pile L s (n+1)=s + L (pile L s n) := by
  unfold pile
  rw [Finset.sum_range_succ',map_sum,add_comm]
  congr 1
  exact Finset.sum_congr rfl fun j _ => Function.iterate_succ_apply' _ _ _
theorem cap (L : Op d →ₗ[ℝ] Op d) (s b : Op d)
    (mono : Monotone L) (h : s + L 1 ≤ 1 + b) (n : ℕ) :
    pile L s n ≤ 1 + pile L b n := by
  induction n with
  | zero => simp [pile]
  | succ n ih =>
    rw [shift,shift L b]
    apply le_trans (add_le_add le_rfl (mono ih))
    rw [map_add,← add_assoc,← add_assoc]
    exact add_le_add h le_rfl
theorem bill (L : Op d →ₗ[ℝ] Op d) (s b : Op d) (n : ℕ)
    (mono : Monotone L) (loss : ∀ X, 0 ≤ X → mass (L X) ≤ mass X)
    (pos : 0 ≤ b) (h : s + L 1 ≤ 1 + b) :
    mass (pile L s n) ≤ (d : ℝ) + n * mass b := by
  have z (k : ℕ) : 0 ≤ pile L b k ∧ mass (pile L b k) ≤ (k : ℝ)*mass b := by
    induction k with
    | zero => simp [pile,mass]
    | succ k ih =>
      rw [shift,trAdd]
      have j := mono ih.1
      rw [map_zero] at j
      refine ⟨add_nonneg pos j,?_⟩
      rw [Nat.cast_succ,add_mul,one_mul,add_comm]
      exact add_le_add ((loss _ ih.1).trans ih.2) le_rfl
  apply (trMono (cap L s b mono h n)).trans
  rw [trAdd,trOne]
  exact add_le_add le_rfl (z n).2

-- Applies to an arbitrary subunital instrument with two branches, after a fixed block.
structure Test (d : ℕ) where
  old : Op d →ₗ[ℝ] Op d
  new : Op d →ₗ[ℝ] Op d
  block : Op d →ₗ[ℝ] Op d
  a : Monotone old
  b : Monotone new
  c : Monotone block
  full : block 1 = 1
  loss : ∀ X, 0 ≤ X → mass (new (block X)) ≤ mass X

def walk (t : Test d) := t.new.comp t.block
theorem survival (t : Test d) (rho B : Op d) (n : ℕ) (p : ℝ)
    (state : rho ≤ 1) (pos : 0 ≤ B) (budget : t.old 1+t.new 1 ≤ 1+B)
    (ok : ∀ k < n, p ≤ mass (branch (walk t) (t.old rho) k)) :
    (n : ℝ) * p ≤ d + n * mass B := by
  have lim : t.old rho + walk t 1 ≤ 1+B := by
    rw [walk,LinearMap.comp_apply,t.full]
    exact (add_le_add (t.a state) le_rfl).trans budget
  apply le_trans _ (bill (walk t) (t.old rho) B n (t.b.comp t.c) t.loss pos lim)
  unfold pile mass
  rw [Matrix.trace_sum,Complex.re_sum]
  simpa [mass] using (Finset.sum_le_sum (s:=Finset.range n)
    (f:=fun _ => p) (g:=fun k => mass (branch (walk t) (t.old rho) k))
      fun k h => ok k (Finset.mem_range.mp h))
theorem unital (t : Test d) (rho : Op d) (n : ℕ) (p : ℝ)
    (state : rho ≤ 1) (free : t.old 1+t.new 1 ≤ 1)
    (ok : ∀ k < n, p ≤ mass (branch (walk t) (t.old rho) k)) :
    (n : ℝ) * p ≤ d := by
  have z := survival t rho 0 n p state le_rfl (by simpa using free) ok
  simpa [mass] using z
theorem sevenQubits (t : Test d) (rho : Op d)
    (state : rho ≤ 1) (free : t.old 1+t.new 1 ≤ 1)
    (ok : ∀ k < 16257, 1 - 127/16384 ≤ mass (branch (walk t) (t.old rho) k)) :
    16131 ≤ d := by
  have g := unital t rho 16257 (1-127/16384) state free ok
  by_contra h
  have a : (d : ℝ) ≤ 16130 := by exact_mod_cast (show d ≤ 16130 by omega)
  norm_num at g
  linarith
end Monitor
#print axioms Monitor.trMono
#print axioms Monitor.trAdd
#print axioms Monitor.trOne
#print axioms Monitor.shift
#print axioms Monitor.cap
#print axioms Monitor.bill
#print axioms Monitor.survival
#print axioms Monitor.unital
#print axioms Monitor.sevenQubits
