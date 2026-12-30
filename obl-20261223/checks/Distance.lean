/- Agent-written, 2026-12-28. Steps 15 and 18 of DERIVATION.md: distance, and the region of a record. Until now the three
lines on distance were checked by number (geometry_checks.py, floating point), and the region of a record on 3,000 random
records. Here, over any ordered commutative ring (the reals too), with square roots given as numbers whose squares are named:
- the cone's form gives every two states inside the cone, gap above zero, a distance, up to scale: the form between them is
  never below zero (ip_nonneg), and its square is at least the product of their gaps (rev_cs), so cosh d = ip / √(gap gap') ≥ 1;
- turns and evidence that are not forced keep it (turned_ip, pushed_ip);
- it is a distance: the triangle inequality (triangle), because the Gram determinant of three states is a square
  (gram_square);
- leans at right angles give cosh c = cosh a cosh b (right_angle_law); evidence adds signed distance from the centre, by the
  addition law of cosh and sinh (evidence_adds, evidence_adds_distance); that signed distance is half the log of the odds
  (half_log_odds; exp and log are not in core Lean, so the step from E = e^a is read, not proved); the surface is endlessly
  far (surface_far).
And over any ordered field, for records of any size: what the record tells is the spread of the leans of its values
(told_is_spread); d² ≤ r² ≤ 1, with the cone and the cylinder exactly where step 18 says (record_region). -/
open Lean.Grind
set_option autoImplicit false
set_option linter.unusedSectionVars false
namespace Distance
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R]
theorem sq_nn (x : R) : 0 ≤ x * x := by have := OrderedRing.sq_nonneg (a := x); grind
theorem le_of_sq (s t : R) (hs : 0 ≤ s) (h : t * t ≤ s * s) : t ≤ s := by
  apply Classical.byContradiction; intro hn
  have h1 : s < t := by grind
  have h2 : s * s ≤ s * t := OrderedRing.mul_le_mul_of_nonneg_left (by grind) hs
  have h3 : s * t < t * t := OrderedRing.mul_lt_mul_of_pos_right h1 (by grind)
  grind
theorem cancel_pos (c x y : R) (hc : 0 < c) (h : c * x ≤ c * y) : x ≤ y := by
  apply Classical.byContradiction; intro hn
  have h1 : y < x := by grind
  have := OrderedRing.mul_lt_mul_of_pos_left h1 hc
  grind
theorem mul_le_mul' (a b c d : R) (ha : 0 ≤ a) (hc : 0 ≤ c) (hab : a ≤ b) (hcd : c ≤ d) : a * c ≤ b * d := by
  have h1 : a * c ≤ b * c := OrderedRing.mul_le_mul_of_nonneg_right hab hc
  have h2 : b * c ≤ b * d := OrderedRing.mul_le_mul_of_nonneg_left hcd (by grind)
  grind
/-- A state in amounts (Obl.lean's St): the whole t, and the leans on X and on Z -/
structure St (R : Type) where
  t : R
  x : R
  z : R
/-- The form of the cone, between two states -/
def ip (s s' : St R) : R := s.t * s'.t - s.x * s'.x - s.z * s'.z
def gap (s : St R) : R := ip s s
def inCone (s : St R) : Prop := 0 < s.t ∧ 0 ≤ gap s
/-- **Between two states of the cone the form is never below zero** (ip_nonneg) -/
theorem ip_nonneg (s s' : St R) (hs : inCone s) (hs' : inCone s') : 0 ≤ ip s s' := by
  have g1 : s.x * s.x + s.z * s.z ≤ s.t * s.t := by have := hs.2; simp only [gap, ip] at this; grind
  have g2 : s'.x * s'.x + s'.z * s'.z ≤ s'.t * s'.t := by have := hs'.2; simp only [gap, ip] at this; grind
  have lag : (s.x * s'.x + s.z * s'.z) * (s.x * s'.x + s.z * s'.z) ≤ (s.x * s.x + s.z * s.z) * (s'.x * s'.x + s'.z * s'.z) := by
    have := sq_nn (s.x * s'.z - s.z * s'.x); grind
  have pr := mul_le_mul' _ _ _ _ (by have := sq_nn s.x; have := sq_nn s.z; grind) (by have := sq_nn s'.x; have := sq_nn s'.z; grind) g1 g2
  have tt : 0 ≤ s.t * s'.t := OrderedRing.mul_nonneg (by have := hs.1; grind) (by have := hs'.1; grind)
  have := le_of_sq (s.t * s'.t) (s.x * s'.x + s.z * s'.z) tt (by grind)
  simp only [ip]; grind
/-- **The reverse Cauchy-Schwarz inequality of the cone** (rev_cs): gap s · gap s' ≤ (ip s s')². So cosh of the distance,
ip / √(gap gap'), is at least 1, and the distance is defined -/
theorem rev_cs (s s' : St R) (hs : inCone s) (_hs' : inCone s') : gap s * gap s' ≤ ip s s' * ip s s' := by
  have g1 : s.x * s.x + s.z * s.z ≤ s.t * s.t := by have := hs.2; simp only [gap, ip] at this; grind
  have I1 : ip s s' * ip s s' - gap s * gap s' = (s.t * s'.x - s'.t * s.x) * (s.t * s'.x - s'.t * s.x) +
      (s.t * s'.z - s'.t * s.z) * (s.t * s'.z - s'.t * s.z) - (s.x * s'.z - s'.x * s.z) * (s.x * s'.z - s'.x * s.z) := by
    simp only [ip, gap]; grind
  have I2 : s.t * (s.x * s'.z - s'.x * s.z) = s.x * (s.t * s'.z - s'.t * s.z) - s.z * (s.t * s'.x - s'.t * s.x) := by grind
  generalize hw1 : s.t * s'.x - s'.t * s.x = w1 at I1 I2
  generalize hw2 : s.t * s'.z - s'.t * s.z = w2 at I1 I2
  generalize hc : s.x * s'.z - s'.x * s.z = c at I1 I2
  have lag : (s.x * w2 - s.z * w1) * (s.x * w2 - s.z * w1) ≤ (s.x * s.x + s.z * s.z) * (w1 * w1 + w2 * w2) := by
    have := sq_nn (s.x * w1 + s.z * w2); grind
  have W : 0 ≤ w1 * w1 + w2 * w2 := by have := sq_nn w1; have := sq_nn w2; grind
  have step : (s.t * s.t) * (c * c) ≤ (s.t * s.t) * (w1 * w1 + w2 * w2) := by
    have e : (s.t * s.t) * (c * c) = (s.x * w2 - s.z * w1) * (s.x * w2 - s.z * w1) := by rw [← I2]; grind
    have := OrderedRing.mul_le_mul_of_nonneg_right g1 W
    grind
  have tt : 0 < s.t * s.t := OrderedRing.mul_pos hs.1 hs.1
  have := cancel_pos _ _ _ tt step
  grind
/-- Turning (Obl.lean): `p + qE` -/
def turned (p q : R) (s : St R) : St R :=
  ⟨(p*p+q*q)*s.t, (p*p-q*q)*s.x + 2*(p*q)*s.z, (p*p-q*q)*s.z - 2*(p*q)*s.x⟩
/-- Evidence (Obl.lean): the push along Z by weights a² and b² -/
def pushed (a b : R) (s : St R) : St R :=
  ⟨(a*a+b*b)*s.t + (a*a-b*b)*s.z, 2*(a*b)*s.x, (a*a-b*b)*s.t + (a*a+b*b)*s.z⟩
/-- **Turns and evidence keep the form between any two states**, up to one factor for both (turned_ip, pushed_ip). So
ip² / (gap gap'), and the distance, are kept -/
theorem turned_ip (p q : R) (s s' : St R) : ip (turned p q s) (turned p q s') = (p*p+q*q)*(p*p+q*q) * ip s s' := by
  simp only [ip, turned]; grind
theorem pushed_ip (a b : R) (s s' : St R) : ip (pushed a b s) (pushed a b s') = 4*((a*b)*(a*b)) * ip s s' := by
  simp only [ip, pushed]; grind
/-- The Gram determinant of three states is a square (gram_square): the determinant of their amounts, squared -/
theorem gram_square (A B C : St R) :
    gap A * gap B * gap C + 2 * (ip A B * ip A C * ip C B) - gap A * (ip C B * ip C B) - gap B * (ip A C * ip A C)
      - gap C * (ip A B * ip A B)
    = (A.t * (B.x * C.z - B.z * C.x) - A.x * (B.t * C.z - B.z * C.t) + A.z * (B.t * C.x - B.x * C.t)) *
      (A.t * (B.x * C.z - B.z * C.x) - A.x * (B.t * C.z - B.z * C.t) + A.z * (B.t * C.x - B.x * C.t)) := by
  simp only [gap, ip]; grind
/-- **The triangle inequality** (triangle). For states A, B, C of the cone, with gap C above zero, and SA, SB the square roots
of ip(A,C)² - gap A gap C and ip(C,B)² - gap B gap C (sinh times the scales): ip(A,B) · gap C ≤ ip(A,C) ip(C,B) + SA SB.
That is cosh d(A,B) ≤ cosh (d(A,C) + d(C,B)): the distance from A to B is never more than through C -/
theorem triangle (A B C : St R) (hC : 0 < gap C) (SA SB : R) (hSA : 0 ≤ SA) (hSB : 0 ≤ SB)
    (eA : SA * SA = ip A C * ip A C - gap A * gap C) (eB : SB * SB = ip C B * ip C B - gap B * gap C) :
    ip A B * gap C ≤ ip A C * ip C B + SA * SB := by
  by_cases h : ip A B * gap C - ip A C * ip C B ≤ 0
  · have := OrderedRing.mul_nonneg hSA hSB; grind
  · have key : (ip A B * gap C - ip A C * ip C B) * (ip A B * gap C - ip A C * ip C B) ≤ (SA * SB) * (SA * SB) := by
      have e : (SA * SB) * (SA * SB) = (SA * SA) * (SB * SB) := by grind
      rw [e, eA, eB]
      have G := gram_square A B C
      generalize A.t * (B.x * C.z - B.z * C.x) - A.x * (B.t * C.z - B.z * C.t) + A.z * (B.t * C.x - B.x * C.t) = δ at G
      have hg : (0:R) ≤ gap C := by have := hC; grind
      have P := OrderedRing.mul_nonneg hg (sq_nn δ)
      generalize ip A B = γ at *; generalize ip A C = α at *; generalize ip C B = β at *
      generalize gap A = gA at *; generalize gap B = gB at *; generalize gap C = gC at *
      have G' : gC * (gA * gB * gC + 2 * (γ * α * β) - gA * (β * β) - gB * (α * α) - gC * (γ * γ)) = gC * (δ * δ) := by rw [G]
      grind
    have := le_of_sq (SA * SB) _ (OrderedRing.mul_nonneg hSA hSB) key
    grind
/-- **Leans at right angles** (right_angle_law). A leans only on Z, B only on X, C is the centre: ip(A,B) = ip(A,C) ip(C,B),
so cosh d(A,B) = cosh d(A,C) · cosh d(C,B), and not c² = a² + b² -/
theorem right_angle_law (tA zA tB xB : R) :
    ip (⟨tA, 0, zA⟩ : St R) ⟨tB, xB, 0⟩ * gap (⟨1, 0, 0⟩ : St R) = ip (⟨tA, 0, zA⟩ : St R) ⟨1, 0, 0⟩ * ip ⟨1, 0, 0⟩ ⟨tB, xB, 0⟩ := by
  simp only [ip, gap]; grind
/-- Evidence on one question joins (t, z) and (t', z') into (t t' + z z', t z' + z t') (Obl.lean's agree) -/
def agree (s s' : St R) : St R := ⟨s.t * s'.t + s.z * s'.z, 0, s.t * s'.z + s.z * s'.t⟩
/-- **Evidence adds distance from the centre** (evidence_adds). On one question, cosh and sinh of the distance from the
centre are t/√gap and z/√gap. Joining evidence gives exactly cosh(a + b) = cosh a cosh b + sinh a sinh b and
sinh(a + b) = sinh a cosh b + cosh a sinh b, with gaps that multiply -/
theorem evidence_adds (t z t' z' : R) :
    (agree ⟨t, 0, z⟩ ⟨t', 0, z'⟩).t = t * t' + z * z' ∧ (agree ⟨t, 0, z⟩ ⟨t', 0, z'⟩).z = z * t' + t * z' ∧
    gap (agree (⟨t, 0, z⟩ : St R) ⟨t', 0, z'⟩) = gap (⟨t, 0, z⟩ : St R) * gap ⟨t', 0, z'⟩ := by
  refine ⟨rfl, ?_, ?_⟩
  · simp only [agree]; grind
  · simp only [agree, gap, ip]; grind
/-- **The distance from the centre is half the log of the odds** (half_log_odds). A state with m yes and n no (G > 0 below
makes m n above zero) has t = m + n, z = m - n, gap = 4 m n. Let G > 0 be √gap; then cosh a = t/G and sinh a = z/G for its distance a from
the centre. Let E and E' be the numbers with E G = t + z = 2m and E' G = t - z = 2n. Then E E' = 1, (E + E')/2 = t/G and
(E - E')/2 = z/G: E is e^a and E' is e^-a. And E² n = m: e^(2a) is the odds m/n, so a = ½ log(m/n) -/
theorem half_log_odds (m n G E E' : R) (hG : 0 < G)
    (hG2 : G * G = gap (⟨m + n, 0, m - n⟩ : St R)) (hE : E * G = 2 * m) (hE' : E' * G = 2 * n) :
    E * E' = 1 ∧ (E + E') * G = 2 * (m + n) ∧ (E - E') * G = 2 * (m - n) ∧ E * E * n = m := by
  have g4 : G * G = 4 * (m * n) := by rw [hG2]; simp only [gap, ip]; grind
  have p : (E * E') * (G * G) = 1 * (G * G) := by
    rw [show (E * E') * (G * G) = (E * G) * (E' * G) by grind, hE, hE', g4]; grind
  have GG : 0 < G * G := OrderedRing.mul_pos hG hG
  have one : E * E' = 1 := by
    have a := cancel_pos (G * G) (E * E') 1 GG (by rw [show G * G * (E * E') = (E * E') * (G * G) by grind, p]; grind)
    have b := cancel_pos (G * G) 1 (E * E') GG (by rw [show G * G * (E * E') = (E * E') * (G * G) by grind, p]; grind)
    grind
  refine ⟨one, by grind, by grind, ?_⟩
  have h2 : E * E * (2 * n) = E * (E * E') * G := by rw [← hE']; grind
  rw [one] at h2
  have h3 : E * E * (2 * n) = 2 * m := by rw [h2]; grind
  grind
/-- **Evidence multiplies e^a, so signed distances from the centre add** (evidence_adds_distance). For two states on one
question with roots G, G' of their gaps (G G = gap, G' G' = gap') and e^a = E (E G = t + z), e^b = E' (E' G' = t' + z'), the
joined state has root G G' of its gap, and its e^c is E E' -/
theorem evidence_adds_distance (t z t' z' G G' E E' : R) (hG : G * G = gap (⟨t, 0, z⟩ : St R))
    (hG' : G' * G' = gap (⟨t', 0, z'⟩ : St R)) (hE : E * G = t + z) (hE' : E' * G' = t' + z') :
    (G * G') * (G * G') = gap (agree (⟨t, 0, z⟩ : St R) ⟨t', 0, z'⟩) ∧
    (E * E') * (G * G') = (agree (⟨t, 0, z⟩ : St R) ⟨t', 0, z'⟩).t + (agree (⟨t, 0, z⟩ : St R) ⟨t', 0, z'⟩).z := by
  refine ⟨by rw [(evidence_adds t z t' z').2.2, ← hG, ← hG']; grind, ?_⟩
  simp only [agree]; rw [show (E * E') * (G * G') = (E * G) * (E' * G') by grind, hE, hE']; grind
/-- **No finite mixed evidence forces an answer** (evidence_never_forces): joining two states inside the cone, each with
gap above zero, leaves the gap above zero -/
theorem evidence_never_forces (t z t' z' : R) (h : 0 < gap (⟨t, 0, z⟩ : St R)) (h' : 0 < gap (⟨t', 0, z'⟩ : St R)) :
    0 < gap (agree (⟨t, 0, z⟩ : St R) ⟨t', 0, z'⟩) := by
  rw [(evidence_adds t z t' z').2.2]; exact OrderedRing.mul_pos h h'
/-- **The surface is endlessly far** (surface_far). Evidence of finite counts never reaches it: the gap of joined evidence is
the product of the gaps. And every bound on cosh of the distance from the centre is passed: m = 4M + 4, n = 1 -/
theorem surface_far (M : R) (hM : 0 ≤ M) :
    (4 * M + 4 + 1) * (4 * M + 4 + 1) > M * gap (⟨4 * M + 4 + 1, 0, 4 * M + 4 - 1⟩ : St R) := by
  simp only [gap, ip]
  have := sq_nn M
  grind
end Distance
namespace Record
open Distance
variable {F : Type} [Field F] [LE F] [LT F] [Std.LawfulOrderLT F] [Std.IsLinearOrder F] [OrderedRing F]
theorem le_of_lt' {a b : F} (h : a < b) : a ≤ b := by grind
theorem inv_pos (a : F) (h : 0 < a) : 0 < a⁻¹ := by
  have ha : a ≠ 0 := by grind
  have e : a * a⁻¹ = 1 := by grind
  apply Classical.byContradiction; intro hn
  have : a⁻¹ ≤ 0 := by grind
  have := OrderedRing.mul_le_mul_of_nonneg_left this (by grind : (0:F) ≤ a)
  have := OrderedRing.zero_lt_one (R := F)
  grind
theorem sq_zero (x : F) (h : x * x = 0) : x = 0 := by
  apply Classical.byContradiction; intro hn
  rcases (by grind : x < 0 ∨ 0 < x) with h1 | h1
  · have := OrderedRing.mul_pos (by grind : 0 < -x) (by grind : 0 < -x); grind
  · have := OrderedRing.mul_pos h1 h1; grind
/-- Sum over the values of a record: m yes and n no at each value -/
def S (f : F × F → F) : List (F × F) → F
  | [] => 0
  | p :: l => f p + S f l
theorem S_nonneg (f : F × F → F) (l : List (F × F)) (h : ∀ p, p ∈ l → 0 ≤ f p) : 0 ≤ S f l := by
  induction l with
  | nil => show (0:F) ≤ 0; grind
  | cons p l ih => simp only [S]; have := h p List.mem_cons_self; have := ih (fun q hq => h q (List.mem_cons_of_mem p hq)); grind
theorem S_zero (f : F × F → F) (l : List (F × F)) (h : ∀ p, p ∈ l → 0 ≤ f p) : S f l = 0 ↔ ∀ p, p ∈ l → f p = 0 := by
  induction l with
  | nil => simp [S]
  | cons p l ih =>
    simp only [S, List.mem_cons]
    have h1 := h p List.mem_cons_self; have h2 := S_nonneg f l (fun q hq => h q (List.mem_cons_of_mem p hq))
    have ih' := ih (fun q hq => h q (List.mem_cons_of_mem p hq))
    constructor
    · intro e q hq
      have a : f p = 0 := by grind
      have b : S f l = 0 := by grind
      rcases hq with rfl | hq
      · exact a
      · exact ih'.1 b q hq
    · intro e; rw [e p (Or.inl rfl), ih'.2 (fun q hq => e q (Or.inr hq))]; grind
theorem S_congr (f g : F × F → F) (l : List (F × F)) (h : ∀ p, p ∈ l → f p = g p) : S f l = S g l := by
  induction l with
  | nil => rfl
  | cons p l ih => simp only [S]; rw [h p List.mem_cons_self, ih (fun q hq => h q (List.mem_cons_of_mem p hq))]
theorem S_add (f g : F × F → F) (l : List (F × F)) : S (fun p => f p + g p) l = S f l + S g l := by
  induction l with
  | nil => simp [S]; grind
  | cons p l ih => simp only [S, ih]; grind
theorem S_smul (f : F × F → F) (c : F) (l : List (F × F)) : S (fun p => c * f p) l = c * S f l := by
  induction l with
  | nil => show (0:F) = c * 0; grind
  | cons p l ih => simp only [S, ih]; grind
/-- A record: each value has m ≥ 0 yes and n ≥ 0 no, and some cases -/
def good (l : List (F × F)) : Prop := ∀ p, p ∈ l → 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ 0 < p.1 + p.2
def N (l : List (F × F)) : F := S (fun p => p.1 + p.2) l
def D (l : List (F × F)) : F := S (fun p => p.1 - p.2) l
/-- The lean before you look -/
def d (l : List (F × F)) : F := D l / N l
/-- What stays hidden: the gap at each record value, added up (hidden_part) -/
def U (l : List (F × F)) : F := S (fun p => 4 * (p.1 * p.2) / (p.1 + p.2)) l / N l
/-- What the record tells -/
def V (l : List (F × F)) : F := 1 - d l * d l - U l
theorem nz (l : List (F × F)) (hl : good l) (p : F × F) (hp : p ∈ l) : p.1 + p.2 ≠ 0 := by
  have := (hl p hp).2.2; grind
theorem N_pos (l : List (F × F)) (hl : good l) (hne : l ≠ []) : 0 < N l := by
  induction l with
  | nil => exact absurd rfl hne
  | cons p l ih =>
    simp only [N, S]
    have hp := (hl p List.mem_cons_self).2.2
    have : 0 ≤ S (fun p => p.1 + p.2) l := S_nonneg _ l (fun q hq => by have := hl q (List.mem_cons_of_mem p hq); grind)
    grind
/-- **What the record tells is a spread of leans** (told_is_spread): V · N is the sum, over the record values, of their
weight times the square of how far their lean is from the whole lean -/
theorem told_is_spread (l : List (F × F)) (hl : good l) (hne : l ≠ []) :
    V l * N l = S (fun p => (p.1 + p.2) * ((p.1 - p.2) / (p.1 + p.2) - d l) * ((p.1 - p.2) / (p.1 + p.2) - d l)) l := by
  have hN := N_pos l hl hne
  have hN0 : N l ≠ 0 := by grind
  have split : N l = S (fun p => (p.1 - p.2) * (p.1 - p.2) / (p.1 + p.2)) l + S (fun p => 4 * (p.1 * p.2) / (p.1 + p.2)) l := by
    rw [N, ← S_add]; apply S_congr; intro p hp; have := nz l hl p hp; grind
  have var : S (fun p => (p.1 + p.2) * ((p.1 - p.2) / (p.1 + p.2) - d l) * ((p.1 - p.2) / (p.1 + p.2) - d l)) l =
      S (fun p => (p.1 - p.2) * (p.1 - p.2) / (p.1 + p.2)) l + (-2 * d l) * D l + (d l * d l) * N l := by
    rw [S_congr _ (fun p => ((p.1 - p.2) * (p.1 - p.2) / (p.1 + p.2) + (-2 * d l) * (p.1 - p.2)) + (d l * d l) * (p.1 + p.2)) l
      (fun p hp => by have := nz l hl p hp; grind)]
    rw [S_add, S_add, S_smul, S_smul]; rfl
  rw [var]
  have hd : D l = d l * N l := by simp only [d]; grind
  simp only [V, U]
  rw [hd]
  generalize S (fun p => (p.1 - p.2) * (p.1 - p.2) / (p.1 + p.2)) l = C2 at *
  generalize S (fun p => 4 * (p.1 * p.2) / (p.1 + p.2)) l = U' at *
  generalize d l = dd at *
  generalize N l = NN at *
  grind
/-- **The region of a record** (record_region). With r² = d² + U: d² ≤ r² ≤ 1. On the cone, r² = d², exactly when the answer
is forced at every record value. On the cylinder, r² = 1, exactly when every value leans as the whole: the record tells
nothing. For records of any size -/
theorem record_region (l : List (F × F)) (hl : good l) (hne : l ≠ []) :
    d l * d l ≤ d l * d l + U l ∧ d l * d l + U l ≤ 1 ∧
    (d l * d l + U l = d l * d l ↔ ∀ p, p ∈ l → p.1 * p.2 = 0) ∧
    (d l * d l + U l = 1 ↔ ∀ p, p ∈ l → (p.1 - p.2) / (p.1 + p.2) = d l) := by
  have hN := N_pos l hl hne
  have hN0 : N l ≠ 0 := by grind
  have iN := inv_pos _ hN
  have termU : ∀ p, p ∈ l → 0 ≤ 4 * (p.1 * p.2) / (p.1 + p.2) := fun p hp => by
    obtain ⟨h1, h2, h3⟩ := hl p hp
    have := inv_pos _ h3
    have := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg (by grind : (0:F) ≤ 4) (OrderedRing.mul_nonneg h1 h2)) (le_of_lt' this)
    grind
  have termV : ∀ p, p ∈ l → 0 ≤ (p.1 + p.2) * ((p.1 - p.2) / (p.1 + p.2) - d l) * ((p.1 - p.2) / (p.1 + p.2) - d l) :=
    fun p hp => by
      have := OrderedRing.mul_nonneg (by have := (hl p hp).2.2; grind : (0:F) ≤ p.1 + p.2) (sq_nn ((p.1 - p.2) / (p.1 + p.2) - d l))
      grind
  have SU := S_nonneg _ l termU
  have SV := S_nonneg _ l termV
  have TS := told_is_spread l hl hne
  have U0 : 0 ≤ U l := by simp only [U]; have := OrderedRing.mul_nonneg SU (le_of_lt' iN); grind
  have V0 : 0 ≤ V l := by
    have : V l = V l * N l * (N l)⁻¹ := by grind
    rw [this, TS]; exact OrderedRing.mul_nonneg SV (le_of_lt' iN)
  refine ⟨by grind, by simp only [V] at V0; grind, ⟨fun e => ?_, fun e => ?_⟩, ⟨fun e => ?_, fun e => ?_⟩⟩
  · have u : U l = 0 := by grind
    have : S (fun p => 4 * (p.1 * p.2) / (p.1 + p.2)) l = 0 := by
      simp only [U] at u; grind
    intro p hp
    have := ((S_zero _ l termU).1 this) p hp
    have := nz l hl p hp; grind
  · have : S (fun p => 4 * (p.1 * p.2) / (p.1 + p.2)) l = 0 :=
      (S_zero _ l termU).2 (fun p hp => by rw [e p hp]; grind)
    simp only [U, this]; grind
  · have v : V l = 0 := by simp only [V]; grind
    rw [v] at TS
    have z := (S_zero _ l termV).1 (by grind)
    intro p hp
    have zp := z p hp
    have w := (hl p hp).2.2
    have : ((p.1 - p.2) / (p.1 + p.2) - d l) * ((p.1 - p.2) / (p.1 + p.2) - d l) = 0 := by
      have := nz l hl p hp
      have k := congrArg (fun y => (p.1 + p.2)⁻¹ * y) zp
      grind
    have := sq_zero _ this; grind
  · have : S (fun p => (p.1 + p.2) * ((p.1 - p.2) / (p.1 + p.2) - d l) * ((p.1 - p.2) / (p.1 + p.2) - d l)) l = 0 :=
      (S_zero _ l termV).2 (fun p hp => by rw [e p hp]; grind)
    rw [this] at TS
    have k := congrArg (fun y => y * (N l)⁻¹) TS
    have : V l = 0 := by grind
    simp only [V] at this; grind
end Record
#print axioms Distance.ip_nonneg
#print axioms Distance.rev_cs
#print axioms Distance.turned_ip
#print axioms Distance.pushed_ip
#print axioms Distance.gram_square
#print axioms Distance.triangle
#print axioms Distance.right_angle_law
#print axioms Distance.evidence_adds
#print axioms Distance.half_log_odds
#print axioms Distance.evidence_adds_distance
#print axioms Distance.evidence_never_forces
#print axioms Distance.surface_far
#print axioms Record.told_is_spread
#print axioms Record.record_region
