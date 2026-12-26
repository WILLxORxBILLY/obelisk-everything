/- Agent-written, 2026-12-26. Amounts for two sides at once, by counting (as in Amounts.lean), and what each side alone
can see of them. A joint history gives net counts at four joint inputs: 11, 12, 21, 22 (first side's input, second side's).
A pool is a list of these. A probe on each side alone: weigh the first side's inputs by u, the second's by v, compare. -/
import Init
set_option autoImplicit false
namespace TwoSides
abbrev Four := Int × Int × Int × Int
/-- A probe made on each side alone, then compared, over the pool -/
def loc (u1 u2 v1 v2 : Int) : List Four → Int
  | [] => 0
  | (a, b, c, d) :: l => (u1 * v1 * a + u1 * v2 * b + u2 * v1 * c + u2 * v2 * d) * (u1 * v1 * a + u1 * v2 * b + u2 * v1 * c + u2 * v2 * d) + loc u1 u2 v1 v2 l
/-- A joint probe w, then compared -/
def joint (w1 w2 w3 w4 : Int) : List Four → Int
  | [] => 0
  | (a, b, c, d) :: l => (w1 * a + w2 * b + w3 * c + w4 * d) * (w1 * a + w2 * b + w3 * c + w4 * d) + joint w1 w2 w3 w4 l
/-- Both quarter turns at once, J on each side: J (x) J read on the pool -/
def jj : List Four → Int | [] => 0 | (a, b, c, d) :: l => 2 * (a * d - b * c) + jj l

def P1 : List Four := [(1, 0, 0, 1), (0, 1, -1, 0)]
def P2 : List Four := [(1, 0, 0, -1), (0, 1, 1, 0)]
/-- **The least twin.** Every probe made on each side alone gives the same for the two pools -/
theorem twin_local (u1 u2 v1 v2 : Int) : loc u1 u2 v1 v2 P1 = loc u1 u2 v1 v2 P2 := by
  simp only [P1, P2, loc]; grind
/-- **and a joint probe tells them apart**, and so does both quarter turns at once -/
theorem twin_joint : joint 1 0 0 1 P1 = 4 ∧ joint 1 0 0 1 P2 = 0 ∧ jj P1 = 4 ∧ jj P2 = -4 := by decide

/-- The ten numbers of a pooled table -/
def T (f : Four → Int) : List Four → Int | [] => 0 | x :: l => f x + T f l
theorem loc_eq (u1 u2 v1 v2 : Int) (l : List Four) : loc u1 u2 v1 v2 l =
    u1*u1*v1*v1 * T (fun x => x.1*x.1) l + u1*u1*v2*v2 * T (fun x => x.2.1*x.2.1) l + u2*u2*v1*v1 * T (fun x => x.2.2.1*x.2.2.1) l
    + u2*u2*v2*v2 * T (fun x => x.2.2.2*x.2.2.2) l + 2*u1*u1*v1*v2 * T (fun x => x.1*x.2.1) l + 2*u1*u2*v1*v1 * T (fun x => x.1*x.2.2.1) l
    + 2*u1*u2*v1*v2 * (T (fun x => x.1*x.2.2.2) l + T (fun x => x.2.1*x.2.2.1) l) + 2*u1*u2*v2*v2 * T (fun x => x.2.1*x.2.2.2) l
    + 2*u2*u2*v1*v2 * T (fun x => x.2.2.1*x.2.2.2) l := by
  induction l with
  | nil => simp [loc, T]
  | cons x l ih => obtain ⟨a, b, c, d⟩ := x; simp only [loc, T, ih]; grind
/-- (`loc_eq`: in every probe made on each side alone, the entries 11,22 and 12,21 come only as their sum. Nine numbers) -/
theorem jj_eq (l : List Four) : jj l = 2 * (T (fun x => x.1*x.2.2.2) l - T (fun x => x.2.1*x.2.2.1) l) := by
  induction l with
  | nil => simp [jj, T]
  | cons x l ih => obtain ⟨a, b, c, d⟩ := x; simp only [jj, T, ih]; grind
theorem joint_eq (w1 w2 w3 w4 : Int) (l : List Four) : joint w1 w2 w3 w4 l =
    w1*w1 * T (fun x => x.1*x.1) l + w2*w2 * T (fun x => x.2.1*x.2.1) l + w3*w3 * T (fun x => x.2.2.1*x.2.2.1) l
    + w4*w4 * T (fun x => x.2.2.2*x.2.2.2) l + 2*w1*w2 * T (fun x => x.1*x.2.1) l + 2*w1*w3 * T (fun x => x.1*x.2.2.1) l
    + 2*w1*w4 * T (fun x => x.1*x.2.2.2) l + 2*w2*w3 * T (fun x => x.2.1*x.2.2.1) l + 2*w2*w4 * T (fun x => x.2.1*x.2.2.2) l
    + 2*w3*w4 * T (fun x => x.2.2.1*x.2.2.2) l := by
  induction l with
  | nil => simp [joint, T]
  | cons x l ih => obtain ⟨a, b, c, d⟩ := x; simp only [joint, T, ih]; grind
/-- **The repair: one number.** Nine probes on each side alone, u and v each one of (1,0), (0,1), (1,1), and both quarter
turns at once, fix every joint probe -/
theorem nine_and_jj (l m : List Four)
    (h : ∀ u1 u2 v1 v2, (u1, u2) ∈ [(1, 0), (0, 1), (1, 1)] → (v1, v2) ∈ [(1, 0), (0, 1), (1, 1)] →
      loc u1 u2 v1 v2 l = loc u1 u2 v1 v2 m)
    (hj : jj l = jj m) (w1 w2 w3 w4 : Int) : joint w1 w2 w3 w4 l = joint w1 w2 w3 w4 m := by
  have e := fun u1 u2 v1 v2 hu hv => (loc_eq u1 u2 v1 v2 l).symm.trans ((h u1 u2 v1 v2 hu hv).trans (loc_eq u1 u2 v1 v2 m))
  have e1 := e 1 0 1 0 (by simp) (by simp); have e2 := e 1 0 0 1 (by simp) (by simp); have e3 := e 0 1 1 0 (by simp) (by simp)
  have e4 := e 0 1 0 1 (by simp) (by simp); have e5 := e 1 0 1 1 (by simp) (by simp); have e6 := e 1 1 1 0 (by simp) (by simp)
  have e7 := e 1 1 1 1 (by simp) (by simp); have e8 := e 1 1 0 1 (by simp) (by simp); have e9 := e 0 1 1 1 (by simp) (by simp)
  rw [jj_eq, jj_eq] at hj
  rw [joint_eq, joint_eq]
  simp only [Int.mul_one, Int.one_mul, Int.mul_zero, Int.zero_mul, Int.add_zero, Int.zero_add] at e1 e2 e3 e4 e5 e6 e7 e8 e9
  have : T (fun x => x.1*x.2.2.2) l = T (fun x => x.1*x.2.2.2) m ∧ T (fun x => x.2.1*x.2.2.1) l = T (fun x => x.2.1*x.2.2.1) m ∧
      T (fun x => x.1*x.1) l = T (fun x => x.1*x.1) m ∧ T (fun x => x.2.1*x.2.1) l = T (fun x => x.2.1*x.2.1) m ∧
      T (fun x => x.2.2.1*x.2.2.1) l = T (fun x => x.2.2.1*x.2.2.1) m ∧ T (fun x => x.2.2.2*x.2.2.2) l = T (fun x => x.2.2.2*x.2.2.2) m ∧
      T (fun x => x.1*x.2.1) l = T (fun x => x.1*x.2.1) m ∧ T (fun x => x.1*x.2.2.1) l = T (fun x => x.1*x.2.2.1) m ∧
      T (fun x => x.2.1*x.2.2.2) l = T (fun x => x.2.1*x.2.2.2) m ∧ T (fun x => x.2.2.1*x.2.2.2) l = T (fun x => x.2.2.1*x.2.2.2) m := by
    omega
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩ := this
  rw [h1, h2, h3, h4, h5, h6, h7, h8, h9, h10]
end TwoSides
#print axioms TwoSides.twin_local
#print axioms TwoSides.twin_joint
#print axioms TwoSides.loc_eq
#print axioms TwoSides.jj_eq
#print axioms TwoSides.nine_and_jj
