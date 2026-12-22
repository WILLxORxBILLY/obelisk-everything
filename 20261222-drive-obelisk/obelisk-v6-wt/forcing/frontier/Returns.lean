import Descent

/-! Count the distinct continuation classes in which each further
history, repeated a nonempty number of times, returns to the class. -/
namespace Obelisk.Frontier
open Obelisk.Grouping Obelisk.Grouping.CountFromContrast Obelisk.Grouping.Orbit
noncomputable section
abbrev State (z v : Bag) := Bag ⧸ closure z v

def accepts (z v x : Bag) := x ∈ closure z v
def same (z v x y : Bag) : Prop :=
  ∀ w, accepts z v (x+w) ↔ accepts z v (y+w)

theorem continuation (z v x y : Bag) :
    same z v x y ↔ (closure z v).mkQ x = (closure z v).mkQ y := by
  rw [show ((closure z v).mkQ x = (closure z v).mkQ y) ↔ x-y ∈ closure z v from
    Submodule.Quotient.eq _]
  unfold same accepts
  constructor
  · intro h
    rw [sub_eq_add_neg]
    exact (h (-y)).mpr (by simp)
  · intro h w
    constructor
    · intro k
      have eq : y + w = x + w - (x-y) := by abel
      exact eq.symm ▸ (closure z v).sub_mem k h
    · intro k
      have eq : x + w = x-y + (y+w) := by abel
      exact eq.symm ▸ (closure z v).add_mem h k

/-- Even an arbitrary state encoding with correct continuation tests
contains a distinct representative for every quotient class. -/
theorem necessary {A : Type*} (z v : Bag) (code : Bag → A) (read : A → Bag → Prop)
    (ok : ∀ x w, read (code x) w ↔ accepts z v (x+w)) :
    ∃ j : State z v → A, Function.Injective j := by
  choose lift hl using (Submodule.Quotient.mk_surjective (closure z v))
  refine ⟨fun q => code (lift q),?_⟩
  intro x y eq
  have h : same z v (lift x) (lift y) := by
    intro w
    change code (lift x) = code (lift y) at eq
    rw [← ok,← ok,eq]
  exact (hl x).symm.trans (((continuation _ _ _ _).mp h).trans (hl y))

def returns {z v : Bag} (q : State z v) : Prop :=
  ∀ w : Bag, ∃ n : ℕ, 0 < n ∧ q + n • (closure z v).mkQ w = q

theorem period {z v : Bag} {q : State z v} (hq : returns q) (w : Bag) :
    ∃ n : ℕ, 0 < n ∧ n • w ∈ closure z v := by
  obtain ⟨n,hn,eq⟩ := hq w
  refine ⟨n,hn,(Submodule.Quotient.mk_eq_zero _).mp ?_⟩
  rw [Submodule.Quotient.mk_smul]
  exact add_left_cancel (eq.trans (add_zero q).symm)

theorem first_zero {z v : Bag} (silent : dark z v)
    (all : ∀ w : Bag, ∃ n : ℕ, 0 < n ∧ n • w ∈ closure z v) : z = 0 := by
  apply dark_law.detects
  intro w
  obtain ⟨n,hn,h⟩ := all w
  have p : count z (n • w) = 0 := dark_law.contained silent h
  have cv : n • w = (fun i => (n:ℤ) * w i) := by funext i; simp
  rw [cv,scale] at p
  exact (mul_eq_zero.mp p).resolve_left (pow_ne_zero _ (Int.ofNat_ne_zero.mpr hn.ne'))

theorem returns_iff {z v : Bag} (q : State z v) : returns q ↔ ¬dark z v := by
  constructor
  · intro r d
    have x := first_zero d (period r)
    have y := first_zero (dark_law.swap d) (by
      intro w
      obtain ⟨n,hn,h⟩ := period r w
      obtain ⟨a,b,c,k,eq⟩ := (mem _ _ _).mp h
      exact ⟨n,hn,(mem _ _ _).mpr ⟨c,k,a,b,(add_comm _ _).trans eq⟩⟩)
    obtain ⟨n,hn,h⟩ := period r (![1,0,0,0])
    obtain ⟨a,b,c,k,eq⟩ := (mem _ _ _).mp h
    rw [x,y,show H 0 = 0 by funext i; fin_cases i <;> decide] at eq
    have e := congrFun eq 0
    simp at e
    omega
  · intro live
    have fin : Finite (State z v) := not_infinite_iff_finite.mp (mt (infinite_iff z v).mp live)
    intro w
    exact ⟨_,addOrderOf_pos ((closure z v).mkQ w), by rw [addOrderOf_nsmul_eq_zero,add_zero]⟩

abbrev Returning (z v : Bag) := {q : State z v // returns q}

theorem returning_finite (z v : Bag) : Finite (Returning z v) := by
  by_cases h : dark z v
  · have : IsEmpty (Returning z v) := ⟨fun q => (returns_iff q.1).mp q.2 h⟩
    infer_instance
  · have : Finite (State z v) := not_infinite_iff_finite.mp (mt (infinite_iff z v).mp h)
    infer_instance

theorem return_count (z v : Bag) : (Nat.card (Returning z v) : ℤ) = count z v := by
  by_cases h : dark z v
  · have : IsEmpty (Returning z v) := ⟨fun q => (returns_iff q.1).mp q.2 h⟩
    rw [show count z v = 0 from h]
    simp
  · have bij : Returning z v ≃ State z v :=
      Equiv.subtypeUnivEquiv (fun q => (returns_iff q).mpr h)
    rw [Nat.card_congr bij]
    exact quotient_size z v
end
end Obelisk.Frontier
#print axioms Obelisk.Frontier.necessary
#print axioms Obelisk.Frontier.returns_iff
#print axioms Obelisk.Frontier.returning_finite
#print axioms Obelisk.Frontier.return_count
