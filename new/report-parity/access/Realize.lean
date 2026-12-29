import OnlyThoseTwo
import Orbit
namespace Realize
open OnlyThoseTwo
set_option autoImplicit false
variable {I V : Type} [Add V] [Zero V] (f : Orbit.Form V)

def frame : Frame V where
  add := (· + ·)
  B := f.B
  comm := f.comm
  assoc := f.assoc
  back := Orbit.cancel f
  B_add := fun a m n => by rw [Orbit.right f]
  self := f.diag
  symm := f.sym

abbrev val := mean (frame f)

def step (u v : Thing V) : Thing V :=
  if f.B (val f u) (val f v) then .made u v else u

def follow (s : I → Thing V) : List I → Thing V → Thing V
  | [], u => u
  | i::w, u => follow s w (step f u (s i))

theorem follows (s : I → Thing V) (w : List I) (u : Thing V) :
    val f (follow f s w u) = Orbit.run f (fun i => val f (s i)) w (val f u) := by
  induction w generalizing u with
  | nil => rfl
  | cons i w ih =>
    rw [follow,ih,Orbit.run,Orbit.turn,step]
    split <;> rfl

def Sound (r : Rec V) :=
  ∀ u v, Thing.made u v ∈ r → f.B (val f u) (val f v) = true

variable {L : Law V} {r t : Rec V}

theorem preserved (h : Sound f r) (later : Later (frame f) L r t) : Sound f t := by
  induction later with
  | refl => exact h
  | act _ ok ih =>
    intro u v m
    rcases List.mem_cons.mp m with eq|k
    · cases eq; exact ok.2.2.1
    · exact ih u v k

variable (two : OnlyTwo L) (mg : ByMeaning (frame f) L)
  (nn : NoNames (frame f) L) (act : Acts (frame f) L)
include two mg nn act

theorem available (s : I → Thing V) (w : List I) (u : Thing V)
    (inputs : ∀ i, Makeable (frame f) L r (s i)) (first : Makeable (frame f) L r u) :
    Makeable (frame f) L r (follow f s w u) := by
  induction w generalizing u with
  | nil => exact first
  | cons i w ih =>
    rw [follow]; apply ih
    unfold step
    split
    · exact nothing_withheld (frame f) two mg nn act first (inputs i) (by assumption)
    · exact first

/-- Exact final comparison, witnessed by the possibility of one more
specific construction. Inputs may be made things themselves. -/
theorem last (s : I → Thing V) (w : List I) (i j : I)
    (inputs : ∀ k, Makeable (frame f) L r (s k)) (sound : Sound f r) :
    Makeable (frame f) L r (.made (follow f s w (s i)) (s j)) ↔
    f.B (Orbit.run f (fun k => val f (s k)) w (val f (s i))) (val f (s j)) = true := by
  rw [← follows]
  constructor
  · rintro ⟨t,h,k⟩
    exact preserved f sound h _ _ k
  · intro b
    exact nothing_withheld (frame f) two mg nn act
      (available f two mg nn act s w _ inputs (inputs i)) (inputs j) b

/-- A yes answer remains possible after every finite continuation.
A no answer is impossible after every such continuation. -/
theorem persists (s : I → Thing V) (w : List I) (i j : I)
    (inputs : ∀ k, s k ∈ r) (sound : Sound f r) (later : Later (frame f) L r t) :
    Makeable (frame f) L t (.made (follow f s w (s i)) (s j)) ↔
    f.B (Orbit.run f (fun k => val f (s k)) w (val f (s i))) (val f (s j)) = true := by
  exact last f two mg nn act s w i j
    (fun k => ⟨t,.refl,later.sub (frame f) _ (inputs k)⟩) (preserved f sound later)

#print axioms follows
#print axioms preserved
#print axioms available
#print axioms last
#print axioms persists
end Realize
