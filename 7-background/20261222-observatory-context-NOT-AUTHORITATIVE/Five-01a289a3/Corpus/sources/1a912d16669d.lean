import FeedTable

/-! An ordered triple of local depths recovers the middle transport without either label. A single distinction on the last write gives the endpoint too. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry.Feed
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 16000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {k : Bool} {u v w : Path} {f : Depth} {Y : Type}
variable {g : Depth} {o : Bool} {i j l d : Key} {x y : E}
variable {a b : Bool} {r s t p q : Key} {P : Chart}

/-- A length-two piece of a handoff. The observer receives three depths.
Neither the history nor the two labels are part of the observation. -/
structure Span where
  start : Path
  first : Key
  last : Key
  strict : last ≠ first

def middle (z : Span) := z.first :: z.start
def finish (z : Span) := z.last :: middle z
def trace (f : Depth) (z : Span) := (f z.start, f (middle z), f (finish z))

def separates (i : Key) (m : Key → Y) := m (i+1) ≠ m (i+2)

def notified (f : Depth) (m : Key → Y) (z : Span) := (trace f z, m z.last)

theorem interior (c : form o f i a b) :
    Recovers (trace f) (fun z => output o (middle z)) := by
  apply criterion.mpr
  intro r s e
  have h := (c _ _).mp (congrArg (fun z => z.2.1) e : f (middle r) = f (middle s))
  have p := (c _ _).mp (congrArg Prod.fst e : f r.start = f s.start)
  have q := (c _ _).mp (congrArg (fun z => z.2.2) e : f (finish r) = f (finish s))
  rw [before o r.first r.start,before o s.first s.start] at p
  unfold finish at q; rw [apply_letter,apply_letter] at q
  apply Classical.byContradiction
  intro n
  rcases pinned _ _ _ _ _ n h with t|t
  · exact r.strict ((t o r.last s.last q).trans (t (!o) r.first s.first p).symm)
  · exact s.strict ((t o r.last s.last q).trans (t (!o) r.first s.first p).symm)

theorem last_label (c : form o f i a b) {m : Key → Y} (d : separates i m)
    {r s : Span} (e : notified f m r = notified f m s) :
    r.last = s.last := by
  have same := congrArg Prod.fst e
  have last : m r.last = m s.last := congrArg Prod.snd e
  have x : output o (middle r) = output o (middle s) :=
    criterion.mp (interior c) _ _ same
  have q := (c _ _).mp (congrArg (fun z => z.2.2) same : f (finish r) = f (finish s))
  unfold finish at q; rw [apply_letter,apply_letter,x] at q
  apply Classical.byContradiction
  intro n
  obtain ⟨t,l⟩ := diverge _ _ _ _ _ _ _ n q
  rcases both_options _ _ _ n t l with ⟨y,z⟩|⟨y,z⟩
  · rw [y,z] at last; exact d last
  · rw [y,z] at last; exact d last.symm

theorem endpoint (c : form o f i a b) {m : Key → Y} (d : separates i m) :
    Recovers (notified f m) (fun z => output o (finish z)) := by
  apply criterion.mpr
  intro r s e
  have x : output o (middle r) = output o (middle s) :=
    criterion.mp (interior c) _ _ (congrArg Prod.fst e)
  change output o (r.last :: middle r) = output o (s.last :: middle s)
  rw [apply_letter,apply_letter,x,last_label c d e]

theorem local_control (c : form o f i a b) :
    Recovers (notified f id) (fun z => output o (finish z)) :=
  endpoint c (by unfold separates; exact (by decide : ∀ i : Key, id (i+1) ≠ id (i+2)) i)

theorem closed_window (z : ∀ u v, f u = f v ↔ output o u = output o v) :
    Recovers (trace f) (fun r => output o (middle r)) ∧
    ∀ (Y : Type) (m : Key → Y), Recovers (notified f m) (fun r => output o (finish r)) := by
  exact ⟨criterion.mpr fun r s e => (z _ _).mp (congrArg (fun t => t.2.1) e),
    fun _ _ => criterion.mpr fun r s e => (z _ _).mp (congrArg (fun t => t.1.2.2) e)⟩

#print axioms interior
#print axioms last_label
#print axioms endpoint
#print axioms local_control
#print axioms closed_window
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry.Feed
