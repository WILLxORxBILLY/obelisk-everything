import RegisteredCell

/-! Exact interface between the previous scalar model and coherent
register histories. Distinguish the existence of a comparison cell,
the action of its scalar on amplitudes, and independent row access. -/
namespace Halfway
open Junction Cross TwistStudy
open Obelisk.Readings.MixedWrites.Persistent (State)
open Erasure (active)
variable {t : Fin 2} (B : Box t) (s r : Bool) {p : Arrow}
variable {a b : I} (h : State)

def signalAt (a b : I) (h : State) (c : Cell Twin) (i : I) :=
  let v := Erasure.Access.restrict a b h (input a b h i)
  let w := fringe (normalize (unpack c)) (outer v)
  (bright w i,dark w i)

theorem ports (e : Exchanges (route B s r) p) (k : active a b) {c : Cell Twin}
    (u : registered (route B s r) (eighths (closedLine p p)) c) (i : I) :
    signalAt a b h c i = if t = 1 then (0,1/2) else (1/2,0) := by
  obtain ⟨l,n,_⟩ := repeated B s r e
  have j := ((everyCell B s r e).2 c u).1
  unfold signalAt
  simp only [(initialized h k i).2,j]
  have d := readout l i
  by_cases z : t = 1
  · simpa [n.mpr z,z] using d
  · simpa [mt n.mp z,z] using d

theorem boundary (e : Exchanges (route B s r) p) (k : active a b)
    (f : Bulk) (bl : Blind f) (m : Matches f (Contact.repr t)) :
    let d := closedLine p p
    (∃ c, registered (route B s r) (eighths d) c) ∧
    (∀ c, registered (route B s r) (eighths d) c →
      ∀ i, (signalAt a b h c i).2 ≠ 0 ↔ Matches f twist) ∧
    (allRelative d ↔ Matches f twist) ∧
    (attainable a b h d ↔ Matches f zero) ∧
    (Same d nil ↔ Matches f zero) ∧
    (Resolve.Generated B s r id () ↔ Matches f zero) ∧
    (∀ U, (∃ x, U x) → (withReference d U ↔ Matches f twist ∧ oriented U)) ∧
    (∀ (A : Type) (P : Phase A), senses P p ↔ Matches f twist ∧ activePhase P) := by
  obtain ⟨l,n,_⟩ := repeated B s r e
  have w := (Contact.normal f bl).2 t m
  have y : Cross.measure (closedLine p p) = 8*(t.val : Int) := (square B s r).2 p e
  refine ⟨(everyCell B s r e).1,?_,(criterion l).trans (n.trans w.1),?_,?_,
    (Resolve.distinction B s r f bl m).2.2.1,?_,?_⟩
  · intro c u i
    rw [ports B s r h e k u i,← w.1]
    split
    · rename_i u1
      exact ⟨fun _ => u1,fun _ => (by grind : (1/2 : Rat) ≠ 0)⟩
    · rename_i u0
      exact ⟨fun v => (v rfl).elim,fun z => (u0 z).elim⟩
  · rw [simulate h k l,n,← w.2]
    omega
  · rw [erase l,y,← w.2]
    omega
  · intro U u
    rw [price l u,n,w.1]
  · intro A P
    rw [precise P B s r e,w.1]

theorem exclusive (e : Exchanges (route B s r) p) :
    (allRelative (closedLine p p) ↔ ¬ Resolve.Generated B s r id ()) ∧
    (allRelative (plus p (neg (plus p sign)))) ∧
    ¬ allRelative (closedLine p (backLine p)) := by
  obtain ⟨l,n,_⟩ := repeated B s r e
  obtain ⟨u,v⟩ := rival B s r e
  obtain ⟨z,g,_⟩ := reversed B s r e
  have c := close (F:=route B s r) (H:=route B s r)
    (fixedHalf B s r) (p:=p) (q:=backLine p) e z
  have q := (comparison (F:=route B s r) (H:=rotF (route B s r))
    (p:=p) (q:=plus p sign) e u).1
  refine ⟨?_,(criterion q).mpr v,mt (criterion c).mp g⟩
  rw [criterion l,n,Resolve.criterion B s r id () (fun _ => rfl)]
  simp only [id_eq,ne_eq,not_true_eq_false,or_false]
  omega

theorem bothModels (w : Contact.Window) :
    ∀ t : Fin 2, Coherent (exampleBox t) w ∧
    ∃ p, Exchanges (route (exampleBox t) s r) p ∧
    (allRelative (closedLine p p) ↔ t = 1) ∧
    ¬ senses (passive Unit) p ∧ (senses regular p ↔ t = 1) := by
  intro t
  obtain ⟨p,e⟩ := (square (exampleBox t) s r).1
  obtain ⟨l,n,_⟩ := repeated (exampleBox t) s r e
  refine ⟨Cross.all _ w,p,e,(criterion l).trans n,?_,?_⟩
  · rw [precise _ (exampleBox t) s r e]
    exact fun y => (controls (A:=Unit)).2 y.2
  · rw [precise _ (exampleBox t) s r e,and_iff_left (controls (A:=Unit)).1]
end Halfway
#print axioms Halfway.ports
#print axioms Halfway.boundary
#print axioms Halfway.exclusive
#print axioms Halfway.bothModels
