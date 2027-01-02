import Horizon

/-! The pairing need not be symmetric or alternating. Separating rows suffice. -/
noncomputable section
set_option autoImplicit false
namespace Otherness.Turns
open Function Finset
variable {X Y : Type} [AddCommGroup X] [AddCommGroup Y]
  [DecidableEq X] [Fintype X] {T : X → X} {m : ℕ}
  (N : Fintype.card X = 2*m) (big : 2 ≤ m) (v : Visible m T)
  (two : ∀ x : X, x+x = 0) (B : X → X → Y)
  (l : ∀ x y z, B (x+y) z = B x z + B y z)
  (r : ∀ x y z, B x (y+z) = B x y + B x z)
  (sep : ∀ x y, (∀ z, B x z = B y z) → x = y)
  (keep : ∀ x y, B (T x) (T y) = B x y)
include N big v l sep keep

theorem additive : ∀ x y, T (x+y) = T x + T y := by
  intro x y
  apply sep
  intro z
  obtain ⟨w,rfl⟩ := Finite.injective_iff_surjective.mp (reversible N big v) z
  rw [keep,l,l,keep,keep]

include two
theorem sumIsPower : ∃ k, ∀ x, T^[k] x = T x + x := by
  have add := additive N big v B l sep keep
  have zero : T 0 = 0 := by
    have h := add 0 0
    rwa [zero_add,two] at h
  obtain ⟨inj,o,fix,cyc⟩ := necessary N big v
  obtain ⟨s,hs,a,b⟩ := together N big 0 o
  have e : (0 : X) = o := by
    apply v s hs
    intro i
    rw [show T^[i] 0 = 0 from IsFixedPt.iterate zero i,
        show T^[i] o = o from IsFixedPt.iterate fix i]
    exact iff_of_true a b
  subst o
  obtain ⟨u,_,hu⟩ := exists_mem_ne (s:=(univ : Finset X)) (by rw [card_univ]; omega) 0
  have reach (y : X) (hy : y ≠ 0) : ∃ i : ℕ, T^[i] u = y := by
    have mem : y ∈ orb T u := by rw [whole N inj zero cyc hu]; simp [hy]
    obtain ⟨i,_,hi⟩ := mem_image.mp mem
    exact ⟨i,hi⟩
  have ne : T u + u ≠ 0 := by
    intro h
    have f : T u = u := add_right_cancel (h.trans (two u).symm)
    have p := cyc u hu
    have bad := (iterate_eq_iterate_iff_of_lt_minimalPeriod (f:=T) (x:=u)
      (m:=1) (n:=0) (by omega) (by omega)).mp f
    omega
  obtain ⟨k,hk⟩ := reach _ ne
  refine ⟨k,fun x => ?_⟩
  by_cases hx : x = 0
  · subst x; rw [zero,zero_add]; exact IsFixedPt.iterate zero k
  obtain ⟨i,rfl⟩ := reach x hx
  clear hx
  induction i with
  | zero => exact hk
  | succ i ih =>
    rw [iterate_succ_apply',← iterate_succ_apply T k,
        iterate_succ_apply',ih,add]

include r
theorem recurrence : ∀ x, T (T x) = T x + x := by
  obtain ⟨k,hk⟩ := sumIsPower N big v two B l sep keep
  have powers (i : ℕ) (x y : X) : B (T^[i] x) (T^[i] y) = B x y := by
    induction i with
    | zero => rfl
    | succ i ih => rw [iterate_succ_apply',iterate_succ_apply',keep,ih]
  intro x
  apply sep
  intro z
  obtain ⟨y,rfl⟩ := Finite.injective_iff_surjective.mp (reversible N big v) z
  rw [keep,l,keep]
  have h := powers k x y
  rw [hk,hk,l,r,r,keep,add_assoc] at h
  have e : B (T x) y + (B x (T y) + B x y) = 0 :=
    add_left_cancel (h.trans (add_zero _).symm)
  have z0 : B 0 y = 0 := by
    have a := l 0 0 y
    rw [zero_add] at a
    exact add_left_cancel ((add_zero _).trans a).symm
  have dbl : B (T x) y + B (T x) y = 0 := by rw [← l,two,z0]
  rw [add_comm (B x y)]
  exact add_left_cancel (dbl.trans e.symm)

theorem fourOnly : Fintype.card X = 4 := by
  have f := recurrence N big v two B l r sep keep
  have triple (x : X) : T^[3] x = x := by
    change T (T (T x)) = x
    rw [f,f,add_comm (T x) x,add_assoc,two,add_zero]
  obtain ⟨_,o,_,cyc⟩ := necessary N big v
  obtain ⟨u,_,hu⟩ := exists_mem_ne (s:=(univ : Finset X)) (by rw [card_univ]; omega) o
  have p := cyc u hu
  by_contra h
  have bad := (iterate_eq_iterate_iff_of_lt_minimalPeriod (f:=T) (x:=u)
    (m:=3) (n:=0) (by omega) (by omega)).mp (triple u)
  omega

end Otherness.Turns
