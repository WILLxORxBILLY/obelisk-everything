import ManyQuestions
/- Actual source axes on three real wires. 8 times each output matrix element,
   without division. The arbitrary ordered ring permits exact rational replay. -/
open Lean.Grind ManyQ
set_option autoImplicit false
set_option linter.unusedSectionVars false
namespace Twirl
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.LawfulOrderLT R]
    [Std.IsLinearOrder R] [OrderedRing R]

def unit (i : Fin 4) (g : C3 → R) : C3 → R :=
  match i with
  | 0 => g
  | 1 => E2 g
  | 2 => fun x => E3 g (x.1, !x.2.1, x.2.2)
  | 3 => fun x => if x.2.1 then -E3 g x else E3 g x

def applied (g : C3 → R) (x y : C3) :=
  2 * S [0,1,2,3] (fun i => unit i g x * unit i g y)

def target (g : C3 → R) (x y : C3) :=
  ip cases3 g g * dl x y +
  S [0,1,2,3,4] (fun i => ip cases3 g (axis i g) * mat axis i x y)

set_option maxHeartbeats 8000000 in
theorem twirl (g : C3 → R) (x y : C3) : applied g x y = target g x y := by
  obtain ⟨a,b,c⟩ := x
  obtain ⟨u,v,w⟩ := y
  cases a <;> cases b <;> cases c <;> cases u <;> cases v <;> cases w <;>
    simp [applied, target, unit, ip, dl, mat, cases3, axis, S, E1, E2, E3] <;> grind

theorem mix {ι : Type} (ss : List ι) (g : ι → C3 → R) (x y : C3) :
    S ss (fun i => applied (g i) x y) = S ss (fun i => target (g i) x y) :=
  S_congr _ _ _ (fun _ _ => twirl _ _ _)

-- λ is the imaginary fraction, a = 1 − x, b = |y|, m = max(a,2λb).
-- c follows from CP on the five spin Bell vectors. 4 times error is a + m.
theorem low (l a b m : R) (c : 2 ≤ 3*a + 2*b)
    (l0 : 0 ≤ l) (small : 3*l ≤ 1) (a0 : 0 ≤ a) (hm : 2*l*b ≤ m) :
    2*l ≤ a+m := by
  have := OrderedRing.mul_nonneg l0 (show 0 ≤ 3*a+2*b-2 by grind)
  have := OrderedRing.mul_nonneg a0 (show 0 ≤ 1-3*l by grind)
  grind

theorem high (l a b m : R) (c : 2 ≤ 3*a + 2*b)
    (l0 : 0 ≤ l) (large : 1 ≤ 3*l) (ha : a ≤ m) (hm : 2*l*b ≤ m) :
    4*l ≤ (1+3*l)*(a+m) := by
  have := OrderedRing.mul_nonneg l0 (show 0 ≤ 3*a+2*b-2 by grind)
  have := OrderedRing.mul_nonneg (show 0 ≤ 3*l-1 by grind) (show 0 ≤ m-a by grind)
  grind

theorem canonical (x : R) (cp : 0 ≤ 1-3*x) : 3*x ≤ 1 := by grind
-- The fifth diagonal entry is signed. Its absolute value is at most s4.
theorem anisotropic (s1 s2 s3 s4 t : R) (h1 : s2 ≤ s1) (h2 : s3 ≤ s2)
    (h4 : t ≤ s4) (bell : s1+s2+s3+s4-t ≤ 1) : 3*s3 ≤ 1 := by grind

-- Each of the four branches is an orthogonal signed permutation.
theorem orthogonal (i : Fin 4) (g h : C3 → R) :
    ip cases3 (unit i g) (unit i h) = ip cases3 g h := by
  match i with
  | 0 => rfl
  | 1 | 2 | 3 => simp [ip,S,cases3,unit,E2,E3] <;> grind

#print axioms orthogonal
#print axioms anisotropic
#print axioms twirl
#print axioms mix
#print axioms low
#print axioms high
#print axioms canonical
end Twirl
