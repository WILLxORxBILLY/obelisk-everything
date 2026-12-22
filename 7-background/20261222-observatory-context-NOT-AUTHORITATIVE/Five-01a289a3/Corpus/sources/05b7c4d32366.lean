import Counts
open Finset QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit
variable {V W : Type} [Fintype V] [Fintype W] {q : ℤ}
structure Link (C : Chart V q) (D : Chart W q) where
  F : V ≃ W
  tri : ∀ x y z, C.tri x y z ↔ D.tri (F x) (F y) (F z)
namespace Link
variable {C : Chart V q} {D : Chart W q} (L : Link C D)
def inv : Link D C := ⟨L.F.symm,fun x y z => by
  simpa only [Equiv.apply_symm_apply] using (L.tri (L.F.symm x) (L.F.symm y) (L.F.symm z)).symm⟩
theorem degree (x : V) : deg (C.A.Full C.h) x = deg (D.A.Full D.h) (L.F x) := by
  have tr {X : Type} [Fintype X] (H : Chart X q) (a b : X) :
      H.A.Full H.h a b = 1 ↔ ∃ z, H.tri a b z := by
    simp [Full,line,allBit,Chart.tri]
  have v (y : V) : C.A.Full C.h x y = D.A.Full D.h (L.F x) (L.F y) := by
    have r : C.A.Full C.h x y = 1 ↔ D.A.Full D.h (L.F x) (L.F y) = 1 := by
      rw [tr,tr]
      exact ⟨fun ⟨z,k⟩ => ⟨_,(L.tri _ _ _).mp k⟩,fun ⟨z,k⟩ =>
        ⟨_,(L.tri _ _ (L.F.symm z)).mpr (by simpa using k)⟩⟩
    rcases (C.A.reg C.h).2.2.2 x y with i | ⟨i,_⟩ <;>
      rcases (D.A.reg D.h).2.2.2 (L.F x) (L.F y) with j | ⟨j,_⟩ <;> omega
  simp only [deg,v]
  exact L.F.sum_comp _
theorem exceptional : L.F C.e = D.e := by
  by_contra ne
  have a := (C.A.exceptional C.h C.g q C.big C.size C.hu C.e C.c).2
    (L.F.symm D.e) (fun t => ne (by rw [←t]; simp))
  have b := (D.A.exceptional D.h D.g q D.big D.size D.hu D.e D.c).2 _ ne
  rw [L.degree,L.degree,L.F.apply_symm_apply] at a
  omega
theorem ordinary (p : V) : C.O p ↔ D.O (L.F p) := by
  have v {X : Type} [Fintype X] (H : Chart X q) (x : X) :=
    H.A.insertionFromDegree H.h H.g q H.big H.size H.hu H.c.base H.c.added H.c.removed
      H.c.noRepeat H.c.noInternal x
  rw [Chart.O,Chart.O,v,v,L.degree,←L.exceptional,L.F.injective.ne_iff]
theorem send {x : V} (hx : C.U x) : D.U (L.F x) := by
  apply (D.visible _).mpr
  intro y hy
  obtain ⟨p,rfl⟩ := L.F.surjective y
  exact ⟨_,(L.tri _ _ _).mp (C.partner hx ((L.ordinary p).mpr hy))⟩
theorem matchPair {x y : V} (hx : C.U x) (hy : C.U y) (s : C.A.add x y ∈ C.S)
    {p : V} (hp : C.O p) :
    D.A.add (L.F x) (L.F y) ∈ D.S ∧
    D.A.add (L.F p) (D.A.add (L.F x) (L.F y)) = L.F (C.A.add p (C.A.add x y)) := by
  have t := C.step hp s
  have a := ((L.tri _ _ _).mp (C.partner hx hp)).2.2.2.2
  have b := ((L.tri _ _ _).mp (C.partner hy t)).2.2.2.2
  apply D.parallel (L.send hx) (L.send hy) ((L.ordinary _).mp hp) ((L.ordinary _).mp t)
  rw [a,b,C.A.assoc,C.A.comm (C.A.add x y) y,C.A.rcan]
def M (s : V) := D.A.add (L.F C.a) (L.F (C.A.add C.a s))
theorem coherent {x y : V} (hx : C.U x) (hy : C.U y) (s : C.A.add x y ∈ C.S) :
    L.M (C.A.add x y) = D.A.add (L.F x) (L.F y) := by
  rw [M,←(L.matchPair hx hy s C.oa).2,D.A.cancel]
theorem action {s : V} (hs : s ∈ C.S) : L.M s ∈ D.S ∧
    ∀ p, C.O p → L.F (C.A.add p s) = D.A.add (L.F p) (L.M s) := by
  obtain ⟨x,hx,hy⟩ := C.dense hs
  have a : C.A.add x (C.A.add x s) ∈ C.S := by rwa [C.A.cancel]
  have b := L.coherent hx hy a
  rw [C.A.cancel] at b
  rw [b]
  refine ⟨(L.matchPair hx hy a C.oa).1,fun p hp => ?_⟩
  simpa only [C.A.cancel] using (L.matchPair hx hy a hp).2.symm
theorem linear {x y : V} (i : x ∈ C.S) (j : y ∈ C.S) :
    L.M (C.A.add x y) = D.A.add (L.M x) (L.M y) := by
  apply inject D.A (L.F C.a)
  rw [←(L.action (C.f.add _ _ i j)).2 _ C.oa,←C.A.assoc,
    (L.action j).2 _ (C.step C.oa i),(L.action i).2 _ C.oa,D.A.assoc]
theorem one : Function.Injective L.M :=
  (inject D.A _).comp (L.F.injective.comp (inject C.A C.a))
