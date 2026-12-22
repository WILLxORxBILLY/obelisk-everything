import Loops
import Obelisk.Recovery
set_option autoImplicit false
namespace Otherness.Boundary
open Otherness.Loops
def word (b : Bool) : List X := if b then seven else []
def unary (b : Bool) := run (word b)
def whole (b : Bool) := ((record (word b)).1, unary b)
theorem same : whole false = whole true := by
  change ((record []).1,run []) = ((record seven).1,run seven)
  have h : run seven = run [] := funext sevenId
  rw [scores.1,scores.2.1,h]

def step (q p : X) := if B p q then add p q else p
def act (q : X) (z : X × X) :=
  if B (add z.1 z.2) q then (step q z.1,step q z.2) else z
def pair (b : Bool) := (word b).foldl (fun z q => act q z) (D,F)
def mark : X := (false,false,false,false,false,true)
def extra (b : Bool) := B (pair b).1 mark
set_option synthInstance.maxSize 1024
set_option maxRecDepth 32000
set_option maxHeartbeats 4000000
theorem pairOutput : pair false = (D,F) ∧ pair true = (add D G,add F G) := by
  decide +kernel
theorem separated : ∀ b, extra b = b := by decide +kernel
