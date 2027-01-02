import Mathlib.FieldTheory.Finiteness
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Abel
set_option autoImplicit false
noncomputable section
namespace Otherness.Arity

abbrev Family (V : Type) := (I : Type) → [Fintype I] → (I → V) → I → V
variable {V : Type} [AddCommGroup V]

/-- Sum any block of output slots. Its answer is the first output
of the two-slot experiment on that block and its complement. -/
def block (G : Family V) (s x : V) : V :=
  G Bool (fun b => if b then s-x else x) false

def coherent (G : Family V) (T : V → V) : Prop :=
  ∀ (I : Type) [Fintype I] (p : I → V),
   (∑ i, G I p i) = T (∑ i, p i) ∧
   ∀ J : Finset I, (∑ i ∈ J, G I p i) = block G (∑ i, p i) (∑ i ∈ J, p i)

theorem projection (G : Family V) (T : V → V) (h : coherent G T)
    {I : Type} [Fintype I] (p : I → V) (i : I) :
    G I p i = block G (∑ j, p j) (p i) := by
  simpa only [Finset.sum_singleton] using (h I p).2 {i}

theorem linearBlocks (G : Family V) (T : V → V) (h : coherent G T) (s x y : V) :
    block G s (x+y) = block G s x + block G s y := by
  let p : Fin 3 → V := fun i => if i = 0 then x else if i = 1 then y else s-x-y
  have t : (∑ i, p i) = s := by
    rw [Fin.sum_univ_three]
    simp [p]
  have b := (h _ p).2 {0,1}
  rw [Finset.sum_pair (by decide : (0:Fin 3) ≠ 1),
      Finset.sum_pair (by decide : (0:Fin 3) ≠ 1),
      projection G T h p 0,projection G T h p 1,t] at b
  simpa [p] using b.symm

theorem diagonal (G : Family V) (T : V → V) (h : coherent G T) (s : V) :
    block G s s = T s := by
  have k := h Unit (fun _ => s)
  have b := (k.2 Finset.univ).symm.trans k.1
  simpa using b

def lift (A : V → V →+ V) : Family V :=
  fun _ _ p i => A (∑ j, p j) (p i)

theorem sufficient (T : V → V) (A : V → V →+ V) (diag : ∀ s, A s s = T s) :
    coherent (lift A) T := by
  intro I inst p
  have b (s x : V) : block (lift A) s x = A s x := by
    simp [block,lift]
  constructor
  · simp only [lift,← map_sum,diag]
  · intro J
    rw [b]
    simp only [lift,← map_sum]

theorem form (G : Family V) (T : V → V) :
    coherent G T ↔ ∃ A : V → V →+ V, (∀ s, A s s = T s) ∧ G = lift A := by
  constructor
  · intro h
    let A : V → V →+ V := fun s =>
      { toFun := block G s
        map_zero' := by
          have e := linearBlocks G T h s 0 0
          rw [zero_add] at e
          exact add_eq_left.mp e.symm
        map_add' := linearBlocks G T h s }
    refine ⟨A,diagonal G T h,?_⟩
    funext I inst p i
    exact projection G T h p i
  · rintro ⟨A,d,rfl⟩; exact sufficient T A d

def copies (G : Family V) : Prop :=
  ∀ (I : Type) [Fintype I] (p : I → V) (i : I),
    G (Bool × I) (fun z => p z.2) (false,i) = G I p i

theorem doubleForces (G : Family V) (T : V → V) (h : coherent G T)
    (binary : ∀ x : V, x+x = 0) (dup : copies G)
    {I : Type} [Fintype I] (p : I → V) (i : I) : G I p i = T (p i) := by
  have neutral (J : Type) [Fintype J] (u : J → V) (j : J) :
      G J u j = block G 0 (u j) := by
    rw [← dup J u j,projection G T h,Fintype.sum_prod_type,Fintype.sum_bool,binary]
  have n := neutral Unit (fun _ => p i) ()
  have k := (h Unit (fun _ => p i)).1
  rw [neutral I p i,← n]
  simpa using k

theorem independent (T : V →+ V) : coherent (fun _ _ p i => T (p i)) T := by
  exact sufficient T (fun _ => T) (fun _ => rfl)

open Classical in
def gated (T : V →+ V) (s : V) : V →+ V :=
  if T s = s then AddMonoidHom.id V else T

theorem gatedCoherent (T : V →+ V) : coherent (lift (gated T)) T := by
  apply sufficient
  intro s
  unfold gated
  split
  · exact (by assumption : T s = s).symm
  · rfl

theorem combine (G H : Family V) (T U : V → V)
    (g : coherent G T) (h : coherent H U) :
    coherent (fun I _ p => H I (G I p)) (U ∘ T) := by
  intro I inst p
  constructor
  · rw [(h I _).1,(g I p).1];rfl
  · intro J
    let s := ∑ i, p i
    let x := ∑ i ∈ J, p i
    let z := fun b : Bool => if b then s-x else x
    have t : (∑ b, z b) = s := by simp [z]
    change (∑ i ∈ J, H I (G I p) i) = H Bool (G Bool z) false
    rw [(h I _).2,(g I p).1,(g I p).2,projection H U h,(g Bool z).1,t]
    rfl

end Otherness.Arity
