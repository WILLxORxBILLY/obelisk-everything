/-
  Theorem 1 and Proposition 13 of RESULTS.md, and the sign between [s,t] and [t,s]. Agent-written. Lean 4.15.0 with Mathlib v4.15.0.
-/
import Obelisk.Ratio

set_option linter.unusedSectionVars false

namespace Obelisk

/-- a thing is a start thing, or it is made by an act of two things -/
inductive Thing (S : Type*) where
  | start : S → Thing S
  | act : Thing S → Thing S → Thing S
deriving DecidableEq

variable {V : Type*} [AddCommGroup V] [DecidableEq V] {S : Type*} (C : Comparison V) (μ : S → V)

/-- the meaning of a thing: the sum of the start things in it -/
def mean : Thing S → V
  | .start s => μ s
  | .act s t => mean s + mean t

/-- a thing is there when it is a start thing or an act of the run made it -/
def There (h : List (Thing S)) : Thing S → Prop
  | .start _ => True
  | t => t ∈ h

/-- a run, with the latest act first: each act joins two things that are there and are other, and makes a new thing -/
inductive Run : List (Thing S) → Prop where
  | nil : Run []
  | act {h : List (Thing S)} {s t : Thing S} : Run h → There h s → There h t → C.other (mean μ s) (mean μ t) → Thing.act s t ∉ h → Run (Thing.act s t :: h)

/-- every act inside the thing joins two things that are other -/
def Lawful : Thing S → Prop
  | .start _ => True
  | .act s t => Lawful s ∧ Lawful t ∧ C.other (mean μ s) (mean μ t)

variable {C μ}

theorem ready_of_missing {h : List (Thing S)} : ∀ x : Thing S, Lawful C μ x → ¬ There h x →
    ∃ s t, There h s ∧ There h t ∧ C.other (mean μ s) (mean μ t) ∧ Thing.act s t ∉ h
  | .start _, _, hn => absurd trivial hn
  | .act s t, hl, hn => by
    classical
    by_cases hs : There h s
    · by_cases ht : There h t
      · exact ⟨s, t, hs, ht, hl.2.2, hn⟩
      · exact ready_of_missing t hl.2.1 ht
    · exact ready_of_missing s hl.1 hs

/-- a new thing every time: a meets b, then a meets what came out, and so on -/
def chainOf (a b : S) : ℕ → Thing S
  | 0 => .act (.start a) (.start b)
  | n + 1 => .act (.start a) (chainOf a b n)

theorem chain_lawful {a b : S} (h : C.other (μ a) (μ b)) : ∀ n, Lawful C μ (chainOf a b n) ∧ C.other (μ a) (mean μ (chainOf a b n)) := by
  have step : ∀ v, C.other (μ a) v → C.other (μ a) (μ a + v) := fun v hv => by
    show C.form _ _ = 1; rw [C.add_right, C.self, hv]; decide
  intro n
  induction n with
  | zero => exact ⟨⟨trivial, trivial, h⟩, step _ h⟩
  | succ n ih => exact ⟨⟨trivial, ih.1, ih.2⟩, step _ ih.2⟩

theorem chain_injective (a b : S) : Function.Injective (chainOf a b) := by
  intro m
  induction m with
  | zero => intro n h; cases n with
    | zero => rfl
    | succ n => simp only [chainOf] at h; injection h with _ h2; cases n <;> cases h2
  | succ m ih => intro n h; cases n with
    | zero => simp only [chainOf] at h; injection h with _ h2; cases m <;> cases h2
    | succ n => simp only [chainOf] at h; injection h with _ h2; exact congrArg _ (ih h2)

/-- **Theorem 1.** Let two start things be other. Every run can stop, for it is a run; and every run can go on. So no run of n acts says whether an act n + 1 comes. -/
theorem every_run_can_go_on {a b : S} (hab : C.other (μ a) (μ b)) {h : List (Thing S)} (hr : Run C μ h) : ∃ s t, Run C μ (Thing.act s t :: h) := by
  classical
  have : ∃ n, chainOf a b n ∉ h := by
    by_contra hall
    push_neg at hall
    have inj : Function.Injective (fun n : Fin (h.length + 1) => (⟨chainOf a b n, hall n⟩ : {x // x ∈ h})) := by
      intro i j e
      exact Fin.ext (chain_injective a b (Subtype.mk.inj e))
    have c := Fintype.card_le_of_injective (fun n : Fin (h.length + 1) => (⟨chainOf a b n, List.mem_toFinset.2 (hall n)⟩ : {x // x ∈ h.toFinset}))
      (fun i j e => Fin.ext (chain_injective a b (Subtype.mk.inj e)))
    rw [Fintype.card_fin, Fintype.card_coe] at c
    have := List.toFinset_card_le h
    omega
  obtain ⟨n, hn⟩ := this
  have hn' : ¬ There h (chainOf a b n) := by cases n <;> exact hn
  obtain ⟨s, t, h1, h2, h3, h4⟩ := ready_of_missing _ (chain_lawful hab n).1 hn'
  exact ⟨s, t, Run.act hr h1 h2 h3 h4⟩

/-- a start of a run is a run -/
theorem run_tail {x : Thing S} {h : List (Thing S)} (hr : Run C μ (x :: h)) : Run C μ h := by cases hr; assumption

/-- **Proposition 13, source.** s and [[s,t],t] have the same meaning, so no comparison tells them apart. They are two things. -/
theorem same_meaning (C : Comparison V) (s t : Thing S) : mean μ (.act (.act s t) t) = mean μ s ∧ Thing.act (.act s t) t ≠ s := by
  refine ⟨?_, ?_⟩
  · show mean μ s + mean μ t + mean μ t = _
    exact C.add_add_self _ _
  · intro e
    have := congrArg sizeOf e
    simp at this
    omega

/-- the signed value of a thing in a ring: the product of the signed values of its makers -/
def lift {A : Type*} [Ring A] (l : S → A) : Thing S → A
  | .start s => l s
  | .act s t => lift l s * lift l t

/-- **Proposition 13, sign.** When values of meanings that are other anticommute, and values of meanings that are silent commute, [s,t] and [t,s] have the same meaning and opposite values. -/
theorem opposite_values {A : Type*} [Ring A] (l : S → A) (hanti : ∀ a b, l a * l b = (if C.other (μ a) (μ b) then -1 else 1) * (l b * l a)) (s t : Thing S)
    (h : C.other (mean μ s) (mean μ t)) : mean μ (.act s t) = mean μ (.act t s) ∧ lift l (.act s t) = -lift l (.act t s) := by
  -- the sign of an exchange is additive in both things
  have sign : ∀ c d : ZMod 2, ((if c + d = 1 then -1 else 1 : A)) = (if c = 1 then -1 else 1) * (if d = 1 then -1 else 1) := by
    intro c d
    rcases z2 c with rfl | rfl <;> rcases z2 d with rfl | rfl <;> simp
  have comm : ∀ (c : ZMod 2) (x : A), x * (if c = 1 then -1 else 1) = (if c = 1 then -1 else 1) * x := by
    intro c x; split_ifs <;> simp
  have one : ∀ (x : Thing S) (b : S), lift l x * l b = (if C.form (mean μ x) (μ b) = 1 then -1 else 1) * (l b * lift l x) := by
    intro x b
    induction x with
    | start a => exact hanti a b
    | act p q hp hq =>
      show lift l p * lift l q * l b = (if C.form (mean μ p + mean μ q) (μ b) = 1 then -1 else 1) * (l b * (lift l p * lift l q))
      rw [C.add_left, sign, mul_assoc, hq, ← mul_assoc, comm, mul_assoc, ← mul_assoc (lift l p), hp]
      simp only [mul_assoc]
      rw [← mul_assoc, ← mul_assoc, comm (C.form (mean μ p) (μ b))]
      simp only [mul_assoc]
  have all : ∀ y : Thing S, lift l s * lift l y = (if C.form (mean μ s) (mean μ y) = 1 then -1 else 1) * (lift l y * lift l s) := by
    intro y
    induction y with
    | start b => exact one s b
    | act p q hp hq =>
      show lift l s * (lift l p * lift l q) = (if C.form (mean μ s) (mean μ p + mean μ q) = 1 then -1 else 1) * (lift l p * lift l q * lift l s)
      rw [C.add_right, sign, ← mul_assoc, hp]
      simp only [mul_assoc]
      rw [hq, ← mul_assoc (lift l p), comm]
      simp only [mul_assoc]
  refine ⟨add_comm _ _, ?_⟩
  show lift l s * lift l t = -(lift l t * lift l s)
  have h' : C.form (mean μ s) (mean μ t) = 1 := h
  rw [all t, if_pos h', neg_one_mul]

end Obelisk

#print axioms Obelisk.every_run_can_go_on
#print axioms Obelisk.same_meaning
#print axioms Obelisk.opposite_values
