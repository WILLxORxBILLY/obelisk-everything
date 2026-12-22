import Obelisk
import ObeliskV6.Analysis.Port.Derive
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Order.Field.Basic

namespace Third
open Universal Forcing.Progression
noncomputable section
variable {A : Type} [Zero A] (L : Exchange (Option A))

def triple (x : A) := L.R x (L.R 0 x)
def cut (e : A) := L.s (some 0) (some e) (L.s none (some 0) (some e))

theorem double (x : A) : N L.T 2 x = L.R x 0 := by
  have h := L.rc (L.mid x) 0 (L.R (L.mid x) 0)
  rw [L.rr,L.mid_spec] at h
  rw [← Forcing.Progression.succ (T := L.T) 1,one L.generated]
  exact h

theorem three (x : A) : N L.T 3 x = triple L x := by
  rw [← advance L.generated 2, double L]
  unfold Exchange.T
  rw [L.mid_eq (show L.R x 0 = L.R x 0 from rfl)]
  rfl

theorem split (e : A) : triple L e ≠ 0 ↔ L.R 0 e ≠ L.R e 0 := by
  unfold triple
  constructor
  · intro h k
    exact h (by rw [k,L.rr])
  · intro h k
    exact h ((L.rr e (L.R 0 e)).symm.trans (congrArg (L.R e) k))

/-- Count zero always returns. Only returns at one and two must be excluded. -/
theorem scale3 (t x : A) (ht : t ≠ 0) (hx : x ≠ 0) (last : triple L x ≠ 0) :
    triple L (L.V t (triple L x)) = L.V t x := by
  have low : ∀ y : A, y ≠ 0 → N L.T 0 y = 0 →
      ∀ i : ℕ, 0 < i → i < 3 → N L.T i y ≠ 0 := by
    intro y hy _ i hi hi'
    rcases (show i = 1 ∨ i = 2 by omega) with rfl|rfl
    · rwa [one L.generated]
    · rw [double L]
      exact fun h => hy ((L.reflect_fixed y 0).mp h).symm
  rw [← three L] at last
  have h := L.limited 0 3 low t x 3 ht hx rfl (by decide) (by decide) last
  rwa [three L,three L] at h

theorem invert3 (e : A) (he : e ≠ 0) :
    cut L e = L.D e (some (triple L e)) := by
  have fix : L.D e (some (L.R 0 e)) = some (L.R 0 e) :=
    (L.fixed _ _ (show some e ≠ some (L.R 0 e) from
      fun h => he ((L.reflect_fixed _ _).mp (Option.some.inj h.symm))) _).mpr (.inr rfl)
  have h := L.dc e none (some e) (some (L.R 0 e))
  rw [L.point,L.di he,L.df he,fix] at h
  unfold cut
  rw [L.point]
  exact h.symm

theorem any_root {e x : A} (he : e ≠ 0) (hx : triple L x = e) :
    triple L e ≠ 0 ∧ cut L e = some x := by
  have xn : x ≠ 0 := by
    intro z
    apply he
    rw [← hx,z,triple,L.r0,L.r0]
  have h := scale3 L e x he xn (by rw [hx]; exact he)
  rw [hx,L.vf he] at h
  constructor
  · rw [h]
    exact L.vn he xn
  · rw [invert3 L e he,h,L.dp he (L.vn he xn),L.vv he]

theorem exact_gate (e : A) (he : e ≠ 0) :
    (∃! r, triple L r = e) ↔ L.R 0 e ≠ L.R e 0 := by
  rw [← split L]
  constructor
  · rintro ⟨r,hr,_⟩
    exact (any_root L he hr).1
  · intro h
    have eq := scale3 L e e he he h
    rw [L.vf he] at eq
    refine ⟨_,eq,?_⟩
    intro y hy
    exact Option.some.inj ((any_root L he hy).2.symm.trans (any_root L he eq).2)

theorem canonical {H : Obelisk.One.Op (Option A)} (ax : Obelisk.One.Axiom H)
    (e : A) (he : e ≠ 0) :
    let E := ((Obelisk.One.axiom_iff H).mp ax).exchange (Obelisk.One.room he)
    ∃! r, triple E r = e ∧ cut E e = some r := by
  let E := ((Obelisk.One.axiom_iff H).mp ax).exchange (Obelisk.One.room he)
  have h : E.R 0 e ≠ E.R e 0 := by
    intro k
    have f := ax.fourth none (some 0) (some e) (by simp) (by simp)
      (fun p => he (Option.some.inj p.symm))
    apply f.2.2.2.2.2.2
    change E.s none (some 0) (some e) = E.s none (some e) (some 0)
    rw [E.point,E.point,k]
  obtain ⟨r,hr,uniq⟩ := (exact_gate E e he).mpr h
  exact ⟨r,⟨hr,(any_root E he hr).2⟩,fun y hy => uniq y hy.1⟩

variable {P : Type} (B : Exchange P)
def move : List (P × P) → P → P
  | [], x => x
  | (a,b)::w, x => B.s a b (move w x)

theorem transport (w : List (P × P)) (i o r e : P)
    (h : B.s i r (B.s i o r) = e) :
    B.s (move B w i) (move B w r)
      (B.s (move B w i) (move B w o) (move B w r)) = move B w e := by
  induction w with
  | nil => exact h
  | cons ab w ih =>
    rcases ab with ⟨a,b⟩
    simp only [move]
    rw [← B.carry,← B.carry,ih]

theorem lower {W Y Z : Type} (read : W → Y) (target : W → Z)
    (a b : W) (same : read a = read b) (diff : target a ≠ target b) :
    ¬ ∃ D : {r // ∃ w, read w = r} → Z, ∀ w, D ⟨read w,w,rfl⟩ = target w := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => diff (h a b same)
end
end Third
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Third.double
#print axioms Third.three
#print axioms Third.split
#print axioms Third.scale3
#print axioms Third.invert3
#print axioms Third.any_root
#print axioms Third.exact_gate
#print axioms Third.canonical
#print axioms Third.transport
#print axioms Third.lower

namespace Third
section
variable {K : Type} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

def num (x y : K) := x^2-y^2
def den (x y : K) := x^2+y^2
def response (x y : K) := num x y / den x y

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem scale (x y a b : K) :
    den (a*x-b*y) (b*x+a*y) = den a b * den x y := by
  unfold den
  ring

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem twin (x y a b : K) :
    num (a*x-b*y) (b*x+a*y) + num (a*x+b*y) (a*y-b*x) =
      2 * num a b * num x y := by
  unfold num
  ring

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem agree (x y a b : K) :
    response (a*x-b*y) (b*x+a*y) + response (a*x+b*y) (a*y-b*x) =
    2 * response a b * response x y := by
  have d : den (a*x+b*y) (a*y-b*x) = den a b * den x y := by unfold den; ring
  unfold response
  rw [scale,d,← add_div, twin, ← mul_div_assoc 2 (num a b) (den a b),div_mul_div_comm]

theorem third_test (x y : K) (h : den x y ≠ 0) :
    3 * response x y = 1 ↔ x^2 = 2*y^2 := by
  unfold response
  rw [← mul_div_assoc,div_eq_iff h]
  unfold num den
  constructor <;> intro e <;> linarith

theorem price (u v : K) (bound : v ≤ 1) :
    2 ≤ 4 * (3*u-1) + 3 * (3*(1-u)-(u+v)) := by
  linarith

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem cost_even (u : K) :
    5*(3*u-1) + 3*(3*(1-u)-(u+u)) = 4 := by ring

theorem lift (x y : K) (h : x^2 = 2*y^2) :
    den x y = 3*y^2 := by unfold den; linarith

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem word_step (p q : K) :
    den (p^2-q^2) (2*p*q) = (p^2+q^2)^2 := by unfold den; ring

end
end Third
#print axioms Third.scale
#print axioms Third.twin
#print axioms Third.agree
#print axioms Third.third_test
#print axioms Third.price
#print axioms Third.cost_even
#print axioms Third.lift
#print axioms Third.word_step

namespace Signed
abbrev V := ℚ × ℚ
def A (v : V) : V := (v.1,-v.2)
def B (v : V) : V := ((v.1+4*v.2)/3,(2*v.1-v.2)/3)
def U (v : V) := B (A v)
def W (v : V) := A (B v)

theorem axes : B (2,1) = (2,1) ∧ B (1,-1) = (-1,1) := by
  constructor <;> ext <;> norm_num [B]

theorem uniqueMatrix (a b c d : ℚ)
    (p : 2*a+b = 2) (q : 2*c+d = 1) (r : a-b = -1) (s : c-d = 1) (v : V) :
    (a*v.1+b*v.2,c*v.1+d*v.2) = B v := by
  have ha : a = 1/3 := by linarith
  have hb : b = 4/3 := by linarith
  have hc : c = 2/3 := by linarith
  have hd : d = -1/3 := by linarith
  ext <;> simp only [ha,hb,hc,hd,B] <;> ring

theorem reverse (v : V) : U (W v) = v ∧ W (U v) = v := by
  constructor <;> ext <;> simp [U,W,A,B] <;> ring

theorem metric (v : V) :
    (U v).1^2 + 2*(U v).2^2 = v.1^2 + 2*v.2^2 := by
  simp only [U,B,A]
  ring

theorem sum (v : V) :
    (U v + W v) + ((U v + W v) + (U v + W v)) = v + v := by
  ext <;> simp [U,W,A,B] <;> ring

def linearRead (f : V → ℚ) := ∀ x y, f (x+y) = f x + f y
def avg (f : V → ℚ) (v : V) := (f (U v)+f (W v))/2
def walk (f : V → ℚ) : ℕ → V → ℚ
  | 0 => f
  | n+1 => avg (walk f n)

theorem shrink {f : V → ℚ} (h : linearRead f) (v : V) :
    3 * avg f v = f v := by
  have k := congrArg f (sum v)
  simp only [show ∀ x y, f (x+y) = f x + f y from h] at k
  unfold avg
  linarith

theorem repeated {f : V → ℚ} (h : linearRead f) (n : ℕ) (v : V) :
    walk f n v = f v / 3^n := by
  induction n generalizing v with
  | zero => simp [walk]
  | succ n ih =>
    rw [walk,avg,ih,ih,pow_succ,← add_div]
    have k := shrink h v
    unfold avg at k
    rw [show f (U v)+f (W v) = 2*f v/3 by linarith]
    simp only [div_eq_mul_inv,mul_inv_rev]
    ring

theorem tie {f : V → ℚ} (h : linearRead f) {v : V} (e : f (U v) = f (W v)) (n : ℕ) :
    walk f n (U v) + walk f n (U v) = walk f n v - walk f n (U v) := by
  have k := shrink h v
  unfold avg at k
  have b : f v = 3*f (U v) := by linarith
  rw [repeated h,repeated h,b]
  ring

theorem realized (n : ℕ) :
    walk Prod.fst n (U (1,0)) + walk Prod.fst n (U (1,0)) =
      walk Prod.fst n (1,0) - walk Prod.fst n (U (1,0)) := by
  apply tie
  · intro x y
    rfl
  · norm_num [U,W,B,A]

end Signed
#print axioms Signed.axes
#print axioms Signed.uniqueMatrix
#print axioms Signed.reverse
#print axioms Signed.metric
#print axioms Signed.sum
#print axioms Signed.shrink
#print axioms Signed.repeated
#print axioms Signed.tie
#print axioms Signed.realized
