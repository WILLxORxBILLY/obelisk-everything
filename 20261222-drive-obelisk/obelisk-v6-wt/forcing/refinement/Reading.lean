import Clearing
import Conserved
import PortProbe

/-! The only conditions on a repetition probe are that relations return
the base point and repeating a word follows the same port displacement.
The canonical count supplies a separating example. -/
namespace Forcing.Reconstruction.Copies.Cover
open Forcing.Reconstruction.Copies.Repeat Forcing.PortProbe Obelisk.One
noncomputable section

variable {A : Type} [Zero A] {S : Op (Option A)} (h : Axiom S) {e : A} (he : e ≠ 0)

def RepetitionProbe (z : Bag) (f : Words → A) : Prop :=
  (∀ d ∈ rel z, f d = 0) ∧ ∀ (n : ℕ) (d : Words), f (n • d) = power h he n (f d)

theorem test_linear {z : Bag} (g : Words →ₗ[ℤ] ℤ)
    (vanish : ∀ d ∈ rel z, g d = 0) :
    RepetitionProbe h he z (fun d => probe h he (g d)) := by
  constructor
  · exact fun d mem => (probe_zero_iff h he _).mpr (vanish d mem)
  · intro n d
    dsimp only
    rw [map_nsmul,nsmul_eq_mul,probe_repeat]

theorem vanish_repeat {z : Bag} {d : Words} (k : ℤ) (hk : 0 < k)
    (mem : k • d ∈ rel z) {f : Words → A} (p : RepetitionProbe h he z f) :
    f d = 0 := by
  have ko : 0 < k.toNat := by omega
  have km : k.toNat • d = k • d := by
    rw [← natCast_zsmul,Int.toNat_of_nonneg hk.le]
  apply (power_zero_iff h he ko (f d)).mp
  rw [← p.2,km]
  exact p.1 _ mem

/-- The two integer invariants characterize the common null space of
all repetition probes in each permitted port system. -/
theorem observed {z : Bag} (nz : z ≠ 0)
    (d : Words) :
    total d = 0 ∧ score z d = 0 ↔ ∀ f, RepetitionProbe h he z f → f d = 0 := by
  constructor
  · rintro ⟨t,s⟩ f p
    obtain ⟨k,hk,mem⟩ := clear nz t s
    exact vanish_repeat h he k hk mem p
  · intro all
    exact ⟨(probe_zero_iff h he _).mp (all _ (test_linear h he total
      (fun _ mem => (conserved mem).1))),
      (probe_zero_iff h he _).mp (all _ (test_linear h he (score z)
      (fun _ mem => (conserved mem).2)))⟩

/-- This local form assumes only that pooling is represented by a port
displacement and that each elementary exchange preserves its answer. -/
def LocalProbe (z : Bag) (f : Words → A) : Prop :=
  (∀ x y, f (x+y) = step h he (f x) (f y)) ∧
    ∀ a b, f (atom (a+b) + atom (a-b)) = f (atom (z+H a) + atom (H b))

theorem local_repeat {z : Bag} {f : Words → A} (p : LocalProbe h he z f) :
    RepetitionProbe h he z f := by
  refine ⟨?_,merge_repeat h he p.1⟩
  intro d mem
  unfold rel at mem
  induction mem using Submodule.span_induction with
  | mem w hw =>
    obtain ⟨a,b,rfl⟩ := hw
    exact (merge_diff h he p.1 _ _).mpr (p.2 a b)
  | zero => exact merge_zero h he p.1
  | add x y _ _ u v =>
    rw [p.1,u,v]
    exact (PortProbe.table h he).t0 0
  | smul k x _ u => exact merge_kill h he p.1 u k

theorem local_linear {z : Bag} (g : Words →ₗ[ℤ] ℤ)
    (vanish : ∀ d ∈ rel z, g d = 0) :
    LocalProbe h he z (fun d => signed h he (g d)) := by
  constructor
  · intro x y
    dsimp only
    rw [map_add,signed_merge]
  · intro a b
    have mem : atom (a+b) + atom (a-b) - (atom (z+H a) + atom (H b)) ∈ rel z :=
      Submodule.subset_span ⟨a,b,rfl⟩
    have eq := vanish _ mem
    rw [map_sub,sub_eq_zero] at eq
    exact congrArg (signed h he) eq

/-- The local version yields exactly the same observations as the
repetition probes, with no threshold or calibration assumed. -/
theorem locally_observed {z : Bag} (nz : z ≠ 0) (d : Words) :
    total d = 0 ∧ score z d = 0 ↔ ∀ f, LocalProbe h he z f → f d = 0 := by
  constructor
  · intro pair f p
    exact (observed h he nz d).mp pair f (local_repeat h he p)
  · intro all
    exact ⟨(signed_zero_iff h he _).mp (all _ (local_linear h he total
      (fun _ mem => (conserved mem).1))),
      (signed_zero_iff h he _).mp (all _ (local_linear h he (score z)
      (fun _ mem => (conserved mem).2)))⟩

/-- Two arbitrary pools agree in every local observation if and only
if their total number of readings and their canonical score both agree. -/
theorem local_equivalence {z : Bag} (nz : z ≠ 0) (x y : Words) :
    total x = total y ∧ score z x = score z y ↔
      ∀ f, LocalProbe h he z f → f x = f y := by
  have d := locally_observed h he nz (x-y)
  rw [map_sub,map_sub,sub_eq_zero,sub_eq_zero] at d
  rw [d]
  exact ⟨fun u f p => (merge_diff h he p.1 _ _).mp (u f p),
    fun u f p => (merge_diff h he p.1 _ _).mpr (u f p)⟩

theorem local_distinguish {z : Bag} (nz : z ≠ 0) (a b : Bag) :
    count z a = count z b ↔
      ∀ f, LocalProbe h he z f → f (atom a) = f (atom b) := by
  simpa only [total_atom,score_atom,true_and,eq_self] using
    local_equivalence h he nz (atom a) (atom b)

end
end Forcing.Reconstruction.Copies.Cover
#print axioms Forcing.Reconstruction.Copies.Cover.observed
#print axioms Forcing.Reconstruction.Copies.Cover.locally_observed
#print axioms Forcing.Reconstruction.Copies.Cover.local_equivalence
#print axioms Forcing.Reconstruction.Copies.Cover.local_distinguish
