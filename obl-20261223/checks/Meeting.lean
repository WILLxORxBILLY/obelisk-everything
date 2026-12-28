/- Agent-written, 2026-12-26. Steps 19, 20 and 25 of DERIVATION.md, rebuilt from counting. A meeting is one joint batch
of histories: net counts f(a,b) at the four joint inputs, a for side 1, b for side 2 (Amounts.lean, TwoSides.lean).
We write (a, b, c, d) for f(0,0), f(0,1), f(1,0), f(1,1). -/
import Init
set_option autoImplicit false
namespace Meeting
abbrev Four := Int × Int × Int × Int
/-- A probe made on each side alone, then compared, on one joint batch (TwoSides.loc for a pool of one) -/
def loc (u1 u2 v1 v2 : Int) (f : Four) : Int :=
  (u1*v1*f.1 + u1*v2*f.2.1 + u2*v1*f.2.2.1 + u2*v2*f.2.2.2) * (u1*v1*f.1 + u1*v2*f.2.1 + u2*v1*f.2.2.1 + u2*v2*f.2.2.2)
/-- **What side 1 can find out alone:** its probe u, with side 2's answers counted at each of its inputs and added. This is
its own table, A1, B1, D1, as in Amounts.lean -/
def side1 (u1 u2 : Int) (f : Four) : Int := loc u1 u2 1 0 f + loc u1 u2 0 1 f
def side2 (v1 v2 : Int) (f : Four) : Int := loc 1 0 v1 v2 f + loc 0 1 v1 v2 f
def A1 (f : Four) := f.1*f.1 + f.2.1*f.2.1
def B1 (f : Four) := f.1*f.2.2.1 + f.2.1*f.2.2.2
def D1 (f : Four) := f.2.2.1*f.2.2.1 + f.2.2.2*f.2.2.2
def A2 (f : Four) := f.1*f.1 + f.2.2.1*f.2.2.1
def B2 (f : Four) := f.1*f.2.1 + f.2.2.1*f.2.2.2
def D2 (f : Four) := f.2.1*f.2.1 + f.2.2.2*f.2.2.2
theorem side1_eq (u1 u2 : Int) (f : Four) : side1 u1 u2 f = u1*u1*A1 f + 2*u1*u2*B1 f + u2*u2*D1 f := by
  obtain ⟨a, b, c, d⟩ := f; simp only [side1, loc, A1, B1, D1]; grind
theorem side2_eq (v1 v2 : Int) (f : Four) : side2 v1 v2 f = v1*v1*A2 f + 2*v1*v2*B2 f + v2*v2*D2 f := by
  obtain ⟨a, b, c, d⟩ := f; simp only [side2, loc, A2, B2, D2]; grind
/-- **The link** -/
def link (f : Four) : Int := f.1*f.2.2.2 - f.2.1*f.2.2.1
/-- **Each side's gap is the link squared, the same for both** (step 20, same_gap) -/
theorem same_gap (f : Four) : A1 f * D1 f - B1 f * B1 f = link f * link f ∧ A2 f * D2 f - B2 f * B2 f = link f * link f := by
  obtain ⟨a, b, c, d⟩ := f; simp only [A1, B1, D1, A2, B2, D2, link]; constructor <;> grind
/-- **The sphere** (step 25). Side 1's leans t, x, z, and y = 2 link: x x + y y + z z = t t -/
theorem sphere (f : Four) :
    (2*B1 f)*(2*B1 f) + (2*link f)*(2*link f) + (A1 f - D1 f)*(A1 f - D1 f) = (A1 f + D1 f)*(A1 f + D1 f) := by
  obtain ⟨a, b, c, d⟩ := f; simp only [A1, B1, D1, link]; grind
/-- **The third axis is both quarter turns at once**: y is the reading J(x)J of TwoSides.jj, on one batch -/
theorem third_is_jj (f : Four) : 2 * link f = 2 * (f.1*f.2.2.2 - f.2.1*f.2.2.1) := rfl
/-- **Neither side alone sees the sign of y** (step 25, hand_is_hidden): two batches with the same table for each side,
and opposite links -/
theorem hand_hidden : (∀ u1 u2, side1 u1 u2 (1, 0, 0, 1) = side1 u1 u2 (0, 1, 1, 0)) ∧
    (∀ v1 v2, side2 v1 v2 (1, 0, 0, 1) = side2 v1 v2 (0, 1, 1, 0)) ∧ link (1, 0, 0, 1) = 1 ∧ link (0, 1, 1, 0) = -1 := by
  refine ⟨fun u1 u2 => ?_, fun v1 v2 => ?_, rfl, rfl⟩ <;> simp only [side1, side2, loc] <;> grind
/-- Side 1's own steps that can be undone: swap its two inputs (X), or turn the sign of its second (Z) -/
def X1 (f : Four) : Four := (f.2.2.1, f.2.2.2, f.1, f.2.1)
def Z1 (f : Four) : Four := (f.1, f.2.1, -f.2.2.1, -f.2.2.2)
/-- **Sovereign** (step 20, alone_changes_nothing_there): side 1's own steps change nothing side 2 can find out, and keep the
size of the link -/
theorem sovereign (f : Four) (v1 v2 : Int) :
    side2 v1 v2 (X1 f) = side2 v1 v2 f ∧ side2 v1 v2 (Z1 f) = side2 v1 v2 f ∧
    link (X1 f) = - link f ∧ link (Z1 f) = - link f ∧ link (X1 (Z1 f)) = link f := by
  obtain ⟨a, b, c, d⟩ := f; simp only [side2, loc, X1, Z1, link]; refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> grind
/-- **Side by side: no link.** Two sides not joined: f(a,b) = u(a) v(b). Then the link is 0 (beside_no_link). And the link is
0 exactly when f(0,0) f(1,1) = f(0,1) f(1,0), with no division -/
theorem beside (u0 u1 v0 v1 : Int) : link (u0*v0, u0*v1, u1*v0, u1*v1) = 0 := by simp only [link]; grind
/-- **The meeting** (step 20, meeting_links): other across the port, b becomes other(a, b). Side 2's two inputs are swapped
where side 1 says yes. From two sides side by side, it makes the link u0 u1 (v0 v0 - v1 v1) -/
def meet (f : Four) : Four := (f.1, f.2.1, f.2.2.2, f.2.2.1)
theorem meeting_links (u0 u1 v0 v1 : Int) : link (meet (u0*v0, u0*v1, u1*v0, u1*v1)) = u0*u1*(v0*v0 - v1*v1) := by
  simp only [meet, link]; grind
/-- If side 1 is forced (u0 or u1 is 0), no link is made: its answer crosses as a plain message -/
theorem forced_message (u1 v0 v1 : Int) : link (meet (0*v0, 0*v1, u1*v0, u1*v1)) = 0 := by simp only [meet, link]; grind
/-- The same meeting twice undoes itself (across_twice) -/
theorem across_twice (f : Four) : meet (meet f) = f := rfl
/-- **Step 19: shared, and seen by neither.** The batch where the two agree: side 1's table is the plain one, with no lean
(x = z = 0), and all of t is on the third axis -/
theorem shared : A1 (1, 0, 0, 1) = 1 ∧ B1 (1, 0, 0, 1) = 0 ∧ D1 (1, 0, 0, 1) = 1 ∧ 2 * link (1, 0, 0, 1) = A1 (1, 0, 0, 1) + D1 (1, 0, 0, 1) := by
  decide
/-- **Only for one batch.** For a pool of batches the two sides' gaps need not be equal: pool (1,0,0,0) with (0,1,0,0) -/
theorem pooled_differ :
    (A1 (1,0,0,0) + A1 (0,1,0,0)) * (D1 (1,0,0,0) + D1 (0,1,0,0)) - (B1 (1,0,0,0) + B1 (0,1,0,0)) * (B1 (1,0,0,0) + B1 (0,1,0,0)) = 0 ∧
    (A2 (1,0,0,0) + A2 (0,1,0,0)) * (D2 (1,0,0,0) + D2 (0,1,0,0)) - (B2 (1,0,0,0) + B2 (0,1,0,0)) * (B2 (1,0,0,0) + B2 (0,1,0,0)) = 1 := by
  decide
/-- **No link: side by side** (no_link_beside). If the link is 0, then f, or f times a whole number not 0, is u(a) v(b) -/
theorem no_link_beside (f : Four) (h : link f = 0) :
    ∃ k u0 u1 v0 v1 : Int, k ≠ 0 ∧ (k*f.1, k*f.2.1, k*f.2.2.1, k*f.2.2.2) = (u0*v0, u0*v1, u1*v0, u1*v1) := by
  obtain ⟨a, b, c, d⟩ := f
  simp only [link] at h
  by_cases ha : a = 0
  · subst ha
    by_cases hb : b = 0
    · subst hb; exact ⟨1, 0, 1, c, d, by decide, by simp⟩
    · have hc : c = 0 := by
        have : b * c = 0 := by omega
        rcases Int.mul_eq_zero.mp this with h | h
        · exact absurd h hb
        · exact h
      subst hc; exact ⟨1, b, d, 0, 1, by decide, by simp⟩
  · refine ⟨a, a, c, a, b, ha, ?_⟩
    show (a*a, a*b, a*c, a*d) = (a*a, a*b, c*a, c*b)
    rw [Int.mul_comm c a, show c*b = a*d by rw [Int.mul_comm]; omega]
/-- **A side's own quarter turn** (J = X after Z, on side 1) turns side 1's sphere about the third axis: x and z change sign,
y stays, and side 2 sees nothing (own_turn) -/
theorem own_turn (f : Four) :
    B1 (X1 (Z1 f)) = - B1 f ∧ A1 (X1 (Z1 f)) - D1 (X1 (Z1 f)) = -(A1 f - D1 f) ∧ link (X1 (Z1 f)) = link f ∧
    A1 (X1 (Z1 f)) + D1 (X1 (Z1 f)) = A1 f + D1 f := by
  obtain ⟨a, b, c, d⟩ := f; simp only [A1, B1, D1, X1, Z1, link]; refine ⟨?_, ?_, ?_, ?_⟩ <;> grind
/-- **Step 21: one side against any number of partner cases.** A column is (f(0,j), f(1,j)) for partner case j. Side 1's
table is pooled over the columns. Its gap is the sum of the squared links of every two partner cases (gap_is_links) -/
def tA : List (Int × Int) → Int | [] => 0 | (p, _) :: l => p * p + tA l
def tB : List (Int × Int) → Int | [] => 0 | (p, q) :: l => p * q + tB l
def tD : List (Int × Int) → Int | [] => 0 | (_, q) :: l => q * q + tD l
def linksWith (p q : Int) : List (Int × Int) → Int | [] => 0 | (r, s) :: l => (p * s - q * r) * (p * s - q * r) + linksWith p q l
def links : List (Int × Int) → Int | [] => 0 | (p, q) :: l => linksWith p q l + links l
theorem linksWith_eq (p q : Int) (l : List (Int × Int)) : linksWith p q l = p * p * tD l + q * q * tA l - 2 * p * q * tB l := by
  induction l with
  | nil => simp [linksWith, tA, tB, tD]
  | cons x l ih => obtain ⟨r, s⟩ := x; simp only [linksWith, tA, tB, tD, ih]; grind
theorem gap_is_links (l : List (Int × Int)) : tA l * tD l - tB l * tB l = links l := by
  induction l with
  | nil => simp [tA, tB, tD, links]
  | cons x l ih => obtain ⟨p, q⟩ := x; simp only [tA, tB, tD, links]; rw [linksWith_eq, ← ih]; grind
theorem sq_nonneg' (x : Int) : 0 ≤ x * x := by
  rcases Int.le_total 0 x with h | h
  · exact Int.mul_nonneg h h
  · have := Int.mul_nonneg (Int.neg_nonneg_of_nonpos h) (Int.neg_nonneg_of_nonpos h); rwa [Int.neg_mul_neg] at this
theorem linksWith_nonneg (p q : Int) (l : List (Int × Int)) : 0 ≤ linksWith p q l := by
  induction l with
  | nil => simp [linksWith]
  | cons x l ih => obtain ⟨r, s⟩ := x; simp only [linksWith]; have := sq_nonneg' (p * s - q * r); omega
theorem links_nonneg (l : List (Int × Int)) : 0 ≤ links l := by
  induction l with
  | nil => simp [links]
  | cons x l ih => obtain ⟨p, q⟩ := x; simp only [links]; have := linksWith_nonneg p q l; omega
theorem linksWith_zero (p q : Int) (l : List (Int × Int)) (h : linksWith p q l = 0) :
    ∀ r s, (r, s) ∈ l → p * s - q * r = 0 := by
  induction l with
  | nil => intro r s m; cases m
  | cons x l ih =>
    obtain ⟨r', s'⟩ := x
    simp only [linksWith] at h
    have h1 := sq_nonneg' (p * s' - q * r'); have h2 := linksWith_nonneg p q l
    intro r s m
    rcases List.mem_cons.mp m with e | e
    · cases e
      have z : (p * s' - q * r') * (p * s' - q * r') = 0 := by omega
      rcases Int.mul_eq_zero.mp z with z | z <;> exact z
    · exact ih (by omega) r s e
/-- **To be forced is to stand alone** (closed_is_unlinked): if side 1's gap is 0, every two partner cases have link 0 -/
theorem closed_is_unlinked (l : List (Int × Int)) (h : tA l * tD l - tB l * tB l = 0) :
    ∀ p q r s, (p, q) ∈ l → (r, s) ∈ l → p * s - q * r = 0 := by
  rw [gap_is_links] at h
  induction l with
  | nil => intro p q r s m; cases m
  | cons x l ih =>
    obtain ⟨a, b⟩ := x
    simp only [links] at h
    have h1 := linksWith_nonneg a b l; have h2 := links_nonneg l
    have z1 : linksWith a b l = 0 := by omega
    have z2 : links l = 0 := by omega
    intro p q r s mp mr
    rcases List.mem_cons.mp mp with ep | ep <;> rcases List.mem_cons.mp mr with er | er
    · cases ep; cases er; grind
    · cases ep; exact linksWith_zero a b l z1 r s er
    · cases er; have := linksWith_zero a b l z1 p q ep; grind
    · exact ih z2 p q r s ep er
end Meeting
#print axioms Meeting.side1_eq
#print axioms Meeting.same_gap
#print axioms Meeting.sphere
#print axioms Meeting.hand_hidden
#print axioms Meeting.sovereign
#print axioms Meeting.beside
#print axioms Meeting.meeting_links
#print axioms Meeting.forced_message
#print axioms Meeting.shared
#print axioms Meeting.pooled_differ
#print axioms Meeting.no_link_beside
#print axioms Meeting.own_turn
#print axioms Meeting.gap_is_links
#print axioms Meeting.closed_is_unlinked
