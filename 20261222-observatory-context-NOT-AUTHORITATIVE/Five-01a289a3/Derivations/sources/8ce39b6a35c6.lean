import LivePair

/-! The finite syntax uses zero, XOR, the field product, tests of
equality and active otherness, and arbitrary finite substitution.
A third input is optional. It will model an endogenous reference.
The normal form proof works by substitution of two distinct active
values into every term, with no symmetry hypothesis about the term. -/
namespace TwistStudy.Memory.React.Formation.Handoff
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096

def plus (x y : Field) : Field := ⟨(x.val ^^^ y.val)%4,by omega⟩
def mix (x y : Field) := if x = 0 ∨ y = 0 then 0 else if x = y then x else plus x y
def other (x y : Field) := x != 0 && y != 0 && x != y

inductive Term where
  | first | second | zero | ref
  | add (a b : Term)
  | mul (a b : Term)
  | eq (a b yes no : Term)
  | test (a b yes no : Term)

def run (l r z : Field) : Term → Field
  | .first => l
  | .second => r
  | .zero => 0
  | .ref => z
  | .add a b => plus (run l r z a) (run l r z b)
  | .mul a b => mix (run l r z a) (run l r z b)
  | .eq a b c d => if run l r z a = run l r z b then run l r z c else run l r z d
  | .test a b c d => if other (run l r z a) (run l r z b) then run l r z c else run l r z d

def frame (i : Label) (b : Bool) (v : Field) :=
  if v = 0 then 0 else if v = 1 then symbol (pick i b)
  else if v = 2 then symbol (pick i (!b)) else symbol i

theorem frame_laws : ∀ i b x y,
    frame i b (plus x y) = plus (frame i b x) (frame i b y) ∧
    frame i b (mix x y) = mix (frame i b x) (frame i b y) ∧
    (frame i b x = frame i b y ↔ x = y) ∧
    other (frame i b x) (frame i b y) = other x y := by decide +kernel

def result (t : Term) (i : Label) (b : Bool) (z : Field) :=
  run (symbol (pick i b)) (symbol (pick i (!b))) z t

theorem normal (t : Term) (i : Label) (b : Bool) (z : Field) :
    result t i b (frame i b z) = frame i b (run 1 2 z t) := by
  unfold result
  induction t with
  | first | second | zero | ref => rfl
  | add a d p q => rw [run,run,p,q,(frame_laws _ _ _ _).1]
  | mul a d p q => rw [run,run,p,q,(frame_laws _ _ _ _).2.1]
  | eq a d u v p q h k =>
    rw [run,run,p,q,h,k]
    simp only [(frame_laws i b _ _).2.2.1]
    split <;> rfl
  | test a d u v p q h k =>
    rw [run,run,p,q,h,k,(frame_laws _ _ _ _).2.2.2]
    split <;> rfl

theorem symbol_inj : ∀ i j, symbol i = symbol j → i = j := by decide

theorem pair_law : ∀ i b, mix (symbol (pick i b)) (symbol (pick i (!b))) = symbol i ∧
    ∀ side, mix (symbol (write i b side).1) (symbol (write i b side).2) =
      symbol (answer i b side) := by decide +kernel

def Legal (t : Term) := ∀ i b, result t i b 0 = symbol (pick i b) ∨
    result t i b 0 = symbol (pick i (!b))

theorem only_two (t : Term) : Legal t ↔
    ∃ side, ∀ i b, result t i b 0 = symbol (answer i b side) := by
  have canon (i b) : result t i b 0 = frame i b (run 1 2 0 t) := normal t i b 0
  constructor
  · intro h
    have d := h 2 false
    rw [canon] at d
    have k : run 1 2 0 t = 1 ∨ run 1 2 0 t = 2 :=
      (by decide +kernel : ∀ v, frame 2 false v = symbol (pick 2 false) ∨
        frame 2 false v = symbol (pick 2 true) → v = 1 ∨ v = 2) _ d
    rcases k with e|e
    · exact ⟨false,fun i b => by rw [canon,e]; cases b <;> rfl⟩
    · exact ⟨true,fun i b => by rw [canon,e]; cases b <;> rfl⟩
  · rintro ⟨s,k⟩ i b
    rw [k]
    cases s <;> cases b <;> first | exact .inl rfl | exact .inr rfl

-- Construct both next results using products alone, with no named label.
def nested (side : Bool) : Term :=
  if side then .mul .first (.mul .first .second) else .mul (.mul .first .second) .second

theorem implemented : ∀ i b side z, result (nested side) i b z = symbol (answer i b side) :=
  by decide +kernel

#print axioms frame_laws
#print axioms normal
#print axioms symbol_inj
#print axioms pair_law
#print axioms only_two
#print axioms implemented
end TwistStudy.Memory.React.Formation.Handoff
