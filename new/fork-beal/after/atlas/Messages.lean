import Protected
import Bridge
namespace Passage.Messages
open ForkBeal Fintype
set_option autoImplicit false

variable {X Y I R : Type} {A : Bank (X × Y)} {O : I → Wire (X × Y)} {s n : Nat}

/-- For a fixed pair of columns, the difference is constant down the rows. -/
def Flat (x₀ : X) (y z : Y) (u : Wire (X × Y)) :=
  ∀ x, (u (x,y) ^^ u (x,z)) = (u (x₀,y) ^^ u (x₀,z))

theorem linear {x₀ : X} {y z : Y} {u : Wire (X × Y)}
    (h : ∀ v, A v → Flat x₀ y z v) (hu : Free A u) : Flat x₀ y z u := by
  induction hu with
  | raw m => exact h _ m
  | bit _ => exact fun _ => rfl
  | @other u v _ _ a b =>
    intro x
    have rearrange (p q r t : Bool) :
        ((p ^^ q) ^^ (r ^^ t)) = ((p ^^ r) ^^ (q ^^ t)) := by decide +kernel +revert
    rw [rearrange,a x,b x,rearrange]

theorem equal {x₀ : X} {y z : Y} {u : Wire (X × Y)}
    (h : Flat x₀ y z u) (e : u (x₀,y) = u (x₀,z)) (x : X) : u (x,y) = u (x,z) := by
  have t := h x
  rw [e] at t
  simpa using t

/-- Two bits per paid product control the entire partition of the rows. -/
theorem summaries (x₀ : X) (p : Can A s O) :
    ∃ (T : Type) (_ : Fintype T) (f : Y → T), card T ≤ 2^(2*s) ∧
      ∀ y z, f y = f z → (∀ v, A v → Flat x₀ y z v) → ∀ i, Flat x₀ y z (O i) := by
  induction p with
  | @done A O out =>
    refine ⟨Unit,inferInstance,fun _ => (),by simp,?_⟩
    exact fun _ _ _ flat i => linear flat (out i)
  | @pay A O s u v hu hv _ ih =>
    obtain ⟨T,inst,g,le,ok⟩ := ih
    refine ⟨(Bool × Bool) × T,inferInstance,
      fun y => ((u (x₀,y),v (x₀,y)),g y),?_,?_⟩
    · rw [card_prod,card_prod,card_bool,show 2*(s+1) = 2+(2*s) by omega,
        pow_add]
      exact Nat.mul_le_mul_left _ le
    intro y z same flat
    apply ok y z (congrArg Prod.snd same)
    rintro a (h|rfl)
    · exact flat _ h
    have eu := equal (linear flat hu) (congrArg Prod.fst (congrArg Prod.fst same))
    have ev := equal (linear flat hv) (congrArg Prod.snd (congrArg Prod.fst same))
    intro x
    simp only [change,eu,ev,Bool.xor_self]

/-- There is a fixed finite summary of one side. Equal summaries ensure
    equality down the columns whenever the starting differences are flat. -/
theorem messages [Fintype I] [DecidableEq I] (x₀ : X) (p : Can A s O) :
    ∃ (T : Type) (_ : Fintype T) (f : Y → T), card T ≤ 2^(2*s+card I) ∧
      ∀ y z, f y = f z → (∀ v, A v → Flat x₀ y z v) → ∀ i x, O i (x,y) = O i (x,z) := by
  obtain ⟨T,inst,g,le,ok⟩ := summaries x₀ p
  refine ⟨T × (I → Bool),inferInstance,fun y => (g y,fun i => O i (x₀,y)),?_,?_⟩
  · rw [card_prod,card_fun,card_bool,pow_add]
    exact Nat.mul_le_mul_right _ le
  exact fun y z h flat i =>
    equal (ok y z (congrArg Prod.fst h) flat i) (congrFun (congrArg Prod.snd h) i)

/-- For equality of the actual wires, the width term drops out. -/
theorem exposed (x₀ : X) (p : Can A s O)
    (flat : ∀ y z v, A v → Flat x₀ y z v)
    (a a' : Fin n → X) (t : Fin n → Y)
    (tri : ∀ i j, (fun u => O u (a i,t j)) ≠ (fun u => O u (a' i,t j)) ↔ i ≤ j) :
    n ≤ 2^(2*s) := by
  obtain ⟨T,inst,g,le,ok⟩ := summaries x₀ p
  have ord (i j) (e : g (t i) = g (t j)) : i ≤ j := by
    apply (tri i j).mp
    intro eq
    apply (tri i i).mpr le_rfl
    funext u
    have h := ok _ _ e (flat _ _) u
    have v := (h (a i)).trans (h (a' i)).symm
    have atj : O u (a i,t j) = O u (a' i,t j) := congrFun eq u
    rw [atj] at v
    simpa using v
  have inj : Function.Injective (g ∘ t) :=
    fun i j e => le_antisymm (ord i j e) (ord j i e.symm)
  simpa only [card_fin] using (card_le_of_injective _ inj).trans le

/-- A free decoder of any kind is included. -/
theorem price [Fintype I] [DecidableEq I] (x₀ : X) (p : Can A s O)
    (flat : ∀ y z v, A v → Flat x₀ y z v)
    (d : (I → Bool) → R) (a a' : Fin n → X) (t : Fin n → Y)
    (tri : ∀ i j, d (fun u => O u (a i,t j)) ≠ d (fun u => O u (a' i,t j)) ↔ i ≤ j) :
    n ≤ 2^(2*s+card I) := by
  obtain ⟨T,inst,g,le,ok⟩ := messages x₀ p
  have ord (i j) (e : g (t i) = g (t j)) : i ≤ j := by
    have eq (x) : (fun u => O u (x,t i)) = fun u => O u (x,t j) :=
      funext fun u => ok _ _ e (flat _ _) u x
    have h := (tri i i).mpr le_rfl
    rw [eq (a i),eq (a' i)] at h
    exact (tri i j).mp h
  have inj : Function.Injective (g ∘ t) :=
    fun i j e => le_antisymm (ord i j e) (ord j i e.symm)
  simpa only [card_fin] using (card_le_of_injective _ inj).trans le

#print axioms linear
#print axioms equal
#print axioms summaries
#print axioms messages
#print axioms exposed
#print axioms price
end Passage.Messages
