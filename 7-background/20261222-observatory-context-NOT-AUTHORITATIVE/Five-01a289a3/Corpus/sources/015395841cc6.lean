import Turns
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring

noncomputable section
set_option autoImplicit false
namespace Otherness.Turns
open Function Finset
variable {X : Type} [DecidableEq X] [Fintype X] {T : X → X} {m : ℕ}

def bit (s : Finset X) (x : X) : ℕ := if x ∈ s then 1 else 0

omit [Fintype X] in
theorem bit_eq (s : Finset X) (x y : X) : bit s x = bit s y ↔ (x ∈ s ↔ y ∈ s) := by
  unfold bit; split <;> split <;> simp_all

variable (N : Fintype.card X = 2*m) (big : 2 ≤ m)
  {o : X} (ht : Injective T) (ot : T o = o)
  (shape : ∀ x, x ≠ o → minimalPeriod T x = 2*m-1)
include N ht ot shape

theorem whole {x : X} (hx : x ≠ o) : orb T x = univ.erase o := by
  apply eq_of_subset_of_card_le
  · intro y hy
    obtain ⟨i,_,rfl⟩ := mem_image.mp hy
    apply mem_erase.mpr
    refine ⟨fun e => hx ((ht.iterate i) ?_),mem_univ _⟩
    exact e.trans (show T^[i] o = o from IsFixedPt.iterate ot i).symm
  · rw [card_erase_of_mem (mem_univ _),card_univ,N,orbSize,shape x hx]

theorem total (s : Finset X) (hs : s.card = m) {x : X} (hx : x ≠ o) :
    (∑ i ∈ range (2*m-1), bit s (T^[i] x)) + bit s o = m := by
  have h : ∑ i ∈ range (2*m-1), bit s (T^[i] x) = ∑ z ∈ orb T x, bit s z := by
    unfold orb
    rw [sum_image,shape x hx]
    exact fun _ hi _ hj e => (iterate_eq_iterate_iff_of_lt_minimalPeriod
      (mem_range.mp hi) (mem_range.mp hj)).mp e
  rw [h,whole N ht ot shape hx,sum_erase_add _ _ (mem_univ _)]
  simp [bit,hs]

include big

theorem stationary (s : Finset X) (hs : s.card = m) {x : X}
    (eq : ∀ i < 2*m-2, T^[i] x ∈ s ↔ T^[i] o ∈ s) : x = o := by
  by_contra hx
  have h := total N ht ot shape s hs hx
  have f : ∑ i ∈ range (2*m-2), bit s (T^[i] x) = (2*m-2)*bit s o := by
    have r (i) (hi : i ∈ range (2*m-2)) : bit s (T^[i] x) = bit s o := by
      rw [bit_eq,eq i (mem_range.mp hi),show T^[i] o = o from IsFixedPt.iterate ot i]
    rw [sum_congr rfl r,sum_const,card_range,smul_eq_mul]
  rw [show 2*m-1=2*m-2+1 by omega,sum_range_succ,f] at h
  unfold bit at h
  split_ifs at h <;> simp at h <;> omega

theorem closedLoop (s : Finset X) (hs : s.card = m) {x y : X} (hx : x ≠ o) (hy : y ≠ o)
    (eq : ∀ i < 2*m-2, T^[i] x ∈ s ↔ T^[i] y ∈ s) :
    ∀ i, bit s (T^[i] x) = bit s (T^[i] y) := by
  have a := total N ht ot shape s hs hx
  have b := total N ht ot shape s hs hy
  have c : ∑ i ∈ range (2*m-2), bit s (T^[i] x) =
      ∑ i ∈ range (2*m-2), bit s (T^[i] y) :=
    sum_congr rfl fun i hi => (bit_eq _ _ _).mpr (eq i (mem_range.mp hi))
  rw [show 2*m-1=2*m-2+1 by omega,sum_range_succ] at a b
  intro i
  rw [← iterate_mod_minimalPeriod_eq (f:=T) (x:=x) (n:=i),
    ← iterate_mod_minimalPeriod_eq (f:=T) (x:=y) (n:=i), shape _ hx,shape _ hy]
  have d := Nat.mod_lt i (show 0 < 2*m-1 by omega)
  by_cases f : i%(2*m-1)<2*m-2
  · exact (bit_eq _ _ _).mpr (eq _ f)
  rw [show i%(2*m-1)=2*m-2 by omega]
  omega

omit N ht ot shape big in
theorem windows (f : ℕ → ℕ) (d : ℕ) (e : ∀ i, f (i+d) = f i) (i : ℕ) :
    (∑ j ∈ range d, f (i+j)) = ∑ j ∈ range d, f j := by
  induction i with
  | zero => simp
  | succ i ih =>
    have h := sum_range_succ (fun j => f (i+j)) d
    rw [sum_range_succ',Nat.add_zero,e i] at h
    rw [← ih]
    simpa only [Nat.succ_add,Nat.add_succ] using Nat.add_right_cancel h

theorem sameStart (s : Finset X) (hs : s.card = m) {x y : X} (hx : x ≠ o) (hy : y ≠ o)
    (eq : ∀ i < 2*m-2, T^[i] x ∈ s ↔ T^[i] y ∈ s) : x = y := by
  have a := closedLoop N big ht ot shape s hs hx hy eq
  have mem : y ∈ orb T x := by rw [whole N ht ot shape hx]; simp [hy]
  obtain ⟨d,hd,rfl⟩ := mem_image.mp mem
  have lt := mem_range.mp hd
  rw [shape _ hx] at lt
  let f := fun i : ℕ => bit s (T^[i] x)
  have e : ∀ i, f (i+d) = f i := by
    intro i; unfold f; rw [iterate_add_apply]; exact (a i).symm
  have visit (j : ℕ) : (∑ i ∈ range (2*m-1), f (i+j)) = m - bit s o := by
    have ne : T^[j] x ≠ o := fun h => hx (ht.iterate j <|
      h.trans (show T^[j] o = o from IsFixedPt.iterate ot j).symm)
    have v := total N ht ot shape s hs ne
    simp only [f,iterate_add_apply]
    omega
  have sums : (2*m-1)*(∑ j ∈ range d, f j) = d*(m - bit s o) := by
    have z : (∑ i ∈ range (2*m-1), ∑ j ∈ range d, f (i+j)) =
             ∑ j ∈ range d, ∑ i ∈ range (2*m-1), f (i+j) := sum_comm
    simp_rw [windows f d e,visit] at z
    simpa only [sum_const,card_range,smul_eq_mul] using z
  have h : 2*m-1 ∣ d := by
    have p : 2*m-1 ∣ d*(m - bit s o)*2 := dvd_mul_of_dvd_left ⟨_,sums.symm⟩ _
    have q : 2*m-1 ∣ d*(2*m-1) := dvd_mul_left _ _
    rw [Nat.mul_assoc] at p
    unfold bit at p
    split at p
    · have r := Nat.dvd_sub q p
      rw [← Nat.mul_sub,show 2*m-1 - (m-1)*2 = 1 by omega,Nat.mul_one] at r
      exact r
    · have r := Nat.dvd_sub p q
      rw [← Nat.mul_sub,show (m-0)*2-(2*m-1) = 1 by omega,Nat.mul_one] at r
      exact r
  rw [Nat.eq_zero_of_dvd_of_lt h lt]
  rfl

omit ht ot shape in
theorem sufficient (h : Shape m T) : Enough m (2*m-2) T := by
  obtain ⟨inj,z,fix,cyc⟩ := h
  intro s hs x y eq
  by_cases a : y = z
  · subst y; exact stationary N big inj fix cyc s hs eq
  by_cases b : x = z
  · subst x; exact (stationary N big inj fix cyc s hs (fun i hi => (eq i hi).symm)).symm
  exact sameStart N big inj fix cyc s hs b a eq

omit ht ot shape in
theorem classification : Visible m T ↔ Shape m T :=
  ⟨necessary N big, fun h => extend (sufficient N big h)⟩

omit ht ot shape in
theorem sharp (h : Shape m T) : ¬ Enough m (2*m-3) T := by
  obtain ⟨_,z,_,cyc⟩ := h
  obtain ⟨x,_,hx⟩ := exists_mem_ne (s:=(univ : Finset X)) (by rw [card_univ]; omega) z
  have p := cyc _ hx
  obtain ⟨s,hs,f⟩ := evenSlots T x m (by omega)
  intro e
  have k : x = T^[2] x := by
    apply e s hs
    intro i hi
    rw [← iterate_add_apply, f _ (by omega),f _ (by omega)]
    constructor
    · rintro ⟨j,hj,eq⟩; exact ⟨j+1,by omega,by omega⟩
    · rintro ⟨j,hj,eq⟩; exact ⟨j-1,by omega,by omega⟩
  have bad := (iterate_eq_iterate_iff_of_lt_minimalPeriod (f:=T) (x:=x)
    (m:=0) (n:=2) (by omega) (by omega)).mp k
  omega
end Otherness.Turns
