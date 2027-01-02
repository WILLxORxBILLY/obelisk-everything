import OrbitRigidity
open Finset QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit
variable {V W : Type} [Fintype V] [Fintype W] {q : ℤ}

namespace Chart
variable (C : Chart V q)
def edge (x y : V) := C.A.Full C.h x y = 1
theorem details {x y : V} (h : C.edge x y) :
    C.A.b x y = -1 ∧ C.h x = 1 ∧ C.h y = 1 ∧ C.h (C.A.add x y) = 1 := by
  simpa [edge,Full,line,allBit] using h
theorem flipEdge {x y : V} (h : C.edge x y) : C.edge y x :=
  ((C.A.reg C.h).2.1 y x).trans h
theorem toEdge {x y z : V} (h : C.tri x y z) : C.edge x y := by
  obtain ⟨b,u,v,w,rfl⟩ := h
  simp [edge,Full,line,allBit,b,u,v,w]
theorem see (x : V) : C.U x ↔ ∀ p, C.O p → C.edge p x := by
  refine ⟨fun h p hp => C.toEdge (C.partner h hp),fun h => (C.visible _).mpr ?_⟩
  intro p hp
  obtain ⟨b,u,v,w⟩ := C.details (h p hp)
  exact ⟨_,b,u,v,w,rfl⟩
theorem edgeToLow {x z : V} (hx : C.U x) (gz : C.g z = 1) (h : C.edge x z) :
    C.O (C.A.add x z) := by
  obtain ⟨b,_,_,w⟩ := C.details h
  have k : C.g (C.A.add x z) = -1 := by rw [C.c.base.2.2.1,hx.1.1.1,gz,b]; decide
  refine ⟨by simp [ins,k,w,(C.A.distinct b).2.2.2.2.2],?_⟩
  intro e
  have p := hx.1.2
  rw [←e,leftB,C.A.alt,C.A.sym z x,b] at p
  contradiction
theorem safe {x p : V} (hx : C.U x) (hp : C.O p) :
    C.g (C.A.add p x) = 1 ∧ C.edge x (C.A.add p x) := by
  obtain ⟨b,_,a,h,_⟩ := C.partner hx hp
  refine ⟨by rw [C.c.base.2.2.1,(C.bitsO hp).2,hx.1.1.1,b]; decide,?_⟩
  have r := (C.A.reg C.h).2
  rw [C.A.comm p x]
  exact (r.2.1 x p).trans (C.flipEdge (C.toEdge (C.partner hx hp)))
theorem parityOrd {p r t : V} (hp : C.O p) (hr : C.O r) (ht : C.O t) :
    C.A.b t (C.A.add p r) = C.A.b p r := by
  have h (u v : V) (k : C.O u) (l : C.O v) :
      C.A.b u v = C.A.b u C.a * C.A.b v C.a := by
    obtain ⟨x,hx,i⟩ := (C.f.flat _).mp k
    obtain ⟨y,hy,j⟩ := (C.f.flat _).mp l
    have sym (z : V) (hz : z ∈ C.S) : C.A.b C.a z = 1 ∧ C.A.b C.b z = 1 ∧ C.A.b C.j z = 1 :=
      ⟨(C.A.sym _ _).trans (C.f.sa _ hz),(C.A.sym _ _).trans (C.f.sb _ hz),
       (C.A.sym _ _).trans (C.f.sj _ hz)⟩
    have ba := (C.A.sym _ _).trans C.f.ab
    have ja := (C.A.sym _ _).trans C.f.aj
    have jb := (C.A.sym _ _).trans C.f.bj
    rcases i with rfl|rfl|rfl|rfl <;> rcases j with rfl|rfl|rfl|rfl <;>
      simp [leftB,C.A.mul,C.A.alt,C.f.ab,C.f.aj,C.f.bj,ba,ja,jb,
        C.f.sa _ hx,C.f.sa _ hy,C.f.sb _ hx,C.f.sj _ hx,(sym _ hy).1,(sym _ hy).2.1,
        (sym _ hy).2.2,C.f.ss _ _ hx hy]
  rw [C.A.mul,h _ _ ht hp,h _ _ ht hr,h _ _ hp hr]
  rcases C.A.unit t C.a with i|i <;> rw [i] <;> ring

/-- A single neighbor z records one whole layer as a subset of O. -/
theorem trace {x z p : V} (hx : C.U x) (gz : C.g z = 1) (h : C.edge x z)
    (hp : C.O p) (adj : C.edge p z) :
    C.U (C.A.add p z) ∧ C.A.add x (C.A.add p z) ∈ C.S := by
  have hr := C.edgeToLow hx gz h
  obtain ⟨b,_,_,w⟩ := C.details adj
  have g : C.g (C.A.add p z) = 1 := by
    rw [C.c.base.2.2.1,(C.bitsO hp).2,gz,b]; decide
  have e : C.E (C.A.add p z) := by
    refine ⟨g,fun t ht => ?_⟩
    have a := C.parityOrd hp hr ht
    rw [C.A.mul p,hx.1.1.2 p hp,b] at a
    rw [C.A.mul t p,C.A.mul t x,hx.1.1.2 t ht] at a
    rw [C.A.mul]
    rcases C.A.unit t p with i|i <;> rw [i] at a ⊢ <;> omega
  have u : C.U (C.A.add p z) :=
    ⟨⟨e,(C.A.unit _ _).resolve_right (fun l => by have := C.saturation e l; omega)⟩,w⟩
  exact ⟨u,(C.parallel hx u hr hp (by rw [C.A.cancel,C.A.comm x z,C.A.comm _ x,C.A.rcan])).1⟩
/-- The three indices are proof coordinates. They will disappear in the result. -/
def indexAt (x : V) : Fin 3 := if h : C.base x then ((C.sheet x).mp h).choose else 0
theorem atRoot {x : V} (hx : C.U x) : C.A.add (C.r (C.indexAt x)) x ∈ C.S := by
  rw [indexAt,dite_eq_left hx.1]
  exact ((C.sheet x).mp hx.1).choose_spec
def center (x : V) := C.A.add C.a (C.r (C.indexAt x))
def label (x : V) := C.A.add (C.center x) x
theorem tag {x : V} (hx : C.U x) : C.O (C.label x) := by
  rw [label,center,C.A.assoc]
  exact C.step C.oa (C.atRoot hx)
theorem fixedCenter {x y : V} (hx : C.U x) (hy : C.U y) (h : C.A.add x y ∈ C.S) :
    C.center x = C.center y := by
  have i := C.separate (C.path (C.path (C.atRoot hx) h) (C.rev (C.atRoot hy)))
  rw [center,center,i]
theorem expanded {x : V} : C.A.add (C.label x) x = C.center x := by
  rw [label,C.A.comm _ x,C.A.rcan]
theorem tagged {x : V} (hx : C.U x) :
    C.g (C.center x) = 1 ∧ C.edge x (C.center x) ∧ C.edge (C.label x) (C.center x) := by
  have u := C.safe hx (C.tag hx)
  have w := (C.A.reg C.h).2.2.1 (C.label x) x
  rw [C.expanded] at u w
  exact ⟨u.1,u.2,w.trans (C.toEdge (C.partner hx (C.tag hx)))⟩
theorem pairLabel {x y : V} (hx : C.U x) (hy : C.U y) (h : C.A.add x y ∈ C.S) :
    C.A.add (C.label x) (C.label y) = C.A.add x y := by
  rw [label,label,←C.fixedCenter hx hy h,C.A.comm (C.center x) x,join]
end Chart
