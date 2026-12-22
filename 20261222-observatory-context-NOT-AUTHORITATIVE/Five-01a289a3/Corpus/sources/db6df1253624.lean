import Compression
import Match
import Record
open Finset QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit
variable {V W : Type} [Fintype V] [Fintype W] {q : ℤ}
namespace Chart
variable (C : Chart V q)
theorem path {x y z : V} (a : C.A.add x y ∈ C.S) (b : C.A.add y z ∈ C.S) :
    C.A.add x z ∈ C.S := by simpa only [join] using C.f.add _ _ a b
theorem rev {x y : V} (k : C.A.add x y ∈ C.S) : C.A.add y x ∈ C.S := by rwa [C.A.comm]
end Chart
namespace Sketch
variable {C : Chart V q} {D : Chart W q} (L : Sketch C D)
theorem perm : ∃ π : Fin 3 ≃ Fin 3, ∀ i x, C.U x → C.A.add (C.r i) x ∈ C.S →
    D.A.add (D.r (π i)) (L.F x) ∈ D.S := by
  let R := fun i j => ∃ x, C.U x ∧ C.A.add (C.r i) x ∈ C.S ∧
    D.A.add (D.r j) (L.F x) ∈ D.S
  have l (i j k : Fin 3) (a : R i k) (b : R j k) : i = j := by
    obtain ⟨x,hx,s,u⟩ := a
    obtain ⟨y,hy,t,v⟩ := b
    exact C.separate (C.path s (C.path ((L.sheets hx hy).mpr (D.path (D.rev u) v)) (C.rev t)))
  have r (i j k : Fin 3) (a : R i j) (b : R i k) : j = k := by
    obtain ⟨x,hx,s,u⟩ := a
    obtain ⟨y,hy,t,v⟩ := b
    exact D.separate (D.path u (D.path ((L.sheets hx hy).mp (C.path (C.rev s) t)) (D.rev v)))
  obtain ⟨π,w⟩ := enlarge rfl R l r
  refine ⟨π,fun i x hx s => ?_⟩
  obtain ⟨j,v⟩ := (D.sheet _).mp (L.send hx).1
  rwa [w i j ⟨x,hx,s,v⟩]
theorem origins :
    ∃ (r : Fin 3 → W) (π : Fin 3 ≃ Fin 3), (∀ i, D.A.add (D.r (π i)) (r i) ∈ D.S) ∧
      ∀ i x, C.U x → C.A.add (C.r i) x ∈ C.S →
      D.A.add (r i) (L.M (C.A.add (C.r i) x)) = L.F x := by
  obtain ⟨π,w⟩ := L.perm
  have k (i : Fin 3) : ∃ y, D.A.add (D.r (π i)) y ∈ D.S ∧
      ∀ x, C.U x → C.A.add (C.r i) x ∈ C.S →
      D.A.add y (L.M (C.A.add (C.r i) x)) = L.F x := by
    by_cases v : ∃ t, C.U t ∧ C.A.add (C.r i) t ∈ C.S
    · obtain ⟨t,ht,s⟩ := v
      refine ⟨D.A.add (L.F t) (L.M (C.A.add (C.r i) t)),?_,?_⟩
      · rw [←D.A.assoc]
        exact D.f.add _ _ (w _ _ ht s) (L.image s)
      intro x hx u
      have a := L.coherent ht hx (C.path (C.rev s) u)
      have b := L.linear s u
      rw [C.A.comm _ t,join,a] at b
      rw [D.A.assoc,C.A.comm (C.r i) t,←b,D.A.cancel]
    refine ⟨D.r (π i),by rw [D.A.double]; exact D.f.zero,?_⟩
    exact fun x hx u => (v ⟨x,hx,u⟩).elim
  choose r hr using k
  exact ⟨r,π,fun i => (hr i).1,fun i => (hr i).2⟩
theorem realize :
    ∃ F : V ≃ W, (∀ x y, F (C.A.add x y) = D.A.add (F x) (F y)) ∧
    (∀ x, C.g x = D.g (F x)) ∧ F C.e = D.e ∧
    (∀ x, C.O x → D.O (F x)) ∧ (∀ x, C.U x → F x = L.F x) := by
  obtain ⟨r,π,hr,y⟩ := L.origins
  obtain ⟨F,add,g,old,roots,e,j,b,a⟩ := C.matchRoots D L.M
    L.zero L.one (fun _ s => L.image s)
    (fun _ _ s t => L.linear s t) r π hr
  refine ⟨F,add,g,e,?_,?_⟩
  · intro x hx
    obtain ⟨s,hs,k⟩ := (C.f.flat _).mp hx
    have s' : F s ∈ D.S := by rw [old _ hs]; exact L.image hs
    have p : D.O (F C.a) := by simpa only [D.A.cancel] using D.step D.oa a
    have l : D.O (D.A.add (F C.a) D.j) := by
      have v : D.O (D.A.add D.a D.j) :=
        (D.f.flat _).mpr ⟨_,D.f.zero,.inr (.inr (.inl (by rw [D.A.zero])))⟩
      have z := D.step v a
      rwa [D.A.comm D.a D.j,join,D.A.comm] at z
    have u : D.O (D.A.add D.b D.j) :=
      (D.f.flat _).mpr ⟨_,D.f.zero,.inr (.inr (.inr (by rw [D.A.zero])))⟩
    rcases k with rfl|rfl|rfl|rfl
    · rw [add]; exact D.step p s'
    · rw [add,b]; exact D.step D.ob s'
    · rw [add,add,j,←D.A.assoc]; exact D.step l s'
    · rw [add,add,b,j,←D.A.assoc]; exact D.step u s'
  · intro x hx
    obtain ⟨i,t⟩ := (C.sheet _).mp hx.1
    have z := y i x hx t
    rwa [←old _ t,←roots i,←add,C.A.cancel] at z
