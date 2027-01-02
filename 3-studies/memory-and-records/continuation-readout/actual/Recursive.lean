import Mathlib.Analysis.Real.Sqrt
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
namespace Recursive
set_option autoImplicit false
-- A bundle consists of two finite counts, triangle and path.
abbrev Bag := ℕ × ℕ
def step (m s : ℕ) (x : Bag) : Bag := (s*x.2,s*(m*x.1+x.2))
def expand (m s : ℕ) (x : Bag) : ℕ → Bag
| 0 => x
| n+1 => step m s (expand m s x n)
def fits (m s : ℕ) (x y : Bag) : Prop :=
  ∃ n, let a := expand m s x n; let b := expand m s y n
       a.1 ≤ b.1 ∧ a.2 ≤ b.2 ∧ a ≠ b
def val (t : ℝ) (x : Bag) : ℝ := t*x.1 + x.2
def rate (t : ℝ) (s : ℕ) := (s : ℝ)*(t+1)
variable {m s : ℕ} {t : ℝ}
theorem scaling (h : t*(t+1) = m) (s : ℕ) (x : Bag) (n : ℕ) :
    val t (expand m s x n) = (rate t s)^n * val t x := by
  induction n with
  | zero => simp [expand]
  | succ n ih =>
    rw [pow_succ',mul_assoc,← ih,expand]
    simp only [step,rate,val,Nat.cast_mul,Nat.cast_add]
    rw [← h]
    ring

theorem dominate {a b p : ℝ} (hb : 0 < b) (hab : b < a) (hp : 0 < p) (q : ℝ) :
    ∃ n : ℕ, |(-b)^n*q| < a^n*p := by
  have gt : 1 < a/b := (one_lt_div hb).mpr hab
  obtain ⟨n,e⟩ := pow_unbounded_of_one_lt (|q|/p) gt
  rw [div_pow] at e
  have e' := (div_lt_div_iff₀ hp (pow_pos hb n)).mp e
  refine ⟨n,?_⟩
  rw [abs_mul,abs_pow,abs_neg,abs_of_pos hb,mul_comm _ |q|]
  exact e'

theorem criterion (h : t*(t+1) = m) (ht : 0 < t) (hs : 0 < s) (x y : Bag) :
    fits m s x y ↔ val t x < val t y := by
  have ps : 0 < (s:ℝ) := by exact_mod_cast hs
  have pr : 0 < rate t s := mul_pos ps (by linarith)
  constructor
  · rintro ⟨n,le,le',ne⟩
    have inc (u v : Bag) (i : u.1 ≤ v.1) (j : u.2 ≤ v.2) (k : u ≠ v) :
        val t u < val t v := by
      unfold val
      rcases i.eq_or_lt with e|e
      · have z := lt_of_le_of_ne j (fun f => k (Prod.ext e f))
        rw [e]
        exact add_lt_add_right (by exact_mod_cast z) _
      · exact add_lt_add_of_lt_of_le (mul_lt_mul_of_pos_left (by exact_mod_cast e) ht)
          (by exact_mod_cast j)
    have g := inc _ _ le le' ne
    rw [scaling h,scaling h] at g
    exact lt_of_mul_lt_mul_left g (pow_pos pr n).le
  intro lt
  let w := -t-1
  have hw : w*(w+1) = m := by unfold w; linarith
  have neg : rate w s = -((s:ℝ)*t) := by unfold rate w; ring
  obtain ⟨n,small⟩ := dominate (mul_pos ps ht)
    (show (s:ℝ)*t < rate t s by unfold rate; nlinarith)
    (sub_pos.mpr lt) (val w y - val w x)
  rw [← neg,mul_sub,mul_sub,← scaling hw,← scaling hw,← scaling h,← scaling h] at small
  let u := expand m s x n
  let v := expand m s y n
  have cmp : |val w v - val w u| < val t v - val t u := small
  unfold val w at cmp
  obtain ⟨lo,hi⟩ := abs_lt.mp cmp
  have dx : (u.1:ℝ) < v.1 := by
    by_contra! bad
    nlinarith [mul_nonneg ht.le (sub_nonneg.mpr bad)]
  have dy : (u.2:ℝ) < v.2 := by linarith
  have i : u.1 < v.1 := by exact_mod_cast dx
  have j : u.2 < v.2 := by exact_mod_cast dy
  exact ⟨n,i.le,j.le,fun e => i.ne (congrArg Prod.fst e)⟩

-- Only finite replication and matching enter the left hand side.
def copies (k : ℕ) (x : Bag) : Bag := (k*x.1,k*x.2)
theorem replication (t : ℝ) (k : ℕ) (x : Bag) :
    val t (copies k x) = k * val t x := by
  simp only [copies,val,Nat.cast_mul]
  ring
def cut (m s : ℕ) (x total : Bag) (a b : ℕ) :=
  fits m s (copies a total) (copies b x)

theorem ratio (h : t*(t+1) = m) (ht : 0 < t) (hs : 0 < s)
    (x total : Bag) (p : 0 < val t total) (a b : ℕ) :
    cut m s x total a b ↔ (a:ℝ) < b*(val t x/val t total) := by
  rw [cut,criterion h ht hs, replication,replication,← mul_div_assoc,lt_div_iff₀ p]

theorem separate {u v : ℝ} (hu : 0 ≤ u) (lt : u < v) :
    ∃ a b : ℕ, ¬ (a:ℝ) < b*u ∧ (a:ℝ) < b*v := by
  obtain ⟨b,hb⟩ := exists_nat_gt (1/(v-u))
  have k := (div_lt_iff₀ (sub_pos.mpr lt)).mp hb
  have q := Nat.floor_le (mul_nonneg (Nat.cast_nonneg b) hu)
  have r := Nat.lt_floor_add_one ((b:ℝ)*u)
  refine ⟨⌊(b:ℝ)*u⌋₊+1,b,?_,?_⟩ <;> push_cast <;> linarith

-- Uniqueness of the number recovered by the cut.
theorem unique (h : t*(t+1) = m) (ht : 0 < t) (hs : 0 < s)
    (x total : Bag) (p : 0 < val t total) {u : ℝ} (hu : 0 ≤ u)
    (rep : ∀ a b : ℕ, cut m s x total a b ↔ (a:ℝ) < b*u) :
    u = val t x/val t total := by
  have e (a b : ℕ) := (rep a b).symm.trans (ratio h ht hs x total p a b)
  rcases lt_trichotomy u (val t x/val t total) with lt|eq|gt
  · obtain ⟨a,b,i,j⟩ := separate hu lt
    exact (i ((e a b).mpr j)).elim
  · exact eq
  · have nn : 0 ≤ val t x := add_nonneg (mul_nonneg ht.le (Nat.cast_nonneg _)) (Nat.cast_nonneg _)
    obtain ⟨a,b,i,j⟩ := separate (div_nonneg nn p.le) gt
    exact (i ((e a b).mp j)).elim

noncomputable def mass (t : ℝ) (s : ℕ) (total x : Bag) (depth : ℕ) : ℝ :=
  val t x / ((rate t s)^depth * val t total)
theorem preserved (h : t*(t+1) = m) (ht : 0 < t) (hs : 0 < s)
    (total x : Bag) (n : ℕ) :
    mass t s total (step m s x) (n+1) = mass t s total x n := by
  have pr : 0 < rate t s := mul_pos (by exact_mod_cast hs) (by linarith)
  have stepEq := scaling h s x 1
  simp only [expand,pow_one] at stepEq
  unfold mass
  rw [stepEq,pow_succ',mul_assoc,mul_div_mul_left _ _ pr.ne']
theorem add (t : ℝ) (s : ℕ) (total x y : Bag) (n : ℕ) :
    mass t s total (x.1+y.1,x.2+y.2) n =
      mass t s total x n + mass t s total y n := by
  simp only [mass,val,Nat.cast_add]
  ring
theorem normalized (t : ℝ) (s : ℕ) (total : Bag) (p : 0 < val t total) :
    mass t s total total 0 = 1 := by simp [mass,p.ne']
noncomputable def root (m : ℕ) : ℝ := (Real.sqrt (1+4*m)-1)/2
theorem root_law (m : ℕ) (pos : 0 < m) :
    0 < root m ∧ root m*(root m+1) = m := by
  have pm : 0 < (m:ℝ) := by exact_mod_cast pos
  have sq := Real.sq_sqrt (show 0 ≤ 1+4*(m:ℝ) by linarith)
  have nn := Real.sqrt_nonneg (1+4*(m:ℝ))
  unfold root
  constructor <;> nlinarith

theorem split (m s : ℕ) (hm : 0 < m) (hs : 0 < s) :
    mass (root m) s (0,1) (s,0) 1 = root m/(root m+1) ∧
    mass (root m) s (0,1) (0,s) 1 = 1/(root m+1) := by
  have sp : (s:ℝ) ≠ 0 := by exact_mod_cast hs.ne'
  have p := (root_law m hm).1
  have q : root m + 1 ≠ 0 := by linarith
  simp only [mass,rate,val,Nat.cast_zero,Nat.cast_one,pow_one]
  constructor <;> field_simp <;> ring

theorem distinct :
    root 1/(root 1+1) < (1:ℝ)/2 ∧ (1:ℝ)/2 < root 3/(root 3+1) := by
  obtain ⟨p,q⟩ := root_law 1 (by decide)
  obtain ⟨u,v⟩ := root_law 3 (by decide)
  norm_num at q v
  constructor
  · rw [div_lt_div_iff₀ (by linarith : 0 < root 1+1) (by norm_num : (0:ℝ)<2)]
    nlinarith
  · rw [div_lt_div_iff₀ (by norm_num : (0:ℝ)<2) (by linarith : 0 < root 3+1)]
    by_contra! e; nlinarith [mul_nonneg (show 0 ≤ 1-root 3 by linarith) u.le]

#print axioms criterion
#print axioms unique
#print axioms preserved
#print axioms add
#print axioms normalized
#print axioms split
#print axioms distinct
end Recursive
