import Std
namespace Continuous

-- Dimension bookkeeping at a cut, in rank units.
theorem charge (n e cost miss shared : Nat)
    (a : e ≤ cost) (b : n + e + miss ≤ n + cost + shared) :
    e + (miss - shared) ≤ cost := by omega

theorem available (n miss shared h : Nat)
    (a : miss ≤ n) (b : miss ≤ shared + h) :
    n ≤ n - miss + min h miss + shared := by omega

theorem worst (t p s j overlap : Nat)
    (a : p ≤ t) (b : s ≤ t)
    (c : overlap ≤ j + t - p) (d : overlap ≤ j + t - s) :
    overlap - j ≤ t - max p s := by omega

-- Middle cut at floor(M/2). Spanning either side to t-h costs 2(t-h)-1.
theorem length_floor (t h m p s : Nat)
    (a : t ≤ m) (b : p ≤ m / 2) (c : s ≤ m - m / 2)
    (d : t ≤ max p s + h) : max t (2*(t-h)-1) ≤ m := by omega

theorem length_attained (t h m i : Nat)
    (a : m = max t (2*(t-h)-1)) (b : i ≤ m) :
    t ≤ max (min i t) (min (m-i) t) + h := by omega

-- Restrict to Cv in K then complement the kernel of C.
theorem placement (k lost delta g : Nat) (a : delta ≤ 1)
    (b : k+1 ≤ lost + delta + (1-delta) + g) : k ≤ lost+g := by omega

theorem exposure (k left right old both g h : Nat)
    (a : old + both = left + right) (b : k ≤ old+g)
    (c : g+1 ≤ h) : k+1+both ≤ left+right+h := by omega

-- Collision at a cut where x and y cross. A hidden difference from J
-- cannot make their two images coincide in an injective frame.
theorem crossed {V : Type} (T F G : V → V) (x y : V)
    (inj : Function.Injective T) (l : T x = F x) (r : T y = G y)
    (ne : x ≠ y) : F x ≠ G y := by
  intro e
  exact ne (inj (l.trans (e.trans r.symm)))

-- An additive shortcut using just one movement requires equal directions
-- on two independent edges, by evaluation on the two separating inputs.
theorem merge {V : Type} (d e : V → Bool) (u v w : Bool)
    (x y : V) (dx : d x = true) (ex : e x = false)
    (dy : d y = false) (ey : e y = true)
    (eq : ∀ z, ((u && d z) ^^ (v && e z)) = (w && (d z ^^ e z))) :
    u = v := by
  have l := eq x
  have r := eq y
  simp [dx, ex] at l
  simp [dy, ey] at r
  exact l.trans r.symm

theorem parity_pressure (k M t h delta P E z : Nat)
    (l : k+1+delta ≤ t) (full : k+h ≤ delta+P+E)
    (newrank : P ≤ z) (marks : P+k+delta+z+t ≤ M+2)
    (cheap : h = 1) : 4*k+1 ≤ M+2*E := by omega

theorem external_impossible (k h delta P E : Nat)
    (a : 1 ≤ h) (b : P ≤ k) (c : E = 0) (d : delta = 0) :
    delta+P+E < k+h := by omega

#print axioms parity_pressure
#print axioms external_impossible
#print axioms charge
#print axioms available
#print axioms worst
#print axioms length_floor
#print axioms length_attained
#print axioms placement
#print axioms exposure
#print axioms crossed
#print axioms merge
end Continuous
