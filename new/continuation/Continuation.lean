import Std
namespace Continuation

abbrev Table (I : Type) := I → I → Bool
abbrev Bank (I V : Type) := I → V

structure Space (V : Type) where
  B : V → V → Bool
  add : V → V → V
  alt : ∀ u, B u u = false
  sym : ∀ u v, B u v = B v u
  lin : ∀ u v w, B (add u v) w = (B u w ^^ B v w)

variable {I V : Type} [DecidableEq I]
variable (P : Space V)
def view (s : Bank I V) : Table I := fun i j => P.B (s i) (s j)
def act (s : Bank I V) (e : I × I) : Bank I V :=
  fun i => if i = e.2 ∧ P.B (s e.1) (s e.2) = true then P.add (s i) (s e.1) else s i

def step (M : Table I) (e : I × I) : Table I :=
  fun i j =>
  if i = j then false
  else if i = e.2 then M i j ^^ (M e.1 e.2 && M e.1 j)
  else if j = e.2 then M i j ^^ (M e.1 e.2 && M e.1 i)
  else M i j

theorem project (s : Bank I V) (e : I × I) :
    view P (act P s e) = step (view P s) e := by
  funext i j
  by_cases d : i = j
  · subst j
    simp [view, step, P.alt]
  by_cases a : i = e.2
  · have b : j ≠ e.2 := fun h => d (a.trans h.symm)
    cases h : P.B (s e.1) (s e.2) <;> simp [step, view, act, h, a, b, Ne.symm b, P.lin]
  by_cases b : j = e.2
  · cases h : P.B (s e.1) (s e.2)
    · simp [step, view, act, h, a, b]
    · simp [step, view, act, h, a, b]
      rw [P.sym, P.lin, P.sym (s e.2) (s i)]
  simp [step, view, act, a, b, d]

theorem words (s : Bank I V) (w : List (I × I)) :
    view P (w.foldl (act P) s) = w.foldl step (view P s) := by
  induction w generalizing s with
  | nil => rfl
  | cons e w ih => simp only [List.foldl_cons, ih, project]

theorem sameFuture (s t : Bank I V) (h : view P s = view P t) (w : List (I × I)) :
    view P (w.foldl (act P) s) = view P (w.foldl (act P) t) := by
  rw [words, words, h]

-- Any fresh realization may implement the same projected successor.
theorem exchange {A X R : Type} (read : X → R) (next : R → A → R)
    (exec : X → A → X) (implements : ∀ x a, read (exec x a) = next (read x) a)
    (w : List A) (x : X) :
    read (w.foldl exec x) = w.foldl next (read x) := by
  induction w generalizing x with
  | nil => rfl
  | cons a w ih => simp only [List.foldl_cons, ih, implements]

def independent (M : Table I) (S : I → Bool) : Prop :=
  ∀ i j, M i j = true → S i = S j

theorem noBridge (M : Table I) (S : I → Bool) (h : independent M S) (e : I × I) :
    independent (step M e) S := by
  intro i j
  unfold step
  by_cases d : i = j
  · subst j; simp
  simp only [ite_eq_right d]
  by_cases z : M i j = true
  · exact fun _ => h i j z
  have f : M i j = false := by cases g : M i j <;> simp_all
  rw [f]
  split
  · rename_i eq
    simp only [Bool.false_xor, Bool.and_eq_true]
    rintro ⟨a,b⟩
    rw [eq, ← h _ _ a, h _ _ b]
  split
  · rename_i eq
    simp only [Bool.false_xor, Bool.and_eq_true]
    rintro ⟨a,b⟩
    rw [eq, ← h _ _ a, h _ _ b]
  simp

-- Single-tap polarizations and two-edge assay.
theorem hotColumn (a b : Bool) : ((a && b) ^^ (a && (a ^^ b))) = a := by
  cases a <;> cases b <;> decide
theorem bothAttached (a b f g : Bool)
    (h : ((a ^^ f) && b) = ((a ^^ g) && b))
    (k : (a && (b ^^ f)) = (a && (b ^^ g)))
    (l : ((a ^^ f) && (b ^^ f)) = ((a ^^ g) && (b ^^ g))) : f = g := by
  revert h k l
  cases a <;> cases b <;> cases f <;> cases g <;> decide
theorem oneLink (a b r : Bool) :
    (((true ^^ a) ^^ (b ^^ r)) ^^ true ^^ a ^^ b) = r := by
  cases a <;> cases b <;> cases r <;> decide

-- Equality of the product for every continuation of length at most k is
-- determined recursively by the bit and all one-step successor classes.
def agree {X A : Type} (t : X → A → X) (out : X → Bool) (k : Nat) (x y : X) : Prop :=
  ∀ w : List A, w.length ≤ k → out (w.foldl t x) = out (w.foldl t y)
theorem refine {X A : Type} (t : X → A → X) (out : X → Bool) (k : Nat) (x y : X) :
    agree t out (k+1) x y ↔ out x = out y ∧ ∀ a, agree t out k (t x a) (t y a) := by
  constructor
  · intro h
    exact ⟨h [] (by simp),fun a w hw => h (a::w) (by simpa)⟩
  · rintro ⟨h,r⟩ w hw
    cases w with
    | nil => exact h
    | cons a w => exact r a w (by simpa using hw)
#print axioms project
#print axioms words
#print axioms sameFuture
#print axioms exchange
#print axioms noBridge
#print axioms hotColumn
#print axioms bothAttached
#print axioms oneLink
#print axioms refine
end Continuation
