import Fibre

namespace Passage.Promise.Tags4
open scoped Classical
set_option autoImplicit false
variable {X P : Type} {A L : X → Prop} {short : X → X → Prop}
    {E : X → X → Nat → P → Prop}

noncomputable def level (A : X → Prop) (y : X) := if A y then 2 else 1
def Law (A : X → Prop) (E : X → X → Nat → P → Prop) :=
  ∀ x, Fibre.Sound (A x) (level A) 2 (E x)

def Flag (A L : X → Prop) (short : X → X → Prop)
    (E : X → X → Nat → P → Prop) (x : X) :=
  (∃ p, E x x 2 p) ∨
  ∃ y, short x y ∧ ((A y ∧ ∃ p, E x y 2 p) ∨ (L y ∧ ∃ p, E x y 1 p))

/-- For well-formed inputs these are universal, hence coNP, tests. -/
def AllSay (E : X → X → Nat → P → Prop) (x y : X) (k : Nat) :=
  ∀ j p, E x y j p → j = k

theorem exclusive (law : Law A E) (x y : X) :
    ¬ (AllSay E x y 1 ∧ AllSay E x y 2) := by
  rintro ⟨l,r⟩
  exact Fibre.unanimity ((law x y).1) l r

theorem flag_negative (law : Law A E) (dis : ∀ y, L y → ¬ A y) (x : X)
    (flag : Flag A L short E x) : ¬ A x := by
  intro pos
  rcases flag with ⟨p,h⟩ | ⟨y,_,⟨a,p,h⟩|⟨l,p,h⟩⟩
  · exact (law x x).2 _ p h |>.2 (by simp [level,pos])
  · exact (law x y).2 _ p h |>.2 (by simp [level,pos,a])
  · exact (law x y).2 _ p h |>.2 (by simp [level,pos,dis y l])

theorem slice (law : Law A E) (x : X) (dead : ¬ A x)
    (miss : ¬ Flag A L short E x) :
    AllSay E x x 1 ∧
    ∀ y, short x y → (A y → AllSay E x y 1) ∧ (L y → AllSay E x y 2) := by
  have range (y j) (p : P) (e : E x y j p) : j ≤ 2 ∧ j ≠ 0 := by
    simpa [dead] using (law x y).2 _ p e
  constructor
  · intro j p e
    have h := range x j p e
    have u : j ≠ 2 := fun k => miss (.inl ⟨p,k ▸ e⟩)
    omega
  intro y len
  constructor
  · intro a j p e
    have h := range y j p e
    have u : j ≠ 2 := fun k => miss (.inr ⟨y,len,.inl ⟨a,p,k ▸ e⟩⟩)
    omega
  · intro l j p e
    have h := range y j p e
    have u : j ≠ 1 := fun k => miss (.inr ⟨y,len,.inr ⟨l,p,k ▸ e⟩⟩)
    omega

/-- A later negative source sees an earlier one and itself differently. -/
theorem separate (law : Law A E) (x y : X) (dead : ¬ A x)
    (miss : ¬ Flag A L short E x) (len : short x y) (l : L y) :
    (∃ p, E x y 2 p) ∧ ¬ ∃ p, E x x 2 p := by
  obtain ⟨j,p,h⟩ := (law x y).1
  have e := ((slice law x dead miss).2 y len).2 l j p h
  exact ⟨⟨p,e ▸ h⟩,fun t => miss (.inl t)⟩

#print axioms exclusive
#print axioms flag_negative
#print axioms slice
#print axioms separate
end Passage.Promise.Tags4
