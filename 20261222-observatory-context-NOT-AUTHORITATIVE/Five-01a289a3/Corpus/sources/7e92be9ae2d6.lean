import Sheets
open Finset QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit
variable {V W : Type} [Fintype V] [Fintype W] {q : ℤ}
namespace Chart
variable (C : Chart V q)
theorem deleted {x : V} (d : del C.h C.g x = 1) : C.E x := by
  have k := d
  simp [del] at k
  exact ⟨k.2,fun p hp => (C.A.unit p x).resolve_left
    (fun l => hp.2 (C.c.alone _ _ hp.1 d l))⟩
theorem jstep (x : V) : C.E (C.A.add C.j x) ↔ C.E x := by
  have go (y : V) (h : C.E y) : C.E (C.A.add C.j y) := by
    have k := h.2 _ ((C.f.flat _).mpr
      ⟨_,C.f.zero,.inr (.inr (.inl (rfl : C.A.add C.a (C.A.add C.j C.A.z) = _)))⟩)
    rw [C.A.zero,leftB,h.2 _ C.oa] at k
    have j : C.A.b C.j y = 1 := by omega
    refine ⟨by rw [C.c.base.2.2.1,C.f.gj,h.1,j]; decide,?_⟩
    intro p hp
    rw [C.A.mul,h.2 _ hp]
    obtain ⟨s,hs,l⟩ := (C.f.flat _).mp hp
    rcases l with rfl|rfl|rfl|rfl <;> simp [leftB,C.f.aj,C.f.bj,C.f.sj s hs,C.A.alt]
  exact ⟨fun h => by simpa only [C.A.cancel] using go _ h,go x⟩
theorem opp (x : V) : C.base (C.A.add C.j x) ↔ C.E x ∧ C.A.b C.e x = -1 := by
  simp [base,C.jstep,C.A.mul,C.f.ej]
  omega
theorem mass : 8*(∑ x, if C.base x then (1:ℤ) else 0) = 3*q := by
  rw [sum_boole,C.baseCard]
  push_cast
  linarith [C.f.card]
theorem saturation {x : V} (hx : C.E x) (ex : C.A.b C.e x = -1) : C.h x = -1 := by
  let u (x : V) : ℤ := if C.base x then 1 else 0
  let t (x : V) := 2*u (C.A.add C.j x) - del C.h C.g x * (1-C.A.b C.e x)
  have n (y : V) : 0 ≤ t y := by
    by_cases l : del C.h C.g y = 1
    · rcases C.A.unit C.e y with k|k
      · simp [t,l,k,u]; split <;> decide
      · simp [t,l,k,u,(C.opp y).mpr ⟨C.deleted l,k⟩]
    · have z : del C.h C.g y = 0 := by unfold del at *; split_ifs at * <;> omega
      simp [t,z,u]; split <;> decide
  have z : (∑ y, t y) = 0 := by
    have r := C.c.removed
    have m := C.c.misses
    simp only [mul_add,mul_one,sum_add_distrib] at m
    simp only [t,sum_sub_distrib,←mul_sum,C.A.shift,mul_sub,mul_one]
    have mass : 8*(∑ x, u x) = 3*q := C.mass
    omega
  have v := (sum_eq_zero_iff_of_nonneg (fun y _ => n y)).mp z x (mem_univ x)
  simp [t,u,(C.opp x).mpr ⟨hx,ex⟩,ex,del,hx.1] at v
  split at v <;> first | assumption | omega
theorem survivors : 4*(∑ x, if C.U x then (1:ℤ) else 0) = q := by
  have pt (x : V) : 2*(if C.U x then (1:ℤ) else 0) =
      2*(if C.base x then 1 else 0) - del C.h C.g x*(1+C.A.b C.e x) := by
    by_cases l : del C.h C.g x = 1
    · have k := l
      simp [del] at k
      rcases C.A.unit C.e x with i|i <;> simp [U,base,C.deleted l,l,k.1,i]
    · have z : del C.h C.g x = 0 := by unfold del at *; split_ifs at * <;> omega
      by_cases b : C.base x
      · have w := (C.hu x).resolve_right (fun i => l (by simp [del,i,b.1.1]))
        simp [U,z,b,w]
      simp [U,z,b]
  have v := sum_congr (s₁ := univ) rfl (fun x _ => pt x)
  rw [sum_sub_distrib,←mul_sum,←mul_sum] at v
  linarith [C.mass,C.c.misses]
theorem dense {s : V} (hs : s ∈ C.S) : ∃ x, C.U x ∧ C.U (C.A.add x s) := by
  by_contra! no
  let u (x : V) : ℤ := if C.U x then 1 else 0
  have k (x : V) : u x + u (C.A.add s x) ≤ if C.base x then 1 else 0 := by
    by_cases a : C.U x
    · simp [u,a,a.1,C.A.comm s x,no _ a]
    by_cases b : C.U (C.A.add s x)
    · have c := C.slide b.1 hs
      rw [C.A.comm _ s,C.A.cancel] at c
      simp [u,a,b,c]
    simp [u,a,b]; split <;> decide
  have v := sum_le_sum (s := univ) (fun x _ => k x)
  rw [sum_add_distrib,C.A.shift] at v
  unfold u at v
  linarith [C.survivors,C.mass,C.big]
theorem partner {x p : V} (hx : C.U x) (hp : C.O p) : C.tri p x (C.A.add p x) := by
  have b := hx.1.1.2 _ hp
  refine ⟨b,(C.bitsO hp).1,hx.2,?_,rfl⟩
  have gp := (C.bitsO hp).2
  have z : C.g (C.A.add p x) = 1 := by
    rw [C.c.base.2.2.1,gp,hx.1.1.1,b]; decide
  refine (C.hu _).resolve_right (fun d => ?_)
  have v := C.deleted (x := C.A.add p x) (by simp [del,d,z])
  have y (t : V) (ht : C.O t) : C.A.b t p = 1 := by
    have r := v.2 t ht
    rw [C.A.mul,hx.1.1.2 _ ht] at r
    omega
  have a := y _ C.oa
  have l := y _ C.ob
  obtain ⟨s,hs,k⟩ := (C.f.flat p).mp hp
  have u := (C.A.sym _ _).trans (C.f.sa _ hs)
  have w := (C.A.sym _ _).trans (C.f.sb _ hs)
  have r := (C.A.sym _ _).trans C.f.ab
  rcases k with rfl|rfl|rfl|rfl <;> simp [C.A.mul,u,w,C.f.ab,r,C.f.aj,C.f.bj] at l a
theorem visible (x : V) : C.U x ↔ C.all x := by
  refine ⟨fun h p hp => ⟨_,C.partner h hp⟩,fun k => ?_⟩
  obtain ⟨z,az⟩ := k _ C.oa
  have h := az.2.2.1
  have E : C.E x := by
    refine ⟨(C.c.base.2.1 x).resolve_right (fun ng => ?_),fun p hp => (k _ hp).choose_spec.1⟩
    have b := az.1
    have n := C.A.distinct b
    have nz : C.g (C.A.add C.a x) = -1 := by
      rw [C.c.base.2.2.1,C.f.ga,ng,b]; decide
    exact C.c.noInternal _ _ C.oa.1 b
      ⟨by simp [ins,n.2.2.2.2.1,h,ng],by
        have w := az.2.2.2
        rw [←w.2] at w
        simp [ins,n.2.2.2.2.2,w.1,nz]⟩
  exact ⟨⟨E,(C.A.unit _ _).resolve_right (fun v => by
    have := C.saturation E v
    omega)⟩,h⟩
theorem parallel {x y p t : V} (hx : C.U x) (hy : C.U y) (hp : C.O p) (ht : C.O t)
    (k : C.A.add p x = C.A.add t y) :
    C.A.add x y ∈ C.S ∧ C.A.add p (C.A.add x y) = t := by
  have v : C.A.add p (C.A.add x y) = t := by
    rw [←C.A.assoc,k,C.A.comm _ y,C.A.rcan]
  have d : C.A.add p t ∈ C.S := by
    apply C.diff hp ht
    · rw [←v,C.A.mul,C.A.mul,hx.1.1.2 _ C.oa,hy.1.1.2 _ C.oa]; ring
    · rw [←v,C.A.mul,C.A.mul,hx.1.2,hy.1.2]; ring
  rw [←v,C.A.cancel] at d
  exact ⟨d,v⟩
