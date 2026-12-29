import Birth
set_option autoImplicit false
namespace Supply
open Birth
variable {X : Type} {R : X → X → X → Prop}

def Needs (R : X → X → X → Prop) (C : X → Prop) :=
  (∃ x, C x) ∧ ∀ a b c, R a b c → C c → C a ∨ C b

def CannotAllBeProducts (R : X → X → X → Prop) (P : X → Prop) :=
  ∀ S, Builds R S → ∃ x, P x ∧ S x

-- All disjunctions asserting that some member had to be supplied.
theorem joint (items : List X) (all : ∀ x, x ∈ items) (P : X → Prop) :
    CannotAllBeProducts R P ↔ ∃ C, Needs R C ∧ ∀ x, C x → P x := by
  constructor
  · intro h
    have cut : Cut R (fun x => ¬ P x) := by
      apply Classical.byContradiction
      intro no
      obtain ⟨x,a,b⟩ := h _ ((exactCut R _ items all).mpr no)
      exact b a
    obtain ⟨T,hT,closed,x,miss⟩ := cut
    refine ⟨fun x => ¬T x,⟨⟨x,miss⟩,?_⟩,?_⟩
    · intro a b c r n
      by_cases ha : T a
      · exact .inr (fun hb => n (closed a b c r ha hb))
      · exact .inl ha
    · exact fun a n => Classical.byContradiction (fun z => n (hT a z))
  · rintro ⟨C,⟨⟨x,hx⟩,k⟩,i⟩ S made
    apply Classical.byContradiction
    intro no
    apply blocks made
    refine ⟨fun y => ¬C y,fun y s c => no ⟨y,i y c,s⟩,?_,x,fun q => q hx⟩
    exact fun a b c r na nb cc => (k a b c r cc).elim na nb

-- Declaring more positions initially supplied never spoils feasibility.
theorem upward (items : List X) (all : ∀ x, x ∈ items)
    {S T : X → Prop} (b : Builds R S) (i : ∀ x, S x → T x) : Builds R T := by
  apply (exactCut R T items all).mpr
  rintro ⟨U,j,k,z⟩
  exact blocks b ⟨U,fun x p => j x (i x p),k,z⟩

def Explains (R : X → X → X → Prop) (P : X → Prop) := Builds R (fun x => ¬P x)

theorem possible (items : List X) (all : ∀ x, x ∈ items) (P : X → Prop) :
    Explains R P ↔ ¬CannotAllBeProducts R P := by
  constructor
  · intro h bad
    obtain ⟨x,onP,offP⟩ := bad _ h
    exact offP onP
  · intro h
    apply Classical.byContradiction
    intro no
    apply h
    intro S b
    apply Classical.byContradiction
    intro none
    exact no (upward items all b (fun x s p => none ⟨x,p,s⟩))

-- A partial origin assignment with the indicated known products P
-- and known supplies Q. The latter impose no further obligations if disjoint.
theorem partialData (items : List X) (all : ∀ x, x ∈ items)
    (P Q : X → Prop) (dis : ∀ x, Q x → ¬P x) :
    (∃ S, Builds R S ∧ (∀ x, P x → ¬S x) ∧ (∀ x, Q x → S x)) ↔
    Explains R P := by
  constructor
  · rintro ⟨S,b,i,_⟩
    exact upward items all b (fun x s p => i x p s)
  · exact fun e => ⟨_,e,fun _ p n => n p,dis⟩

#print axioms joint
#print axioms possible
#print axioms partialData
end Supply
