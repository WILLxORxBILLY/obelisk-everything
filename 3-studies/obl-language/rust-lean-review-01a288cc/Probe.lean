import Obelisk
import Kernel.Step
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskV6.Bridges.FourStates.dualities_match
#print axioms Obelisk.BinarySign.compiled_action
namespace ForkReview
open ObeliskCore ObeliskV6.Bridges.FourStates
abbrev Pair := Fork × Fork
def readFork (s : Pair) : S :=
  let c := forkLevels.rails s.1 s.2
  (c.pos, c.neg)
theorem exchange (s : Pair) : readFork s.swap = d1 (readFork s) := rfl
theorem reverseIs (s : Pair) (h : readFork s = isS) :
    readFork s.swap = isNotS := by
  rw [exchange, h]
  exact dualities_match.1
def putA (s : Pair) : Pair := (.l, s.2)
def putB (s : Pair) : Pair := (s.1, .r)
def future (s : Pair) := (readFork (putA s), readFork (putB s))
theorem collision : readFork (.bot,.l) = readFork (.bot,.r) ∧
    readFork (putA (.bot,.l)) ≠ readFork (putA (.bot,.r)) := by
  exact ⟨rfl, by decide⟩
def recover (f : S × S) : Pair :=
  ((if f.2 = bothS then .r else if f.2 = isS then .bot else .l),
   (if f.1 = bothS then .l else if f.1 = isNotS then .bot else .r))
theorem exact (s : Pair) : recover (future s) = s := by
  rcases s with ⟨a,b⟩
  cases a <;> cases b <;> rfl
theorem minimum {Y : Type} (keep : Pair → Y) :
    (∃ decode : {y // ∃ s, keep s = y} → S × S,
      ∀ s, decode ⟨keep s, s, rfl⟩ = future s) ↔
    ∀ s t, keep s = keep t → s = t := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h s t e
    calc
      s = recover (future s) := (exact s).symm
      _ = recover (future t) := congrArg recover (h s t e)
      _ = t := exact t
  · intro h s t e
    exact congrArg future (h s t e)
#print axioms exchange
#print axioms reverseIs
#print axioms collision
#print axioms exact
#print axioms minimum
end ForkReview

open Obelisk.Readings.Dynamics.InterfaceComposition
#print axioms approval_six_states_rank_five
#eval IO.println ("approval " ++ String.intercalate " " ((List.range 6).map fun s =>
  toString (approvalObs s) ++ " " ++ String.intercalate " "
    ((List.range 4).map fun a => toString (approvalStep a s))))
