import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Fin
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# Exact cover and ambiguity of a total

The ground set is Fin m. The family C has n indexed members. Choosing
S gives one binary source per index, equal to one exactly on S. Each member
has three distinct elements. Equal triples at different indices are allowed.

The other sources z and b are natural numbers. Their first observed sum
forces them to be binary. The only observations are three unit counters at
each element. The total counts each source once, irrespective of how many
counters read it. All statements here concern finite sets and arithmetic.
-/

set_option autoImplicit false
namespace GravityCover

variable {m n q : ℕ}
abbrev Family (m n : ℕ) := Fin n → Finset (Fin m)
abbrev Bits (m : ℕ) := Fin m → ℕ

def triples (C : Family m n) : Prop := ∀ j, (C j).card = 3

def degree (C : Family m n) (S : Finset (Fin n)) (i : Fin m) : ℕ :=
  (S.filter fun j => i ∈ C j).card

def exactCover (C : Family m n) (S : Finset (Fin n)) : Prop :=
  ∀ i, degree C S i = 1

/-- The last index points back to the first. -/
def next (i : Fin m) : Fin m :=
  ⟨(i.val+1) % m, Nat.mod_lt _ (Nat.lt_of_le_of_lt (Nat.zero_le _) i.isLt)⟩

def reads (C : Family m n) (S : Finset (Fin n)) (z b : Bits m) : Prop :=
  ∀ i, z i + b i = 1 ∧ b i + z (next i) = 1 ∧ z i + degree C S i = 1

def total (S : Finset (Fin n)) (z b : Bits m) : ℕ :=
  (∑ i, (z i + b i)) + S.card

def possible (C : Family m n) (k : ℕ) : Prop :=
  ∃ S z b, reads C S z b ∧ total S z b = k

def ambiguous (C : Family m n) : Prop :=
  ∃ k l, possible C k ∧ possible C l ∧ k ≠ l

variable {C : Family m n} {S : Finset (Fin n)} {z b : Bits m}

theorem binary (h : reads C S z b) (i : Fin m) :
    (z i = 0 ∧ b i = 1) ∨ (z i = 1 ∧ b i = 0) := by
  have := (h i).1
  omega

theorem step (h : reads C S z b) (i : Fin m) : z (next i) = z i := by
  obtain ⟨h₁,h₂,_⟩ := h i
  omega

/-- Induction along the adjacent edges from zero visits every index. -/
theorem propagate (hm : 0 < m) (h : reads C S z b) (i : Fin m) :
    z i = z ⟨0,hm⟩ := by
  rcases i with ⟨i,hi⟩
  induction i with
  | zero => rfl
  | succ i ih =>
    have hlt : i < m := Nat.lt_of_succ_lt hi
    have he : next (⟨i,hlt⟩ : Fin m) = ⟨i+1,hi⟩ :=
      Fin.ext (Nat.mod_eq_of_lt hi)
    exact (he ▸ step h ⟨i,hlt⟩ : z ⟨i+1,hi⟩ = z ⟨i,hlt⟩).trans (ih hlt)

/-- Double count incidences, once by element and once by selected index. -/
theorem incidence_count (ht : triples C) (S : Finset (Fin n)) :
    ∑ i, degree C S i = 3 * S.card := by
  calc
    _ = ∑ i : Fin m, ∑ j ∈ S, if i ∈ C j then 1 else 0 := by
      simp only [degree, Finset.card_filter]
    _ = ∑ j ∈ S, (C j).card := by
      rw [Finset.sum_comm]
      simp
    _ = 3 * S.card := by
      simp [ht _, Nat.mul_comm]

theorem cover_size (hm : m = 3*q) (ht : triples C) (hc : exactCover C S) :
    S.card = q := by
  have hh := incidence_count ht S
  simp [hc _] at hh
  omega

theorem total_count (h : reads C S z b) : total S z b = m + S.card := by
  simp [total, fun i => (h i).1]

theorem baseline (C : Family m n) :
    reads C ∅ (fun _ => 1) (fun _ => 0) := by
  simp [reads, degree]

theorem active (hc : exactCover C S) :
    reads C S (fun _ => 0) (fun _ => 1) := by
  intro i
  simp [hc i]

/-- These are all histories producing the prescribed three counters. -/
theorem classify (hm : 0 < m) (ht : triples C) :
    reads C S z b ↔
      (S = ∅ ∧ z = (fun _ => 1) ∧ b = (fun _ => 0)) ∨
      (exactCover C S ∧ z = (fun _ => 0) ∧ b = (fun _ => 1)) := by
  constructor
  · intro h
    rcases binary h ⟨0,hm⟩ with ⟨h₀,_⟩ | ⟨h₁,_⟩
    · have hz (i : Fin m) : z i = 0 := (propagate hm h i).trans h₀
      right
      refine ⟨fun i => ?_, funext hz, funext fun i => ?_⟩
      · simpa only [hz, zero_add] using (h i).2.2
      · simpa only [hz, zero_add] using (h i).1
    · have hz (i : Fin m) : z i = 1 := (propagate hm h i).trans h₁
      have hd (i : Fin m) : degree C S i = 0 := by
        have := (h i).2.2
        rw [hz] at this
        omega
      have hs := incidence_count ht S
      simp only [hd, Finset.sum_const_zero] at hs
      left
      refine ⟨Finset.card_eq_zero.mp (by omega), funext hz, funext fun i => ?_⟩
      have := (h i).1
      rw [hz] at this
      omega
  · rintro (⟨rfl,rfl,rfl⟩ | ⟨hc,rfl,rfl⟩)
    · exact baseline C
    · exact active hc

theorem baseline_possible (C : Family m n) : possible C m := by
  refine ⟨∅, (fun _ => 1), (fun _ => 0), baseline C, ?_⟩
  rw [total_count (baseline C), Finset.card_empty, Nat.add_zero]

/-- The measured counters determine a two-point candidate spectrum.
The second value occurs exactly when an exact cover exists. -/
theorem spectrum (hm : 0 < m) (hmq : m = 3*q) (ht : triples C) (k : ℕ) :
    possible C k ↔ k = m ∨ (k = 4*q ∧ ∃ S, exactCover C S) := by
  constructor
  · rintro ⟨S,z,b,h,rfl⟩
    rw [total_count h]
    rcases (classify hm ht).mp h with ⟨rfl,_,_⟩ | ⟨hc,_,_⟩
    · left
      simp
    · right
      rw [cover_size hmq ht hc]
      exact ⟨by omega, S, hc⟩
  · rintro (rfl | ⟨rfl,S,hc⟩)
    · exact baseline_possible C
    · refine ⟨S, (fun _ => 0), (fun _ => 1), active hc, ?_⟩
      rw [total_count (active hc), cover_size hmq ht hc]
      omega

theorem second_possible (hm : 0 < m) (hmq : m = 3*q) (ht : triples C) :
    possible C (4*q) ↔ ∃ S, exactCover C S := by
  rw [spectrum hm hmq ht]
  simp [show 4*q ≠ m by omega]

theorem ambiguity_iff (hm : 0 < m) (hmq : m = 3*q) (ht : triples C) :
    ambiguous C ↔ ∃ S, exactCover C S := by
  constructor
  · rintro ⟨k,l,hk,hl,hne⟩
    rcases (spectrum hm hmq ht k).mp hk with rfl | h
    · rcases (spectrum hm hmq ht l).mp hl with rfl | h
      · exact (hne rfl).elim
      · exact h.2
    · exact h.2
  · intro hc
    exact ⟨m, 4*q, baseline_possible C, (second_possible hm hmq ht).mpr hc, by omega⟩

#print axioms binary
#print axioms step
#print axioms propagate
#print axioms incidence_count
#print axioms cover_size
#print axioms total_count
#print axioms baseline
#print axioms active
#print axioms classify
#print axioms baseline_possible
#print axioms spectrum
#print axioms second_possible
#print axioms ambiguity_iff

end GravityCover
