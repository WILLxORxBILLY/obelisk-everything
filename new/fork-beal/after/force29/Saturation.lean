import Std

/-! Report 29. Logical steps of the continuation-code rigidity proof.
The affine-flat construction, degree bound and wire-span arguments are written. -/
namespace Saturation29

abbrev Pair := Bool × Bool

def parallel (x y : Pair) : Prop :=
  (x.1 && y.2) = (x.2 && y.1)

theorem rectangle (p q a b c d : Bool)
    (h : ((((p ^^ a) ^^ c) && ((q ^^ b) ^^ d)) ^^
          ((p ^^ a) && (q ^^ b))) =
         (((p ^^ c) && (q ^^ d)) ^^ (p && q))) :
    parallel (a,b) (c,d) := by
  revert h
  unfold parallel
  cases p <;> cases q <;> cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem line (x y : Pair) (hx : x ≠ (false,false)) (hy : y ≠ (false,false))
    (h : parallel x y) : x = y := by
  obtain ⟨a,b⟩ := x
  obtain ⟨c,d⟩ := y
  revert hx hy h
  unfold parallel
  cases a <;> cases b <;> cases c <;> cases d <;> decide

/-- A single product with additive restrictions either uses one side only
    or its operands have a fixed affine dependence on the rectangle. -/
theorem dichotomy {U V : Type} (x : U → Pair) (y : V → Pair)
    (h : ∀ u v, parallel (x u) (y v)) :
    (∀ u, x u = (false,false)) ∨ (∀ v, y v = (false,false)) ∨
    ∃ l : Pair, l ≠ (false,false) ∧
      (∀ u, x u = (false,false) ∨ x u = l) ∧
      (∀ v, y v = (false,false) ∨ y v = l) := by
  classical
  by_cases hu : ∀ u, x u = (false,false)
  · exact .inl hu
  by_cases hv : ∀ v, y v = (false,false)
  · exact .inr (.inl hv)
  obtain ⟨i, hi⟩ := Classical.not_forall.mp hu
  obtain ⟨j, hj⟩ := Classical.not_forall.mp hv
  refine .inr (.inr ⟨x i, hi, ?_, ?_⟩)
  · intro u
    by_cases z : x u = (false,false)
    · exact .inl z
    · exact .inr ((line _ _ z hj (h u j)).trans (line _ _ hi hj (h i j)).symm)
  · intro v
    by_cases z : y v = (false,false)
    · exact .inl z
    · exact .inr (line _ _ hi z (h i v)).symm

/-- The other two points of the terminal plane have equal signals.
    The first signal takes opposite values there by affine parity. -/
theorem intersection (tr ts hr hs : Bool)
    (ht : (tr ^^ ts) = true) (r : tr = hr) (s : ts = hs) :
    (tr = true ∧ hr = true) ∨ (ts = true ∧ hs = true) := by
  revert tr ts hr hs
  decide

theorem cover (a b : Bool) : a = false ∨ b = false ∨ (a ^^ b) = false := by
  revert a b
  decide

theorem dependent (x y c r : Bool) (h : (x ^^ y) = (c ^^ r)) :
    (x && y) = ((x && (!c)) ^^ (x && r)) := by
  revert x y c r
  decide

theorem saturationGap (a : Nat) (ha : a ≥ 2) :
    2^(a-1) < 2^a - 1 := by
  obtain ⟨k,hk⟩ : ∃ k, a = k + 2 := ⟨a-2, by omega⟩
  rw [hk]
  have hp : 0 < 2^k := Nat.pow_pos (by decide)
  rw [show k + 2 - 1 = k + 1 by omega]
  simp only [Nat.pow_succ]
  omega

theorem shortcut (first lastBit q : Bool) (h : first = true → q = true) :
    (((lastBit ^^ (first ^^ lastBit) ^^ true) && (q ^^ true)) ^^ true ^^ lastBit ^^ q)
    = lastBit := by
  revert first lastBit q
  decide

end Saturation29

namespace Saturation29

-- A receiver where the two axes can meet at the origin.
theorem unpack (a b u v : Bool) (ha : a → v = false)
    (hb : b → u = false) (h : a || b) :
    (((a ^^ b) && (u ^^ v)) = if a then u else v) := by
  revert a b u v
  decide

theorem factor (a b s k : Nat) (hb : b ≥ 2) (hs : s ≥ a+2)
    (hk : k = 2*a+b-2) :
    k + (s-(a+1)) = s+a+b-4+1 ∧
    k + (s-(a+2)) = s+a+b-4 := by omega

end Saturation29
#print axioms Saturation29.rectangle
#print axioms Saturation29.line
#print axioms Saturation29.dichotomy
#print axioms Saturation29.intersection
#print axioms Saturation29.cover
#print axioms Saturation29.dependent
#print axioms Saturation29.saturationGap
#print axioms Saturation29.shortcut
#print axioms Saturation29.unpack
#print axioms Saturation29.factor
