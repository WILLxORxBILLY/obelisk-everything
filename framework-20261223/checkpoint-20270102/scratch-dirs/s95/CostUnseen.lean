/-! # What a law in the bare register can read. Lean 4.15.0, core only. Agent-written (framework session), Dec 28, 2026.
An item is its derivation (decision 2). Its meaning is its profile (F3). x = 1, y = 2, x + y = 3 (one bare pair). -/
namespace CostUnseen
inductive Item where
  | start (i : Nat) : Item
  | made (u v : Item) : Item
deriving DecidableEq
def mean : Item → Nat | .start 0 => 1 | .start _ => 2 | .made u v => Nat.xor (mean u) (mean v)
def B (a b : Nat) : Bool := a != 0 && b != 0 && a != b
/-- what a probe reads of an item: the outcome for every meaning -/
def profile (u : Item) : List Bool := [0, 1, 2, 3].map (B (mean u))
/-- cost: how many firings are inside the item (O13.1's "cost") -/
def cost : Item → Nat | .start _ => 0 | .made u v => cost u + cost v + 1
def x : Item := .start 0
def y : Item := .start 1
/-- a correction: x turned by y twice, [[x, y], y] -/
def back : Item := .made (.made x y) y
/-- **1. x and [[x, y], y] read the same to every probe, and differ in cost** (F13, O13.1: "no observable distinguishes `a` from `[[a,b],b]` except cost and trace") -/
theorem same_profile_other_cost : profile back = profile x ∧ cost back = 2 ∧ cost x = 0 := by decide
/-- **2. So any law that reads a pair by probes gives the same verdict for (x, y) and ([[x, y], y], y).** -/
theorem probe_law_agrees (g : List Bool → List Bool → Bool) : g (profile back) (profile y) = g (profile x) (profile y) := by
  rw [same_profile_other_cost.1]
/-- a size limit, with L = 0: a pair acts only if neither item holds a firing ("only start items act with each other") -/
def small (u v : Item) : Bool := B (mean u) (mean v) && cost u == 0 && cost v == 0
/-- **3. A size limit is not a law of that kind: it tells the two pairs apart.** This holds for every limit L < 2, and L = 0 needs no number. -/
theorem size_is_not_a_probe_law : small x y = true ∧ small back y = false ∧
    ¬ ∃ g : List Bool → List Bool → Bool, ∀ u v, small u v = g (profile u) (profile v) := by
  refine ⟨by decide, by decide, fun ⟨g, h⟩ => ?_⟩
  have a := h x y; have b := h back y
  rw [same_profile_other_cost.1] at b
  rw [← a] at b; exact absurd b (by decide)
end CostUnseen
#print axioms CostUnseen.same_profile_other_cost
#print axioms CostUnseen.probe_law_agrees
#print axioms CostUnseen.size_is_not_a_probe_law
