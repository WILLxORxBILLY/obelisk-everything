import Crossing

/-!
Packing bound on an arbitrary sign-record fibre. Its second and fourth
moments are those of the fair walk, after centering at ANY one of its
words by coordinate sign flips. No linearity of the record is assumed.
The implication from the loss test to these moments is in Connector.lean.
-/
set_option autoImplicit false
namespace PacketSupport
open Finset

abbrev Word (k : ℕ) := Fin k → Bool

def corr {k : ℕ} (x y : Word k) : ℤ :=
  k - 2 * (univ.filter fun i => x i ≠ y i).card

@[simp] theorem self {k : ℕ} (x : Word k) : corr x x = k := by simp [corr]

structure Tested {k : ℕ} (s : Finset (Word k)) : Prop where
  two : ∀ x ∈ s, ∑ y ∈ s, corr x y ^ 2 = (s.card : ℤ)*k
  four : ∀ x ∈ s, ∑ y ∈ s, corr x y ^ 4 = (s.card : ℤ)*(3*(k:ℤ)^2-2*k)

/-- Any nonnegative test of this form bounds each fibre independently. -/
theorem bound {k : ℕ} {s : Finset (Word k)} (hs : Tested s) (hne : s.Nonempty)
    (a b : ℤ) (test : ∀ d : ℕ, 0 ≤ (((k:ℤ)-2*d)^2-a) * (((k:ℤ)-2*d)^2-b)) :
    ((k:ℤ)^2-a)*(k^2-b) ≤ (s.card:ℤ)*(3*(k:ℤ)^2-2*k-(a+b)*k+a*b) := by
  obtain ⟨x,hx⟩ := hne
  let F (y : Word k) := (corr x y^2-a)*(corr x y^2-b)
  have hf (y : Word k) (_ : y ∈ s) : 0 ≤ F y := test _
  have h := single_le_sum hf hx
  calc
    _ = F x := by simp [F]
    _ ≤ ∑ y ∈ s, F y := h
    _ = ∑ y ∈ s, (corr x y^4 - (a+b)*corr x y^2 + a*b) := by
      apply sum_congr rfl
      intro i _
      unfold F
      ring
    _ = _ := by
      rw [sum_add_distrib, sum_sub_distrib, ← mul_sum, hs.two x hx, hs.four x hx,
        sum_const, nsmul_eq_mul]
      ring

private theorem gap {u a b : ℤ} (split : u ≤ a ∨ b ≤ u) (ab : a ≤ b) :
    0 ≤ (u-a)*(u-b) := by
  rcases split with l|r
  · exact mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  · exact mul_nonneg (by omega) (by omega)

theorem four {s : Finset (Word 4)} (hs : Tested s) (hne : s.Nonempty) :
    8 ≤ s.card := by
  have h := bound hs hne 0 4 (by
    intro d
    apply gap _ (by decide)
    rcases (show (4:ℤ)-2*d ≤ -2 ∨ (4:ℤ)-2*d = 0 ∨ 2 ≤ (4:ℤ)-2*d by omega) with l|z|r
    · right; push_cast; nlinarith
    · left; push_cast; rw [z]; decide
    · right; push_cast; nlinarith)
  norm_num at h
  omega

theorem eight {s : Finset (Word 8)} (hs : Tested s) (hne : s.Nonempty) :
    36 ≤ s.card := by
  have h := bound hs hne 4 16 (by
    intro d
    apply gap _ (by decide)
    push_cast
    rcases (show (8:ℤ)-2*d ≤ -4 ∨
        (-2 ≤ (8:ℤ)-2*d ∧ (8:ℤ)-2*d ≤ 2) ∨ 4 ≤ (8:ℤ)-2*d by omega) with l|⟨u,v⟩|r
    · right; nlinarith
    · left; nlinarith
    · right; nlinarith)
  norm_num at h
  omega

theorem nine {s : Finset (Word 9)} (hs : Tested s) (hne : s.Nonempty) :
    40 ≤ s.card := by
  have h := bound hs hne 1 9 (by
    intro d
    apply gap _ (by decide)
    push_cast
    rcases (show (9:ℤ)-2*d ≤ -3 ∨
        (-1 ≤ (9:ℤ)-2*d ∧ (9:ℤ)-2*d ≤ 1) ∨ 3 ≤ (9:ℤ)-2*d by omega) with l|⟨u,v⟩|r
    · right; nlinarith
    · left; nlinarith
    · right; nlinarith)
  norm_num at h
  omega

theorem twelve {s : Finset (Word 12)} (hs : Tested s) (hne : s.Nonempty) :
    78 ≤ s.card := by
  have h := bound hs hne 4 16 (by
    intro d
    apply gap _ (by decide)
    push_cast
    rcases (show (12:ℤ)-2*d ≤ -4 ∨
        (-2 ≤ (12:ℤ)-2*d ∧ (12:ℤ)-2*d ≤ 2) ∨ 4 ≤ (12:ℤ)-2*d by omega) with l|⟨u,v⟩|r
    · right; nlinarith
    · left; nlinarith
    · right; nlinarith)
  norm_num at h
  omega

variable {R : Type} [DecidableEq R]
def AllTested {k : ℕ} (r : Word k → R) :=
  ∀ v, Tested (univ.filter fun x => r x = v)

theorem packing {k m : ℕ} {r : Word k → R} (ht : AllTested r)
    (small : ∀ {s : Finset (Word k)}, Tested s → s.Nonempty → m ≤ s.card) :
    (univ.image r).card * m ≤ 2^k := by
  have ht' : ∀ v ∈ univ.image r, m ≤ (univ.filter fun x => r x = v).card := by
    intro v hv
    obtain ⟨x,hx,rfl⟩ := mem_image.mp hv
    exact small (ht _) ⟨x, mem_filter.mpr ⟨hx,rfl⟩⟩
  have h := sum_le_sum ht'
  rw [← card_eq_sum_card_image, sum_const_nat (m:=m) (by intros; rfl)] at h
  simpa [Word, Fintype.card_fun] using h

/-- Combine the packing obstruction with the previous integer shell theorem.
    Only the baseline can be pivotal. Its contexts are sign classes. -/
theorem minBlocks {q M A F : ℕ} (r : Word (4*q) → R)
    (hq : 0 < q) (ht : AllTested r) (hf : F ≤ (univ.image r).card)
    (mp : 0 < M) (fp : 0 < F) (par : M % 2 = (A + F) % 2)
    (shell : Counted.Shell M A F) : 3 ≤ q := by
  have hd := Counted.eight_dvd mp fp par shell
  have low := Nat.le_of_dvd fp hd
  by_contra! hq'
  rcases (show q = 1 ∨ q = 2 by omega) with h|h
  · subst q
    have h := packing ht four
    norm_num at h
    omega
  · subst q
    have h := packing ht eight
    norm_num at h
    omega

theorem exactlyEight {M A F : ℕ} (r : Word 9 → R)
    (ht : AllTested r) (hf : F = (univ.image r).card)
    (mp : 0 < M) (fp : 0 < F) (par : M % 2 = (A + F) % 2)
    (shell : Counted.Shell M A F) : F = 8 := by
  have hd := Counted.eight_dvd mp fp par shell
  have h := packing ht nine
  rw [← hf] at h
  norm_num at h
  omega

private def iter (n : ℕ) : ℕ → ℕ
  | 0 => 512
  | k+1 => let z := iter n k; (z+n/z)/2

private def score (m a : ℕ) := 3*(a^2 + 8*m)^2
private def root (m : ℕ) := iter (iter (512*m^3/3) 12 - 8*m) 10

-- Each entry is checked by exact inequalities, independent of how the guess was found.
set_option maxRecDepth 6000 in
set_option maxHeartbeats 4000000 in
private theorem bracket : ∀ i : Fin 44, let m := i.val+295
    score m (root m) < 512*m^3 ∧ 512*m^3 < score m (root m+1) := by
  decide +kernel

private theorem mono (m a b : ℕ) (h : a ≤ b) : score m a ≤ score m b :=
  Nat.mul_le_mul_left 3 (Nat.pow_le_pow_left
    (Nat.add_le_add_right (Nat.pow_le_pow_left h 2) _) 2)

/-- No assumption of pivotality on the baseline. All 286 flat histories have
    one context each, and a switch acting only on early words is inert there.
    M counts contexts once, A is the unsigned imbalance, B the minority count. -/
theorem forced {M A F B : ℕ} (r : Word 12 → R) (p : R → Bool)
    (ht : AllTested r)
    (total : M = 286 + (univ.image r).card)
    (switch : F = ((univ.image r).filter fun i => p i = true).card)
    (partition : M = A + 2*B + F) (fp : 0 < F)
    (cap : 64*F ≤ 3*M) (shell : Counted.Shell M A F) :
    M = 294 ∧ F = 8 ∧ A = 252 ∧ B = 17 ∧
    (univ.image r).card = 8 ∧ ∀ x, p (r x) = true := by
  have h := packing ht twelve
  norm_num at h
  have mp : 0 < M := by omega
  have par : M % 2 = (A + F) % 2 := by omega
  have hd := Counted.eight_dvd mp fp par shell
  have hl := Counted.minimum mp fp par shell cap
  have hf : F = 8 := by omega
  rw [hf] at shell
  change score M A = 512*M^3 at shell
  have hm : M = 294 := by
    by_contra hn
    obtain ⟨i,hi⟩ : ∃ i : Fin 44, i.val + 295 = M := ⟨⟨M-295,by omega⟩,by simp; omega⟩
    have hb := bracket i
    simp only [hi] at hb
    rcases (show A ≤ root M ∨ root M+1 ≤ A by omega) with s|s
    · have := mono M _ _ s
      omega
    · have := mono M _ _ s
      omega
  rw [hm] at shell
  have ha : A = 252 := by
    by_contra ne
    rcases (show A ≤ 251 ∨ 253 ≤ A by omega) with s|s
    · have := mono 294 _ _ s
      have : score 294 251 < 512*294^3 := by decide
      omega
    · have := mono 294 _ _ s
      have : 512*294^3 < score 294 253 := by decide
      omega
  have all := eq_of_subset_of_card_le
    (filter_subset (fun i => p i = true) (univ.image r)) (by omega)
  refine ⟨hm, hf, ha, by omega, by omega, ?_⟩
  intro x
  have mem : r x ∈ univ.image r := mem_image_of_mem r (mem_univ x)
  rw [← all] at mem
  exact (mem_filter.mp mem).2

#print axioms forced
#print axioms twelve
#print axioms bound
#print axioms four
#print axioms eight
#print axioms nine
#print axioms packing
#print axioms minBlocks
#print axioms exactlyEight
end PacketSupport
