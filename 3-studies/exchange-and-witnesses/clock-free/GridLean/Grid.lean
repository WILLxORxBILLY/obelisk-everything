import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Finset.Card
set_option autoImplicit false
namespace SingleOrbit
open Finset
variable {n : ℕ}

abbrev Word (n : ℕ) := Fin n → ℕ
def weight (i : Fin n) := 3 ^ (n - 1 - i.val)
def value (d : Word n) := ∑ i : Fin n, d i * weight i
def Valid (b : ℕ) (d : Word n) :=
  b < 2 ∧ (∀ i, d i < 3) ∧ 0 < value d ∧ value d < 3^n - 1 ∧ (value d + 2*b) % 4 = 0

theorem odd_pow (k : ℕ) : 3^k % 2 = 1 := by
  induction k with
  | zero => decide
  | succ k ih => rw [Nat.pow_succ]; omega

theorem isolated {b : ℕ} {d e : Word n} (hd : Valid b d) (he : Valid b e)
    (i : Fin n) (h : ∀ j, j ≠ i → d j = e j) : d i = e i := by
  let S := (univ : Finset (Fin n)).erase i
  have val (w : Word n) : value w = w i * weight i + ∑ j ∈ S, w j * weight j :=
    (add_sum_erase univ (fun j => w j * weight j) (mem_univ i)).symm
  have rest : ∑ j ∈ S, d j * weight j = ∑ j ∈ S, e j * weight j := by
    apply sum_congr rfl
    intro j hj
    rw [h j (mem_erase.mp hj).1]
  have md := hd.2.2.2.2
  have me := he.2.2.2.2
  rw [val d, rest] at md
  rw [val e] at me
  have odd : weight i % 2 = 1 := odd_pow _
  have hd' : d i = 0 ∨ d i = 1 ∨ d i = 2 := by have := hd.2.1 i; omega
  have he' : e i = 0 ∨ e i = 1 ∨ e i = 2 := by have := he.2.1 i; omega
  rcases hd' with h₁|h₁|h₁ <;> rcases he' with h₂|h₂|h₂ <;>
    rw [h₁] at md <;> rw [h₂] at me <;> omega

def spike (i j : Fin n) : ℕ := if j = i then 2 else 0

theorem spike_value (i : Fin n) : value (spike i) = 2 * weight i := by
  unfold value
  rw [sum_eq_single i]
  · simp [spike]
  · intro j _ h; simp [spike, h]
  · simp

theorem spike_valid (hn : 2 ≤ n) (i : Fin n) : Valid 1 (spike i) := by
  have odd : weight i % 2 = 1 := odd_pow _
  have hi : 2 * weight i < 3^n - 1 := by
    let k := n-1-i.val
    change 2 * 3^k < 3^n - 1
    have h : 3^(k+1) ≤ 3^n := Nat.pow_le_pow_right (by decide) (by unfold k; omega)
    rw [Nat.pow_succ] at h
    by_cases eq : k=0
    · have : 3^2 ≤ 3^n := Nat.pow_le_pow_right (by decide) hn
      rw [eq, Nat.pow_zero]
      omega
    · have : 3^1 ≤ 3^k := Nat.pow_le_pow_right (by decide) (by omega)
      omega
  unfold Valid
  rw [spike_value]
  exact ⟨by decide, fun j => by unfold spike; split <;> decide, by omega, hi, by omega⟩


/-- The half-bit propagated through successive ternary positions. -/
def half (b : ℕ) (d : Word n) : ℕ → ℕ
  | 0 => b
  | k+1 => (half b d k + if hk : k < n then d ⟨k,hk⟩ else 0) % 2

def after (i : Fin n) : Fin n :=
  ⟨(i.val + 1) % n, Nat.mod_lt _ (by have := i.isLt; omega)⟩

def view (b : ℕ) (d : Word n) (i : Fin n) := (half b d i.val, d i, d (after i))
def cover (s : Finset (Fin n)) := s ∪ s.image after
def Identifies (s : Finset (Fin n)) := ∀ (b c : ℕ) (d e : Word n),
  Valid b d → Valid c e → (∀ i ∈ s, view b d i = view c e i) → b = c ∧ d = e

theorem spike_half (i : Fin n) (k : ℕ) : half 1 (spike i) k = 1 := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [half, ih]
    unfold spike
    split_ifs <;> decide

theorem blind {s : Finset (Fin n)} {i : Fin n} (h : i ∉ cover s)
    {j : Fin n} (hj : j ∈ s) : view 1 (spike i) j = (1,0,0) := by
  have a : j ≠ i := fun he => h (he ▸ mem_union_left _ hj)
  have b : after j ≠ i := fun he => h (mem_union_right _ (mem_image.mpr ⟨j, hj, he⟩))
  unfold view
  rw [spike_half]
  simp [spike, a, b]

theorem single_orbit {s : Finset (Fin n)} (hn : 2 ≤ n)
    (hstart : ∃ i ∈ s, i.val = 0) : Identifies s ↔ n - 1 ≤ (cover s).card := by
  let U := (univ : Finset (Fin n)) \ cover s
  have count : U.card = n - (cover s).card := by
    unfold U
    rw [card_sdiff_of_subset (subset_univ _), card_univ, Fintype.card_fin]
  constructor
  · intro hid
    have few : U.card ≤ 1 := by
      apply card_le_one.mpr
      intro i hi j hj
      have same : ∀ t ∈ s, view 1 (spike i) t = view 1 (spike j) t := by
        intro t ht
        rw [blind (mem_sdiff.mp hi).2 ht, blind (mem_sdiff.mp hj).2 ht]
      have h := (hid 1 1 _ _ (spike_valid hn i) (spike_valid hn j) same).2
      by_contra hne
      have hh := congrFun h i
      simp [spike, hne] at hh
    omega
  intro enough b c d e hd he hv
  have first : b = c := by
    obtain ⟨i, hi, hz⟩ := hstart
    have h := congrArg Prod.fst (hv i hi)
    simpa [view, hz, half] using h
  subst c
  have got (i : Fin n) (hi : i ∈ cover s) : d i = e i := by
    rcases mem_union.mp hi with h|h
    · exact congrArg (fun x => x.2.1) (hv i h)
    obtain ⟨j, hj, rfl⟩ := mem_image.mp h
    exact congrArg (fun x => x.2.2) (hv j hj)
  refine ⟨rfl, ?_⟩
  funext i
  by_cases hi : i ∈ cover s
  · exact got i hi
  apply isolated hd he i
  intro j hji
  apply got
  by_contra hj
  exact hji (card_le_one.mp (show U.card ≤ 1 by omega)
    j (mem_sdiff.mpr ⟨mem_univ _, hj⟩) i (mem_sdiff.mpr ⟨mem_univ _, hi⟩))

theorem thirty_three {s : Finset (Fin 33)} (hstart : ∃ i ∈ s, i.val = 0) :
    Identifies s ↔ 32 ≤ (cover s).card := single_orbit (by decide) hstart

#print axioms odd_pow
#print axioms isolated
#print axioms spike_value
#print axioms spike_valid
#print axioms spike_half
#print axioms blind
#print axioms single_orbit
#print axioms thirty_three

theorem odd_mod (m : ℕ) : (3^(2*m+1) - 1) % 4 = 2 := by
  induction m with
  | zero => decide
  | succ m ih =>
    rw [show 2*(m+1)+1 = 2*m+1+1+1 by omega, Nat.pow_succ, Nat.pow_succ]
    omega

def Coordinates (j b : ℕ) (d : Word n) : Prop :=
  0 < j ∧ j < (3^n-1)/2 ∧ 4*j = b*(3^n-1) + value d

theorem grid_equation {b : ℕ} {d : Word n} (hn : ∃ m : ℕ, n = 2*m+1) :
    Valid b d ↔ b < 2 ∧ (∀ i, d i < 3) ∧ 0 < value d ∧
      value d < 3^n-1 ∧ ∃ j, Coordinates j b d := by
  have hh : (3^n - 1) % 4 = 2 := by
    obtain ⟨m, hm⟩ := hn
    rw [hm]
    exact odd_mod m
  constructor
  · rintro ⟨hb, hd, h₁, h₂, hr⟩
    refine ⟨hb, hd, h₁, h₂, (b*(3^n-1) + value d)/4, ?_⟩
    unfold Coordinates
    rcases show b=0 ∨ b=1 by omega with h|h <;> subst b <;> omega
  · rintro ⟨hb, hd, h₁, h₂, j, _, _, hj⟩
    refine ⟨hb, hd, h₁, h₂, ?_⟩
    rcases show b=0 ∨ b=1 by omega with h|h <;> subst b <;> omega

theorem spike_inj {i j : Fin n} (h : value (spike i) = value (spike j)) : i = j := by
  rw [spike_value, spike_value] at h
  unfold weight at h
  apply Fin.ext
  by_contra hne
  rcases Nat.lt_or_gt_of_ne hne with hij|hji
  · have := Nat.pow_lt_pow_right (show 1 < 3 by decide)
      (show n-1-j.val < n-1-i.val by omega)
    omega
  · have := Nat.pow_lt_pow_right (show 1 < 3 by decide)
      (show n-1-i.val < n-1-j.val by omega)
    omega

theorem grid_collision {s : Finset (Fin n)} {i j : Fin n}
    (hn : 2 ≤ n) (hodd : ∃ m : ℕ, n = 2*m+1)
    (hi : i ∉ cover s) (hj : j ∉ cover s) (hne : i ≠ j) :
    ∃ a b, Coordinates a 1 (spike i) ∧ Coordinates b 1 (spike j) ∧ a ≠ b ∧
       ∀ t ∈ s, view 1 (spike i) t = view 1 (spike j) t := by
  obtain ⟨a, ha⟩ := ((grid_equation hodd).mp (spike_valid hn i)).2.2.2.2
  obtain ⟨b, hb⟩ := ((grid_equation hodd).mp (spike_valid hn j)).2.2.2.2
  refine ⟨a, b, ha, hb, ?_, fun t ht => (blind hi ht).trans (blind hj ht).symm⟩
  have h₁ := ha.2.2
  have h₂ := hb.2.2
  intro e
  exact hne (spike_inj (by omega))

#print axioms odd_mod
#print axioms grid_equation
#print axioms spike_inj
#print axioms grid_collision

def GridIdentifies (s : Finset (Fin n)) := ∀ (a z b c : ℕ) (d e : Word n),
  Valid b d → Valid c e → Coordinates a b d → Coordinates z c e →
  (∀ i ∈ s, view b d i = view c e i) → a = z

theorem grid_single_orbit {s : Finset (Fin n)} (hn : 2 ≤ n) (hodd : ∃ m : ℕ, n = 2*m+1)
    (hstart : ∃ i ∈ s, i.val = 0) : GridIdentifies s ↔ n - 1 ≤ (cover s).card := by
  constructor
  · intro hid
    let U := (univ : Finset (Fin n)) \ cover s
    have count : U.card = n - (cover s).card := by
      unfold U
      rw [card_sdiff_of_subset (subset_univ _), card_univ, Fintype.card_fin]
    have few : U.card ≤ 1 := by
      apply card_le_one.mpr
      intro i hi j hj
      by_contra h
      obtain ⟨a,z,ha,hz,hnz,hv⟩ := grid_collision hn hodd (mem_sdiff.mp hi).2 (mem_sdiff.mp hj).2 h
      exact hnz (hid a z _ _ _ _ (spike_valid hn i) (spike_valid hn j) ha hz hv)
    omega
  · intro enough a z b c d e hd he ha hz hv
    obtain ⟨rfl,rfl⟩ := (single_orbit hn hstart).mpr enough b c d e hd he hv
    have h₁ := ha.2.2
    have h₂ := hz.2.2
    omega

def sixteen : Finset (Fin 33) := {0,2,4,6,8,10,12,14,16,18,20,22,24,26,28,30}

theorem sharp :
    (GridIdentifies sixteen ∧ sixteen.card = 16) ∧
    ∀ s : Finset (Fin 33), (∃ i ∈ s, i.val = 0) → GridIdentifies s → 16 ≤ s.card := by
  have ho : ∃ m : ℕ, 33 = 2*m+1 := ⟨16, rfl⟩
  constructor
  · have start : ∃ i ∈ sixteen, i.val = 0 := ⟨0, by decide, rfl⟩
    rw [grid_single_orbit (by decide) ho start]
    decide
  · intro s hs hid
    have h := (grid_single_orbit (by decide) ho hs).mp hid
    unfold cover at h
    have h₁ := card_union_le s (s.image after)
    have h₂ : (s.image after).card ≤ s.card := card_image_le
    omega

#print axioms grid_single_orbit
#print axioms sharp
end SingleOrbit
