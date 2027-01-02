import Invariant
import Mathlib.LinearAlgebra.Dual.Lemmas

/-! Shrinking the invisible subspace. The intersections are inverse images.
They describe deferred shifts after the update, even for singular maps. -/
noncomputable section
set_option autoImplicit false
namespace Otherness.Turns
open Module Otherness.Invariant
variable {V : Type} [AddCommGroup V] [Module F V] (T : Module.End F V)

def Irred : Prop := ∀ W : Submodule F V, W ≠ ⊤ → (∀ x ∈ W, T x ∈ W) → W = ⊥

def blind (W : Submodule F V) (n : ℕ) : Submodule F V where
  carrier := {x | ∀ i < n, (T^i) x ∈ W}
  zero_mem' := by intro i _; rw [map_zero]; exact W.zero_mem
  add_mem' := by intro x y a b i hi; rw [map_add]; exact W.add_mem (a i hi) (b i hi)
  smul_mem' := by intro c x a i hi; rw [map_smul]; exact W.smul_mem c (a i hi)

theorem step (W : Submodule F V) (n : ℕ) :
    blind T W (n+1) = W ⊓ (blind T W n).comap T := by
  ext x
  constructor
  · intro e
    refine ⟨e 0 (by omega),?_⟩
    intro i hi
    simpa only [pow_succ,mul_apply_eq_comp] using e (i+1) (by omega)
  · rintro ⟨a,b⟩ (_|i) hi
    · exact a
    · rw [pow_succ,mul_apply_eq_comp]; exact b i (by omega)

variable [FiniteDimensional F V]

theorem collapse (h : Irred T) (W : Submodule F V) (proper : W ≠ ⊤) (n : ℕ)
    (size : finrank F W < n) : blind T W n = ⊥ := by
  by_contra ne
  have debt (k : ℕ) (hk : k+1 ≤ n) : finrank F (blind T W (k+1)) + k < finrank F W + 1 := by
    induction k with
    | zero =>
      have le : blind T W 1 ≤ W := fun _ hx => hx 0 (by decide)
      exact Nat.lt_succ_of_le (Submodule.finrank_mono le)
    | succ k ih =>
      have le : blind T W (k+1+1) ≤ blind T W (k+1) :=
        fun _ hx i hi => hx i (by omega)
      have strict : blind T W (k+1+1) < blind T W (k+1) := by
        apply lt_of_le_of_ne le
        intro eq
        have sub : blind T W (k+1) ≤ W := fun _ hx => hx 0 (by omega)
        have cl : ∀ x ∈ blind T W (k+1), T x ∈ blind T W (k+1) := by
          intro x hx
          rw [← eq, step T W (k+1)] at hx
          exact hx.2
        have z := h _ (fun e => proper (top_unique (e ▸ sub))) cl
        apply ne
        apply bot_unique
        rw [← z]
        exact fun _ hx i hi => hx i (by omega)
      have d := Submodule.finrank_lt_finrank_of_lt strict
      specialize ih (by omega)
      omega
  have a := debt (n-1) (by omega)
  have pos : 0 < finrank F (blind T W n) := by
    have z := Submodule.finrank_lt_finrank_of_lt (bot_lt_iff_ne_bot.mpr ne)
    simpa using z
  rw [Nat.sub_add_cancel (by omega)] at a
  omega

def samples (f : V →ₗ[F] F) (x : V) (i : Fin (finrank F V)) := f ((T^i.val) x)

theorem dynamic : Irred T ↔
    ∀ f : V →ₗ[F] F, f ≠ 0 → recovers (samples T f) id := by
  constructor
  · intro h f nonzero
    rw [fibres]
    intro x y e
    apply sub_eq_zero.mp
    have p : LinearMap.ker f ≠ ⊤ := mt LinearMap.ker_eq_top.mp nonzero
    apply (Submodule.eq_bot_iff _).mp (collapse T h _ p _ (Submodule.finrank_lt p))
    intro i hi
    rw [LinearMap.mem_ker,map_sub,map_sub,sub_eq_zero]
    exact congrFun e ⟨i,hi⟩
  · intro h W proper cl
    obtain ⟨f,ne,le⟩ := W.exists_le_ker_of_lt_top proper.lt_top
    apply (Submodule.eq_bot_iff _).mpr
    intro x hx
    have stay (i : ℕ) : (T^i) x ∈ W := by
      induction i with
      | zero => exact hx
      | succ i ih => rw [pow_succ',mul_apply_eq_comp]; exact cl _ ih
    apply (fibres _ _).mp (h f ne) x 0
    funext i
    unfold samples
    rw [map_zero,map_zero]
    exact le (stay i.val)

theorem critical {Y : Type} (g : V → Y) (h : Irred T) (p : periods g ≠ ⊤) :
    blind T (periods g) (finrank F V) = ⊥ :=
  collapse T h _ p _ (Submodule.finrank_lt p)
end Otherness.Turns

namespace Otherness.Turns
open Module Otherness.Invariant
variable {V : Type} [AddCommGroup V] [Module F V] [FiniteDimensional F V] (T : Module.End F V)
def shifted {Y : Type} (g : V → Y) (n : ℕ) (x : V) (i : Fin n) (z : V) :=
  g ((T^i.val) x + z)

omit [FiniteDimensional F V] in
theorem shiftCriterion {Y : Type} (g : V → Y) (n : ℕ) (x y : V) :
    shifted T g n x = shifted T g n y ↔ x-y ∈ blind T (periods g) n := by
  constructor
  · intro e i hi
    rw [map_sub]
    have eq : future g ((T^i) x) = future g ((T^i) y) := congrFun e ⟨i,hi⟩
    exact (Submodule.Quotient.eq (periods g)).mp ((Otherness.Invariant.exact g _ _).mpr eq)
  · intro e
    funext i
    apply (Otherness.Invariant.exact g _ _).mp
    apply (Submodule.Quotient.eq (periods g)).mpr
    rw [← map_sub]
    exact e i.val i.isLt

theorem record {M Y : Type} (g : V → Y) (m : V → M) (h : Irred T) (p : periods g ≠ ⊤) :
    recovers m (shifted T g (finrank F V)) ↔ Function.Injective m := by
  rw [fibres]
  simp only [shiftCriterion,critical T g h p,Submodule.mem_bot,sub_eq_zero]
  rfl
end Otherness.Turns
