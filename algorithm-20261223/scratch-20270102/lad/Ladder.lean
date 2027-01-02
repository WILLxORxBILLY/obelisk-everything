namespace Ladder
inductive Q3 | X | Z | Y deriving DecidableEq
open Q3
/-- States: positions 0..n, then Z = n + 1 and Y = n + 2 (`minimality-from-otherness/README.md`, the table). -/
def ans (n s : Nat) (q : Q3) : Bool :=
  if s = 1 then q != X else if s = n + 1 then q != Z else if s = n + 2 then q != Y else false
def step (n s : Nat) : Q3 → Nat
  | X => if s ≤ n then min n (s + 1) else if s = n + 1 then n + 2 else n + 1
  | Z => if s ≤ n then (if s = 0 then n + 1 else if s = 1 then n + 2 else if s = n then n + 1 else 0)
         else if s = n + 1 then 0 else 1
  | Y => if s ≤ n then (if s = 0 then n + 2 else if s = 1 then n + 1 else 0)
         else if s = n + 1 then 1 else 0
def run (n s : Nat) : List Q3 → Nat
  | [] => s
  | q :: w => run n (step n s q) w
/-- The change seen when q then q' is asked at state s. -/
def change (n s : Nat) (q q' : Q3) : Bool := xor (ans n s q) (ans n (step n s q) q')
/-- The nine trials as observations (history from state 0, two questions, observed change). -/
def obs : List (List Q3 × Q3 × Q3 × Bool) :=
  [([], X, X, false), ([], Z, Z, false), ([], Y, Y, false)] ++
  ([(X, Z, Y), (X, Y, Z), (Z, X, Y), (Z, Y, X), (Y, X, Z), (Y, Z, X)].flatMap fun (i, j, k) =>
    [([], i, j, true), ([i], j, k, true), ([i, j], k, i, false)])
section
variable (n : Nat) (hn : 3 ≤ n)
include hn
set_option linter.unusedSectionVars false
theorem s0X : step n 0 X = 1 := by
  simp only [step, Nat.min_def]; repeat' (first | rfl | omega | split)
theorem s0Z : step n 0 Z = n + 1 := by
  simp only [step, Nat.min_def]; repeat' (first | rfl | omega | split)
theorem s0Y : step n 0 Y = n + 2 := by
  simp only [step, Nat.min_def]; repeat' (first | rfl | omega | split)
theorem s1X : step n 1 X = 2 := by
  simp only [step, Nat.min_def]; repeat' (first | rfl | omega | split)
theorem s1Z : step n 1 Z = n + 2 := by
  simp only [step, Nat.min_def]; repeat' (first | rfl | omega | split)
theorem s1Y : step n 1 Y = n + 1 := by
  simp only [step, Nat.min_def]; repeat' (first | rfl | omega | split)
theorem sZX : step n (n + 1) X = n + 2 := by
  simp only [step, Nat.min_def]; repeat' (first | rfl | omega | split)
theorem sZZ : step n (n + 1) Z = 0 := by
  simp only [step, Nat.min_def]; repeat' (first | rfl | omega | split)
theorem sZY : step n (n + 1) Y = 1 := by
  simp only [step, Nat.min_def]; repeat' (first | rfl | omega | split)
theorem sYX : step n (n + 2) X = n + 1 := by
  simp only [step, Nat.min_def]; repeat' (first | rfl | omega | split)
theorem sYZ : step n (n + 2) Z = 1 := by
  simp only [step, Nat.min_def]; repeat' (first | rfl | omega | split)
theorem sYY : step n (n + 2) Y = 0 := by
  simp only [step, Nat.min_def]; repeat' (first | rfl | omega | split)
theorem a0 (q : Q3) : ans n 0 q = false := by
  simp only [ans]; repeat' (first | rfl | omega | split)
theorem a1 (q : Q3) : ans n 1 q = (q != X) := by
  simp only [ans]; repeat' (first | rfl | omega | split)
theorem a2 (q : Q3) : ans n 2 q = false := by
  simp only [ans]; repeat' (first | rfl | omega | split)
theorem aZ (q : Q3) : ans n (n + 1) q = (q != Z) := by
  simp only [ans]; repeat' (first | rfl | omega | split)
theorem aY (q : Q3) : ans n (n + 2) q = (q != Y) := by
  simp only [ans]; repeat' (first | rfl | omega | split)
/-- It fits the nine trials. -/
theorem fits : ∀ o ∈ obs, change n (run n 0 o.1) o.2.1 o.2.2.1 = o.2.2.2 := by
  intro o ho
  simp only [obs, List.mem_append, List.mem_cons, List.mem_singleton, List.flatMap_cons, List.flatMap_nil,
    List.append_nil, List.not_mem_nil, or_false] at ho
  rcases ho with (h | h | h) | ((h | h | h) | (h | h | h) | (h | h | h) | (h | h | h) | (h | h | h) | (h | h | h)) <;> subst h <;>
    simp only [run, change, s0X n hn, s0Z n hn, s0Y n hn, s1X n hn, s1Z n hn, s1Y n hn, sZX n hn, sZZ n hn,
      sZY n hn, sYX n hn, sYZ n hn, sYY n hn, a0 n hn, a1 n hn, a2 n hn, aZ n hn, aY n hn] <;> decide
/-- It repeats immediately: asking the same question twice gives the same answer, everywhere. -/
theorem repeats (s : Nat) (hs : s ≤ n + 2) (q : Q3) : ans n s q = ans n (step n s q) q := by
  cases q <;> simp only [ans, step, Nat.min_def] <;> repeat' (first | rfl | omega | split)
theorem run_append (s : Nat) (w1 w2 : List Q3) : run n s (w1 ++ w2) = run n (run n s w1) w2 := by
  induction w1 generalizing s with
  | nil => rfl
  | cons q w ih => exact ih _
theorem runX (k : Nat) (hk : k ≤ n) : ∀ t, run n k (List.replicate t X) = min n (k + t) := by
  intro t
  induction t generalizing k with
  | zero => simp [run]; omega
  | succ t ih =>
    show run n (step n k X) (List.replicate t X) = _
    have e : step n k X = min n (k + 1) := by simp only [step]; rw [if_pos hk]
    rw [e, ih _ (by omega)]; omega
theorem runX_side : ∀ t, run n (n + 1) (List.replicate t X) = (if t % 2 = 0 then n + 1 else n + 2) ∧
    run n (n + 2) (List.replicate t X) = (if t % 2 = 0 then n + 2 else n + 1) := by
  intro t
  induction t with
  | zero => simp [run]
  | succ t ih =>
    show run n (step n (n + 1) X) _ = _ ∧ run n (step n (n + 2) X) _ = _
    rw [sZX n hn, sYX n hn, ih.2, ih.1]
    constructor
    · by_cases h : t % 2 = 0
      · rw [if_pos h, if_neg (show ¬ (t + 1) % 2 = 0 by omega)]
      · rw [if_neg h, if_pos (show (t + 1) % 2 = 0 by omega)]
    · by_cases h : t % 2 = 0
      · rw [if_pos h, if_neg (show ¬ (t + 1) % 2 = 0 by omega)]
      · rw [if_neg h, if_pos (show (t + 1) % 2 = 0 by omega)]
/-- Every state is reached from 0. -/
theorem reach (s : Nat) (hs : s ≤ n + 2) : ∃ w, run n 0 w = s := by
  by_cases h : s ≤ n
  · exact ⟨List.replicate s X, by rw [runX n hn 0 (by omega)]; omega⟩
  · by_cases h' : s = n + 1
    · exact ⟨[Z], by rw [h']; exact s0Z n hn⟩
    · exact ⟨[Y], by rw [show s = n + 2 by omega]; exact s0Y n hn⟩
def Sep (n u v : Nat) : Prop := (u = 0 ∧ v = n + 1) ∨ (u = n + 1 ∧ v = 0) ∨ (u = 0 ∧ v = 1) ∨ (u = 1 ∧ v = 0)
theorem sep_pos (i j : Nat) (hij : i < j) (hj : j ≤ n) :
    ∃ w, Sep n (run n i w) (run n j w) ∧ Sep n (run n j w) (run n i w) := by
  refine ⟨List.replicate (n - 1 - i) X ++ [Z], ?_⟩
  rw [run_append n hn, run_append n hn, runX n hn i (by omega), runX n hn j hj]
  have e1 : min n (i + (n - 1 - i)) = n - 1 := by omega
  have e2 : min n (j + (n - 1 - i)) = n := by omega
  rw [e1, e2]
  have z1 : run n (n - 1) [Z] = 0 := by
    show step n (n - 1) Z = 0
    simp only [step]; repeat' (first | rfl | omega | split)
  have z2 : run n n [Z] = n + 1 := by
    show step n n Z = n + 1
    simp only [step]; repeat' (first | rfl | omega | split)
  rw [z1, z2]; unfold Sep; omega
theorem sep_side (k : Nat) (hk : k ≤ n) (side : Nat) (hside : side = n + 1 ∨ side = n + 2) :
    ∃ w, Sep n (run n k w) (run n side w) ∧ Sep n (run n side w) (run n k w) := by
  let t := if side = n + 1 then (n - k) + (n - k) % 2 else (n - k) + 1 - (n - k) % 2
  refine ⟨List.replicate t X ++ [Y], ?_⟩
  rw [run_append n hn, run_append n hn, runX n hn k hk]
  have pk : min n (k + t) = n := by
    show min n (k + (if side = n + 1 then (n - k) + (n - k) % 2 else (n - k) + 1 - (n - k) % 2)) = n
    split <;> omega
  have ps : run n side (List.replicate t X) = n + 1 := by
    rcases hside with h | h
    · rw [h, (runX_side n hn t).1]
      have : t % 2 = 0 := by show (if side = n + 1 then _ else _) % 2 = 0; rw [if_pos h]; omega
      rw [if_pos this]
    · rw [h, (runX_side n hn t).2]
      have : t % 2 = 1 := by
        show (if side = n + 1 then _ else _) % 2 = 1; rw [if_neg (by omega)]; omega
      rw [if_neg (by omega)]
  rw [pk, ps]
  have y1 : run n n [Y] = 0 := by
    show step n n Y = 0
    simp only [step]; repeat' (first | rfl | omega | split)
  have y2 : run n (n + 1) [Y] = 1 := sZY n hn
  rw [y1, y2]; unfold Sep; omega
/-- Any two different states are driven by one word to a pair the trials separate. -/
theorem separate (s t : Nat) (hs : s ≤ n + 2) (ht : t ≤ n + 2) (hst : s ≠ t) :
    ∃ w, Sep n (run n s w) (run n t w) := by
  by_cases ps : s ≤ n <;> by_cases pt : t ≤ n
  · rcases Nat.lt_or_gt_of_ne hst with h | h
    · obtain ⟨w, h1, _⟩ := sep_pos n hn s t h pt; exact ⟨w, h1⟩
    · obtain ⟨w, _, h2⟩ := sep_pos n hn t s h ps; exact ⟨w, h2⟩
  · obtain ⟨w, h1, _⟩ := sep_side n hn s ps t (by omega); exact ⟨w, h1⟩
  · obtain ⟨w, _, h2⟩ := sep_side n hn t pt s (by omega); exact ⟨w, h2⟩
  · refine ⟨[Z], ?_⟩
    rcases (show (s = n + 1 ∧ t = n + 2) ∨ (s = n + 2 ∧ t = n + 1) by omega) with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · show Sep n (step n (n + 1) Z) (step n (n + 2) Z); rw [sZZ n hn, sYZ n hn]; unfold Sep; omega
    · show Sep n (step n (n + 2) Z) (step n (n + 1) Z); rw [sZZ n hn, sYZ n hn]; unfold Sep; omega
/-- All futures differ. -/
theorem futures_differ (s t : Nat) (hs : s ≤ n + 2) (ht : t ≤ n + 2) (hst : s ≠ t) :
    ∃ w q, ans n (run n s w) q ≠ ans n (run n t w) q := by
  obtain ⟨w, h⟩ := separate n hn s t hs ht hst
  refine ⟨w, ?_⟩
  rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> rw [h1, h2]
  · exact ⟨X, by rw [a0 n hn, aZ n hn]; decide⟩
  · exact ⟨X, by rw [a0 n hn, aZ n hn]; decide⟩
  · exact ⟨Z, by rw [a0 n hn, a1 n hn]; decide⟩
  · exact ⟨Z, by rw [a0 n hn, a1 n hn]; decide⟩
/-- The Unbounded Irreducibility Theorem, for every n ≥ 3 (n + 3 states): no two states can be identified. Any
    identification closed under the questions forces two trial observations with the same questions and the same
    state but different observed changes. -/
theorem no_merge (s t : Nat) (hs : s ≤ n + 2) (ht : t ≤ n + 2) (hst : s ≠ t) (R : Nat → Nat → Prop) (hR : R s t)
    (closed : ∀ u v q, R u v → R (step n u q) (step n v q))
    (consistent : ∀ o ∈ obs, ∀ o' ∈ obs, o.2.1 = o'.2.1 → o.2.2.1 = o'.2.2.1 →
      R (run n 0 o.1) (run n 0 o'.1) → o.2.2.2 = o'.2.2.2) : False := by
  have prop : ∀ w u v, R u v → R (run n u w) (run n v w) := by
    intro w; induction w with
    | nil => intro u v h; exact h
    | cons q w ih => intro u v h; exact ih _ _ (closed u v q h)
  obtain ⟨w, h⟩ := separate n hn s t hs ht hst
  have r := prop w s t hR
  have mZ : ([] , Z, X, true) ∈ obs := by simp [obs]
  have mZ' : ([X, Y], Z, X, false) ∈ obs := by simp [obs]
  have m1 : ([], X, Z, true) ∈ obs := by simp [obs]
  have m1' : ([Z, Y], X, Z, false) ∈ obs := by simp [obs]
  have rXY : run n 0 [X, Y] = n + 1 := by show step n (step n 0 X) Y = n + 1; rw [s0X n hn, s1Y n hn]
  have rZY : run n 0 [Z, Y] = 1 := by show step n (step n 0 Z) Y = 1; rw [s0Z n hn, sZY n hn]
  rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> rw [h1, h2] at r
  · exact absurd (consistent _ mZ _ mZ' rfl rfl (by rw [rXY]; exact r)) (by decide)
  · exact absurd (consistent _ mZ' _ mZ rfl rfl (by rw [rXY]; exact r)) (by decide)
  · exact absurd (consistent _ m1 _ m1' rfl rfl (by rw [rZY]; exact r)) (by decide)
  · exact absurd (consistent _ m1' _ m1 rfl rfl (by rw [rZY]; exact r)) (by decide)
end
end Ladder
