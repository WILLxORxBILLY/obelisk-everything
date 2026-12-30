import Trace

/- Boolean hierarchy in the nested threshold presentation. The universe X
   is a total domain. No machine-theoretic closure is postulated for CNFs. -/
namespace Passage.Promise.Omit
open Trace Cap Wrap Independent
set_option autoImplicit false

variable {X : Type} {m k : Nat} {P : X → Prop} {C : (X → Prop) → Prop}

/-- A rank whose upper cuts are in the chosen class. -/
def Nested (C : (X → Prop) → Prop) (m : Nat) (t : X → Nat) :=
  (∀ x, t x ≤ m) ∧ ∀ i : Nat, C (fun x => i ≤ t x)

def Level (C : (X → Prop) → Prop) (m : Nat) (P : X → Prop) :=
  ∃ t, Nested C m t ∧ ∀ x, P x ↔ t x % 2 = 1

/-- The existential test means that some certified omission is at
    least i. It may have different witnesses for different i. -/
def Missing (C : (X → Prop) → Prop) (m : Nat) (t : X → Nat) :=
  ∃ E : X → Nat → Prop, (∀ x, ∃ a, E x a) ∧
    (∀ x a, E x a → a ≤ m ∧ a ≠ t x) ∧
    ∀ i, C (fun x => ∃ a, E x a ∧ i ≤ a)

open Classical in
noncomputable def shift (t : X → Nat) (E : X → Nat → Prop) (x : X) : Nat :=
  if ∃ a, E x a ∧ t x < a then t x + 1 else t x - 1

variable {t : X → Nat} {E : X → Nat → Prop}

theorem change (cover : ∀ x, ∃ a, E x a)
    (sound : ∀ x a, E x a → a ≤ m ∧ a ≠ t x) (h : ∀ x, t x ≤ m) (x : X) :
    shift t E x ≤ m ∧ (shift t E x % 2 = 1 ↔ ¬ t x % 2 = 1) := by
  have b := h x
  unfold shift
  split
  · next e =>
      obtain ⟨a,r,s⟩ := e
      have := sound x a r
      omega
  · next e =>
      obtain ⟨a,r⟩ := cover x
      have p : ¬ t x < a := fun u => e ⟨a,r,u⟩
      have := sound x a r
      omega

theorem cut (cover : ∀ x, ∃ a, E x a)
    (sound : ∀ x a, E x a → a ≤ m ∧ a ≠ t x) (x : X) (i : Nat) :
    i ≤ shift t E x ↔
      i+1 ≤ t x ∨ (i-1 ≤ t x ∧ ∃ a, E x a ∧ i ≤ a) := by
  unfold shift
  split
  · next e =>
      obtain ⟨a,r,s⟩ := e
      constructor
      · intro hi
        exact Or.inr ⟨by omega,a,r,by omega⟩
      · rintro (u|⟨u,_⟩) <;> omega
  · next e =>
      obtain ⟨a,r⟩ := cover x
      have p : ¬ t x < a := fun u => e ⟨a,r,u⟩
      have := sound x a r
      constructor
      · exact fun _ => Or.inl (by omega)
      · rintro (u|⟨_,b,hb,v⟩)
        · omega
        have q : ¬ t x < b := fun u => e ⟨b,hb,u⟩
        have := sound x b hb
        omega

def Positive (C : (X → Prop) → Prop) :=
  ∀ A B D, C A → C B → C D → C (fun x => A x ∨ (B x ∧ D x))

theorem complement (pos : Positive C) (h : Nested C m t) (g : Missing C m t)
    (v : ∀ x, P x ↔ t x % 2 = 1) : Level C m (fun x => ¬ P x) := by
  obtain ⟨E,cover,sound,meas⟩ := g
  refine ⟨shift t E,⟨fun x => (change cover sound h.1 x).1,?_⟩,?_⟩
  · intro i
    simp only [cut cover sound]
    exact pos _ _ _ (h.2 (i+1)) (h.2 (i-1)) (meas i)
  · intro x
    change (¬ P x) ↔ _
    rw [v,(change cover sound h.1 x).2]

theorem collapse (pos : Positive C) (lift : ∀ t, Nested C m t → Missing C m t)
    (h : Level C m P) : Level C m (fun x => ¬ P x) := by
  obtain ⟨t,g,v⟩ := h
  exact complement pos g (lift t g) v

/-- A list of m guesses for a length-m thermometer word must from_lists a rank. -/
def stair (m a : Nat) : Word m := fun i => decide (i.val < a)

theorem distinct : Function.Injective (fun a : Fin (m+1) => stair m a.val) := by
  intro i j h
  apply Fin.ext
  by_contra ne
  rcases lt_or_gt_of_ne ne with u|u
  · have e := congrFun h ⟨i.val,by omega⟩
    simp [stair,u] at e
  · have e := congrFun h ⟨j.val,by omega⟩
    simp [stair,u] at e

theorem hole (S : Finset (Word m)) (h : S.card ≤ m) :
    ∃ a : Fin (m+1), stair m a.val ∉ S := by
  by_contra! all
  let f : Fin (m+1) → S := fun a => ⟨stair m a.val,all a⟩
  have inj : Function.Injective f := fun _ _ e => distinct (congrArg Subtype.val e)
  have le := Fintype.card_le_of_injective _ inj
  rw [Fintype.card_fin,Fintype.card_coe] at le
  omega

/-- Total certified lists. Distinct certificates need not agree.
    Soundness is required of every accepted list. -/
def Lists (C : (X → Prop) → Prop) (m : Nat) (t : X → Nat) :=
  ∃ V : X → Finset (Word m) → Prop, (∀ x, ∃ S, V x S) ∧
    (∀ x S, V x S → S.card ≤ m ∧ stair m (t x) ∈ S) ∧
    ∀ i : Nat, C (fun x => ∃ S, V x S ∧
      ∃ a : Fin (m+1), stair m a.val ∉ S ∧ i ≤ a.val)

theorem from_lists (h : Lists C m t) : Missing C m t := by
  obtain ⟨V,total,sound,cuts⟩ := h
  let E (x : X) (a : Nat) := a ≤ m ∧ ∃ S, V x S ∧ stair m a ∉ S
  refine ⟨E,?_,?_,?_⟩
  · intro x
    obtain ⟨S,p⟩ := total x
    obtain ⟨a,hole⟩ := hole S (sound x S p).1
    exact ⟨a.val,Nat.le_of_lt_succ a.isLt,S,p,hole⟩
  · rintro x a ⟨le,S,p,miss⟩
    exact ⟨le,fun e => miss (e.symm ▸ (sound x S p).2)⟩
  · intro i
    convert cuts i using 1
    funext x
    apply propext
    constructor
    · rintro ⟨a,⟨le,S,p,miss⟩,hi⟩
      exact ⟨S,p,⟨a,Nat.lt_succ_of_le le⟩,miss,hi⟩
    · rintro ⟨S,p,a,miss,hi⟩
      exact ⟨a.val,⟨Nat.le_of_lt_succ a.isLt,S,p,miss⟩,hi⟩

theorem list_collapse (pos : Positive C) (lift : ∀ t, Nested C m t → Lists C m t)
    (h : Level C m P) : Level C m (fun x => ¬ P x) :=
  collapse pos (fun t ht => from_lists (lift t ht)) h

#print axioms change
#print axioms cut
#print axioms complement
#print axioms collapse
#print axioms distinct
#print axioms hole
#print axioms from_lists
#print axioms list_collapse
end Passage.Promise.Omit
