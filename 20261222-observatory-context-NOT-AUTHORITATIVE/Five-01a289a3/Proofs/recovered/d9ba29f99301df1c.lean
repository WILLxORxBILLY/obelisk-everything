import Sheets
import Extend

/-! Recovering the ambient symplectic map from the common map on S
and independent choices of translated layer roots. -/
open Finset QB QB.Space
namespace Orbit.Chart
variable {V W : Type} [Fintype V] [Fintype W] {q : ℤ}

def rootFrame (C : Chart V q) (r : Fin 3 → V) (i : Fin 6) : V :=
  if i = 0 then C.e else if i = 1 then C.j else if i = 2 then C.b else
  if i = 3 then r 0 else if i = 4 then r 1 else r 2

theorem rootSix (i : Fin 6) :
    i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 := by omega

theorem rootFrameData (C : Chart V q) (r : Fin 3 → V) (π : Fin 3 ≃ Fin 3)
    (hr : ∀ i, C.A.add (C.r (π i)) (r i) ∈ C.S) :
    (∀ i, C.g (C.rootFrame r i) = (if i = 0 ∨ i = 2 then -1 else 1)) ∧
    (∀ i k, C.A.b (C.rootFrame r i) (C.rootFrame r k) = frameSign i k) ∧
    (∀ i s, s ∈ C.S → C.A.b (C.rootFrame r i) s = 1) := by
  have baseR (i : Fin 3) := (C.sheet _).mpr ⟨π i,hr i⟩
  have rg (i : Fin 3) : C.g (r i) = 1 := (baseR i).1.1
  have re (i : Fin 3) : C.A.b C.e (r i) = 1 := (baseR i).2
  have rb (i : Fin 3) : C.A.b C.b (r i) = -1 := (baseR i).1.2 _ C.ob
  have rj (i : Fin 3) : C.A.b C.j (r i) = 1 := by
    have w := C.f.sj _ (hr i)
    rw [C.A.sym,C.A.mul,C.rj,one_mul] at w
    exact w
  have rs (i : Fin 3) (s : V) (hs : s ∈ C.S) : C.A.b s (r i) = 1 := by
    have w := C.f.ss s _ hs (hr i)
    rw [C.A.mul,C.rs _ _ hs,one_mul] at w
    exact w
  have rr (i k : Fin 3) (ne : i ≠ k) : C.A.b (r i) (r k) = -1 := by
    have v := C.rs (π i) _ (hr k)
    rw [C.A.sym,C.A.mul,C.rr _ _ (π.injective.ne ne)] at v
    have u := rs k _ (hr i)
    rw [leftB,show C.A.b (C.r (π i)) (r k) = -1 by omega] at u
    omega
  have rev (x y : V) {z : ℤ} (h : C.A.b x y = z) : C.A.b y x = z :=
    (C.A.sym _ _).trans h
  refine ⟨?_,?_,?_⟩
  · intro i
    rcases rootSix i with rfl|rfl|rfl|rfl|rfl|rfl <;>
      simp [rootFrame,C.f.ge,C.f.gj,C.f.gb,rg]
  · intro i k
    have p := rev _ _ C.f.ej
    have u := rev _ _ C.f.eb
    have v := rev _ _ C.f.bj
    have a (i : Fin 3) := rev _ _ (re i)
    have b (i : Fin 3) := rev _ _ (rj i)
    have d (i : Fin 3) := rev _ _ (rb i)
    rcases rootSix i with rfl|rfl|rfl|rfl|rfl|rfl <;>
      rcases rootSix k with rfl|rfl|rfl|rfl|rfl|rfl <;>
      simp [rootFrame,frameSign,C.f.ej,C.f.eb,C.f.bj,C.A.alt,re,rb,rj,
        p,u,v,a,b,d,rr _ _ (by decide : (0:Fin 3) ≠ 1),
        rr _ _ (by decide : (0:Fin 3) ≠ 2),rr _ _ (by decide : (1:Fin 3) ≠ 2),
        rr _ _ (by decide : (1:Fin 3) ≠ 0),rr _ _ (by decide : (2:Fin 3) ≠ 0),
        rr _ _ (by decide : (2:Fin 3) ≠ 1)]
  · intro i s hs
    rw [C.A.sym]
    rcases rootSix i with rfl|rfl|rfl|rfl|rfl|rfl <;>
      simp [rootFrame,C.f.se _ hs,C.f.sj _ hs,C.f.sb _ hs,rs _ _ hs]

theorem permRoots (C : Chart V q) (π : Fin 3 ≃ Fin 3) :
    C.A.add (C.r (π 0)) (C.A.add (C.r (π 1)) (C.r (π 2))) = C.A.add C.a C.b := by
  rw [C.sum]
  have cases3 (i : Fin 3) : i = 0 ∨ i = 1 ∨ i = 2 := by omega
  have u := π.injective.ne (by decide : (0:Fin 3) ≠ 1)
  have v := π.injective.ne (by decide : (0:Fin 3) ≠ 2)
  have w := π.injective.ne (by decide : (1:Fin 3) ≠ 2)
  rcases cases3 (π 0) with p|p|p <;> rcases cases3 (π 1) with t|t|t <;>
    rcases cases3 (π 2) with k|k|k <;> simp only [p,t,k] at u v w ⊢ <;> try contradiction
  · rw [C.A.comm (C.r 2) (C.r 1)]
  · rw [interchange]
  · rw [C.A.comm (C.r 2) (C.r 0),interchange]
  · rw [interchange,C.A.comm (C.r 2) (C.r 1)]
  · rw [C.A.comm (C.r 1) (C.r 0),interchange,C.A.comm (C.r 2) (C.r 1)]

theorem matchRoots (C : Chart V q) (D : Chart W q) (f : V → W)
    (fz : f C.A.z = D.A.z) (fi : Set.InjOn f ↑C.S) (ft : ∀ a, a ∈ C.S → f a ∈ D.S)
    (fa : ∀ a b, a ∈ C.S → b ∈ C.S → f (C.A.add a b) = D.A.add (f a) (f b))
    (r : Fin 3 → W) (π : Fin 3 ≃ Fin 3) (hr : ∀ i, D.A.add (D.r (π i)) (r i) ∈ D.S) :
    ∃ F : V ≃ W, (∀ a b, F (C.A.add a b) = D.A.add (F a) (F b)) ∧
      (∀ a, C.g a = D.g (F a)) ∧ (∀ a, a ∈ C.S → F a = f a) ∧
      (∀ i, F (C.r i) = r i) ∧ F C.e = D.e ∧ F C.j = D.j ∧ F C.b = D.b ∧
      D.A.add D.a (F C.a) ∈ D.S := by
  have card : Fintype.card V = Fintype.card W := by
    have := C.size.trans D.size.symm
    omega
  obtain ⟨g₁,ax,ox⟩ := C.rootFrameData C.r (Equiv.refl _)
    (fun i => by change C.A.add (C.r i) (C.r i) ∈ C.S; rw [C.A.double]; exact C.f.zero)
  obtain ⟨g₂,ay,oy⟩ := D.rootFrameData r π hr
  obtain ⟨F,add,quad,old,p⟩ := C.A.extendFrame D.A C.g D.g q C.c.base D.c.base card
    C.S D.S C.f.zero C.f.add C.f.gs D.f.gs f fz fi ft fa (C.rootFrame C.r) (D.rootFrame r)
    (fun i => (g₁ i).trans (g₂ i).symm) ax ay ox oy
  have roots (i : Fin 3) : F (C.r i) = r i := by
    have u : i = 0 ∨ i = 1 ∨ i = 2 := by omega
    rcases u with rfl|rfl|rfl
    · exact p 3
    · exact p 4
    · exact p 5
  have b : F C.b = D.b := p 2
  refine ⟨F,add,quad,old,roots,p 0,p 1,b,?_⟩
  have u := congrArg F C.sum
  simp only [add,b,roots] at u
  have v := D.f.add _ _ (hr 0) (D.f.add _ _ (hr 1) (hr 2))
  rw [mix D.A (D.r (π 1)),mix D.A (D.r (π 0)),D.permRoots,←u,
      D.A.comm (F C.a) D.b,join] at v
  exact v
end Orbit.Chart
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Orbit.Chart.rootSix
#print axioms Orbit.Chart.rootFrameData
#print axioms Orbit.Chart.permRoots
#print axioms Orbit.Chart.matchRoots
