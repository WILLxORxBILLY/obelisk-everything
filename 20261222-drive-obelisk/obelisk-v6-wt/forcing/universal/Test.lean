import Cohen
import ColourTwin
import Universal
import Carry

namespace Forcing.Universal
open ObeliskV6.Bridges.DistinctionGroup (Name)
open ObeliskV6.Cocycles.Z2xZ2 (add)
open ObeliskV6.Bridges.DistinctionGroup (toG)
open ColourTwin

/-- The record includes every input colour, both named exchanges on the
entire port set, and even the colour of every output of the queried exchange. -/
def chart (b : Bool) : Point → Point := if b then ColourTwin.flip else id
def response (b : Bool) := chart b ∘ reflect ∘ chart b
def recorded (b : Bool) :=
  (chart b none, chart b (some 0), chart b (some 1), chart b (some (-1)),
   colour ∘ chart b, chart b ∘ neg ∘ chart b, chart b ∘ inv ∘ chart b,
   colour ∘ response b)
def answer (b : Bool) := response b (some 0)

theorem collision : recorded false = recorded true ∧ answer false ≠ answer true := by
  have fl (p : Point) : ColourTwin.flip (ColourTwin.flip p) = p := ColourTwin.twice p
  have n : ColourTwin.flip ∘ neg ∘ ColourTwin.flip = neg :=
    funext fun p => (preserves_neg (ColourTwin.flip p)).trans (congrArg neg (fl p))
  have i : ColourTwin.flip ∘ inv ∘ ColourTwin.flip = inv :=
    funext fun p => (preserves_inv (ColourTwin.flip p)).trans (congrArg inv (fl p))
  have c : colour ∘ ColourTwin.flip = colour := funext preserves_colour
  have d : colour ∘ (ColourTwin.flip ∘ reflect ∘ ColourTwin.flip) = colour ∘ reflect := funext twin
  obtain ⟨a,b,h,k⟩ := marked
  constructor
  · simp [recorded,response,chart,n,i,c,d,a,b,h,k]
  · change reflect (some 0) ≠ ColourTwin.flip (reflect (ColourTwin.flip (some 0)))
    rw [changes.1,changes.2.1]
    decide

theorem cohen : Function.Surjective (differs (r := recorded) answer) :=
  split_of_witness ⟨false,true,collision⟩

/-- The indistinguishable completions can be repeated independently. -/
theorem missing : ¬ Recovers recorded answer := (split_iff _ _).mp cohen

/-- Under the rational rooted assumption, even retaining no extra data
suffices to decide each answer, since every admissible extension agrees. -/
theorem pinned (a b x : _root_.Universal.P) (h : a ≠ b) :
    Recovers (fun _ : _root_.Universal.System => ())
      (fun L => L.s a b x) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  exact fun L K _ => L.unique K a b x h

end Forcing.Universal
#print axioms Forcing.Universal.collision
#print axioms Forcing.Universal.missing
#print axioms Forcing.Universal.pinned
