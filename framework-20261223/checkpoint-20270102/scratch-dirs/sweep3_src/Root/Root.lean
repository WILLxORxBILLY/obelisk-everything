import Mathlib.Data.Rat.Lemmas
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Recovering all exchange laws from one family of exchanges
One port is written none. Its complement has the additive structure of
the rationals. Only exchanges using that one port are given a formula.
-/
namespace Universal
abbrev P := Option ℚ
abbrev pt : ℚ → P := some

structure System where
  s : P → P → P → P
  sym : ∀ a b x, s a b x = s b a x
  fix : ∀ a b, s a b a = a
  twice : ∀ a b x, s a b (s a b x) = x
  carry : ∀ a b c d x, s a b (s c d x) = s (s a b c) (s a b d) (s a b x)
  reciprocal : ∀ a b c d, a ≠ b → c ≠ d → s a b c = d → s c d a = b
  root : ∀ a x : ℚ, s none (pt a) (pt x) = pt (2*a - x)

namespace System
variable (L : System)
def j (t : ℚ) := L.s (pt t) (pt (-t))
def J (t x : ℚ) := (L.j t (pt x)).getD 0
def shift (t : ℚ) := L.s none (pt (t/2)) ∘ L.s none (pt 0)

theorem shift_pt (t x : ℚ) : L.shift t (pt x) = pt (x+t) := by
  simp only [shift,Function.comp_apply,root]
  congr 1
  ring

theorem shift_carry (t : ℚ) (a b x : P) :
    L.shift t (L.s a b x) = L.s (L.shift t a) (L.shift t b) (L.shift t x) := by
  simp only [shift,Function.comp_apply]
  rw [L.carry none (pt 0), L.carry none (pt (t/2))]

theorem midpoint (a b : ℚ) (h : a ≠ b) : L.s (pt a) (pt b) none = pt ((a+b)/2) := by
  apply L.reciprocal _ _ _ _ (by simp [pt]) (fun e => h (Option.some.inj e))
  rw [L.root]
  congr 1
  ring

theorem jInf {t : ℚ} (h : t ≠ 0) : L.j t none = pt 0 := by
  unfold j
  rw [L.midpoint t (-t) (by intro eq; apply h; linarith)]
  simp

theorem jTwice (t : ℚ) (x : P) : L.j t (L.j t x) = x := L.twice ..

theorem jZero {t : ℚ} (h : t ≠ 0) : L.j t (pt 0) = none := by
  have e := L.jTwice t none
  rw [L.jInf h] at e
  exact e

theorem jCarry (t : ℚ) (a b x : P) :
    L.j t (L.s a b x) = L.s (L.j t a) (L.j t b) (L.j t x) := L.carry ..

theorem jPt {t x : ℚ} (ht : t ≠ 0) (hx : x ≠ 0) : L.j t (pt x) = pt (L.J t x) := by
  unfold J
  cases e : L.j t (pt x) with
  | none =>
    have k := L.jTwice t (pt x)
    rw [e,L.jInf ht] at k
    exact (hx (Option.some.inj k.symm)).elim
  | some y => rfl

theorem nz (t x : ℚ) (ht : t ≠ 0) (hx : x ≠ 0) : L.J t x ≠ 0 := by
  intro e
  have h := L.jTwice t (pt x)
  rw [L.jPt ht hx,e,L.jZero ht] at h
  contradiction

theorem fixed (t : ℚ) : L.J t t = t := by
  simp only [J,j,L.fix]
  rfl

theorem jTwicePt {t x : ℚ} (ht : t ≠ 0) (hx : x ≠ 0) : L.J t (L.J t x) = x := by
  have h := L.jTwice t (pt x)
  rw [L.jPt ht hx,L.jPt ht (L.nz t x ht hx)] at h
  exact Option.some.inj h

/-- The reciprocal exchange forces how doubling is transported. -/
theorem double {t x : ℚ} (ht : t ≠ 0) (hx : x ≠ 0) :
    L.j t (pt (2*x)) = pt (L.J t x / 2) := by
  have e := L.jCarry t none (pt x) (pt 0)
  rw [L.root,sub_zero,L.jInf ht,L.jZero ht,L.jPt ht hx,
      L.midpoint _ _ (Ne.symm (L.nz _ _ ht hx)),zero_add] at e
  exact e

theorem half {t : ℚ} (ht : t ≠ 0) : L.j t (pt (t/2)) = pt (2*t) := by
  have h := L.jTwice t (pt (2*t))
  rw [L.double ht ht,L.fixed] at h
  exact h

theorem step (t x : ℚ) (ht : t ≠ 0) (hx : x ≠ 0) (hx' : x+t ≠ 0) :
    L.J t (x+t) = t - L.J t (t + L.J t x) := by
  have k := L.shift_carry t (pt t) (pt (-t)) (pt x)
  change L.shift t (L.j t (pt x)) = _ at k
  rw [L.jPt ht hx,L.shift_pt,L.shift_pt,L.shift_pt,L.shift_pt,neg_add_cancel,
    ← two_mul, L.sym (pt (2*t))] at k
  have h := L.jCarry t none (pt (t/2)) (L.j t (pt (x+t)))
  rw [L.jInf ht,L.half ht,L.jTwice,← k,L.jPt ht hx',L.root] at h
  have e := congrArg (L.j t) h
  rw [L.jTwice] at e
  have f := congrArg (fun p : P => p.getD 0) e
  change 2*(t/2) - L.J t (x+t) = L.J t (L.J t x+t) at f
  rw [add_comm t]
  linarith

theorem odd (t x : ℚ) (ht : t ≠ 0) (hx : x ≠ 0) :
    L.J t (-x) = -L.J t x := by
  have h := L.jCarry t none (pt 0) (pt x)
  rw [L.root,mul_zero,zero_sub,L.jInf ht,L.jZero ht,L.sym (pt 0) none,
      L.jPt ht hx, L.root,mul_zero,zero_sub,L.jPt ht (neg_ne_zero.mpr hx)] at h
  exact Option.some.inj h

/-- Every symmetry fixing the root and origin carries repeated sums.
No assumption of covariance under an external matrix group. -/
theorem multiples (f : P → P) (inf : f none = none) (o : f (pt 0) = pt 0)
    (cov : ∀ a b x, f (L.s a b x) = L.s (f a) (f b) (f x))
    (x y : ℚ) (h : f (pt x) = pt y) (n : ℕ) : f (pt (n*x)) = pt (n*y) := by
  induction n using Nat.twoStepInduction with
  | zero => simpa using o
  | one => simpa using h
  | more n ih ih' =>
    have e := cov none (pt ((↑(n+1 : ℕ):ℚ)*x)) (pt (n*x))
    rw [L.root,inf,ih,ih',L.root] at e
    push_cast at e ⊢
    rw [show 2*((↑n+1)*x) - ↑n*x = (↑n+2)*x by ring,
        show 2*((↑n+1)*y) - ↑n*y = (↑n+2)*y by ring] at e
    exact e

theorem companion (t x : ℚ) (n : ℕ) (ht : t ≠ 0) (hx : x ≠ 0) (_hn : 0 < n) :
    L.J t (n*x) = L.J (L.J t x) (n*L.J t x) := by
  let y := L.J t x
  have hy : y ≠ 0 := L.nz t x ht hx
  let f := L.j t ∘ L.j y
  have inf : f none = none := by simp only [f,Function.comp_apply,L.jInf hy,L.jZero ht]
  have o : f (pt 0) = pt 0 := by simp only [f,Function.comp_apply,L.jZero hy,L.jInf ht]
  have cov (a b z : P) : f (L.s a b z) = L.s (f a) (f b) (f z) := by
    simp only [f, Function.comp_apply]
    rw [L.jCarry y, L.jCarry t]
  have h : f (pt y) = pt x := by
    simp only [f,Function.comp_apply]
    rw [L.jPt hy hy,L.fixed]
    exact (L.jPt ht hx ▸ L.jTwice t (pt x) : L.j t (pt (L.J t x)) = pt x)
  have m := L.multiples f inf o cov y x h n
  have e := congrArg (L.j t) m
  simp only [f,Function.comp_apply,L.jTwice] at e
  exact congrArg (fun p : P => p.getD 0) e.symm

/-- Knowing all the centered exchanges gives every finite pair by shifting. -/
theorem translate (t u x : ℚ) :
    L.s (pt (t+u)) (pt (-t+u)) (pt (x+u)) = L.shift u (L.j t (pt x)) := by
  unfold j
  rw [L.shift_carry,L.shift_pt,L.shift_pt,L.shift_pt]

end System
end Universal
#print axioms Universal.System.step
#print axioms Universal.System.companion

