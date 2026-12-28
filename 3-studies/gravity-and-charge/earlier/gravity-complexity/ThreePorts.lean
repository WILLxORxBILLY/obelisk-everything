import Cover
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Three incidences per packet, with one negative packet per block available

All original sources have mark +1. Each new source cⱼ has mark −1 and
participates in three separate counters, one per element of block j.
The original exact cover family need not be tripartite for the count
theorem. The optional coloring of the original triples requires that
additional assumption.
-/

set_option autoImplicit false
namespace GravityThreePorts
open GravityCover

variable {q n : ℕ}

def idx (j : Fin q) (l : Fin 3) : Fin (3*q) := ⟨3*j.val + l.val, by omega⟩

def observed (C : Family (3*q) n) (S : Finset (Fin n)) (z b : Bits (3*q)) (c : Bits q) : Prop :=
  reads C S z b ∧ ∀ (j : Fin q) (l : Fin 3), b (idx j l) + c j = 1

def outcome (C : Family (3*q) n) (k : ℕ) (net : ℤ) : Prop :=
  ∃ S z b c, observed C S z b c ∧
    total S z b + (∑ j, c j) = k ∧ (total S z b : ℤ) - ↑(∑ j, c j) = net

variable {C : Family (3*q) n} {S : Finset (Fin n)} {z b : Bits (3*q)} {c : Bits q}

theorem classify (hq : 0 < q) (ht : triples C) :
    observed C S z b c ↔
      (S = ∅ ∧ z = (fun _ => 1) ∧ b = (fun _ => 0) ∧ c = (fun _ => 1)) ∨
      (exactCover C S ∧ z = (fun _ => 0) ∧ b = (fun _ => 1) ∧ c = (fun _ => 0)) := by
  rw [observed, GravityCover.classify (by omega) ht]
  constructor
  · rintro ⟨(⟨rfl,rfl,rfl⟩ | ⟨hc,rfl,rfl⟩), h⟩
    · exact Or.inl ⟨rfl, rfl, rfl, funext fun j => by simpa using h j 0⟩
    · exact Or.inr ⟨hc, rfl, rfl, funext fun j => by simpa using h j 0⟩
  · rintro (⟨rfl,rfl,rfl,rfl⟩ | ⟨hc,rfl,rfl,rfl⟩)
    · exact ⟨Or.inl ⟨rfl,rfl,rfl⟩, fun _ _ => rfl⟩
    · exact ⟨Or.inr ⟨hc,rfl,rfl⟩, fun _ _ => rfl⟩

theorem spectrum (hq : 0 < q) (ht : triples C) (k : ℕ) (net : ℤ) :
    outcome C k net ↔ k = 4*q ∧
      (net = 2*(q : ℤ) ∨ (net = 4*(q : ℤ) ∧ ∃ S, exactCover C S)) := by
  constructor
  · rintro ⟨S,z,b,c,h,rfl,rfl⟩
    rw [total_count h.1]
    rcases (classify hq ht).mp h with ⟨rfl,rfl,rfl,rfl⟩ | ⟨hc,rfl,rfl,rfl⟩
    · simp only [Finset.card_empty, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
        nsmul_eq_mul, Nat.cast_id, mul_one]
      exact ⟨by omega, Or.inl (by omega)⟩
    · rw [cover_size (q := q) rfl ht hc, Finset.sum_const_zero]
      exact ⟨by omega, Or.inr ⟨by omega, S, hc⟩⟩
  · rintro ⟨rfl,(rfl | ⟨rfl,S,hc⟩)⟩
    · refine ⟨∅, fun _ => 1, fun _ => 0, fun _ => 1,
        ⟨baseline C, fun _ _ => rfl⟩, ?_⟩
      rw [total_count (baseline C)]
      simp only [Finset.card_empty, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
        nsmul_eq_mul, Nat.cast_id, mul_one]
      omega
    · refine ⟨S, fun _ => 0, fun _ => 1, fun _ => 0, ⟨active hc, fun _ _ => rfl⟩, ?_⟩
      rw [total_count (active hc), cover_size (q := q) rfl ht hc, Finset.sum_const_zero]
      omega

def signal (N k : ℕ) (net : ℤ) : ℚ :=
  (k : ℚ) / N - (net : ℚ)^2 / (N : ℚ)^2

theorem values (hq : 0 < q) :
    signal (12*q) (4*q) (2*(q : ℤ)) = 11/36 ∧
    signal (12*q) (4*q) (4*(q : ℤ)) = 2/9 := by
  have h : (q : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr hq.ne'
  unfold signal
  push_cast
  constructor <;> field_simp <;> ring

theorem signal_spectrum (hq : 0 < q) (ht : triples C) (u : ℚ) :
    (∃ k net, outcome C k net ∧ signal (12*q) k net = u) ↔
      u = 11/36 ∨ (u = 2/9 ∧ ∃ S, exactCover C S) := by
  simp only [spectrum hq ht]
  constructor
  · rintro ⟨k,net,⟨rfl,(rfl | ⟨rfl,hc⟩)⟩,rfl⟩
    · exact Or.inl (values hq).1
    · exact Or.inr ⟨(values hq).2, hc⟩
  · rintro (rfl | ⟨rfl,hc⟩)
    · exact ⟨_,_,⟨rfl,Or.inl rfl⟩,(values hq).1⟩
    · exact ⟨_,_,⟨rfl,Or.inr ⟨rfl,hc⟩⟩,(values hq).2⟩

/-- Colors for E, R, S, T counters. -/
def E (i : Fin (3*q)) := i.val % 3
def R (i : Fin (3*q)) := (i.val+1) % 3
def Scol (i : Fin (3*q)) := i.val % 3
def T (i : Fin (3*q)) := (i.val+2) % 3

def distinct (a b c : ℕ) : Prop := a ≠ b ∧ b ≠ c ∧ a ≠ c

theorem b_colors (i : Fin (3*q)) : distinct (R i) (Scol i) (T i) := by
  unfold distinct R Scol T
  omega

theorem c_colors (j : Fin q) :
    distinct (T (idx j 0)) (T (idx j 1)) (T (idx j 2)) := by
  simp only [distinct, T, idx, Fin.val_zero, Fin.val_one]
  omega

theorem z_colors (i : Fin (3*q)) :
    distinct (E (GravityCover.next i)) (R (GravityCover.next i)) (Scol i) := by
  unfold distinct E R Scol
  have h : (GravityCover.next i).val = (i.val+1) % (3*q) := rfl
  rw [h]
  by_cases hi : i.val+1 < 3*q
  · rw [Nat.mod_eq_of_lt hi]
    omega
  · rw [show i.val+1 = 3*q by omega, Nat.mod_self]
    omega

#print axioms classify
#print axioms spectrum
#print axioms values
#print axioms signal_spectrum
#print axioms b_colors
#print axioms c_colors
#print axioms z_colors

end GravityThreePorts
