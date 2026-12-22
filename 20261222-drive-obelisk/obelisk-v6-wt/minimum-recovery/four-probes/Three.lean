import Criterion

/-! Three tests never disprove a single-row explanation under pair balance
and silence. No bound on the number or magnitude of coefficients. -/
set_option autoImplicit false
namespace Parity.Table
open Finset
variable {W : Type} [Fintype W] (B : Table W) {o : W}

private theorem enc (p q : Bool) : sign (xor p q) = sign p * sign q := by
  cases p <;> cases q <;> decide

private theorem dec {p q : Bool} (h : sign p = sign q) : p = q := by
  cases p <;> cases q <;> first | rfl | contradiction

private theorem pmSign (p : Bool) : sign p = 1 ∨ sign p = -1 := by
  cases p <;> decide

theorem threeProbes (silent : ∀ t, B.D o t = false) (a b x y z : W)
    (xo : x ≠ o) (yo : y ≠ o) (zo : z ≠ o)
    (xy : x ≠ y) (xz : x ≠ z) (yz : y ≠ z) :
    ∃ w, B.D w x = xor (B.D a x) (B.D b x) ∧
          B.D w y = xor (B.D a y) (B.D b y) ∧
          B.D w z = xor (B.D a z) (B.D b z) := by
  let f := fun t => xor (B.D a t) (B.D b t)
  let p := fun i => B.h x i * B.h y i * B.h z i
  have pm (i : W) : p i = 1 ∨ p i = -1 := by
    unfold p
    rcases B.pm x i with e|e <;> rcases B.pm y i with g|g <;>
      rcases B.pm z i with j|j <;> rw [e,g,j] <;> decide
  have po : p o = 1 := by
    simp [p,h,B.sym _ o,silent,sign]
  have par : sign (f x) * sign (f y) * sign (f z) = p a * p b := by
    simp only [f,enc,p,h,B.sym x a,B.sym y a,B.sym z a,B.sym x b,B.sym y b,B.sym z b]
    ring
  obtain ⟨r,hr⟩ : ∃ r, p a * p b = p r := by
    rcases pm a with ha|ha
    · exact ⟨b,by rw [ha,one_mul]⟩
    rcases pm b with hb|hb
    · exact ⟨a,by rw [hb,mul_one]⟩
    · exact ⟨o,by rw [ha,hb,po]; decide⟩
  have counts := Cube.pattern (B.h x) (B.h y) (B.h z)
    (B.pm x) (B.pm y) (B.pm z) (B.silent_test silent xo)
    (B.silent_test silent yo) (B.silent_test silent zo)
    (B.orth x y xy) (B.orth x z xz) (B.orth y z yz)
  have want := counts _ _ _ (pmSign (f x)) (pmSign (f y)) (pmSign (f z))
  have seen := counts _ _ _ (B.pm x r) (B.pm y r) (B.pm z r)
  rw [par,hr,show p r = B.h x r * B.h y r * B.h z r from rfl] at want
  have found : 0 < (univ.filter fun t =>
      B.h x t = B.h x r ∧ B.h y t = B.h y r ∧ B.h z t = B.h z r).card :=
    card_pos.mpr ⟨r,mem_filter.mpr ⟨mem_univ _,rfl,rfl,rfl⟩⟩
  have pos : 0 < (univ.filter fun t =>
      B.h x t = sign (f x) ∧ B.h y t = sign (f y) ∧ B.h z t = sign (f z)).card := by
    omega
  obtain ⟨w,hw⟩ := card_pos.mp pos
  obtain ⟨hx,hy,hz⟩ := (mem_filter.mp hw).2
  exact ⟨w,(B.sym w x).trans (dec hx),(B.sym w y).trans (dec hy),
    (B.sym w z).trans (dec hz)⟩

/-- Remove a silent probe and pad the remaining set to three active probes. -/
theorem atMostThree (silent : ∀ t, B.D o t = false) (size : 4 ≤ Fintype.card W)
    (a b : W) (S : Finset W) (small : S.card ≤ 3) :
    ∃ w, ∀ t ∈ S, B.D w t = xor (B.D a t) (B.D b t) := by
  classical
  have sub : S.erase o ⊆ univ.erase o := by
    intro t ht
    exact mem_erase.mpr ⟨(mem_erase.mp ht).1,mem_univ _⟩
  have enough : 3 ≤ (univ.erase o).card := by
    rw [card_erase_of_mem (mem_univ o),card_univ]; omega
  obtain ⟨U,su,uu,cu⟩ := exists_subsuperset_card_eq sub
    (card_erase_le.trans small) enough
  obtain ⟨x,y,z,xy,xz,yz,rfl⟩ := card_eq_three.mp cu
  have active (t : W) (ht : t ∈ ({x,y,z} : Finset W)) : t ≠ o :=
    (mem_erase.mp (uu ht)).1
  obtain ⟨w,hx,hy,hz⟩ := B.threeProbes silent a b x y z
    (active x (by simp)) (active y (by simp)) (active z (by simp)) xy xz yz
  refine ⟨w,fun t ht => ?_⟩
  by_cases e : t = o
  · subst t; simp [B.sym _ o,silent]
  have m := su (mem_erase.mpr ⟨e,ht⟩)
  simp only [mem_insert,mem_singleton] at m
  rcases m with rfl|rfl|rfl
  · exact hx
  · exact hy
  · exact hz

end Parity.Table
#print axioms Parity.Table.threeProbes
#print axioms Parity.Table.atMostThree
