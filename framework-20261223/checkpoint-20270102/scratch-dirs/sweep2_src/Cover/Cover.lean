-- A word is executed from the head. A machine can have several memories above a world.
def runWord {A X : Type} (T : A → X → X) (x : X) : List A → X
  | [] => x
  | a :: w => runWord T (T a x) w

theorem reachCover {X A M O : Type} (T : A → X → X) (ok : X → O → Prop)
    (init : X → M) (step : A → M → M) (out : M → O) :
    (∀ x w, ok (runWord T x w) (out (runWord step (init x) w))) ↔
    (∃ C : M → X → Prop, (∀ x, C (init x) x) ∧
      (∀ m x, C m x → ok x (out m)) ∧
      (∀ a m x, C m x → C (step a m) (T a x))) := by
  constructor
  · intro h
    have app {Y : Type} (F : A → Y → Y) (y : Y) (a : A) (w : List A) :
        runWord F y (w ++ [a]) = F a (runWord F y w) := by
      induction w generalizing y with
      | nil => rfl
      | cons b w ih => exact ih (F b y)
    refine ⟨fun m x => ∃ y w, runWord T y w = x ∧ runWord step (init y) w = m,
      fun x => ⟨x,[],rfl,rfl⟩, ?_, ?_⟩
    · rintro _ _ ⟨y,w,rfl,rfl⟩
      exact h y w
    · rintro a _ _ ⟨y,w,rfl,rfl⟩
      exact ⟨y,w ++ [a],app T y a w,app step (init y) a w⟩
  · rintro ⟨C,hi,ho,hs⟩ x w
    have inv (y : X) (m : M) (hc : C m y) :
        C (runWord step m w) (runWord T y w) := by
      induction w generalizing y m with
      | nil => exact hc
      | cons a w ih => exact ih (T a y) (step a m) (hs a m y hc)
    exact ho _ _ (inv x (init x) (hi x))
#print axioms reachCover
