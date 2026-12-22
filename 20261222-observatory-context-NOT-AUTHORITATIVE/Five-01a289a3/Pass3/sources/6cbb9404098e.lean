import Parallel
import JunctionTransport

/-! The physical probes below are explicitly chosen. An available route
can be a single full junction or the balanced product. The protocol does
not get to inspect this choice, the graph labels or the phase. -/
namespace Contact
open Leg Obelisk TwistStudy
open ObeliskV6.Bridges.CosetLoops (full_iff)
variable (p : Patch) (t : Fin 2) (w : Window)

theorem original (x : Pt Rat Unit) (h : IsCell x)
    (d : radialSetpoint x ≠ verticalSetpoint x) :
    cell (fromCell x h d) = x ∧ low (fromCell x h d) = radialSetpoint x ∧
    high (fromCell x h d) = verticalSetpoint x := by
  have a : cell (fromCell x h d) = x := ofPair_pair x
  obtain ⟨_,_,_,b,c,_⟩ := sites (fromCell x h d)
  rw [a] at b c
  exact ⟨a,b.symm,c.symm⟩

/-- If the only experiments travel *out* from the cell to its feet,
copying the target independently suffices, even on a full triangle. -/
def output (s d : Pt Rat Unit) := ofPair (pairX d) (pairY d) s.θ
theorem outward :
    output (cell w) (low w) = radialSetpoint (cell w) ∧
    output (cell w) (high w) = verticalSetpoint (cell w) ∧
    (∀ s d : Pt Rat Unit, IsCell d → IsCell (output s d)) := by
  have id' (s d : Pt Rat Unit) : output s d = d := ofPair_pair d
  obtain ⟨_,_,_,b,c,_⟩ := sites w
  simp only [id',b,c,imp_self,implies_true,and_self]

/-- A direction-independent criterion: at every full contact either
incident point is a possible joint result, in either orientation, and
independently combined offers are safe. -/
def BothWays (p : Patch) (t : Fin 2) (w : Window) :=
  ∃ L R : Offer, ∀ e, edge p t e → ∀ d : Bool,
    let x := if d then (X w e).swap else X w e
    let y := if d then (Y w e).swap else Y w e
    (L x x.1 ∧ R y y.1) ∧ (L x x.2 ∧ R y y.2) ∧
    ∀ u v, L x u → R y v → IsCell (ofPair u v ())

theorem symmetric (h : Covers p t) : BothWays p t w ↔ Local p t w := by
  constructor
  · rintro ⟨L,R,z⟩
    have x := (z lower h.1 false).1
    have y := (z upper h.2 false).2.1
    obtain ⟨a,b,c,d,_⟩ := read w
    exact ⟨L,R,⟨by simpa [a,b] using x,by simpa [c,d] using y⟩,
      fun e g => (z e g false).2.2⟩
  · intro k
    have n := (criterion w (edge p t)).mp k
    refine ⟨ends,ends,?_⟩
    intro e g d
    have f (u v : Rat) (a : ends (X w e) u) (b : ends (Y w e) v) :=
      (corners w e u v a b).mpr (by grind)
    cases d <;> simp only [Bool.false_eq_true,ite_false,ite_true,ends,Prod.fst_swap,
      Prod.snd_swap] at * <;> grind

/-- Closing under the *two* physical fields rather than just exterior
cells allows every endpoint recombination, including the reversed one. -/
theorem permitInterior (e : Leg) (u v : Rat)
    (x : ends (X w e) u) (y : ends (Y w e) v) :
    IsCell (ofPair u v ()) ∨ InStrictInterior (ofPair u v ()) := by
  by_cases z : e = direct ∧ u = w.b ∧ v = w.a
  · rw [z.2.1,z.2.2]
    exact Or.inr (sites w).2.2.2.2.2.1
  · exact Or.inl ((corners w e u v x y).mpr z)

section
open Junction

def Composite :=
  let A := outside p.i p.k
  ModuleLaw (Junction.bulk t) A A (decor p.i t p.a) (decor p.k t p.c)
    (pairFace p.i p.j p.k t p.a p.b p.c)

theorem productLaw (h : Covers p t) : Composite p t := by
  have a (x) := orbitSites p.i p.j p.k p.ij p.jk p.ik x
  have i : Fixed p.i (outside p.i p.k) := fun x y => (a x).1.trans (a y).1.symm
  have j : Fixed p.j (inside p.i p.j p.k) := fun x y =>
    (a x).2.2.1.trans (a y).2.2.1.symm
  have k : Fixed p.k (outside p.i p.k) := fun x y => (a x).2.1.trans (a y).2.1.symm
  exact balanced (closedBulk t)
    (fullJunction (t:=t) (l:=p.a) (r:=p.b) p.ij h.1 i j)
    (fullJunction (t:=t) (l:=p.b) (r:=p.c) p.jk h.2 j k)

theorem preserved (h : Covers p t) (q : Arrow) (e : lifts p t q) (a b : Arrow) :
    BothWays p t w ↔
      (transport a b q 0 2 + transport b a (restrictLine q turn) 0 2) % 16 = 8 := by
  rw [symmetric p t w h,select p t w h,
    preserveSquare (t:=t) (l:=p.a) (m:=p.b) (r:=p.c) p.ij p.jk p.ik h.1 h.2 q e a b]
  omega

def Coherent (t : Fin 2) :=
  let b : Fin 8 := (demo t).b
  let F := leaf 0 1 t 0 b (col 3) (col 2)
  let H := leaf 1 2 t b 0 (col 2) (col 5)
  let K := leaf 2 3 t 0 b (col 5) (col 3)
  let L := leaf 3 0 t b 0 (col 3) lastCol
  Diagram (Junction.bulk t) (col 3) (col 2) (col 5) (col 3) lastCol F H K L

theorem coherent : Coherent t ∧ Composite (demo t) t ∧ (∃ q, lifts (demo t) t q) :=
  ⟨Junction.actual t, productLaw _ _ (both t),(consequence _ _ sample (both t)).1⟩
end

/-- Coherent bulk worlds. Each permits both real projection contacts,
and their product. Exposing only those contacts permits independent
endpoint reuse in BOTH models. Exposing every full contact separates them. -/
def World (t : Fin 2) :=
  Blind (repr t) ∧ Covers (demo t) t ∧ Coherent t ∧ Composite (demo t) t ∧
  (∃ q, lifts (demo t) t q)

theorem controls (t : Fin 2) : World t := by
  have ok : Blind (repr t) := by
    unfold repr
    split
    · exact TwistStudy.controls.1
    · exact TwistStudy.controls.2.1
  exact ⟨ok,both t,coherent t⟩

theorem exposed :
    World 0 ∧ World 1 ∧
    (∀ t, ∃ L R, HasFeet w L R ∧ Safe w (fun e => edge (demo t) t e ∧ e ≠ direct) L R) ∧
    (∀ t, BothWays (demo t) t w ↔ t = 1) :=
  ⟨controls 0,controls 1,fun _ => (criterion w _).mpr (fun he => he.2 rfl),
    fun t => (symmetric _ _ _ (both t)).trans (select _ _ _ (both t))⟩

end Contact
#print axioms Contact.original
#print axioms Contact.outward
#print axioms Contact.symmetric
#print axioms Contact.permitInterior
#print axioms Contact.productLaw
#print axioms Contact.preserved
#print axioms Contact.coherent
#print axioms Contact.controls
#print axioms Contact.exposed
