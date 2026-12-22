import LiveTerms

/-! Legal histories follow either handoff, with the first mixed label
fixed. Indices list results in product order, most recent first.
The side-replacement programs and the legal words realize each other. -/
namespace TwistStudy.Memory.React.Formation.Handoff
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096

abbrev Point := Field × Field
abbrev Word := List Label
abbrev Moves := Label → Point → Point

def eval (g : Moves) (x : Point) : Word → Point
  | [] => x
  | a::w => g a (eval g x w)
def parity : Word → Bool
  | [] => false
  | _::w => !parity w

inductive Goes (s : Label) : Label → Word → Prop where
  | beginAt : Goes s s [s]
  | append {i w} (p : Goes s i w) (j : Label) (n : j ≠ i) : Goes s j (j::w)

structure Hist (s : Label) where
  last : Label
  path : Word
  allowed : Goes s last path

variable {i j s : Label} {w : Word}
def color (initial : Bool) (w : Word) := initial ^^ !(parity w)
theorem start_color (b : Bool) : color b [s] = b := by cases b <;> rfl
theorem change_color (b : Bool) (i : Label) (w : Word) :
    color b (i::w) = !color b w := by unfold color; rw [parity]; cases parity w <;> cases b <;> rfl

inductive Program (s : Label) (b : Bool) : Label → Bool → Word → Prop where
  | init : Program s b s b [s]
  | step {i c w} (p : Program s b i c w) (side : Bool) :
    Program s b (answer i c side) (!c) (answer i c side :: w)

theorem physical (b c : Bool) : Program s b i c w ↔ Goes s i w ∧ c = color b w := by
  constructor
  · intro h
    induction h with
    | init => exact ⟨.beginAt,(start_color _).symm⟩
    | @step i c w p side ih =>
      exact ⟨.append ih.1 _ ((options _ _ _).mp ⟨side,rfl⟩),by rw [change_color,ih.2]⟩
  · rintro ⟨h,rfl⟩
    induction h with
    | beginAt => rw [start_color]; exact .init
    | @append i w p j n ih =>
      obtain ⟨side,rfl⟩ := (options i (color b w) j).mpr n
      rw [change_color]; exact .step ih side

def initial (s : Label) : Hist s := ⟨s,[s],.beginAt⟩
def advance (b side : Bool) (h : Hist s) : Hist s :=
  let j := answer h.last (color b h.path) side
  ⟨j,j::h.path,.append h.allowed _ ((options _ _ _).mp ⟨side,rfl⟩)⟩

def edge (g : Moves) (x : Point) (h : Hist s) := (eval g x h.path,h.last)
def live (b : Bool) (h : Hist s) := pair h.last (color b h.path)
def edgePlus (g : Moves) (x : Point) (b : Bool) (h : Hist s) :=
  (edge g x h,color b h.path)
def reply (q : Policy) (b : Bool) (h : Hist s) := q h.last (color b h.path)
def ends (g : Moves) (x : Point) (h : Hist s) := (eval g x h.path.tail,eval g x h.path)

theorem actual_write (g : Moves) (x : Point) (h : Hist s) :
    (ends g x h).2 = g h.last (ends g x h).1 := by
  rcases h with ⟨_,_,p⟩
  cases p <;> rfl

theorem advance_ok (b side : Bool) (h : Hist s) :
    live b (advance b side h) = write h.last (color b h.path) side ∧
    (advance b side h).last = reply (follow side) b h := by
  unfold live advance
  simp only [change_color,transition]
  exact ⟨trivial,rfl⟩

theorem swapped (b : Bool) (h : Hist s) :
    live (!b) h = (live b h).swap ∧ ∀ d,
    reply (follow d) (!b) h = reply (follow (!d)) b h := by
  have e : color (!b) h.path = !color b h.path := by
    unfold color; cases b <;> cases parity h.path <;> rfl
  unfold live reply follow
  rw [e,reverse_pair]
  exact ⟨rfl,fun d => by simpa only [Bool.not_not] using reverse_request h.last (color b h.path) (!d)⟩

#print axioms start_color
#print axioms change_color
#print axioms physical
#print axioms actual_write
#print axioms advance_ok
#print axioms swapped
end TwistStudy.Memory.React.Formation.Handoff
