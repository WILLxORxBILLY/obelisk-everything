/-! Realization (3-studies/otherness/inevitability/boundary.md, lines 84 to 92): every relabelling-invariant table of
    three-colour patterns occurs. Step 1: the test gadgets; step 2: the OR chain. -/
namespace Realize
open SwitchSAT
/-- Test gadget for "x differs from palette vertex a": internal vertices y, w1, w2, w3, w4 (offsets 1 to 5 after the
    bit b); palette colours fixed as 0, 1, 2. Edges are given on local names: 0 = x, 1 = b, 2..6 = y, w1..w4,
    7, 8, 9 = palette 0, 1, 2. -/
def testEdges : Fin 3 → List (Nat × Nat)
  | 0 => [(1, 9), (3, 0), (3, 1), (3, 9), (4, 0), (4, 1), (4, 8)]
  | 1 => [(2, 9), (3, 0), (3, 2), (3, 9), (4, 0), (4, 2), (4, 7), (1, 2), (1, 9)]
  | 2 => [(2, 7), (3, 0), (3, 2), (3, 7), (4, 0), (4, 2), (4, 8), (1, 9), (5, 2), (5, 1), (5, 9), (6, 2), (6, 1), (6, 7)]
/-- Local colouring: x, b, then y, w1..w4, then the palette. -/
def lc (x b y w1 w2 w3 w4 : Fin 3) : Nat → Fin 3
  | 0 => x | 1 => b | 2 => y | 3 => w1 | 4 => w2 | 5 => w3 | 6 => w4 | 7 => 0 | 8 => 1 | _ => 2
def okE (E : List (Nat × Nat)) (c : Nat → Fin 3) : Bool := E.all fun e => c e.1 != c e.2
/-- The test gadget for a forces b = [x ≠ a], in colours 0 (false) and 1 (true), and allows it. -/
theorem test_ok : ∀ a x b : Fin 3,
    (∃ y ∈ allF, ∃ w1 ∈ allF, ∃ w2 ∈ allF, ∃ w3 ∈ allF, ∃ w4 ∈ allF, okE (testEdges a) (lc x b y w1 w2 w3 w4) = true) ↔
    b = (if x = a then 0 else 1) := by decide
/-- The OR chain on booleans: incoming e, literals ls. -/
def chainB : Bool → List Bool → Prop
  | e, [] => e = true
  | e, [l] => ¬ (e = l ∧ l = false)
  | e, l :: ls => ∃ u : Bool, ¬ (e = l ∧ l = u) ∧ chainB (!u) ls
theorem chainB_iff : ∀ (ls : List Bool) (e : Bool), ls ≠ [] → (chainB e ls ↔ (e || ls.any id) = true)
  | [], _, h => absurd rfl h
  | [l], e, _ => by simp only [chainB, List.any_cons, List.any_nil]; cases e <;> cases l <;> simp
  | l :: l' :: ls, e, _ => by
    simp only [chainB]
    have ih := chainB_iff (l' :: ls) 
    constructor
    · intro ⟨u, h1, h2⟩
      have := (ih (!u) (by simp)).mp h2
      simp only [List.any_cons, id] at this ⊢
      revert h1 this; cases e <;> cases l <;> cases u <;> simp
    · intro h
      simp only [List.any_cons, id] at h
      by_cases hel : (e || l) = true
      · refine ⟨false, by revert hel; cases e <;> cases l <;> simp, (ih true (by simp)).mpr rfl⟩
      · refine ⟨true, by revert hel; cases e <;> cases l <;> simp, (ih false (by simp)).mpr ?_⟩
        revert h hel; cases e <;> cases l <;> simp
end Realize
