import Std
namespace Fair

-- An increasing control with a fair exit from each nonterminal state must stop.
theorem exit (q : Nat → Nat) (step : ∀ i, q i ≤ q (i+1))
    (live : ∀ i, q i < 5 → ∃ j, i ≤ j ∧ (q j = q i → q j < q (j+1))) :
    ∃ i, 5 ≤ q i := by
  have mono : ∀ i j, i ≤ j → q i ≤ q j := by
    intro i j h
    induction h with
    | refl => exact Nat.le_refl _
    | step _ ih => exact Nat.le_trans ih (step _)
  have byLevel : ∀ k, k ≤ 5 → ∃ i, k ≤ q i := by
    intro k
    induction k with
    | zero => exact fun _ => ⟨0,Nat.zero_le _⟩
    | succ k ih =>
      intro h
      obtain ⟨i,hi⟩ := ih (by omega)
      by_cases final : 5 ≤ q i
      · exact ⟨i, by omega⟩
      obtain ⟨j,hj,hpush⟩ := live i (by omega)
      have a := mono i j hj
      have b := step j
      exact ⟨j+1, by omega⟩
  exact byLevel 5 (Nat.le_refl _)

def parity (k : Nat) : Bool :=
  (((k ^^^ (k >>> 1) ^^^ (k >>> 2) ^^^ (k >>> 3) ^^^
      (k >>> 4) ^^^ (k >>> 5)) &&& 1) == 1)
def pair (a b : Nat) : Bool :=
  parity (((a >>> 3) ||| ((a &&& 7) <<< 3)) &&& b)
def turn (a b : Nat) := if pair a b then a ^^^ b else b
def test (a b p : Nat) :=
  let z := turn p a
  if pair a z then (if pair b z == pair b a then 0 else 1) else 2
def branch (a b x y z p : Nat) :=
  match test a b p with
  | 0 => x
  | 1 => y
  | _ => z
def move (s p : Nat) :=
  match s with
  | 0 => branch 54 5 1 5 2 p
  | 1 => branch 5 51 5 3 1 p
  | 2 => branch 62 5 5 3 4 p
  | 3 => branch 13 51 5 6 3 p
  | 4 => branch 8 51 5 6 4 p
  | _ => s

def cert (f states : List Nat) (bit : Nat) : Bool :=
  let palette := f.map (test 51 13)
  states.contains 0 &&
  (([0,1,2].all (fun t => palette.contains t)) == (bit == 1)) &&
  states.all (fun s =>
    (if s < 5 then f.any (fun p => decide (s < move s p)) else s == 5 + bit) &&
    f.all (fun p => decide (s ≤ move s p) && states.contains (move s p)))

-- Every admitted stream using a checked row retains the invariant and returns
-- the requested bit. Fairness is supplied, without a bounded waiting time.
theorem correct (f states : List Nat) (bit : Nat) (ok : cert f states bit = true)
    (p q : Nat → Nat) (visits : ∀ i, p i ∈ f)
    (fair : ∀ a ∈ f, ∀ i, ∃ j, i ≤ j ∧ p j = a)
    (start : q 0 = 0) (run : ∀ i, q (i+1) = move (q i) (p i)) :
    (∀ i, 5 ≤ q i → q i = 5+bit) ∧ ∃ i, q i = 5+bit := by
  simp only [cert, Bool.and_eq_true, List.contains_iff_mem,
    List.all_eq_true, decide_eq_true_eq] at ok
  have inv : ∀ i, q i ∈ states := by
    intro i
    induction i with
    | zero => rw [start]; exact ok.1.1
    | succ i ih =>
      rw [run]
      exact ((ok.2 _ ih).2 _ (visits i)).2
  have terminal : ∀ i, 5 ≤ q i → q i = 5+bit := by
    intro i h
    have a := (ok.2 _ (inv i)).1
    simpa [Nat.not_lt.mpr h] using a
  have increasing : ∀ i, q i ≤ q (i+1) := by
    intro i
    rw [run]
    exact ((ok.2 _ (inv i)).2 _ (visits i)).1
  have live : ∀ i, q i < 5 → ∃ j, i ≤ j ∧ (q j = q i → q j < q (j+1)) := by
    intro i h
    have a := (ok.2 _ (inv i)).1
    simp [h] at a
    obtain ⟨v,hv,hpush⟩ := a
    obtain ⟨j,hj,eq⟩ := fair v hv i
    refine ⟨j,hj,?_⟩
    intro e
    rw [run,eq,e]
    exact hpush
  obtain ⟨i,hi⟩ := exit q increasing live
  exact ⟨terminal,i,terminal i hi⟩

-- BEGIN ROWS
set_option maxRecDepth 8192 in
set_option maxHeartbeats 4000000 in
theorem checked : (
  cert [9, 18, 36] [0, 2, 3, 4, 6] 1 &&
  cert [41, 18, 37] [0, 1, 2, 3, 4, 6] 1 &&
  cert [9, 50, 38] [0, 2, 3, 5] 0 &&
  cert [41, 50, 39] [0, 1, 5] 0 &&
  cert [25, 19, 36] [0, 2, 4, 5] 0 &&
  cert [57, 19, 37] [0, 2, 3, 5] 0 &&
  cert [57, 51, 38] [0, 2, 3, 4, 5] 0 &&
  cert [25, 51, 39] [0, 5] 0 &&
  cert [9, 52, 22] [0, 1, 2, 3, 5] 0 &&
  cert [25, 52, 23] [0, 1, 5] 0 &&
  cert [57, 53, 22] [0, 1, 2, 4, 5] 0 &&
  cert [41, 53, 23] [0, 1, 5] 0 &&
  cert [26, 11, 36] [0, 2, 4, 5] 0 &&
  cert [58, 43, 37] [0, 1, 2, 3, 5] 0 &&
  cert [58, 11, 38] [0, 1, 5] 0 &&
  cert [26, 43, 39] [0, 2, 4, 5] 0 &&
  cert [18, 44, 13] [0, 2, 4, 5] 0 &&
  cert [26, 44, 15] [0, 2, 3, 4, 6] 1 &&
  cert [58, 13, 46] [0, 1, 5] 0 &&
  cert [50, 46, 15] [0, 1, 2, 3, 5] 0 &&
  cert [19, 60, 29] [0, 1, 2, 3, 5] 0 &&
  cert [11, 60, 30] [0, 1, 5] 0 &&
  cert [43, 29, 63] [0, 2, 3, 5] 0 &&
  cert [51, 30, 63] [0, 2, 3, 4, 5] 0 &&
  cert [60, 13, 22] [0, 1, 5] 0 &&
  cert [44, 29, 23] [0, 1, 2, 3, 4, 6] 1 &&
  cert [52, 30, 15] [0, 2, 3, 5] 0 &&
  cert [53, 46, 63] [0, 1, 2, 4, 5] 0) = true := by decide +kernel
-- END ROWS
#print axioms exit
#print axioms correct
#print axioms checked
end Fair
