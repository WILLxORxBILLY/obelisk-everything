namespace Workshop
open EncounterOrigin BoundaryFoundation
open Obelisk.Readings.MixedWrites.Persistent
open Encounter Encounter.Weave AgainQ
set_option autoImplicit false
set_option maxHeartbeats 2000000
set_option maxRecDepth 10000

-- Each command has one choice when the visible frame is vacant and
-- one when it is populated. True leaves the frame on the borrowed sites.
structure Rule where
  a0 : Bool
  a1 : Bool
  b0 : Bool
  b1 : Bool

def policy (r : Rule) (old command : Bool) : Bool :=
  if command then if old then r.b1 else r.b0 else if old then r.a1 else r.a0
def status (r : Rule) (w : W) := w.foldl (policy r) false
def held (d : Seed) (b : Bool) : Frame := if b then pair d else d.f
def occupied (z : Frame) : Bool := decide (z.1.1≠0)
theorem readHeld (d : Seed) (b : Bool) : occupied (held d b)=b := by
  cases b
  · simp [held,occupied,d.ready.2.1]
  · simp [held,occupied,(lit d).1]

def load (d : Seed) (t : Frame) := if occupied t then t else get d.p d.i d.aux t
theorem reload (d : Seed) (b : Bool) : load d (held d b)=pair d := by
  rw [load,readHeld];cases b <;> rfl
def emit (d : Seed) (t : Frame) : Trial :=
  if h : t.1.1≠0 ∧ t.2.1≠0 then ⟨(t.1.1,t.2.1),h⟩ else d.p
theorem fromSites (d : Seed) : emit d (pair d) = second d := by
  simp only [emit,dite_eq_left (show (pair d).1.1≠0 ∧ (pair d).2.1≠0 from
    ⟨(lit d).1,(lit d).2.1⟩)];rfl

abbrev Machine := Frame × Track.TraceState
def advance (d : Seed) (r : Rule) (z : Machine) (c : Bool) : Machine :=
  let t := load d z.1
  let p := if c then emit d t else d.p
  let output := Track.step t.1 t.2 d.i d.aux z.2 p
  (if policy r (occupied z.1) c then t else drop d.p d.i d.aux t,output)
def initial (d : Seed) : Machine := (d.f,d.bank,d.k,d.flag)
def physical (d : Seed) (r : Rule) (w : W) := w.foldl (advance d r) (initial d)
def read (d : Seed) (r : Rule) (w : W) :=
  (occupied (physical d r w).1,(physical d r w).2.2.2.1)

theorem realization (d : Seed) (r : Rule) (w : W) :
    physical d r w=(held d (status r w),state d (second d) w) := by
  induction w using List.reverseRecOn with
  | nil => rfl
  | append_singleton u c h =>
    have k : physical d r (u++[c])=advance d r (physical d r u) c := by
      simp only [physical,List.foldl_append,List.foldl_cons,List.foldl_nil]
    have j : drop d.p d.i d.aux (pair d)=d.f := giveBack _ _ _ _
    rw [k,h]
    simp only [advance,readHeld,reload,fromSites,j]
    apply Prod.ext
    · simp only [status,List.foldl_append,List.foldl_cons,List.foldl_nil,held];rfl
    · simp only [state,Track.play,letters,List.map_append,List.foldl_append,
        List.map_cons,List.map_nil,List.foldl_cons,List.foldl_nil]
theorem observed (d : Seed) (r : Rule) (w : W) :
    read d r w=(status r w,signal d (second d) w) := by
  simp only [read,realization,readHeld,signal]

theorem split (d : Seed) (r : Rule) (u v : W) :
    Future (read d r) u=Future (read d r) v ↔ status r u=status r v ∧ code u=code v := by
  constructor
  · intro h
    have j := now h
    rw [observed,observed] at j
    refine ⟨(Prod.mk.inj j).1,(derived d _ _).mp ?_⟩
    funext t
    have x := congrFun h t
    simp only [Future,observed] at x
    exact (Prod.mk.inj x).2
  · rintro ⟨h,w⟩
    funext t
    have z : status r (u++t)=status r (v++t) := by
      unfold status at *
      rw [List.foldl_append,List.foldl_append,h]
    exact (observed _ _ _).trans ((Prod.ext z (congrFun ((derived d _ _).mpr w) t)).trans
      (observed _ _ _).symm)
end Workshop
