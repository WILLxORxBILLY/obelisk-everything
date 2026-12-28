/-! # Step 58: the start fixes the weights too (rechecks the other session's MEASURE result)
Framework session, Dec 26. Lean 4.15.0 core. Source of the result: branch
`claude/modest-ramanujan-xt1cwm`, `deep-pass-20261222/open-questions/MEASURE-FROM-THE-PROCESS.md`.

One other pair: meanings x, y and z = x + y, each other to the other two. Under steps 51–54 every
ordered positive comparison is performed exactly once and leaves one item with the summed profile.
So in a round the new comparisons are those not performed before: with counts `c` now and `o` one
round earlier, meaning z gains 2(c_x c_y − o_x o_y), and likewise for x and y.
* `minimal_start`: from F2's minimal start (one x, one y) the counts are (1,1,0), (1,1,2), (5,5,2),
  (21,21,50), (2101,2101,882): exactly the other session's numbers.
* `never_settles`: the share of z against x flips above and below 1 for eight rounds.
* `uniform_stays`: from one item per meaning the counts stay equal for ever (every round, all sizes
  of count).
So the weights are not produced by running. Like the frame (step 56), they are a fact of the start. -/
namespace StartFixesWeights

structure St where
  x : Nat
  y : Nat
  z : Nat
  ox : Nat
  oy : Nat
  oz : Nat
deriving DecidableEq, Repr

def step (s : St) : St :=
  { x := s.x + 2 * (s.y * s.z - s.oy * s.oz)
    y := s.y + 2 * (s.x * s.z - s.ox * s.oz)
    z := s.z + 2 * (s.x * s.y - s.ox * s.oy)
    ox := s.x, oy := s.y, oz := s.z }

def run : Nat → St → St
  | 0, s => s
  | n + 1, s => run n (step s)

def minimal : St := ⟨1, 1, 0, 0, 0, 0⟩
def counts (s : St) : Nat × Nat × Nat := (s.x, s.y, s.z)

theorem minimal_start :
    counts (run 0 minimal) = (1, 1, 0) ∧ counts (run 1 minimal) = (1, 1, 2) ∧
    counts (run 2 minimal) = (5, 5, 2) ∧ counts (run 3 minimal) = (21, 21, 50) ∧
    counts (run 4 minimal) = (2101, 2101, 882) := by decide

/-- z exceeds x after odd rounds and falls below it after even rounds, rounds 1 to 8 -/
theorem never_settles :
    (List.range 8).all (fun n =>
      let s := run (n + 1) minimal
      if n % 2 == 0 then decide (s.x < s.z) else decide (s.z < s.x)) = true := by decide

/-- a uniform state stays uniform: from one item per meaning, the weights are equal for ever -/
theorem uniform_step (n k : Nat) :
    let s := step ⟨n, n, n, k, k, k⟩
    s.x = s.y ∧ s.y = s.z ∧ s.ox = s.oy ∧ s.oy = s.oz := by
  simp [step]

theorem uniform_stays : ∀ r n k, let s := run r ⟨n, n, n, k, k, k⟩; s.x = s.y ∧ s.y = s.z := by
  intro r
  induction r with
  | zero => intro n k; simp [run]
  | succ r ih =>
    intro n k
    have h : step ⟨n, n, n, k, k, k⟩ =
        ⟨n + 2 * (n * n - k * k), n + 2 * (n * n - k * k), n + 2 * (n * n - k * k), n, n, n⟩ := by
      simp [step]
    show (run r (step ⟨n, n, n, k, k, k⟩)).x = (run r (step ⟨n, n, n, k, k, k⟩)).y ∧
      (run r (step ⟨n, n, n, k, k, k⟩)).y = (run r (step ⟨n, n, n, k, k, k⟩)).z
    rw [h]; exact ih _ _
end StartFixesWeights
#print axioms StartFixesWeights.minimal_start
#print axioms StartFixesWeights.never_settles
#print axioms StartFixesWeights.uniform_stays
