import Trace
import Mathlib.Data.Fin.Tuple.Basic

/- A one-sided cover on a partial domain. No point off the domain has
   a membership guarantee. Slots in a list are allowed to repeat. -/
namespace Passage.Promise.Side
open Finset
open scoped Classical
set_option autoImplicit false

variable {X : Type} {r c : Nat}
abbrev T (r : Nat) (X : Type) := Fin (r+1) → X
abbrev Menu (r : Nat) (X : Type) := T r X → Finset (Word (r+1))

def Flip (i : Fin (r+1)) : Word (r+1) := fun j => decide (j ≠ i)
def Good (M : Menu r X) (A B : X → Prop) (c : Nat) :=
  ∀ f : T r X, ∀ u : Word (r+1),
    (∀ i, if u i then A (f i) else B (f i)) → u ∈ M f ∧ (M f).card ≤ c

theorem absent (S : Finset (Word (r+1))) (mem : (fun _ => true) ∈ S)
    (small : S.card ≤ c) :
    r+1 ≤ (univ.filter (fun i : Fin (r+1) => Flip i ∉ S)).card + (c-1) := by
  let f (i : Fin (r+1)) := Flip i
  have inj : Function.Injective f := by
    intro i j eq
    by_contra h
    have a := congrFun eq i
    simp [f,Flip,h] at a
  have sub : (univ.filter (fun i => f i ∈ S)).image f ⊆ S.erase (fun _ => true) := by
    intro y hy
    obtain ⟨i,m,rfl⟩ := mem_image.mp hy
    refine mem_erase.mpr ⟨?_,(mem_filter.mp m).2⟩
    intro e
    have := congrFun e i
    simp [f,Flip] at this
  have le := card_le_card sub
  rw [card_image_of_injective _ inj,card_erase_of_mem mem] at le
  have t := card_filter_add_card_filter_not (s:=univ) (fun i => f i ∈ S)
  rw [card_univ,Fintype.card_fin] at t
  unfold f at le t
  omega

def rearrange (i : Fin (r+1)) (f : T r X) := f ∘ Equiv.swap 0 i
def detects (M : Menu r X) (f : T r X) :=
  ∃ i, Flip i ∉ M (rearrange i f)
def withHead (x : X) (a : Fin r → X) : T r X := Fin.cons x a

theorem safe {M : Menu r X} {A B : X → Prop} (g : Good M A B c)
    (a : Fin r → X) (ha : ∀ j, A (a j)) (x : X) (b : B x) :
    ¬ detects M (withHead x a) := by
  rintro ⟨i,h⟩
  apply h
  refine (g _ _ ?_).1
  intro j
  by_cases e : j = i
  · subst j
    simpa [rearrange,Flip,withHead] using b
  have ne : Equiv.swap 0 i j ≠ 0 := by
    intro same
    exact e ((Equiv.swap 0 i).injective (same.trans (Equiv.swap_apply_right 0 i).symm))
  simp only [Flip,decide_eq_true_eq,rearrange,Function.comp_apply]
  generalize Equiv.swap 0 i j = k at *
  cases k using Fin.cases with
  | zero => contradiction
  | succ k => simpa [withHead,e] using ha k

/-- Sum over all ordered tuples with replacement. Swapping a marked
    position with the head preserves the uniform counting measure. -/
theorem half [Fintype X] [Nonempty X] (M : Menu r X)
    (large : ∀ f, r+1 ≤ 2 * (univ.filter (fun i : Fin (r+1) => Flip i ∉ M f)).card) :
    ∃ a : Fin r → X, Fintype.card X ≤
      2 * (univ.filter fun x => detects M (withHead x a)).card := by
  let val (f : T r X) : Nat := if detects M f then 1 else 0
  let test (f : T r X) (i : Fin (r+1)) : Nat := if Flip i ∉ M f then 1 else 0
  have one (i : Fin (r+1)) : ∑ f, test f i ≤ ∑ f, val f := by
    let s : T r X ≃ T r X :=
      ⟨rearrange i,rearrange i,fun f => by ext; simp [rearrange],
        fun f => by ext; simp [rearrange]⟩
    rw [← Equiv.sum_comp s val]
    apply sum_le_sum
    intro f _
    have same : rearrange i (s f) = f := s.left_inv f
    by_cases p : Flip i ∉ M f
    · have h : detects M (s f) := ⟨i,by rwa [same]⟩
      simp [test,val,p,h]
    · simp [test,not_not.mp p]
  have upper : ∑ f, (∑ i, test f i) ≤ (r+1) * ∑ f, val f := by
    rw [sum_comm]
    simpa using sum_le_sum (s:=univ) (fun i _ => one i)
  have lower : ∑ _f : T r X, (r+1) ≤ 2 * ∑ f, ∑ i, test f i := by
    rw [mul_sum]
    apply sum_le_sum
    intro f _
    simpa only [test,← card_filter] using large f
  have avg : ∑ _f : T r X, (1:Nat) ≤ 2 * ∑ f, val f := by
    apply Nat.le_of_mul_le_mul_left _ (Nat.succ_pos r)
    rw [Nat.mul_left_comm, mul_sum (a:=r+1)]
    simp only [mul_one]
    exact lower.trans (Nat.mul_le_mul_left _ upper)
  let e := Fin.consEquiv (n:=r) (fun _ => X)
  rw [← Equiv.sum_comp e val, ← Equiv.sum_comp e (fun _ => (1:Nat)),
      Fintype.sum_prod_type,Fintype.sum_prod_type,sum_comm,
      sum_comm (f:=fun x a => val (e (x,a))),mul_sum] at avg
  by_contra! no
  apply (not_lt_of_ge avg)
  apply sum_lt_sum_of_nonempty univ_nonempty
  intro a _
  have h := no a
  rw [card_filter] at h
  simp only [sum_const,card_univ,smul_eq_mul,mul_one]
  convert h using 1
  apply congrArg (fun z : Nat => 2*z)
  apply sum_congr rfl
  intro x _
  simp [e,val,withHead]
  congr 1

#print axioms absent
#print axioms safe
#print axioms half
end Passage.Promise.Side
