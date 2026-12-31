import Std
namespace Mixed
set_option autoImplicit false
structure Row where
  x : Rat
  y : Rat
  z : Rat

def pair (a b : Row) : Row :=
  ⟨a.y*b.z+a.z*b.y,a.x*b.z+a.z*b.x,a.x*b.y+a.y*b.x⟩
def dot (h u : Row) : Rat := h.x*u.x+h.y*u.y+h.z*u.z
def nn (u : Row) := 0 ≤ u.x ∧ 0 ≤ u.y ∧ 0 ≤ u.z
def per (a b c : Row) : Rat :=
  a.x*b.y*c.z+a.x*b.z*c.y+a.y*b.x*c.z+a.y*b.z*c.x+a.z*b.x*c.y+a.z*b.y*c.x
theorem expand (a b c : Row) : per a b c = dot (pair a b) c := by
  simp only [per,dot,pair]
  grind
theorem swap (a b c : Rat) :
  pair ⟨a,b,c⟩ ⟨b,a,c⟩ = ⟨(a+b)*c,(a+b)*c,a^2+b^2⟩ := by
  simp only [pair, Row.mk.injEq]; grind
theorem dotPos {h u : Row} (hh : nn h) (hu : nn u) : 0 ≤ dot h u := by
  have a := Rat.mul_nonneg hh.1 hu.1
  have b := Rat.mul_nonneg hh.2.1 hu.2.1
  have c := Rat.mul_nonneg hh.2.2 hu.2.2
  unfold dot
  grind
structure Port where
  u : Row
  minor : Rat
def total (w : Row → Rat) (ps : List Port) : Rat :=
  (ps.map fun p => p.minor*w p.u).sum

-- One unmatched place. All exterior sizes are allowed.
theorem contract (ps : List Port) (w : Row → Rat) (a b : Row) (d budget : Rat)
    (hd : 0 ≤ d)
    (ok : ∀ p ∈ ps, 0 ≤ p.minor ∧ dot (pair a b) p.u ≤ d*w p.u)
    (rest : total w ps ≤ budget) :
    total (per a b) ps ≤ d*budget := by
  apply Rat.le_trans _ (Rat.mul_le_mul_of_nonneg_left rest hd)
  clear rest
  induction ps with
  | nil => simp [total]
  | cons p ps ih =>
    have h := ok p (by simp)
    have g := ih (fun q hq => ok q (List.mem_cons_of_mem _ hq))
    have f := Rat.mul_le_mul_of_nonneg_left h.2 h.1
    simp only [total,List.map_cons,List.sum_cons,expand] at g ⊢
    rw [Rat.mul_add, show d*(p.minor*w p.u) = p.minor*(d*w p.u) by grind]
    grind

-- Product weights on an arbitrary finite type expansion.
-- Each factor is bounded above by its own maximal value, which need
-- not come from the same parameter as any other term.
structure Monomial (α : Type) where
  coeff : Rat
  value : α → Rat
  cap : Rat
def mass {α : Type} (ts : List (Monomial α)) (x : α) :=
  (ts.map fun t => t.coeff*t.value x).sum
def envelope {α : Type} (ts : List (Monomial α)) :=
  (ts.map fun t => t.coeff*t.cap).sum
def good {α : Type} (t : Monomial α) : Prop :=
  0 ≤ t.coeff ∧ (∀ x, 0 ≤ t.value x ∧ t.value x ≤ t.cap) ∧ ∃ x, t.value x = t.cap
theorem dominate {α : Type} (ts : List (Monomial α))
    (ht : ∀ t ∈ ts, good t) (x : α) :
    0 ≤ mass ts x ∧ mass ts x ≤ envelope ts ∧
    ∀ t ∈ ts, t.coeff*t.value x ≤ mass ts x := by
  induction ts with
  | nil => simp [mass,envelope]
  | cons t ts ih =>
    have h := ht t (by simp)
    have g := ih (fun q hq => ht q (List.mem_cons_of_mem _ hq))
    have a := Rat.mul_nonneg h.1 (h.2.1 x).1
    have b := Rat.mul_le_mul_of_nonneg_left (h.2.1 x).2 h.1
    simp only [mass,envelope,List.map_cons,List.sum_cons,List.mem_cons] at g ⊢
    refine ⟨by grind, by grind, ?_⟩
    intro q hq
    rcases hq with eq | mem
    · subst q; grind
    · have := g.2.2 q mem; grind

theorem sandwich {α : Type} (ts : List (Monomial α))
    (ht : ∀ t ∈ ts, good t) (x : α) (M : Rat)
    (hm : ∀ y, mass ts y ≤ M) :
    mass ts x ≤ envelope ts ∧ envelope ts ≤ (ts.length : Rat)*M := by
  refine ⟨(dominate ts ht x).2.1, ?_⟩
  have each : ∀ t ∈ ts, t.coeff*t.cap ≤ M := by
    intro t he
    obtain ⟨y,hy⟩ := (ht t he).2.2
    rw [← hy]
    exact Rat.le_trans ((dominate ts ht y).2.2 t he) (hm y)
  clear ht hm
  induction ts with
  | nil => simp [envelope]
  | cons t ts ih =>
    have h := each t (by simp)
    have g := ih (fun q hq => each q (List.mem_cons_of_mem _ hq))
    simp only [envelope,List.map_cons,List.sum_cons,List.length_cons] at g ⊢
    rw [show ((↑(ts.length+1)) : Rat) = (ts.length:Rat)+1 by simp, Rat.add_mul]
    grind

-- Rational barriers for the exact two-mark obstruction on (3,3,1).
def below (u v : Nat) : Prop := 2*18^6*u^3 < 6^6*(v-2*u)^2*(v-u)
def above (u v : Nat) : Prop := 2*18^6*u^3 > 6^6*(v-2*u)^2*(v-u)
instance (u v : Nat) : Decidable (below u v) := by unfold below; infer_instance
instance (u v : Nat) : Decidable (above u v) := by unfold above; infer_instance

theorem barriers : below 768310981835 10000000000000 ∧ above 768310981836 10000000000000 ∧
    442077862^6*(10000000000000-2*768310981835)*(10000000000000-768310981835) < (10^8)^6*18^3*10000000000000^2 ∧
    (10^8)^6*18^3*10000000000000^2 < 442077863^6*(10000000000000-2*768310981836)*(10000000000000-768310981836) ∧
    (19:Nat)*10^16 < 442077862^2 := by decide
#print axioms expand
#print axioms swap
#print axioms contract
#print axioms sandwich
#print axioms barriers
end Mixed

namespace Mixed
-- Squared prices for eliminating a degree-two column, with the exact
-- determinant remainder. X,Y are exterior prices and a,b column weights.
theorem eliminate (a b X Y p q w : Rat)
    (hp : a^2+X^2 ≤ p^2) (hq : b^2+Y^2 ≤ q^2)
    (h0 : 0 ≤ w) (hw : w ≤ a*Y+b*X) : w^2 ≤ p^2*q^2 := by
  have sq (t : Rat) : 0 ≤ t^2 := by
    have z : 0 ≤ t*t := by
      rcases (Rat.le_total : 0 ≤ t ∨ t ≤ 0) with h|h
      · exact Rat.mul_nonneg h h
      · have := Rat.mul_nonneg (show 0 ≤ -t by grind) (show 0 ≤ -t by grind)
        grind
    grind
  have h := Rat.mul_nonneg (show 0 ≤ a*Y+b*X-w by grind)
    (show 0 ≤ a*Y+b*X+w by grind)
  have ht := sq (a*b-X*Y)
  have hy := sq b
  have hu := sq Y
  have g := Rat.mul_le_mul_of_nonneg_right hp (show 0 ≤ b^2+Y^2 by grind)
  have i := Rat.mul_le_mul_of_nonneg_left hq (sq p)
  grind

def axis (i : Fin 3) : Row :=
  if i=0 then ⟨1,3,3⟩ else if i=1 then ⟨3,1,3⟩ else ⟨3,3,1⟩
def cost (h : Row) : Rat := h.x^2+h.y^2+h.z^2
theorem cofactorTest : ∀ i j : Fin 3,
    cost (pair (axis i) (axis j)) = (if i=j then 396 else 388) ∧
    (i=j ↔ ((i=1 ↔ j=1) ∧ (i=2 ↔ j=2))) := by decide +kernel
#print axioms eliminate
#print axioms cofactorTest
end Mixed

theorem originalUpper :
    let n : Nat := 10^12
    let h : Nat := 461202327834
    h^3*(n-h) > 2*3^6*(n-2*h)^4 ∧
    (n-h)^2*n^2*10^36 < 4472855^6*(n-2*h)^4 := by decide
#print axioms originalUpper
