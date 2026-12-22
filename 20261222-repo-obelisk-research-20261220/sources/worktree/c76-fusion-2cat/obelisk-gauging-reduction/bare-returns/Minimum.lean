import Obelisk
import Mathlib.Tactic

set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 10000

namespace Relief

abbrev Draw := Fin 64
abbrev Col := Fin 12

-- Exact contraction profiles, with closed-loop scalar absorbed into the coefficient.
def profiles : Array (Nat × Nat × Nat) := #[
  (1,1,0), (17,17,0), (51,51,0), (255,255,0),
  (146028888081,146028888081,0), (1103806595329,1103806595329,0),
  (2267742740481,2267742740481,0), (18764712120593,18764712120593,0),
  (35253091566081,35253091566081,0), (56294136361779,56294136361779,0),
  (225395588779263,1095216660735,224300372118528),
  (281470681808895,281470681808895,0)]

def row (t : Bool) (i : Draw) (j : Col) : Int :=
  let (a,b,c) := profiles[j.val]!
  if t then (b.testBit i.val).toInt - (c.testBit i.val).toInt
  else (a.testBit i.val).toInt

def exception (i : Draw) := (224300372118528 : Nat).testBit i.val

def census : Array (Array Nat) := #[
  #[0, 0, 0, 52, 172, 668, 1436, 2738, 3674, 3830, 2770, 1172, 252, 22],
  #[0, 0, 0, 2, 6, 39, 65, 105, 74, 20, 2, 0, 0, 0],
  #[0, 0, 26, 72, 386, 1025, 2893, 5511, 8700, 9944, 8305, 4730, 1498, 182],
  #[0, 2, 3, 17, 46, 185, 417, 929, 1378, 1558, 1161, 497, 116, 12],
  #[0, 0, 0, 0, 6, 14, 46, 44, 40, 16, 2, 0, 0, 0],
  #[0, 0, 2, 14, 232, 792, 2544, 5324, 9064, 11246, 10412, 6570, 2314, 322],
  #[0, 0, 15, 41, 138, 236, 390, 444, 488, 406, 283, 148, 42, 4],
  #[0, 0, 3, 6, 39, 75, 163, 216, 258, 158, 32, 0, 0, 0],
  #[0, 0, 15, 41, 138, 236, 390, 444, 488, 406, 283, 148, 42, 4],
  #[0, 11, 31, 242, 734, 2660, 6352, 13742, 22579, 30095, 29929, 21222, 9707, 2066],
  #[1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
  #[0, 0, 0, 0, 21, 84, 494, 1339, 2953, 4463, 4861, 3377, 1229, 172]]
def expansion : Array (Nat × Nat × Int) := #[
  (0, 10, 16384),
  (1, 3, -16384),
  (1, 3, -16384),
  (2, 3, 32768),
  (1, 9, -1024),
  (2, 2, 1024),
  (2, 2, 1024),
  (3, 3, -1024),
  (1, 9, -1024),
  (2, 2, 1024),
  (2, 2, 1024),
  (3, 3, -1024),
  (2, 9, 2048),
  (3, 9, -64),
  (3, 9, -64),
  (4, 11, 64)]
def weights (j : Col) : Int :=
  if j = 2 then 4096 else if j = 3 then -2048 else if j = 9 then -128
  else if j = 10 then 16384 else if j = 11 then 64 else 0

def calcNum (t : Bool) (i : Draw) : Int :=
  ((List.finRange 12).map fun j => row t i j * weights j).sum

def rawNum (t : Bool) (i : Draw) : Int :=
  let g := i.val / 8
  let hOdd := (i.val % 8).testBit 1
  if g = 0 then (if hOdd then 14400 else 18368)
  else if g = 4 then (if hOdd then 16448 else 16320)
  else if g = 1 ∨ g = 5 then (if hOdd then (if t then -16320 else 16448) else -64)
  else 0

theorem agreesWithReplay : ∀ (t : Bool) (i : Draw), calcNum t i = rawNum t i := by
  decide +kernel

def sumSq (t : Bool) : Int := ((List.finRange 64).map fun i => (rawNum t i)^2).sum

def click (t : Bool) : ℚ := (sumSq t : ℚ) / (8192 * 4^5)^2

theorem normalizedRates : click false = 49521/536870912 ∧
    click true = 49265/536870912 ∧ click false - click true = 1/2097152 := by
  decide +kernel

def seen (j : Col) (d : Fin 14) := 0 < (census[j.val]!)[d.val]!
theorem key : ∀ (j : Col) (d : Fin 14), 0 < (census[j.val]!)[d.val]! →
    (j = 10 → d.val = 0) ∧ (j = 11 → 4 ≤ d.val) := by decide +kernel

theorem signs : ∀ i j, row true i j =
    if exception i && (j == 10) then -row false i j else row false i j := by decide +kernel
theorem onlyTwo : ∀ i j, exception i = true → j ≠ 10 → j ≠ 11 →
    row false i j = 0 := by decide +kernel

-- Two resolutions of a single projector can change the overlay loop count by at most one.
abbrev Res (n : Nat) := Fin n → Bool
def near {n : Nat} (a b : Res n) : Prop := ∃ i, ∀ j, j ≠ i → a j = b j
theorem diameter {n : Nat} (d : Res n → Nat)
    (step : ∀ a b, near a b → d b ≤ d a + 1) (x y : Res n) : d y ≤ d x+n := by
  let path (k : Nat) : Res n := fun j => if j.val < k then y j else x j
  have aux : ∀ k, k ≤ n → d (path k) ≤ d x + k := by
    intro k
    induction k with
    | zero => intro _; simp [path]
    | succ k ih =>
      intro hk
      have h : near (path k) (path (k+1)) := by
        refine ⟨⟨k,hk⟩,?_⟩
        intro j hj
        have ne : j.val ≠ k := fun h => hj (Fin.ext h)
        unfold path
        split <;> split <;> first | rfl | omega
      exact (step _ _ h).trans (Nat.add_le_add_right (ih (by omega)) _)
  have last : path n = y := by funext j; simp [path,j.isLt]
  simpa only [last] using aux n le_rfl

structure Diagram (n : Nat) where
  col : Res n → Col
  dist : Res n → Fin 14
  coefficient : Res n → ℝ
  valid : ∀ a, seen (col a) (dist a)
  localChange : ∀ a b, near a b → (dist b).val ≤ (dist a).val+1

variable {n : Nat} (p : Diagram n)
def branch (t : Bool) (i : Draw) : ℝ :=
  ∑ a, p.coefficient a * (row t i (p.col a) : ℝ)

theorem belowFour (h : n < 4) (i : Draw) :
    (branch p false i)^2 = (branch p true i)^2 := by
  by_cases neg : ∃ a, p.col a = 10
  · obtain ⟨a,ha⟩ := neg
    have pos (b) : p.col b ≠ 11 := by
      intro hb
      have u := (key _ _ (p.valid a)).1 ha
      have v := (key _ _ (p.valid b)).2 hb
      have w := diameter (fun x => (p.dist x).val) p.localChange a b
      omega
    by_cases ex : exception i = true
    · have m : branch p true i = -branch p false i := by
        unfold branch
        rw [← Finset.sum_neg_distrib]
        apply Finset.sum_congr rfl
        intro b _
        by_cases e : p.col b = 10
        · simp [signs,ex,e]
        · simp [signs,onlyTwo i _ ex e (pos b)]
      rw [m,neg_sq]
    · simp [branch,signs,ex]
  · push Not at neg
    have m : branch p true i = branch p false i := by
      apply Finset.sum_congr rfl
      intro a _
      simp [signs,neg a]
    rw [m]

theorem lower (h : n < 4) :
    (∑ i, (branch p false i)^2) = ∑ i, (branch p true i)^2 :=
  Finset.sum_congr rfl fun i _ => belowFour p h i

def contribution (j : Col) (i : Fin 16) : Int :=
  let (_,k,w) := expansion[i.val]!
  if k = j.val then w else 0

theorem aggregate : ∀ j : Col,
    ((List.finRange 16).map (contribution j)).sum = weights j := by decide +kernel
theorem four : click false ≠ click true := by decide +kernel
end Relief
-- Axiom audit
#print axioms Relief.agreesWithReplay
#print axioms Relief.normalizedRates
#print axioms Relief.key
#print axioms Relief.signs
#print axioms Relief.onlyTwo
#print axioms Relief.diameter
#print axioms Relief.belowFour
#print axioms Relief.lower
#print axioms Relief.aggregate
#print axioms Relief.four
