import Feedback
namespace Provenance
open Compatibility Continuing Act Port
open Moving (axis active compose)
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads)
set_option maxHeartbeats 12000000

def crossedFirst : Event :=
  ⟨9,10,by decide,true,true,[form,cross,direct],by decide⟩

-- When only the two individual permission probes are offered, neither
-- alone works. If relative order is calibrated, the first suffices.
theorem offered :
    ¬ Reads forward net ∧ ¬ Reads reverseOne net ∧
    Reads (fun x => (forward x, reverseOne x)) net ∧
    Reads (fun x : Event => (forward x,x.k == x.r)) net := by
  refine ⟨?_,?_,minimum.2.2.2.1,?_⟩
  · intro a
    exact (by decide : net (witness true) ≠ net (witness false))
      ((Obelisk.recovery_iff_constant_on_fibres _ _).mp a _ _ (congrArg Prod.fst hidden))
  · intro a
    exact (by decide : net (witness true) ≠ net crossedFirst)
      ((Obelisk.recovery_iff_constant_on_fibres _ _).mp a _ _ (by decide : reverseOne (witness true) = reverseOne crossedFirst))
  · have j (x : Event) : reverseOne x = (x.k == x.r) := by
      unfold reverseOne
      rw [normal x];exact (twoTests x.u x.v x.live x.k x.r (net x)).2.2.2
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro x y h
    have q : forward x = forward y := congrArg Prod.fst h
    have a : (x.k == x.r) = (y.k == y.r) := congrArg Prod.snd h
    rw [← (classify x).2.2.2.2.2,← (classify y).2.2.2.2.2,j x,j y,q,a]

def changed (s : Sites) := axis s.a == axis s.u && extendsNow s
def ever (k r : Bool) (s : Sites) : List Port → Bool
  | [] => changed s
  | p :: ps => changed s || ever k r (attempt k r s (cmd p)) ps
def occurred (x : Event) := ever x.k x.r (initial x.u x.v) x.path
def past (b : Bool) : Event :=
  ⟨9,10,by decide,true,true,
    if b then [form,cross,direct,direct,direct,cross,cross]
    else [form,cross,direct,direct,cross,cross,direct],by cases b <;> decide⟩
def tally (x : Event) := (x.path.count direct,x.path.count form,x.path.count cross)
def after (x : Event) :=
  (x.u,x.v,x.k,x.r,tally x,board x,fun p => act x.k x.r (board x) p)

theorem coalesce :
    (∀ b, validPath true true (initial 9 10) ((past b).path.map cmd) = true ∧
      board (past b) = ⟨9,9,10,3⟩ ∧ tally (past b) = (3,1,3) ∧
      occurred (past b) = b) ∧ after (past true) = after (past false) := by
  constructor
  · decide +kernel
  · rfl

theorem historical :
    ¬ Reads after occurred ∧ Reads (fun x => (after x,occurred x)) occurred ∧
    ∀ (Z : Type) (tag : Event → Z), Reads (fun x => (after x,tag x)) occurred →
      tag (past true) ≠ tag (past false) := by
  have d : occurred (past true) ≠ occurred (past false) := by decide
  refine ⟨fun a => d ((Obelisk.recovery_iff_constant_on_fibres _ _).mp a _ _ coalesce.2),?_,?_⟩
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro x y h;exact congrArg Prod.snd h
  · intro Z tag a e
    exact d ((Obelisk.recovery_iff_constant_on_fibres _ _).mp a _ _ (Prod.ext coalesce.2 e))
