import TwoDraws

/-!
Seven translated ideals, two independent draws. The first and last pairs
of bits are the two axes. The unique law making all nonzero XOR gaps
equally likely, with positive probability of a nonzero gap, lives on the
six points off the centre. The construction uses ordered pairs throughout.
-/

set_option autoImplicit false
namespace SixLaw
open CriticalCover ReportParity Finset

abbrev Site := Fin 7
abbrev Word := Fin 4 → Bool

/-- In order: lr, r, l, empty, lrb, lrc, lrbc, after XOR with 1100. -/
def point : Site → Word :=
  ![![false,false,false,false],
    ![true, false,false,false],
    ![false,true, false,false],
    ![true, true, false,false],
    ![false,false,true, false],
    ![false,false,false,true ],
    ![false,false,true, true ]]

def m (i : Fin 4) (x : Site) := point x i
def diff (z : Site × Site) := col (gap m) z
def A : Fin 3 → Site := ![1,2,3]
def B : Fin 3 → Site := ![4,5,6]

/-- All ordered pairs, including collisions, contribute their IID masses. -/
noncomputable def mass (p : Site → ℝ) (v : Word) :=
  reportMass (gap m) (iid p) v
noncomputable def C (p : Site → ℝ) := mass p (blank _)
def Flat (p : Site → ℝ) := ∃ c : ℝ, ∀ v : Word, v ≠ blank _ → mass p v = c
def Six (p : Site → ℝ) := p 0 = 0 ∧ ∀ x : Site, x ≠ 0 → p x = 1/6

def fibre (v : Word) := univ.filter fun z => diff z = v
def outer (v : Word) := (fibre v).filter fun z => z.1 ≠ 0 ∧ z.2 ≠ 0

set_option maxRecDepth 20000 in
set_option maxHeartbeats 3000000 in
/-- A cross gap has precisely the two orientations of the same pair. -/
theorem cross_pairs : ∀ i j : Fin 3,
    diff (A i,B j) ≠ blank _ ∧ A i ≠ B j ∧
    fibre (diff (A i,B j)) = {(A i,B j),(B j,A i)} := by
  decide +kernel

set_option maxRecDepth 20000 in
set_option maxHeartbeats 3000000 in
/-- The first nonzero gap on each axis can also use the centre. -/
theorem axis_pairs :
    point 1 ≠ blank _ ∧ point 4 ≠ blank _ ∧
    fibre (point 1) = {(0,1),(1,0),(2,3),(3,2)} ∧
    fibre (point 4) = {(0,4),(4,0),(5,6),(6,5)} := by
  decide +kernel

set_option maxRecDepth 20000 in
set_option maxHeartbeats 4000000 in
/-- Count the ordered pairs on the six outside points for every word. -/
theorem outer_card : ∀ v : Word, (outer v).card = if v = blank _ then 6 else 2 := by
  decide +kernel

variable (p : Site → ℝ)

theorem mass_fibre (v : Word) : mass p v = ∑ z ∈ fibre v, p z.1 * p z.2 := by
  rw [fibre, Finset.sum_filter]
  rfl

theorem collision : C p = ∑ x, p x ^ 2 := by
  have diag : ∀ x y : Site, diff (x,y) = blank _ ↔ x = y := by decide +kernel
  rw [C,mass_fibre,fibre,Finset.sum_filter,Fintype.sum_prod_type]
  simp [diag,pow_two]

theorem total_mass (hp : ∑ x, p x = 1) : (∑ v, mass p v) = 1 := by
  unfold mass reportMass
  rw [sum_comm]
  simp only [Finset.sum_ite_eq, mem_univ, ite_true]
  rw [Fintype.sum_prod_type]
  simp [iid, ← Finset.mul_sum,hp]

theorem flat_mass (hp : ∑ x, p x = 1) (c : ℝ)
    (hc : ∀ v : Word, v ≠ blank _ → mass p v = c) : C p + 15 * c = 1 := by
  have tally : (∑ v ∈ univ.erase (blank (Fin 4)), mass p v) = 15 * c := by
    rw [sum_congr rfl (fun v hv => hc v (mem_erase.mp hv).1)]
    norm_num [Finset.card_erase_of_mem, Fintype.card_fun]
  have total := total_mass p hp
  rw [← sum_erase_add _ _ (mem_univ (blank _)), tally, add_comm] at total
  exact total

theorem cross_mass (i j : Fin 3) :
    mass p (diff (A i,B j)) = 2 * p (A i) * p (B j) := by
  obtain ⟨_,ne,pairs⟩ := cross_pairs i j
  rw [mass_fibre,pairs]
  simp [ne]
  ring

theorem axis_mass :
    mass p (point 1) = 2 * (p 0 * p 1 + p 2 * p 3) ∧
    mass p (point 4) = 2 * (p 0 * p 4 + p 5 * p 6) := by
  obtain ⟨_,_,left,right⟩ := axis_pairs
  constructor
  · rw [mass_fibre,left]
    norm_num
    ring
  · rw [mass_fibre,right]
    norm_num
    ring

/-- The common cross mass is nonzero, so division gives equal weights
on each triple. Comparing axial gaps to a cross gap then kills the centre. -/
theorem necessary (hp : ∑ x, p x = 1) (hC : C p < 1) (flat : Flat p) : Six p := by
  obtain ⟨c,hc⟩ := flat
  have positive : 0 < c := by linarith [flat_mass p hp c hc]
  have cross (i j : Fin 3) : 2 * p (A i) * p (B j) = c :=
    (cross_mass p i j).symm.trans (hc _ (cross_pairs i j).1)
  have base : 2 * p 1 * p 4 = c := cross 0 0
  have na : p 1 ≠ 0 := by
    intro zero
    rw [zero] at base
    linarith
  have nb : p 4 ≠ 0 := by
    intro zero
    rw [zero] at base
    linarith
  have left (i : Fin 3) : p (A i) = p 1 := by
    apply mul_right_cancel₀ nb
    have eq : 2 * p (A i) * p 4 = c := cross i 0
    linarith
  have right (j : Fin 3) : p (B j) = p 4 := by
    apply mul_left_cancel₀ na
    have eq : 2 * p 1 * p (B j) = c := cross 0 j
    linarith
  have l2 : p 2 = p 1 := left 1
  have l3 : p 3 = p 1 := left 2
  have r5 : p 5 = p 4 := right 1
  have r6 : p 6 = p 4 := right 2
  have axisA := (axis_mass p).1.symm.trans (hc _ axis_pairs.1)
  have axisB := (axis_mass p).2.symm.trans (hc _ axis_pairs.2.1)
  rw [l2,l3] at axisA
  rw [r5,r6] at axisB
  have a : p 0 + p 1 = p 4 := by apply mul_left_cancel₀ na; linarith
  have b : p 0 + p 4 = p 1 := by apply mul_left_cancel₀ nb; linarith
  rw [Fin.sum_univ_seven] at hp
  refine ⟨by linarith,?_⟩
  intro x hx
  have axes : ∀ y : Site, y ≠ 0 → (∃ i, y = A i) ∨ (∃ i, y = B i) := by
    decide +kernel
  rcases axes x hx with ⟨i,rfl⟩ | ⟨i,rfl⟩
  · rw [left i]
    linarith
  · rw [right i]
    linarith

/-- Conversely, the 36 ordered pairs contribute six collisions and two
copies of each nonzero gap. -/
theorem exact_mass (h : Six p) (v : Word) :
    mass p v = if v = blank _ then 1/6 else 1/18 := by
  have drop : (∑ z ∈ outer v, p z.1 * p z.2) = ∑ z ∈ fibre v, p z.1 * p z.2 := by
    apply Finset.sum_subset (Finset.filter_subset _ _)
    intro z hz hz'
    by_cases h1 : z.1 = 0
    · simp [h1,h.1]
    by_cases h2 : z.2 = 0
    · simp [h2,h.1]
    exact (hz' (mem_filter.mpr ⟨hz,h1,h2⟩)).elim
  rw [mass_fibre, ← drop]
  have uniform (z : Site × Site) (hz : z ∈ outer v) : p z.1 * p z.2 = 1/36 := by
    obtain ⟨_,h1,h2⟩ := mem_filter.mp hz
    rw [h.2 _ h1,h.2 _ h2]
    norm_num
  rw [sum_congr rfl uniform, sum_const, nsmul_eq_mul, outer_card]
  split <;> norm_num

theorem exact_counts (h : Six p) :
    C p = 1/6 ∧ ∀ v : Word, v ≠ blank _ → mass p v = 1/18 := by
  constructor
  · simp [C,exact_mass p h]
  · intro v hv
    simp [exact_mass p h,hv]

/-- The proof of necessity in fact only uses normalization and C < 1. -/
theorem six_iff_of_unit_mass (hp : ∑ x, p x = 1) :
    (C p < 1 ∧ Flat p) ↔ Six p := by
  constructor
  · exact fun h => necessary p hp h.1 h.2
  · intro h
    obtain ⟨zero,other⟩ := exact_counts p h
    exact ⟨by rw [zero]; norm_num,1/18,other⟩

theorem six_iff (hp : (∀ x, 0 ≤ p x) ∧ (∑ x, p x) = 1) :
    (C p < 1 ∧ Flat p) ↔ Six p := six_iff_of_unit_mass p hp.2

/-- Link to the general two-draw Walsh criterion. -/
theorem six_iff_squared (hp : (∀ x, 0 ≤ p x) ∧ (∑ x, p x) = 1) :
    (C p < 1 ∧ ∃ t : ℝ, ∀ s : Finset (Fin 4), s ≠ ∅ → bias m p s ^ 2 = t) ↔ Six p := by
  rw [← six_iff p hp]
  apply and_congr_right
  intro _
  constructor
  · rintro ⟨t,ht⟩
    refine ⟨C p - t, (iid_flat m p _).mpr ?_⟩
    intro s hs
    rw [ht s hs]
    change t = C p - (C p - t)
    ring
  · rintro ⟨c,hc⟩
    exact ⟨C p - c,(iid_flat m p c).mp hc⟩

#print axioms cross_pairs
#print axioms axis_pairs
#print axioms outer_card
#print axioms collision
#print axioms flat_mass
#print axioms necessary
#print axioms exact_counts
#print axioms six_iff
#print axioms six_iff_squared
end SixLaw
