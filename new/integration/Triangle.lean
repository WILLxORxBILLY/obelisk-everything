import Listening

namespace Triangle
open Listening
set_option autoImplicit false
variable {X A I : Type}

def joint (s : X → A → X) (v : X → A → Bool) (x : X) (w : List A) :=
  Listening.log s v x w

def Same (s : X → A → X) (r : I → X → A → Bool) (x : X) (p q : List A) :=
  ∀ i, Listening.log s (r i) x p = Listening.log s (r i) x q

-- A local overlap criterion. Entirely silent commands fix the record state.
theorem reconstruct (s : X → A → X) (v : X → A → Bool) (r : I → X → A → Bool)
    (silent : ∀ x a, v x a = false → s x a = x ∧ ∀ i, r i x a = false)
    (overlap : ∀ x a b, v x a = true → v x b = true →
      ∃ i, r i x a = true ∧ r i x b = true)
    (p q : List A) (x : X) (h : Same s r x p q) :
    joint s v x p = joint s v x q := by
  unfold joint
  induction p generalizing q x with
  | nil =>
    induction q with
    | nil => rfl
    | cons b q ih =>
      cases eb : v x b with
      | false =>
        obtain ⟨fix, off⟩ := silent x b eb
        simp only [Listening.log, eb, fix, Bool.false_eq_true, ite_false]
        apply ih
        intro i
        simpa [Listening.log, fix, off] using h i
      | true =>
        obtain ⟨i,on,_⟩ := overlap x b b eb eb
        simpa [Listening.log,on] using h i
  | cons a p ih =>
    cases ea : v x a with
    | false =>
      obtain ⟨fix,off⟩ := silent x a ea
      simp only [Listening.log, ea, fix, Bool.false_eq_true, ite_false]
      apply ih
      intro i
      simpa [Listening.log,fix,off] using h i
    | true =>
      induction q with
      | nil =>
        obtain ⟨i,on,_⟩ := overlap x a a ea ea
        simpa [Listening.log,on] using h i
      | cons b q ihq =>
        cases eb : v x b with
        | false =>
          obtain ⟨fix,off⟩ := silent x b eb
          rw [show Listening.log s v x (b :: q) = Listening.log s v x q by
            simp [Listening.log,eb,fix]]
          apply ihq
          intro i
          simpa [Listening.log,fix,off] using h i
        | true =>
          obtain ⟨i,u,w⟩ := overlap x a b ea eb
          have ab := h i
          simp [Listening.log,u,w] at ab
          have e : a = b := ab.1
          subst b
          simp only [Listening.log, ea, ite_true]
          congr 1
          apply ih
          intro j
          cases d : r j x a <;> simpa [Listening.log,d] using h j

def channel (f g : X → A → Bool) (i : Fin 3) (x : X) (a : A) : Bool :=
  if i = 0 then f x a else if i = 1 then g x a else f x a ^^ g x a

theorem triangle (s : X → A → X) (f g : X → A → Bool)
    (hold : ∀ x a, f x a = false → g x a = false → s x a = x)
    (p q : List A) (x : X) (h : Same s (channel f g) x p q) :
    joint s (fun y a => f y a || g y a) x p =
    joint s (fun y a => f y a || g y a) x q := by
  apply reconstruct s _ _ _ _ p q x h
  · intro y a e
    simp at e
    refine ⟨hold _ _ e.1 e.2, ?_⟩
    intro i
    simp [channel,e.1,e.2]
  · intro y a b
    have check : ∀ u v w z : Bool, (u || v) = true → (w || z) = true →
        (u = true ∧ w = true) ∨ (v = true ∧ z = true) ∨
        ((u ^^ v) = true ∧ (w ^^ z) = true) := by decide
    intro ha hb
    rcases check _ _ _ _ ha hb with c | c | c
    · exact ⟨0,c⟩
    · exact ⟨1,c⟩
    · exact ⟨2,c⟩

#print axioms reconstruct
#print axioms triangle
end Triangle
