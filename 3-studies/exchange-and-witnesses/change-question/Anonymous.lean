import Std

/-! Integer couplings of three anonymous Boolean columns. Pair N x z p
records an intersection size for two yes sets of sizes x,z whose symmetric
difference has size p. The final column y disagrees with this prediction
on exactly b rows. See Anonymous.md for the set realization. -/
namespace ChangeQuestion.Anonymous
set_option autoImplicit false

def Pair (N x z p : Nat) : Prop :=
  ∃ t : Nat, t ≤ x ∧ t ≤ z ∧ x + z ≤ N + t ∧ x + z = p + 2*t

def Coupling (N x z y b : Nat) : Prop :=
  ∃ p, Pair N x z p ∧ Pair N p y b

def least (N x z y : Nat) : Nat :=
  let S := x + z + y
  max (S % 2) (max (2 * max x (max z y) - S) (S - 2*N))

private def triangle (N x z p : Nat) : Prop :=
  x ≤ z+p ∧ z ≤ x+p ∧ p ≤ x+z ∧ x+z+p ≤ 2*N ∧ p%2 = (x+z)%2

theorem pair_iff (N x z p : Nat) : Pair N x z p ↔
    x ≤ z+p ∧ z ≤ x+p ∧ p ≤ x+z ∧ x+z+p ≤ 2*N ∧ p%2 = (x+z)%2 := by
  constructor
  · rintro ⟨t, h⟩
    omega
  · intro h
    exact ⟨(x+z-p)/2, by omega⟩

private theorem common (N x z y b : Nat) : Coupling N x z y b ↔
    ∃ p, triangle N x z p ∧ triangle N y b p := by
  unfold Coupling triangle
  constructor
  · rintro ⟨p, left, right⟩
    rw [pair_iff] at left right
    exact ⟨p, left, by omega⟩
  · rintro ⟨p, left, right⟩
    refine ⟨p, (pair_iff ..).mpr left, (pair_iff ..).mpr ?_⟩
    omega

private def possible (N x z y b : Nat) : Prop :=
  x ≤ z+y+b ∧ z ≤ x+y+b ∧ y ≤ x+z+b ∧ b ≤ x+z+y ∧
  x+z+y ≤ 2*N+b ∧ x+z+b ≤ 2*N+y ∧ x+y+b ≤ 2*N+z ∧ z+y+b ≤ 2*N+x

private theorem gap {N x z y b : Nat} (hx : x ≤ N) (hz : z ≤ N)
    (p : Nat) (h : p = max (x-z) (z-x))
    (h₁ : x ≤ z+y+b) (h₂ : z ≤ x+y+b)
    (h₃ : x+y+b ≤ 2*N+z) (h₄ : z+y+b ≤ 2*N+x) :
    triangle N x z p ∧ p ≤ y+b ∧ y+b+p ≤ 2*N := by
  unfold triangle
  omega

private theorem overlap {N x z y b : Nat} (hx : x ≤ N) (hz : z ≤ N)
    (hy : y ≤ N) (hb : b ≤ N) (hp : b%2 = (x+z+y)%2)
    (h : possible N x z y b) : Coupling N x z y b := by
  rw [common]
  unfold possible at h
  obtain ⟨h₁,h₂,h₃,h₄,h₅,h₆,h₇,h₈⟩ := h
  have ta := gap hx hz _ rfl h₁ h₂ h₇ h₈
  have tb := gap (y := x) (b := z) hy hb _ rfl (by omega) (by omega) (by omega) (by omega)
  generalize max (x-z) (z-x) = p at ta
  generalize max (y-b) (b-y) = q at tb
  unfold triangle at ta tb
  exact ⟨max p q, by unfold triangle; omega⟩

private theorem least_le (N x z y b : Nat) : least N x z y ≤ b ↔
    (x+z+y)%2 ≤ b ∧ x ≤ z+y+b ∧ z ≤ x+y+b ∧ y ≤ x+z+b ∧ x+z+y ≤ 2*N+b := by
  dsimp only [least]
  omega

/-- Every integer of the indicated parity between the two endpoints occurs. -/
theorem range_iff {N x z y : Nat} (hx : x ≤ N) (hz : z ≤ N) (hy : y ≤ N)
    (b : Nat) :
    Coupling N x z y b ↔ least N x z y ≤ b ∧
      b + least N x z (N-y) ≤ N ∧ b%2 = (x+z+y)%2 := by
  constructor
  · intro h
    obtain ⟨p, l, r⟩ := (common ..).mp h
    unfold triangle at l r
    have lo : least N x z y ≤ b := (least_le ..).mpr (by omega)
    have hi : least N x z (N-y) ≤ N-b := (least_le ..).mpr (by omega)
    omega
  · rintro ⟨lo, hi, hp⟩
    have hb : b ≤ N := by omega
    have h : least N x z (N-y) ≤ N-b := by omega
    rw [least_le] at lo h
    exact overlap hx hz hy hb hp (by unfold possible; omega)

private theorem any_pair {N x z : Nat} (hx : x ≤ N) (hz : z ≤ N) :
    ∃ p, Pair N x z p ∧ p ≤ N :=
  ⟨x+z-2*min x z, ⟨min x z, by omega⟩, by omega⟩

theorem least_parity (N x z y : Nat) : least N x z y % 2 = (x+z+y)%2 := by
  dsimp only [least]
  omega

/-- Both endpoints are attained. This also covers N=0. -/
theorem endpoints {N x z y : Nat} (hx : x ≤ N) (hz : z ≤ N) (hy : y ≤ N) :
    Coupling N x z y (least N x z y) ∧
    Coupling N x z y (N - least N x z (N-y)) := by
  obtain ⟨p, hp, bound⟩ := any_pair hx hz
  obtain ⟨b, hb, _⟩ := any_pair bound hy
  have room := (range_iff hx hz hy b).mp ⟨p, hp, hb⟩
  have lo := least_parity N x z y
  have hi := least_parity N x z (N-y)
  rw [range_iff hx hz hy, range_iff hx hz hy]
  omega

theorem minimum {N x z y : Nat} (hx : x ≤ N) (hz : z ≤ N) (hy : y ≤ N) :
    Coupling N x z y (least N x z y) ∧
    ∀ b, Coupling N x z y b → least N x z y ≤ b :=
  ⟨(endpoints hx hz hy).1, fun b h => ((range_iff hx hz hy b).mp h).1⟩

end ChangeQuestion.Anonymous
#print axioms ChangeQuestion.Anonymous.pair_iff
#print axioms ChangeQuestion.Anonymous.range_iff
#print axioms ChangeQuestion.Anonymous.least_parity
#print axioms ChangeQuestion.Anonymous.endpoints
#print axioms ChangeQuestion.Anonymous.minimum
