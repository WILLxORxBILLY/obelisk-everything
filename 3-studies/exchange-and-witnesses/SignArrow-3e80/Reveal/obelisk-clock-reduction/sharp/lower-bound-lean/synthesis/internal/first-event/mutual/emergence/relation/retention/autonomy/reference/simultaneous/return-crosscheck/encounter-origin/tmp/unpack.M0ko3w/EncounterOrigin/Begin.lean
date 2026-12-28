namespace EncounterOrigin
open Obelisk.Readings.MixedWrites.Persistent
open Encounter Encounter.Weave Encounter.Export Encounter.Composition
open Pulse AgainQ BoundaryFoundation
set_option autoImplicit false
set_option maxHeartbeats 1200000
set_option maxRecDepth 8000

theorem fourth (d : Seed) (r : Trial) (w : W) :
    state d r ([false,false,false,false]++w)=state d r w := by
  rw [stateEq,stateEq]
  have e : run d r ([false,false,false,false]++w)=run d r w := by
    unfold run letters
    rw [List.map_append,Compile.cat]
    change Compile.walk _ (Compile.walk [d.p,d.p,d.p,d.p] d.bank)=_
    rw [Compile.four]
  rw [e]
theorem reset (d : Seed) (r : Trial) : BoundaryFoundation.Return (signal d r) := by
  refine ⟨[false,false],?_⟩
  funext w
  exact congrArg (fun z : Track.TraceState => z.2.2.1) (fourth d r w)

theorem comparison (d : Seed) (r : Trial) (hr : r.val.1≠r.val.2) :
    Doubles (signal d r) ↔ contrast d.p ≠ contrast r := by
  constructor
  · intro k e
    have a := (k []).2
    have b : run d r [false,true,false,true] = d.bank :=
      (alternating _ _ d.ready.1 hr d.bank).trans (ite_eq_left e)
    have c : Future (signal d r) [false,true,false,true]=Future (signal d r) [] :=
      same d r b
    exact visible d r (now (a.trans c)).symm
  · intro h w
    constructor
    · apply same
      rw [bump]
      unfold run letters
      rw [List.map_append,Compile.cat]
      exact (sq r hr _).symm
    · apply same
      rw [bump]
      unfold run letters
      rw [List.map_append,Compile.cat]
      exact ((alternating d.p r d.ready.1 hr _).trans (ite_eq_right h)).symm

theorem derived (d : Seed) : Exact (signal d (second d)) := by
  apply triangle.mpr
  exact ⟨(comparison _ _ (lit d).2.2).mpr (madeApart d).2.2,reset _ _,
    fun h => visible d _ (now h)⟩
theorem reversed (d : Seed) : ¬ Doubles (signal d (mirror d)) := by
  intro h
  exact (comparison _ _ (mirrored d).2.1).mp h (mirrored d).2.2.symm

def Reads {X Y Z : Type} (read : X → Y) (want : X → Z) :=
  ∃ dec : {y // ∃ x, read x=y} → Z, ∀ x, dec ⟨read x,x,rfl⟩ = want x
def two (d : Seed) (b : Bool) := if b then second d else mirror d
def trialD (d : Seed) (b : Bool) := Doubles (signal d (two d b))
theorem alternative (d : Seed) (b : Bool) : trialD d b ↔ b=true := by
  cases b
  · exact iff_of_false (reversed d) (by decide)
  · exact iff_of_true (triangle.mp (derived d)).1 rfl
theorem routeCost (d : Seed) {Y : Type} (tag : Bool → Y) :
    Reads (fun b => (d, tag b)) (trialD d) ↔ tag false ≠ tag true := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro k eq
    have q := k false true (Prod.ext rfl eq)
    exact (reversed d) (Eq.mpr q ((alternative d true).mpr rfl))
  · intro u b c eq
    have j := (Prod.mk.inj eq).2
    have v : b=c := by
      cases b <;> cases c
      · rfl
      · exact (u j).elim
      · exact (u j.symm).elim
      · rfl
    rw [v]
end EncounterOrigin
