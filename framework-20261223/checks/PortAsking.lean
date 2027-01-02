import Mathlib.Algebra.Module.LinearMap.Basic
import Mathlib.Data.Rat.Cast.Defs
import Mathlib.Algebra.Algebra.Rat
import Mathlib.Tactic
/-! # An asking at a port, by the same two acts. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 446)
Any ring. x and z are other, and each squares to 1. A port (u, v) stands for h = a x + b z with a = u^2 - v^2 and b = 2 u v. n = u^2 + v^2.
An act by w is 1 + w. An act with counts (u, v) is u + v w: u times left alone, v times w.
1. `port_squares`      h squares to n^2, whatever the counts. So an asking at a port has two answers, like one of a word.
2. `counts_turn`       an act with counts (u, v) by w carries a thing s that is other to w to (u^2 - v^2) s + 2 u v w s. Counts (1, 1) are the act itself, and (0, 1) the act done twice. `twice_is_w`: doing it twice is 2 w, so each pair of counts is a sum of ways: left alone, or done twice.
3. `brings_the_port`   so one act with counts by x z carries the made thing q x r to q h r, and nothing else is needed for the asking.
4. `port_recorded`     the two acts of step 438, by q and then by y = q h r, leave p h r. The same proof as for words.
5. `facts_give_counts` two who share a start: x x' and z z' are facts, x z' and z x' are names. A reading that adds, with 1 on a fact and 0 on a name, gives a a' + b b' for two ports. `is_the_count`: that is the whole less twice the count of step 78. `same_port_agree`: for one port it is the whole. -/
namespace PortAsking
variable {R : Type*} [Ring R]
def port (x z : R) (u v : ℤ) : R := (u ^ 2 - v ^ 2 : ℤ) • x + (2 * u * v : ℤ) • z
theorem port_squares (x z : R) (xx : x * x = 1) (zz : z * z = 1) (o : x * z = -(z * x)) (u v : ℤ) : port x z u v * port x z u v = ((u ^ 2 + v ^ 2) ^ 2 : ℤ) • (1 : R) := by
  unfold port
  simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, smul_smul, xx, zz, o, smul_neg]
  simp only [smul_add, smul_neg, smul_smul]
  rw [show (2 * u * v * (u ^ 2 - v ^ 2)) = ((u ^ 2 - v ^ 2) * (2 * u * v)) by ring]
  rw [show ((u ^ 2 + v ^ 2) ^ 2 : ℤ) = (u ^ 2 - v ^ 2) * (u ^ 2 - v ^ 2) + 2 * u * v * (2 * u * v) by ring, add_smul]; abel
theorem counts_turn (w s : R) (ww : w * w = -1) (o : s * w = -(w * s)) (u v : ℤ) : (u • 1 + v • w) * s * (u • 1 - v • w) = (u ^ 2 - v ^ 2 : ℤ) • s + (2 * u * v : ℤ) • (w * s) := by
  have e : w * s * w = s := by rw [mul_assoc, o, mul_neg, ← mul_assoc, ww, neg_mul, one_mul, neg_neg]
  simp only [add_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_add, smul_sub, smul_smul, o, e, smul_neg, sub_neg_eq_add]
  rw [show (u ^ 2 - v ^ 2 : ℤ) = u * u - v * v by ring, show (2 * u * v : ℤ) = u * v + v * u by ring, sub_smul, add_smul]; abel
theorem twice_is_w (w : R) (ww : w * w = -1) : (1 + w) * (1 + w) = 2 • w := by rw [mul_add, add_mul, add_mul, ww, two_smul]; simp only [one_mul, mul_one]; abel
theorem brings_the_port (q r x z : R) (xx : x * x = 1) (zz : z * z = 1) (o : x * z = -(z * x)) (qx : q * x = x * q) (qz : q * z = z * q) (rx : r * x = x * r) (rz : r * z = z * r) (u v : ℤ) :
    (u • 1 + v • (z * x)) * (q * x * r) * (u • 1 - v • (z * x)) = q * port x z u v * r := by
  have ww : z * x * (z * x) = -1 := by rw [show z * x * (z * x) = z * (x * z) * x by noncomm_ring, o, mul_neg, neg_mul, show z * (z * x) * x = (z * z) * (x * x) by noncomm_ring, zz, xx, one_mul]
  have m : z * x * (q * x * r) = q * z * r := by rw [show z * x * (q * x * r) = z * (x * q) * x * r by noncomm_ring, ← qx, show z * (q * x) * x * r = (z * q) * (x * x) * r by noncomm_ring, xx, mul_one, ← qz]
  have s : q * x * r * (z * x) = -(z * x * (q * x * r)) := by
    rw [m, show q * x * r * (z * x) = q * x * (r * z) * x by noncomm_ring, rz, show q * x * (z * r) * x = q * (x * z) * (r * x) by noncomm_ring, rx, o, mul_neg, neg_mul, show q * (z * x) * (x * r) = q * z * (x * x) * r by noncomm_ring, xx, mul_one]
  rw [counts_turn _ _ ww s, m]; unfold port; simp only [mul_add, add_mul, mul_smul_comm, smul_mul_assoc]
/-- the second of the two acts, with y of any size n: y y = -n^2, and y is other to what p has become -/
theorem second_act (y t : R) (n : ℤ) (yy : y * y = -((n ^ 2 : ℤ) • (1 : R))) (o : t * y = -(y * t)) : (n • 1 + y) * t * (n • 1 - y) = (2 * n : ℤ) • (y * t) := by
  have e : y * t * y = (n ^ 2 : ℤ) • t := by rw [mul_assoc, o, mul_neg, ← mul_assoc, yy, neg_mul, smul_mul_assoc, one_mul, neg_neg]
  simp only [add_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_add, smul_sub, smul_smul, o, e, smul_neg, sub_neg_eq_add]
  rw [show (2 * n : ℤ) = n + n by ring, add_smul, show (n ^ 2 : ℤ) = n * n by ring]; abel
theorem port_recorded (h p q r : R) (n : ℤ) (qq : q * q = -1) (rr : r * r = 1) (hh : h * h = (n ^ 2 : ℤ) • (1 : R)) (pq : p * q = -(q * p)) (ph : p * h = h * p) (pr : p * r = r * p) (qh : q * h = h * q) (qr : q * r = r * q) (hr : h * r = r * h) :
    (n • 1 + q * h * r) * ((1 + q) * p * (1 - q)) * (n • 1 - q * h * r) = (4 * n : ℤ) • -(p * h * r) := by
  have first : (1 + q) * p * (1 - q) = 2 • (q * p) := by
    have e : q * p * q = p := by rw [mul_assoc, pq, mul_neg, ← mul_assoc, qq, neg_mul, one_mul, neg_neg]
    rw [show (1 + q) * p * (1 - q) = p + q * p - p * q - q * p * q by noncomm_ring, e, pq]; rw [two_smul]; abel
  have yy : q * h * r * (q * h * r) = -((n ^ 2 : ℤ) • (1 : R)) := by
    rw [show q * h * r * (q * h * r) = q * h * (r * q) * h * r by noncomm_ring, ← qr, show q * h * (q * r) * h * r = q * (h * q) * (r * h) * r by noncomm_ring, ← qh, ← hr, show q * (q * h) * (h * r) * r = (q * q) * (h * h) * (r * r) by noncomm_ring, qq, hh, rr, mul_one, neg_mul, one_mul]
  have yt : q * h * r * (q * p) = -(p * h * r) := by
    rw [show q * h * r * (q * p) = q * h * (r * q) * p by noncomm_ring, ← qr, show q * h * (q * r) * p = q * (h * q) * (r * p) by noncomm_ring, ← qh, ← pr, show q * (q * h) * (p * r) = (q * q) * (h * p) * r by noncomm_ring, qq, ← ph, neg_mul, one_mul, neg_mul]
  have ty : q * p * (q * h * r) = -(q * h * r * (q * p)) := by
    rw [yt, neg_neg, show q * p * (q * h * r) = q * (p * q) * h * r by noncomm_ring, pq, mul_neg, neg_mul, neg_mul, show q * (q * p) * h * r = (q * q) * p * h * r by noncomm_ring, qq]; simp
  rw [first, mul_smul_comm, smul_mul_assoc, second_act _ _ n yy ty, yt]
  rw [show (4 * n : ℤ) = 2 * n + 2 * n by ring, add_smul, two_smul]
theorem facts_give_counts (L : R →+ ℤ) (x z x' z' : R) (f₁ : L (x * x') = 1) (f₂ : L (z * z') = 1) (n₁ : L (x * z') = 0) (n₂ : L (z * x') = 0) (u v s t : ℤ) :
    L (port x z u v * port x' z' s t) = (u ^ 2 - v ^ 2) * (s ^ 2 - t ^ 2) + 2 * u * v * (2 * s * t) := by
  unfold port
  simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, map_add, map_zsmul, f₁, f₂, n₁, n₂, smul_eq_mul]; ring
theorem is_the_count (u v s t : ℤ) : (u ^ 2 - v ^ 2) * (s ^ 2 - t ^ 2) + 2 * u * v * (2 * s * t) = (u ^ 2 + v ^ 2) * (s ^ 2 + t ^ 2) - 2 * (u * t - v * s) ^ 2 := by ring
theorem same_port_agree (L : R →+ ℤ) (x z x' z' : R) (f₁ : L (x * x') = 1) (f₂ : L (z * z') = 1) (n₁ : L (x * z') = 0) (n₂ : L (z * x') = 0) (u v : ℤ) : L (port x z u v * port x' z' u v) = (u ^ 2 + v ^ 2) * (u ^ 2 + v ^ 2) := by
  rw [facts_give_counts L x z x' z' f₁ f₂ n₁ n₂]; ring
end PortAsking
#print axioms PortAsking.port_squares
#print axioms PortAsking.counts_turn
#print axioms PortAsking.twice_is_w
#print axioms PortAsking.brings_the_port
#print axioms PortAsking.port_recorded
#print axioms PortAsking.facts_give_counts
#print axioms PortAsking.is_the_count
#print axioms PortAsking.same_port_agree
