import ObeliskV6.Analysis.Information.TwoPortVisibility
open ConfinementClock ConfinementClock.ClockDevice
namespace SwitchRecord
abbrev State := Bool × Bool
def update (s : State) (change : Bool) : State :=
  (s.2, if change then false else s.1)
def read (s : State) : Bool := s.1 || s.2
def run (s : State) (l : List Bool) := l.foldl update s
def changes (b : Bool) : List Bool → List Bool
| [] => []
| c::l => (c != b) :: changes c l
def signals : List Bool → List Bool
| [] => []
| b::l => changes b l
def init : State := (true,true)
lemma suffix (i : V) (b : Bool) (l : List Bool) (s : State) :
    read (run s (changes b l)) = true ↔
    (s.1 = true ∧ walk i (step i b) l) ∨
    (s.2 = true ∧ walk (step i b) (step i b) l) := by
  induction l generalizing i b s with
  | nil =>
    have a : ∀ i b, arc i (step i b) := by decide +kernel
    simp [changes,run,read,walk,a,show ∀ i, arc i i from fun _ => Or.inl rfl]
  | cons c l ih =>
    rw [changes]
    change read (run (update s (c != b)) (changes c l)) = _ ↔ _
    rw [ih (step i b),walk,walk]
    have a : ∀ i b, arc i (step i b) := by decide +kernel
    have g : ∀ i, arc i i := fun _ => Or.inl rfl
    by_cases e : c = b
    · subst c
      simp [back,a,g,update,or_comm]
    · have v : ¬ arc i (step (step i b) c) :=
        (by decide +kernel : ∀ i b c, c ≠ b → ¬ arc i (step (step i b) c)) i b c e
      have z : ¬walk i (step (step i b) c) l := by
        cases l with
        | nil => exact v
        | cons => exact fun h => v h.1
      simp [update,e,z,g]
theorem visibility (w : List Bool) : read (run init (signals w)) = true ↔ covered w := by
  cases w with
  | nil => exact iff_of_true rfl ⟨0,Or.inl rfl⟩
  | cons b l =>
    rw [signals,suffix 0]
    constructor
    · rintro (⟨_,h⟩|⟨_,h⟩)
      · exact ⟨0,Or.inl rfl,h⟩
      · exact ⟨step 0 b,(by decide +kernel : ∀ b, arc (step 0 b) 0) b,h⟩
    · rintro ⟨c,a,h⟩
      have t : arc c (step 0 b) := by
        cases l with
        | nil => exact h
        | cons => exact h.1
      have e : c = 0 ∨ c = step 0 b :=
        (by decide +kernel : ∀ c b, arc c 0 → arc c (step 0 b) → c = 0 ∨ c = step 0 b) c b a t
      rcases e with rfl|rfl
      · exact Or.inl ⟨rfl,h⟩
      · exact Or.inr ⟨rfl,h⟩

def sample (s : State) : List Bool :=
  match s with
  | (true,true) => []
  | (true,false) => [true]
  | (false,true) => [true,false]
  | (false,false) => [true,true]
lemma reaches : ∀ s, run init (sample s) = s := by decide +kernel
def tests (s : State) := (read s,read (update s true),read (update (update s false) true))
lemma separates : ∀ x y : State, tests x = tests y → x = y := by decide +kernel
theorem repair {R : Type} (tag : State → R) :
    (∃ decode : {y // ∃ x, tag x = y} → Bool × Bool × Bool,
      ∀ x, decode ⟨tag x,x,rfl⟩ = tests x) ↔ Function.Injective tag := by
  rw [Obelisk.recovery_iff_constant_on_fibres tag tests]
  exact ⟨fun h x y e => separates x y (h x y e), fun h x y e => congrArg tests (h e)⟩
theorem minimum {R : Type} [Fintype R] (r : R) (next : R → Bool → R) (showBit : R → Bool)
    (correct : ∀ l : List Bool, showBit (l.foldl next r) = read (run init l)) :
    4 ≤ Fintype.card R := by
  let tag := fun s => (sample s).foldl next r
  have h : Function.Injective tag := by
    apply (repair tag).mp
    refine ⟨fun z => (showBit z.val, showBit (next z.val true),
      showBit (next (next z.val false) true)),?_⟩
    intro s
    have z := correct (sample s)
    have u := correct (sample s ++ [true])
    have v := correct (sample s ++ [false,true])
    rw [reaches] at z
    simp only [List.foldl_append,List.foldl_cons,List.foldl_nil,run] at u v
    have t : (sample s).foldl update init = s := reaches s
    rw [t] at u v
    exact Prod.ext z (Prod.ext u v)
  simpa [State] using Fintype.card_le_of_injective tag h
#print axioms suffix
#print axioms visibility
#print axioms reaches
#print axioms separates
#print axioms repair
#print axioms minimum
