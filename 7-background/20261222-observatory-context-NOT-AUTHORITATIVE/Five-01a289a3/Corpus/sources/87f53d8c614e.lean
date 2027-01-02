import Controls
import Invariant
import Mathlib.LinearAlgebra.Dual.Lemmas

/-! One preselected schedule. Read at every prefix, including the empty one.
There is no return to the starting state between observations. -/
noncomputable section
set_option autoImplicit false
namespace Otherness.Schedule
open Otherness.Controls Otherness.Invariant
variable {V A : Type} [AddCommGroup V] [Module Controls.F V]
abbrev Bit := Controls.F
variable (S : A → Module.End Bit V)

def joint : Prop :=
  ∀ W : Submodule Bit V, W ≠ ⊤ → (∀ a, ∀ x ∈ W, S a x ∈ W) → W = ⊥

def run : List A → Module.End Bit V
  | [] => LinearMap.id
  | a :: w => (run w).comp (S a)

theorem concat (u v : List A) (x : V) : run S (u ++ v) x = run S v (run S u x) := by
  induction u generalizing x with
  | nil => rfl
  | cons a w ih => exact ih (S a x)

def hidden (f : V →ₗ[Bit] Bit) : Submodule Bit V where
  carrier := {x | ∀ w, f (run S w x) = 0}
  zero_mem' := by intro w; simp
  add_mem' := by intro x y h k w; rw [map_add,map_add,h w,k w,add_zero]
  smul_mem' := by intro c x h w; rw [map_smul,map_smul,h w,smul_zero]

theorem detect (j : joint S) (x : V) (nx : x ≠ 0) (f : V →ₗ[Bit] Bit) (nf : f ≠ 0) :
    ∃ w, f (run S w x) ≠ 0 := by
  have h : hidden S f ≠ ⊤ := by
    intro e
    apply nf
    ext y
    exact (show y ∈ hidden S f by rw [e]; trivial) []
  have z := j _ h (fun a _ hx w => hx (a :: w))
  by_contra! no
  exact nx ((Submodule.eq_bot_iff _).mp z x no)

def record (w : List A) (f : V →ₗ[Bit] Bit) (x : V)
    (u : {u : List A // ∃ v, w = u ++ v}) := f (run S u.val x)

def universal (w : List A) :=
  ∀ f : V →ₗ[Bit] Bit, f ≠ 0 → recovers (record S w f) id

theorem necessary {w : List A} (ok : universal S w) : joint S := by
  intro W proper stable
  obtain ⟨f,hf,le⟩ := W.exists_le_ker_of_lt_top proper.lt_top
  apply (Submodule.eq_bot_iff _).mpr
  intro x hx
  have stay (u : List A) (z : V) (hz : z ∈ W) : run S u z ∈ W := by
    induction u generalizing z with
    | nil => exact hz
    | cons a u ih => exact ih _ (stable a z hz)
  apply (fibres _ _).mp (ok f hf) x 0
  funext u
  unfold record
  rw [map_zero,map_zero]
  exact le (stay u.val x hx)

theorem build (j : joint S) (inj : ∀ a, Function.Injective (S a))
    (D : Finset (V × (V →ₗ[Bit] Bit))) :
    ∃ w : List A, ∀ p ∈ D, p.1 ≠ 0 → p.2 ≠ 0 →
      ∃ u v, w = u ++ v ∧ p.2 (run S u p.1) ≠ 0 := by
  classical
  induction D using Finset.induction_on with
  | empty => exact ⟨[],by simp⟩
  | @insert p D _ ih =>
    obtain ⟨w,h⟩ := ih
    have next : ∃ r, p.1 ≠ 0 → p.2 ≠ 0 → p.2 (run S (w ++ r) p.1) ≠ 0 := by
      by_cases a : p.1 = 0
      · exact ⟨[],fun n => (n a).elim⟩
      by_cases b : p.2 = 0
      · exact ⟨[],fun _ n => (n b).elim⟩
      have perm (l : List A) : Function.Injective (run S l) := by
        induction l with
        | nil => exact Function.injective_id
        | cons i l ih => exact ih.comp (inj i)
      have nz : run S w p.1 ≠ 0 := fun e => a (perm w (e.trans (map_zero _).symm))
      obtain ⟨r,hr⟩ := detect S j _ nz _ b
      exact ⟨r,fun _ _ => by rw [concat]; exact hr⟩
    obtain ⟨r,hr⟩ := next
    refine ⟨w ++ r,?_⟩
    intro q hq a b
    rcases Finset.mem_insert.mp hq with rfl|old
    · exact ⟨w ++ r,[],(List.append_nil _).symm,hr a b⟩
    obtain ⟨u,v,eq,e⟩ := h q old a b
    exact ⟨u,v ++ r,by rw [eq,List.append_assoc],e⟩

variable [Finite V]

theorem iffSchedule (inj : ∀ a, Function.Injective (S a)) :
    joint S ↔ ∃ w, universal S w := by
  classical
  let : Finite (V →ₗ[Bit] Bit) := Finite.of_injective
    (fun f : V →ₗ[Bit] Bit => (f : V → Bit)) DFunLike.coe_injective
  let := Fintype.ofFinite (V × (V →ₗ[Bit] Bit))
  constructor
  · intro j
    obtain ⟨w,h⟩ := build S j inj Finset.univ
    refine ⟨w,fun f nf => (fibres _ _).mpr ?_⟩
    intro x y e
    change x = y
    by_contra ne
    obtain ⟨u,v,k,r⟩ := h (x-y,f) (Finset.mem_univ _) (sub_ne_zero.mpr ne) nf
    apply r
    change f (run S u (x-y)) = 0
    rw [map_sub,map_sub,sub_eq_zero]
    exact congrFun e ⟨u,v,k⟩
  · rintro ⟨_,ok⟩; exact necessary S ok

variable (B : LinearMap.BilinForm Bit V) (M : Set V)

omit [Finite V] in
def axis (q : M) : Module.End Bit V where
  toFun x := turn B q.val x
  map_add' x y := by simp only [turn,map_add,LinearMap.add_apply,add_smul]; abel
  map_smul' c x := by simp [turn,smul_add,smul_smul]

theorem criterionSchedule (alt : B.IsAlt) (nd : B.Nondegenerate) :
    (∃ w, universal (axis B M) w) ↔
    Submodule.span Bit (active M) = ⊤ ∧ Connected B M := by
  have inj (q : M) : Function.Injective (axis B M q) := by
    have inv : Function.Involutive (turn B q.val) := by
      intro x
      simp only [turn,map_add,LinearMap.add_apply,map_smul,LinearMap.smul_apply,
        alt.self_eq_zero,smul_zero,add_zero,add_assoc,ZModModule.add_self]
    exact inv.injective
  rw [← iffSchedule _ inj,← criterion B M alt nd]
  exact ⟨fun j W p st => j W p (fun q => st q q.property),
    fun j W p st => j W p (fun q h => st ⟨q,h⟩)⟩
end Otherness.Schedule
