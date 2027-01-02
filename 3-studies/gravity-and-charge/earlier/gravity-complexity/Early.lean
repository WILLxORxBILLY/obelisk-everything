import ThreePorts

/-!
# Recovering the earlier count from final three-port sums

All packets have unit weight. The z and c packets arrive before a quiet
interval. The b packets and the chosen original triples arrive afterwards.
Only final unit counters are given. The signal and speed formulas below
are declared rational functions of the count.
-/

set_option autoImplicit false
namespace GravityEarly
open GravityCover
open GravityThreePorts (observed)

variable {q n : ℕ}

def early (z : Bits (3*q)) (c : Bits q) : ℕ :=
  (∑ i, z i) + ∑ j, c j

def attainable (C : Family (3*q) n) (k : ℕ) : Prop :=
  ∃ S z b c, observed C S z b c ∧ early z c = k

variable {C : Family (3*q) n} {S : Finset (Fin n)} {z b : Bits (3*q)} {c : Bits q}

theorem baseline_count :
    early (q := q) (fun _ => 1) (fun _ => 1) = 4*q := by
  simp only [early, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    nsmul_eq_mul, Nat.cast_id, mul_one]
  omega

theorem cover_count :
    early (q := q) (fun _ => 0) (fun _ => 0) = 0 := by
  simp [early]

/-- There is always a history with 4q early firings. The only other
possibility is zero, precisely when the family has an exact cover. -/
theorem spectrum (hq : 0 < q) (ht : triples C) (k : ℕ) :
    attainable C k ↔ k = 4*q ∨ (k = 0 ∧ ∃ S, exactCover C S) := by
  constructor
  · rintro ⟨S,z,b,c,h,rfl⟩
    rcases (GravityThreePorts.classify hq ht).mp h with
        ⟨rfl,rfl,rfl,rfl⟩ | ⟨hc,rfl,rfl,rfl⟩
    · exact Or.inl baseline_count
    · exact Or.inr ⟨cover_count,S,hc⟩
  · rintro (rfl | ⟨rfl,S,hc⟩)
    · exact ⟨∅, fun _ => 1, fun _ => 0, fun _ => 1,
        ⟨baseline C, fun _ _ => rfl⟩, baseline_count⟩
    · exact ⟨S, fun _ => 0, fun _ => 1, fun _ => 0,
        ⟨active hc, fun _ _ => rfl⟩, cover_count⟩

theorem unavoidable_iff (hq : 0 < q) (ht : triples C) :
    (∀ k, attainable C k → 0 < k) ↔ ¬ ∃ S, exactCover C S := by
  constructor
  · intro force cover
    have := force 0 ((spectrum hq ht 0).mpr (Or.inr ⟨rfl,cover⟩))
    omega
  · intro noCover k h
    rcases (spectrum hq ht k).mp h with rfl | ⟨_, hc⟩
    · omega
    · exact (noCover hc).elim

/-- Reading any one c bit suffices even if several covers are possible. -/
theorem one_bit (hq : 0 < q) (ht : triples C) (h : observed C S z b c) (j : Fin q) :
    early z c = 4*q*c j := by
  rcases (GravityThreePorts.classify hq ht).mp h with
      ⟨rfl,rfl,rfl,rfl⟩ | ⟨_,rfl,rfl,rfl⟩
  · rw [baseline_count, mul_one]
  · rw [cover_count, mul_zero]

theorem final_count (hq : 0 < q) (ht : triples C) (h : observed C S z b c) :
    total S z b + (∑ j, c j) = 4*q := by
  exact ((GravityThreePorts.spectrum hq ht _ ((total S z b : ℤ) - ↑(∑ j, c j))).mp
    ⟨S,z,b,c,h,rfl,rfl⟩).1

def signal (q k : ℕ) : ℚ := (k : ℚ) / (6*q : ℕ)
def speed (u : ℚ) : ℚ := (1-u)/(1+u)

theorem normalized (hq : 0 < q) :
    signal q (4*q) = 2/3 ∧ signal q 0 = 0 := by
  have h : (q : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr hq.ne'
  unfold signal
  push_cast
  constructor
  · field_simp
    ring
  · simp

theorem predictions (hq : 0 < q) (ht : triples C) (u v : ℚ) :
    (∃ k, attainable C k ∧ signal q k = u ∧ speed u = v) ↔
      (u = 2/3 ∧ v = 1/5) ∨ (u = 0 ∧ v = 1 ∧ ∃ S, exactCover C S) := by
  have h₁ : speed (2/3) = 1/5 := by unfold speed; norm_num
  have h₀ : speed 0 = 1 := by simp [speed]
  obtain ⟨hs, hz⟩ := normalized hq
  constructor
  · rintro ⟨k,h,rfl,rfl⟩
    rcases (spectrum hq ht k).mp h with rfl | ⟨rfl,hc⟩
    · exact Or.inl ⟨hs, by rw [hs, h₁]⟩
    · exact Or.inr ⟨hz, by rw [hz, h₀], hc⟩
  · rintro (⟨rfl,rfl⟩ | ⟨rfl,rfl,hc⟩)
    · exact ⟨4*q, (spectrum hq ht _).mpr (Or.inl rfl), hs, h₁⟩
    · exact ⟨0, (spectrum hq ht _).mpr (Or.inr ⟨rfl,hc⟩), hz, h₀⟩

#print axioms baseline_count
#print axioms cover_count
#print axioms spectrum
#print axioms unavoidable_iff
#print axioms one_bit
#print axioms final_count
#print axioms normalized
#print axioms predictions

end GravityEarly
