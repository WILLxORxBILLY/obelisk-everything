import Bridge


/-! Finite counted experiments. M = number of contexts, A = absolute
difference of the forced counts, F = number of free contexts. Each has
one hidden conditionally fair bit and both answers are read exactly.
No assumption on the Boolean complexity or the number of packet covers. -/
namespace Counted

def Shell (M A F : ℕ) : Prop :=
  3 * (A^2 + F*M)^2 = 64*F*M^3

private theorem oddCancel (x : ℕ) (hx : x % 2 = 1) : Nat.Coprime 2 x := by
  unfold Nat.Coprime
  rw [Nat.gcd_rec, hx]
  decide

private theorem oddSq (x : ℕ) (hx : x % 2 = 1) : x^2 % 8 = 1 := by
  rw [Nat.pow_mod]
  have h : x % 8 = 1 ∨ x % 8 = 3 ∨ x % 8 = 5 ∨ x % 8 = 7 := by omega
  rcases h with h|h|h|h <;> rw [h]

-- Remove common factors 2 from the rational slope. No unique factorization needed.
private theorem slope (M A F : ℕ) (par : M % 2 = (A + F) % 2)
    (a b : ℕ) (bp : 0 < b)
    (p : (a^2+3*b^2)*A = 8*a*b*M)
    (q : (a^2+3*b^2)^2*F = 192*b^4*M) : 8 ∣ F := by
  induction b using Nat.strong_induction_on generalizing a with
  | ind b ih =>
    by_cases he : a % 2 = 0 ∧ b % 2 = 0
    · obtain ⟨u,hu⟩ : ∃ u, a = 2*u := ⟨a/2, by omega⟩
      obtain ⟨v,hv⟩ : ∃ v, b = 2*v := ⟨b/2, by omega⟩
      subst a b
      apply ih v (by omega) u (by omega)
      · nlinarith only [p]
      · nlinarith only [q]
    by_cases ho : a % 2 = 1 ∧ b % 2 = 1
    · have hr : (a^2 + 3*b^2) % 8 = 4 := by
        have := oddSq a ho.1
        have := oddSq b ho.2
        omega
      obtain ⟨s,hs,hs'⟩ : ∃ s, a^2+3*b^2 = 4*s ∧ s % 2 = 1 :=
        ⟨(a^2+3*b^2)/4, by omega, by omega⟩
      rw [hs] at p q
      have ac : 2 ∣ A :=
        (oddCancel s hs').dvd_of_dvd_mul_left ⟨a*b*M, by nlinarith only [p]⟩
      have e : s^2*F = 12*b^4*M := by nlinarith only [q]
      have fc : 2 ∣ F := ((oddCancel s hs').pow_right 2).dvd_of_dvd_mul_left
        ⟨6*b^4*M, by rw [e]; ring⟩
      obtain ⟨r,hr⟩ : 2 ∣ M := by omega
      exact (((oddCancel s hs').pow_left 3).pow_right 2).dvd_of_dvd_mul_left
        ⟨3*b^4*r, by rw [e,hr]; ring⟩
    · have h : (a^2+3*b^2)%2 = 1 := by
        rw [Nat.add_mod, Nat.mul_mod 3, Nat.pow_mod, Nat.pow_mod b]
        rcases (show a%2=0 ∨ a%2=1 by omega) with ha|ha <;>
          rcases (show b%2=0 ∨ b%2=1 by omega) with hb|hb <;>
          first | omega | (rw [ha,hb])
      exact (((oddCancel _ h).pow_left 3).pow_right 2).dvd_of_dvd_mul_left
        ⟨24*b^4*M, by rw [q]; ring⟩

theorem eight_dvd {M A F : ℕ} (mp : 0 < M) (fp : 0 < F)
    (par : M % 2 = (A + F) % 2) (h : Shell M A F) : 8 ∣ F := by
  let P := A^2+F*M
  have pp : 0 < P := Nat.add_pos_right _ (Nat.mul_pos fp mp)
  have e : (8*A*M)^2 + 3*P^2 = 64*M^2*P := by
    change 3 * P^2 = 64*F*M^3 at h
    rw [h]
    unfold P
    ring
  apply slope M A F par (8*A*M) P pp
  · rw [e]; ring
  · rw [e]
    change 3 * P^2 = 64*F*M^3 at h
    calc
      _ = 64*P^2*M*(64*F*M^3) := by ring
      _ = _ := by rw [← h]; ring

open GravityCover GravityThreePorts
/-- Every curved history of the actual counters is the very same baseline. -/
theorem curved_unique {q n : ℕ} {C : Family (3*q) n} (hq : 0 < q) (ht : triples C)
    {S : Finset (Fin n)} {z b : Bits (3*q)} {c : Bits q}
    (h : observed C S z b c) (j : Fin q) (hc : c j = 1) :
    S = ∅ ∧ z = (fun _ => 1) ∧ b = (fun _ => 0) ∧ c = (fun _ => 1) := by
  rcases (GravityThreePorts.classify hq ht).mp h with H|⟨_,_,_,H⟩
  · exact H
  · simp [H] at hc

theorem uniform_obstruction {M A : ℕ} (mp : 0 < M)
    (par : M % 2 = (A + 1) % 2) : ¬ Shell M A 1 := by
  intro h
  have := eight_dvd mp (by decide) par h
  omega

-- After divisibility and the cap, the only candidate below 294 is F=8.
-- Newton supplies integer guesses only. Strict bracketing is checked in the kernel.
private def guess (n : ℕ) : ℕ → ℕ
  | 0 => 131072
  | k+1 => let x := guess n k; (x + n/x)/2

private def candidate (m : ℕ) := guess (guess (512*m^3/3) 8 - 8*m) 18
private def score (m a : ℕ) := 3*(a^2+8*m)^2

set_option maxRecDepth 6000 in
set_option maxHeartbeats 4000000 in
private theorem small : ∀ i : Fin 123, let m := i.val+171
    score m (candidate m) < 512*m^3 ∧ 512*m^3 < score m (candidate m+1) := by
  decide +kernel

private theorem mono (M a b : ℕ) (h : a ≤ b) : score M a ≤ score M b := by
  exact Nat.mul_le_mul_left 3 (Nat.pow_le_pow_left
    (Nat.add_le_add_right (Nat.pow_le_pow_left h 2) _) 2)

theorem minimum {M A F : ℕ} (mp : 0 < M) (fp : 0 < F)
    (par : M % 2 = (A + F) % 2) (h : Shell M A F)
    (cap : 64*F ≤ 3*M) : 294 ≤ M := by
  by_contra! hm
  have := eight_dvd mp fp par h
  have f : F = 8 := by omega
  subst F
  obtain ⟨i,hi⟩ : ∃ i : Fin 123, i.val+171 = M := ⟨⟨M-171, by omega⟩, by simp; omega⟩
  have hs := small i
  simp only [hi] at hs
  change score M A = 512*M^3 at h
  rcases (show A ≤ candidate M ∨ candidate M+1 ≤ A by omega) with u|u
  · have := mono M _ _ u
    omega
  · have := mono M _ _ u
    omega

theorem witness : Shell (269 + 17 + 8) (269 - 17) 8 ∧ 64*8 ≤ 3*294 := by
  unfold Shell
  decide
/-- Sharp packet extension obstruction using the archived history predicate.
The tag disambiguates repetitions of one packet history. Pivotality is an
explicit premise. No assumption that the counters supply it. -/
theorem packet_extension {q n M F A L : ℕ} {C : Family (3*q) n}
    (hq : 0 < q) (ht : triples C)
    (S : Fin M → Finset (Fin n)) (z b : Fin M → Bits (3*q))
    (c : Fin M → Bits q) (tag : Fin M → Fin L)
    (obs : ∀ i, observed C (S i) (z i) (b i) (c i))
    (inj : ∀ i j, S i = S j → z i = z j → b i = b j → c i = c j → tag i = tag j → i = j)
    (j : Fin q) (ans : Fin M → Bool → Bool)
    (wire : ∀ i, ans i false ≠ ans i true ↔ c i j = 1)
    (count : F = (Finset.univ.filter fun i => ans i false ≠ ans i true).card)
    (mp : 0 < M) (fp : 0 < F)
    (partition : ∃ t, M = A + 2*t + F)
    (h : Shell M A F) (cap : A^2+F*M ≤ M^2) :
    8 ∣ F ∧ 8 ≤ L ∧ 294 ≤ M := by
  have par : M % 2 = (A + F) % 2 := by obtain ⟨t,ht'⟩ := partition; omega
  have hf := eight_dvd mp fp par h
  have fl : F ≤ L := by
    rw [count, ← Fintype.card_fin L, ← Finset.card_univ]
    apply Finset.card_le_card_of_injOn tag (by intro i hi; simp)
    intro u hu v hv ht'
    obtain ⟨us,uz,ub,uc⟩ := curved_unique hq ht (obs u) j
      ((wire u).mp (Finset.mem_filter.mp hu).2)
    obtain ⟨vs,vz,vb,vc⟩ := curved_unique hq ht (obs v) j
      ((wire v).mp (Finset.mem_filter.mp hv).2)
    exact inj u v (us.trans vs.symm) (uz.trans vz.symm) (ub.trans vb.symm)
      (uc.trans vc.symm) ht'
  refine ⟨hf, le_trans (Nat.le_of_dvd fp hf) fl, minimum mp fp par h ?_⟩
  apply Nat.le_of_mul_le_mul_right _ (show 0 < M^3 from Nat.pow_pos mp)
  change 3*(A^2+F*M)^2 = 64*F*M^3 at h
  rw [← h, show 3*M*M^3 = 3*(M^2)^2 by ring]
  exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_left cap _)

/-- Conditional contextual equality with the original calibrated packet reading. -/
theorem local_bridge {q n : ℕ} (hq : 0 < q) {C : Family (3*q) n}
    (ht : triples C) {S : Finset (Fin n)} {z b : Bits (3*q)} {c : Bits q}
    (h : observed C S z b c) (j : Fin q)
    (x : GravityProjection.Prediction 3 (6*q))
    (opt : GravityBridge.optimal x (GravityEarly.early z c)) (i : Fin (6*q))
    (u v : Bool) :
    GravityBridge.curvature x i = (if u ≠ v then (16:ℝ)/3 else 0) ↔
    (u ≠ v ↔ c j = 1) := by
  rw [GravityBridge.reading (by omega) x _ opt i, GravityEarly.one_bit hq ht h j]
  have hq' : (q : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hq.ne'
  rcases (GravityThreePorts.classify hq ht).mp h with ⟨_,_,_,rfl⟩|⟨_,_,_,rfl⟩
  · have eq : 12 * (((4*q*1:ℕ):ℝ) / (6*q:ℕ))^2 = 16/3 := by
      push_cast
      field_simp
      ring
    rw [eq]
    by_cases hne : u ≠ v <;> simp [hne]
  · by_cases hne : u ≠ v <;> simp [hne]
    norm_num

#print axioms packet_extension
#print axioms local_bridge
#print axioms eight_dvd
#print axioms curved_unique
#print axioms uniform_obstruction
#print axioms minimum
#print axioms witness
end Counted
