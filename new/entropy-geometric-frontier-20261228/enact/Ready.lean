import Mathlib.Basic.Real.Basic
import Mathlib.Data.Rat.Lemmas
import Mathlib.Data.Nat.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! Equal odds at the packet-counter incidences. No uniform terminal prior.
The number of panels is compressed by the actual neighbour multiplicities. -/
set_option autoImplicit false
namespace Ready

theorem square {r : ℚ} {k : ℕ} (h : r^2 = k) (hr : 0 ≤ r) :
    k.sqrt ^ 2 = k ∧ (k.sqrt : ℚ) = r := by
  obtain ⟨z, hz⟩ := (Rat.isSquare_natCast_iff (n:=k)).mp ⟨r, by rw [← sq, h]⟩
  rw [hz, Nat.sqrt_eq]
  refine ⟨sq _, ?_⟩
  rw [hz, Nat.cast_mul] at h
  nlinarith [show (0:ℚ) ≤ z by positivity]

/-- For ANY first lottery with a active edges out of n, rational depth
and exact shell force two integer squares. -/
theorem cleared {a n : ℕ} {d t : ℚ} (hn : 0 < n) (hd : 0 ≤ d)
    (chart : t = d^2 + a / (n : ℚ)) (shell : 64 * (a : ℚ) / n = 3*t^2) :
    let h := Nat.sqrt (3*a*n)
    let j := Nat.sqrt (3*n*(8*h-3*a))
    h^2 = 3*a*n ∧ j^2 = 3*n*(8*h-3*a) ∧ (j : ℚ) = 3*n*d := by
  have hp : (0:ℚ) < n := by positivity
  have ht : 0 ≤ t := by rw [chart]; positivity
  have s : 64 * (a : ℚ) = 3*t^2*n := (div_eq_iff hp.ne').mp shell
  have sq1 : (3*(n:ℚ)*t/8)^2 = ((3*a*n : ℕ):ℚ) := by
    push_cast
    linear_combination (-3*(n:ℚ)/64)*s
  obtain ⟨e,h⟩ := square sq1 (by positivity)
  have c : t*n = d^2*n + a := by rw [chart,add_mul,div_mul_cancel₀ _ hp.ne']
  have y : 3*(a:ℚ) ≤ 8*↑(Nat.sqrt (3*a*n)) := by
    rw [h]
    nlinarith [show 0 ≤ d^2*(n:ℚ) by positivity]
  have hy : 3*a ≤ 8*Nat.sqrt (3*a*n) := by exact_mod_cast y
  have sq2 : (3*(n:ℚ)*d)^2 = ((3*n*(8*Nat.sqrt (3*a*n)-3*a) : ℕ):ℚ) := by
    rw [Nat.cast_mul, Nat.cast_sub hy]
    push_cast
    rw [h]
    linear_combination (-9*(n:ℚ))*c
  exact ⟨e,square sq2 (by positivity)⟩

def test (a p m b : ℕ) : Bool :=
  let n := a+p+m+b
  let h := Nat.sqrt (3*a*n)
  let j := Nat.sqrt (3*n*(8*h-3*a))
  0 < a && 64*a ≤ 3*n && h^2 == 3*a*n && j^2 == 3*n*(8*h-3*a) &&
    3*p ≤ 3*(m+b)+j && 3*m ≤ 3*(p+b)+j && j ≤ 3*(p+m+b)

def cap (a p m b : ℕ) : Bool :=
  let n := a+p+m+b
  259116*a ≤ 881*8*n || 259116*(p+m+b) ≤ 881*286*n ||
    259116*(p+b) ≤ 881*269*n || 259116*(m+b) ≤ 881*17*n

def panel (b i j k l : ℕ) : Bool :=
  let a := b+i+j+k+l
  let p := i+j+269*(k+l)
  let m := i+17*j+k+17*l
  !(test a p m b) && cap a p m b

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 12000 in
theorem all_panels : ∀ (b : Fin 31) (i : Fin 3) (j k : Fin 2) (l : Fin 3),
    panel b i j k l = true := by decide +kernel

#print axioms square
#print axioms cleared
#print axioms all_panels
end Ready

namespace Ready

/-- These bounds need only the support restrictions on each possible first hit.
In particular the remaining late mass may be split by an arbitrary rational rule. -/
theorem excludes {a p m b n : ℕ} (hn : n = a+p+m+b) (ha : 0 < a)
    (no : test a p m b = false) {d t : ℚ} (hd : 0 ≤ d)
    (left : (p:ℚ) ≤ m+b+n*d) (right : (m:ℚ) ≤ p+b+n*d)
    (limit : (n:ℚ)*d ≤ p+m+b) (ht : t ≤ 1)
    (chart : t = d^2 + a / (n:ℚ)) : 64 * (a:ℚ) / n ≠ 3*t^2 := by
  intro shell
  have nn : 0 < n := by omega
  have np : (0:ℚ) < n := by positivity
  have tt : 0 ≤ t := by rw [chart]; positivity
  have bound : 64*a ≤ 3*n := by
    have v : 64*(a:ℚ)/n ≤ 3 := by nlinarith
    exact_mod_cast (div_le_iff₀ np).mp v
  let j := Nat.sqrt (3*n*(8*Nat.sqrt (3*a*n)-3*a))
  obtain ⟨he,je,(eq : (j:ℚ) = _)⟩ := cleared nn hd chart shell
  have lo : 3*p ≤ 3*(m+b)+j := by
    exact_mod_cast (show 3*(p:ℚ) ≤ 3*(m+b)+(j:ℚ) from by linarith)
  have hi : 3*m ≤ 3*(p+b)+j := by
    exact_mod_cast (show 3*(m:ℚ) ≤ 3*(p+b)+(j:ℚ) from by linarith)
  have top : j ≤ 3*(p+m+b) := by
    exact_mod_cast (show (j:ℚ) ≤ 3*(p+m+b) from by linarith)
  have yes : test a p m b = true := by
    simp only [test, ← hn, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
    exact ⟨⟨⟨⟨⟨⟨ha,bound⟩,he⟩,je⟩,lo⟩,hi⟩,top⟩
  rw [yes] at no
  contradiction

/-- Four unavoidable capacity cuts. The same inequalities apply for real routing. -/
theorem upper {a p m b n : ℕ} (hn : n = a+p+m+b) (ha : 0 < a)
    (cert : cap a p m b = true) {s : ℝ}
    (act : 8*(n:ℝ)*s ≤ a) (late : 286*(n:ℝ)*s ≤ p+m+b)
    (align : 269*(n:ℝ)*s ≤ p+b) (mixed : 17*(n:ℝ)*s ≤ m+b) :
    s ≤ 881/259116 := by
  have np : (0:ℝ) < n := by exact_mod_cast (show 0 < n by omega)
  apply le_of_mul_le_mul_left _ np
  simp only [cap, ← hn, Bool.or_eq_true, decide_eq_true_eq] at cert
  rcases cert with ((h|h)|h)|h
  · have c : 259116*(a:ℝ) ≤ 881*8*n := by exact_mod_cast h
    linarith
  · have c : 259116*((p:ℝ)+m+b) ≤ 881*286*n := by exact_mod_cast h
    linarith
  · have c : 259116*((p:ℝ)+b) ≤ 881*269*n := by exact_mod_cast h
    linarith
  · have c : 259116*((m:ℝ)+b) ≤ 881*17*n := by exact_mod_cast h
    linarith

theorem certified (b : Fin 31) (i : Fin 3) (j k : Fin 2) (l : Fin 3) :
    let a : ℕ := b.val+i.val+j.val+k.val+l.val
    let p : ℕ := i.val+j.val+269*(k.val+l.val)
    let m : ℕ := i.val+17*j.val+k.val+17*l.val
    test a p m b = false ∧ cap a p m b = true := by
  simpa only [panel, Bool.and_eq_true, Bool.not_eq_true'] using all_panels b i j k l

#print axioms excludes
#print axioms upper
#print axioms certified
end Ready
