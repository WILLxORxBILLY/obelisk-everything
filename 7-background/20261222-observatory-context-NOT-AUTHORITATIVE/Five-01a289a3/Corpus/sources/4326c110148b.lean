import Transport
import Enlarge
open Finset QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit
variable {V W : Type} [Fintype V] [Fintype W] {q : ℤ}

namespace Chart
variable (C : Chart V q)
/-- At density exactly 2/3, the union bound has no slack. Equality
would force each translated triangle to have two marked vertices. -/
theorem corner {s t : V} (hs : s ∈ C.S) (ht : t ∈ C.S) :
    ∃ x, C.U x ∧ C.U (C.A.add x s) ∧ C.U (C.A.add x t) := by
  by_contra! no
  let u (x : V) : ℤ := if C.U x then 1 else 0
  let b (x : V) : ℤ := if C.base x then 1 else 0
  let cost (x : V) := 2*b x - (u x + u (C.A.add s x) + u (C.A.add t x))
  have n (x : V) : 0 ≤ cost x := by
    by_cases h : C.base x
    · have v := no x
      unfold cost b u
      rw [C.A.comm s x,C.A.comm t x,ite_eq_left h]
      split_ifs <;> first | omega | exact (v (by assumption) (by assumption) (by assumption)).elim
    have l (y : V) (hy : y ∈ C.S) : ¬ C.U (C.A.add y x) := by
      intro w
      have a := C.slide w.1 hy
      rw [C.A.comm _ y,C.A.cancel] at a
      exact h a
    simp [cost,b,u,h,l _ hs,l _ ht,show ¬ C.U x from fun v => h v.1]
  have total : (∑ x, cost x) = 0 := by
    simp only [cost,sum_sub_distrib,←mul_sum,sum_add_distrib,C.A.shift]
    unfold u b
    linarith [C.survivors,C.mass]
  have k (x : V) (hx : C.base x) : u x + u (C.A.add s x) + u (C.A.add t x) = 2 := by
    have w := (sum_eq_zero_iff_of_nonneg (fun x _ => n x)).mp total x (mem_univ x)
    simp only [cost,b,ite_eq_left hx] at w
    omega
  let x := C.r 0
  have a := k x (C.root _)
  have b1 := k (C.A.add x s) (C.slide (C.root _) hs)
  have b2 := k (C.A.add x t) (C.slide (C.root _) ht)
  have d := k (C.A.add (C.A.add x s) t) (C.slide (C.slide (C.root _) hs) ht)
  rw [C.A.comm x s,C.A.cancel,interchange C.A t s] at b1
  rw [C.A.comm x t,C.A.cancel] at b2
  rw [C.A.comm _ t,C.A.comm x s,interchange C.A t s,C.A.cancel,interchange C.A s t,
    C.A.cancel] at d
  rw [interchange C.A t s] at d
  have z : 3*u x = 2 := by linear_combination a + b1 + b2 - 2*d
  omega

/-- A conjunction of four observed triples, quantified over their
ordinary labels and their shared partners. -/
def repeatPair (x y z w : V) := ∃ p r a b, C.O p ∧ C.O r ∧
  C.tri p x a ∧ C.tri r y a ∧ C.tri p z b ∧ C.tri r w b

theorem readPair {x y z w : V} (hx : C.U x) (hy : C.U y) (hz : C.U z) (hw : C.U w) :
    C.repeatPair x y z w ↔ C.A.add x y ∈ C.S ∧ C.A.add x y = C.A.add z w := by
  constructor
  · rintro ⟨p,r,a,b,hp,hr,v,t,i,j⟩
    obtain ⟨s,h⟩ := C.parallel hx hy hp hr (v.2.2.2.2.trans t.2.2.2.2.symm)
    exact ⟨s,inject _ p (h.trans (C.parallel hz hw hp hr
      (i.2.2.2.2.trans j.2.2.2.2.symm)).2.symm)⟩
  · rintro ⟨s,h⟩
    have l := C.step C.oa s
    refine ⟨_,_,_,_,C.oa,l,C.partner hx C.oa,?_,C.partner hz C.oa,?_⟩
    · have v := C.partner hy l
      rwa [C.A.assoc,C.A.comm (C.A.add x y) y,C.A.rcan] at v
    · have v := C.partner hw l
      rwa [show C.A.add (C.A.add C.a (C.A.add x y)) w = C.A.add C.a z by
        rw [h,C.A.assoc,C.A.comm (C.A.add z w) w,C.A.rcan]] at v
end Chart

structure Sketch (C : Chart V q) (D : Chart W q) where
  F : V ≃ W
  marks : ∀ x, C.U x ↔ D.U (F x)
  same : ∀ x y z w, C.U x → C.U y → C.U z → C.U w →
    (C.repeatPair x y z w ↔ D.repeatPair (F x) (F y) (F z) (F w))
variable {C : Chart V q} {D : Chart W q}
theorem Link.repeatSend (L : Link C D) {x y z w : V} (h : C.repeatPair x y z w) :
    D.repeatPair (L.F x) (L.F y) (L.F z) (L.F w) := by
  obtain ⟨p,r,a,b,hp,hr,j,k,n,m⟩ := h
  exact ⟨_,_,_,_,(L.ordinary p).mp hp,(L.ordinary r).mp hr,
    (L.tri _ _ _).mp j,(L.tri _ _ _).mp k,(L.tri _ _ _).mp n,(L.tri _ _ _).mp m⟩
def Link.compress (L : Link C D) : Sketch C D :=
  ⟨L.F,fun x => ⟨fun h => L.send h,fun h => by
    simpa only [Link.inv,Equiv.symm_apply_apply] using L.inv.send h⟩,
    fun _ _ _ _ _ _ _ _ => ⟨fun h => L.repeatSend h,fun h => by
      simpa only [Link.inv,Equiv.symm_apply_apply] using L.inv.repeatSend h⟩⟩

namespace Sketch
variable (L : Sketch C D)
theorem send {x : V} (h : C.U x) : D.U (L.F x) := (L.marks _).mp h
theorem law {x y z w : V} (hx : C.U x) (hy : C.U y) (hz : C.U z) (hw : C.U w) :
    C.A.add x y ∈ C.S ∧ C.A.add x y = C.A.add z w ↔
    D.A.add (L.F x) (L.F y) ∈ D.S ∧ D.A.add (L.F x) (L.F y) = D.A.add (L.F z) (L.F w) := by
  rw [←C.readPair hx hy hz hw,←D.readPair (L.send hx) (L.send hy) (L.send hz) (L.send hw)]
  exact L.same _ _ _ _ hx hy hz hw
theorem sheets {x y : V} (hx : C.U x) (hy : C.U y) :
    C.A.add x y ∈ C.S ↔ D.A.add (L.F x) (L.F y) ∈ D.S := by
  simpa using L.law hx hy hx hy
def pivot (C : Chart V q) (s : V) (hs : s ∈ C.S) := (C.dense hs).choose
def M (s : V) : W :=
  if hs : s ∈ C.S then
    let x := pivot C s hs
    D.A.add (L.F x) (L.F (C.A.add x s))
  else D.A.z
theorem coherent {x y : V} (hx : C.U x) (hy : C.U y) (s : C.A.add x y ∈ C.S) :
    L.M (C.A.add x y) = D.A.add (L.F x) (L.F y) := by
  unfold M
  rw [dite_eq_left s]
  obtain ⟨u,v⟩ := (C.dense s).choose_spec
  exact ((L.law u v hx hy).mp (by rw [C.A.cancel]; exact ⟨s,rfl⟩)).2
theorem witness {s : V} (hs : s ∈ C.S) :
    ∃ x y, C.U x ∧ C.U y ∧ C.A.add x y = s ∧ D.A.add (L.F x) (L.F y) = L.M s := by
  obtain ⟨x,a,b⟩ := C.dense hs
  have v := L.coherent a b (by rwa [C.A.cancel])
  rw [C.A.cancel] at v
  exact ⟨_,_,a,b,C.A.cancel _ _,v.symm⟩
theorem image {s : V} (hs : s ∈ C.S) : L.M s ∈ D.S := by
  obtain ⟨x,y,a,b,u,v⟩ := L.witness hs
  rw [←v,←L.sheets a b,u]
  exact hs
theorem zero : L.M C.A.z = D.A.z := by
  obtain ⟨x,a,_⟩ := C.dense C.f.zero
  have v := L.coherent a a (by rw [C.A.double]; exact C.f.zero)
  rwa [C.A.double,D.A.double] at v
theorem one : Set.InjOn L.M ↑C.S := by
  intro s hs t ht eq
  obtain ⟨x,y,a,b,u,v⟩ := L.witness hs
  obtain ⟨z,w,c,d,j,k⟩ := L.witness ht
  rw [←u,←j]
  exact ((L.law a b c d).mpr ⟨by rw [v]; exact L.image hs,v.trans (eq.trans k.symm)⟩).2
theorem linear {s t : V} (hs : s ∈ C.S) (ht : t ∈ C.S) :
    L.M (C.A.add s t) = D.A.add (L.M s) (L.M t) := by
  obtain ⟨x,a,b,c⟩ := C.corner hs ht
  have i := L.coherent a b (by rwa [C.A.cancel])
  have j := L.coherent a c (by rwa [C.A.cancel])
  have u : C.A.add (C.A.add x s) (C.A.add x t) = C.A.add s t := by rw [C.A.comm x s,join]
  have k := L.coherent b c (by rw [u]; exact C.f.add _ _ hs ht)
  rw [C.A.cancel] at i j
  rw [u] at k
  rw [k,i,j,D.A.comm (L.F x) (L.F (C.A.add x s)),join]
