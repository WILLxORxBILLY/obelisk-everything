import Std
namespace Exchange
-- Coordinatewise shadows of the two branch-free programs chosen by static contact.
def hit (pair actor recipient : Bool) := recipient ^^ (pair && actor)
theorem throughContact (p r u d : Bool) :
    let t := p ^^ hit d r p
    (t ^^ hit d u t) = (d && u) := by decide +revert
theorem throughSilence (p r u d : Bool) :
    (hit d p r ^^ hit (d ^^ false) (p ^^ u) r) = (d && u) := by decide +revert

-- Semantic normal form after fixing the right endpoint and a crossing.
structure Slot (α : Type) where
  hidden : α
  contact : Bool
def exchange {α β : Type} (x : Slot α) (y : Slot β) : Slot α × Slot β :=
  (⟨x.hidden, x.contact ^^ (x.contact ^^ y.contact)⟩,
   ⟨y.hidden, y.contact ^^ (x.contact ^^ y.contact)⟩)
theorem reads {α β : Type} (x : Slot α) (y : Slot β) :
    (exchange x y).1.contact = y.contact ∧ (exchange x y).2.contact = x.contact := by
  cases x with | mk a p =>
    cases y with | mk b q =>
      cases p <;> cases q <;> exact ⟨rfl,rfl⟩
theorem restore {α β : Type} (x : Slot α) (y : Slot β) :
    exchange (exchange x y).1 (exchange x y).2 = (x,y) := by
  cases x with | mk a p =>
    cases y with | mk b q =>
      cases p <;> cases q <;> rfl

-- Counter edge. A blank profile is (false,false).
def pulse (bit active : Bool) : Bool × Bool :=
  let y := hit (bit && active) bit false
  let right := hit y true false
  (active ^^ right, right)
theorem split (bit active : Bool) :
    pulse bit active = (active && !bit, active && bit) := by decide +revert

-- Relation exchange is independent of the hidden coordinate at every future swap.
def stream {α : Type} (x : Slot α) : List (Slot α) → Slot α
 | [] => x
 | y::ys => stream (exchange x y).1 ys
theorem transport {α : Type} (x : Slot α) (ys : List (Slot α)) :
    (stream x ys).hidden = x.hidden ∧
    (stream x ys).contact = (ys.map Slot.contact).foldl (fun _ b => b) x.contact := by
  induction ys generalizing x with
  | nil => exact ⟨rfl,rfl⟩
  | cons y ys ih =>
    have h := ih (exchange x y).1
    rw [(reads x y).1] at h
    exact h
#print axioms throughContact
#print axioms throughSilence
#print axioms reads
#print axioms restore
#print axioms split
#print axioms transport
end Exchange
