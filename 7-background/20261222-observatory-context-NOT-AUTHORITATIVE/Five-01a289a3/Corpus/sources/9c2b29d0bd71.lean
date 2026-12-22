import Capacity
import Budget
set_option autoImplicit false
noncomputable section
namespace Otherness.Capacity
open Otherness.Return Module
variable {V : Type} [AddCommGroup V] [Module F V]
  {B : LinearMap.BilinForm F V} (a : B.IsAlt) (nd : B.Nondegenerate)

theorem localBound (s : Finset V) :
    Nat.card (Submodule.span F (s : Set V)) ≤ 2 ^ s.card := by
  classical
  let : FiniteDimensional F (Submodule.span F (s : Set V)) :=
    FiniteDimensional.span_of_finite F s.finite_toSet
  rw [count]
  apply Nat.pow_le_pow_right (by decide)
  simpa using (finrank_span_le_card (R:=F) (s : Set V))

theorem noFiniteRecord {M : Type} [Finite M] (m : Space → M) :
    ¬ Otherness.Invariant.recovers m id := by
  intro ok
  have inj : Function.Injective m := fun x y h =>
    (Otherness.Invariant.fibres _ _).mp ok x y h
  let : Finite Space := Finite.of_injective m inj
  exact unbounded.false

theorem frozen (B : LinearMap.BilinForm F V) :
    ∃ T : V → V, (∀ x y, B (T x) (T y) = B x y) ∧
      (∀ n : ℕ, T^[n] = id) ∧
      (∀ n : ℕ, Otherness.Invariant.recovers (T^[n]) id) := by
  refine ⟨id,fun _ _ => rfl,fun _ => Function.iterate_id _,fun n => ?_⟩
  rw [Function.iterate_id,Otherness.Invariant.fibres]
  exact fun _ _ h => h

include a nd
theorem reachableChange {x : V} (hx : x ≠ 0) :
    ∃ q, turn B q x ≠ x ∧ turn B q (turn B q x) = x := by
  obtain ⟨q,e,_⟩ := Separation.common a nd hx hx
  exact ⟨q,fun h => zero_ne_one (((fixed _ _).mp h).symm.trans e),involutive a q x⟩

/- A register is physically unchanged under each relabeling only at zero. -/
omit a in
theorem noFixedArchive {I : Type} (m : I → V)
    (safe : ∀ q i, turn B q (m i) = m i) : m = 0 :=
  funext fun i => (still nd _).mp fun q => safe q i

/-- This also covers changing encodings with an invariant logical decoder. -/
theorem invariantAnswer {I Y : Type} (write : V → I → V) (read : (I → V) → Y)
    (natural : ∀ q r, write (turn B q r) = fun i => turn B q (write r i))
    (safe : ∀ q m, read (fun i => turn B q (m i)) = read m)
    {x y : V} (hx : x ≠ 0) (hy : y ≠ 0) : read (write x) = read (write y) := by
  obtain ⟨u,v,e⟩ := Separation.transitive a nd hx hy
  rw [← e, natural, safe, natural, safe]

/-- Stopped records use the same alphabet. No external tags other than
the stop/continue distinction and no protected register. -/
theorem internal {I : Type} (g : V → (I → V) ⊕ V)
    (safe : ∀ r m, g r = Sum.inl m → ∀ q i, turn B q (m i) = m i)
    (keep : Otherness.Reuse.Preserves B g)
    (anon : ∀ q r, Otherness.Reuse.Stop g r → Otherness.Reuse.Stop g (turn B q r))
    (valid : ∀ y r z, B y r = 1 → g r = Sum.inr z → B y z = 1)
    {r : V} (nr : r ≠ 0) : g r = Sum.inr r := by
  cases e : g r with
  | inl m =>
    obtain ⟨y,h,_⟩ := Separation.common a nd nr nr
    obtain ⟨_,ny,ne⟩ := edge_nonzero a h
    obtain ⟨t,k⟩ := Otherness.Reuse.status a nd g anon nr ⟨m,e⟩ y ny
    have eq : m = t := (noFixedArchive nd m (safe r m e)).trans
      (noFixedArchive nd t (safe y t k)).symm
    exact (ne ((Otherness.Reuse.cut a nd g).mp keep r y nr ny
      (e.trans ((congrArg Sum.inl eq).trans k.symm)))).elim
  | inr z =>
    apply congrArg Sum.inr
    by_contra ne
    obtain ⟨y,h,k⟩ := Branch.separate a nd nr ne
    exact zero_ne_one (h.symm.trans ((Otherness.Return.symm a z y).trans
      (valid y r z ((Otherness.Return.symm a y r).trans k) e)))
end Otherness.Capacity
