import Trace
import Cuts
open Finset QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit
variable {V W : Type} [Fintype V] [Fintype W] {q : ℤ}
structure Shadow (C : Chart V q) (D : Chart W q) where
  F : V ≃ W
  edge : ∀ x y, C.A.Full C.h x y = D.A.Full D.h (F x) (F y)
namespace Shadow
variable {C : Chart V q} {D : Chart W q} (L : Shadow C D)
def inv : Shadow D C := ⟨L.F.symm,fun x y => by
  simpa only [Equiv.apply_symm_apply] using (L.edge (L.F.symm x) (L.F.symm y)).symm⟩
theorem degree (x : V) : deg (C.A.Full C.h) x = deg (D.A.Full D.h) (L.F x) := by
  simp only [deg,L.edge]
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
  apply (D.see _).mpr
  intro y hy
  obtain ⟨p,rfl⟩ := L.F.surjective y
  exact (L.edge _ _).symm.trans ((C.see _).mp hx _ ((L.ordinary _).mpr hy))
theorem low {x z : V} (hx : C.U x) (gz : C.g z = 1) (h : C.edge x z) : D.g (L.F z) = 1 := by
  have l : D.edge (L.F x) (L.F z) := (L.edge _ _).symm.trans h
  obtain ⟨b,_,w,_⟩ := D.details l
  refine (D.c.base.2.1 _).resolve_right (fun d => ?_)
  have ne : L.F z ≠ D.e := by
    intro eq
    rw [eq,D.A.sym,(L.send hx).1.2] at b
    contradiction
  have a := (L.ordinary z).mpr ⟨by simp [ins,(D.A.distinct b).2.2.2.2.1,w,d],ne⟩
  have := (C.bitsO a).2
  omega
def recode (x : V) := D.A.add (L.F (C.label x)) (L.F (C.center x))
theorem lands {x : V} (hx : C.U x) :
    D.U (L.recode x) ∧ D.A.add (L.F x) (L.recode x) ∈ D.S := by
  obtain ⟨g,u,t⟩ := C.tagged hx
  exact D.trace (L.send hx) (L.low hx g u) ((L.edge _ _).symm.trans u)
    ((L.ordinary _).mp (C.tag hx)) ((L.edge _ _).symm.trans t)
theorem holds {x y : V} (hx : C.U x) (hy : C.U y) (s : C.A.add x y ∈ C.S) :
    D.A.add (L.F x) (L.F y) ∈ D.S := by
  obtain ⟨g,h,_⟩ := C.tagged hx
  have l := (C.tagged hy).2.1
  rw [←C.fixedCenter hx hy s] at l
  have d := L.low hx g h
  have r := D.edgeToLow (L.send hx) d ((L.edge _ _).symm.trans h)
  have t := D.edgeToLow (L.send hy) d ((L.edge _ _).symm.trans l)
  have v : D.A.add (D.A.add (L.F x) (L.F (C.center x))) (L.F x) =
      D.A.add (D.A.add (L.F y) (L.F (C.center x))) (L.F y) := by
    rw [D.A.comm _ (L.F x),D.A.cancel,D.A.comm _ (L.F y),D.A.cancel]
  exact (D.parallel (L.send hx) (L.send hy) r t v).1
theorem layer {x y : V} (hx : C.U x) (hy : C.U y) :
    C.A.add x y ∈ C.S ↔ D.A.add (L.recode x) (L.recode y) ∈ D.S := by
  have p := (L.lands hx).2
  have q := (L.lands hy).2
  refine ⟨fun s => D.path (D.rev p) (D.path (L.holds hx hy s) q),fun h => ?_⟩
  have a := D.path p (D.path h (D.rev q))
  simpa only [inv,Equiv.symm_apply_apply] using L.inv.holds (L.send hx) (L.send hy) a
theorem recodeInj : Set.InjOn L.recode {x | C.U x} := by
  intro x hx y hy h
  have s := (L.layer hx hy).mpr (by rw [h,D.A.double]; exact D.f.zero)
  unfold recode at h
  rw [C.fixedCenter hx hy s,D.A.comm _ (L.F (C.center y)),D.A.comm (L.F (C.label y))] at h
  have k := L.F.injective (inject _ _ h)
  rw [Chart.label,Chart.label,C.fixedCenter hx hy s] at k
  exact inject _ _ k
theorem pairRecode {x y : V} (hx : C.U x) (hy : C.U y) (s : C.A.add x y ∈ C.S) :
    D.A.add (L.recode x) (L.recode y) = D.A.add (L.F (C.label x)) (L.F (C.label y)) := by
  rw [recode,recode,C.fixedCenter hx hy s,D.A.comm (L.F (C.label y)),join]
theorem preserve (x y z w : V) (hx : C.U x) (hy : C.U y) (hz : C.U z) (hw : C.U w) :
    C.repeatPair x y z w ↔ D.repeatPair (L.recode x) (L.recode y) (L.recode z) (L.recode w) := by
  rw [C.readPair hx hy hz hw,D.readPair (L.lands hx).1 (L.lands hy).1 (L.lands hz).1 (L.lands hw).1]
  constructor
  · rintro ⟨s,k⟩
    have t := k ▸ s
    refine ⟨(L.layer hx hy).mp s,?_⟩
    rw [L.pairRecode hx hy s,L.pairRecode hz hw t]
    exact C.affineShadow D L.F L.edge L.ordinary _ _ _ _ (C.tag hx) (C.tag hy) (C.tag hz) (C.tag hw)
      (by rw [C.pairLabel hx hy s,C.pairLabel hz hw t,k])
  · rintro ⟨p,k⟩
    have s := (L.layer hx hy).mpr p
    have t := (L.layer hz hw).mpr (by rwa [←k])
    rw [L.pairRecode hx hy s,L.pairRecode hz hw t] at k
    have a := D.affineShadow C L.inv.F L.inv.edge L.inv.ordinary _ _ _ _
      ((L.ordinary _).mp (C.tag hx)) ((L.ordinary _).mp (C.tag hy))
      ((L.ordinary _).mp (C.tag hz)) ((L.ordinary _).mp (C.tag hw)) k
    exact ⟨s,by simpa only [inv,Equiv.symm_apply_apply,C.pairLabel hx hy s,C.pairLabel hz hw t] using a⟩
theorem restores (L : Shadow C D) : Same C.A C.h D.A D.h := by
  let P := fun x y => C.U x ∧ L.recode x = y
  obtain ⟨G,g⟩ := enlarge (Fintype.card_congr L.F) P
    (fun _ _ _ h k => L.recodeInj h.1 k.1 (h.2.trans k.2.symm))
    (fun _ _ _ h k => h.2.symm.trans k.2)
  have eq (x : V) (hx : C.U x) := g x _ ⟨hx,rfl⟩
  have v (x : V) (hx : C.U x) : D.U (G x) := by rw [eq _ hx]; exact (L.lands hx).1
  have card : (univ.filter C.U).card = (univ.filter D.U).card := by
    have r := C.survivors
    have t := D.survivors
    rw [sum_boole] at r t
    change 4*((univ.filter C.U).card : ℤ) = q at r
    change 4*((univ.filter D.U).card : ℤ) = q at t
    omega
  apply sketchRigid (C := C) (D := D)
  refine ⟨G,ontoPredicate G C.U D.U v card,?_⟩
  intro x y z w hx hy hz hw
  rw [eq x hx,eq y hy,eq z hz,eq w hw]
  exact L.preserve _ _ _ _ hx hy hz hw
end Shadow
