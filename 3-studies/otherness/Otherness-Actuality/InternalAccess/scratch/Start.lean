import Loops
import Obelisk.Recovery
namespace Otherness.Access
open Otherness.Loops
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 12000000

def word (b : Bool) : List X := if b then seven else []
def visible (b : Bool) : X × (X → X) := ((record (word b)).1, run (word b))
theorem identical : visible false = visible true := by
  change ((record []).1,run []) = ((record seven).1,run seven)
  have h : run seven = run [] := funext sevenId
  rw [scores.1,scores.2.1,h]

