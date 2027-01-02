import Std
namespace Interval
abbrev Q := Bool × Bool
def add (x y : Q) : Q := (xor x.1 y.1, xor x.2 y.2)
def B (x y : Q) := xor (x.1 && y.2) (x.2 && y.1)
def R (p : Q × Q) := (if B p.1 p.2 then add p.1 p.2 else p.2, p.1)
def active (p r : Q × Q) := B p.1 r.1 && B p.2 r.1

theorem noFlag : ∀ a b : Q, B a b = true →
    let p := (a,b)
    active p p = false ∧ active p (R p) = true ∧ active p (R (R p)) = false ∧
    R (R (R p)) = p ∧ B a p.1 ≠ B a (R (R p)).1 := by
  rintro ⟨a,b⟩ ⟨c,d⟩
  cases a <;> cases b <;> cases c <;> cases d <;> decide

def second (u : Nat → Int) (k : Nat) := u (k+2) - 2*u (k+1) + u k
def comm (u : Nat → Int) (k : Nat) := 3*(u (k+2)-u (k+1)) - (u (k+3)-u k)

theorem telescope (u : Nat → Int) (k : Nat) :
    comm u k = second u k - second u (k+1) := by
  unfold comm second
  change 3*(u (k+2)-u (k+1)) - (u (k+3)-u k) = u (k+2) - 2*u (k+1) + u k - (u (k+3) - 2*u (k+2) + u (k+1))
  omega

theorem constantSecond (n : Nat) (u : Nat → Int)
    (zero : ∀ k, k+3 ≤ n → comm u k = 0) :
    ∀ j, j+2 ≤ n → second u j = second u 0 := by
  intro j
  induction j with
  | zero => intro; rfl
  | succ j ih =>
    intro hj
    have e := telescope u j
    have z := zero j hj
    have i := ih (by omega)
    omega

theorem uniqueRepair (n : Nat) (u v : Nat → Int)
    (a : u 0 = v 0) (b : u 1 = v 1) (c : u 2 = v 2)
    (same : ∀ k, k+3 ≤ n → comm u k = comm v k) :
    ∀ j, j ≤ n → u j = v j := by
  intro j
  induction j using Nat.strongRecOn with
  | ind j ih =>
    intro hj
    match j with
    | 0 => exact a
    | 1 => exact b
    | 2 => exact c
    | k+3 =>
      have p := ih k (by omega) (by omega)
      have q := ih (k+1) (by omega) (by omega)
      have r := ih (k+2) (by omega) (by omega)
      have e := same k hj
      unfold comm at e
      omega

-- Any two zero-boundary profiles with the same syndrome and one anchor agree.
theorem oneAnchor (n : Nat) (u v : Nat → Int)
    (left : u 0 = v 0) (right : u n = v n) (anchor : u 1 = v 1)
    (same : ∀ k, k+3 ≤ n → comm u k = comm v k) :
    ∀ j, j ≤ n → u j = v j := by
  let w := fun k => u k - v k
  have z : ∀ k, k+3 ≤ n → comm w k = 0 := by
    intro k hk
    have e := same k hk
    unfold comm at *
    dsimp [w]
    omega
  have a : w 0 = 0 := by dsimp [w]; omega
  have b : w 1 = 0 := by dsimp [w]; omega
  have d : w n = 0 := by dsimp [w]; omega
  have grows : ∀ f : Nat → Int, f 0 = 0 → f 1 = 0 → f n = 0 →
      (∀ j, j+2 ≤ n → second f j > 0) → n < 2 := by
    intro f e0 e1 en h
    have inc : ∀ j, j+2 ≤ n → 0 ≤ f (j+1) ∧ f (j+1) < f (j+2) := by
      intro j
      induction j with
      | zero =>
        intro hj
        have q := h 0 hj
        unfold second at q
        change f 2 - 2*f 1 + f 0 > 0 at q
        change 0 ≤ f 1 ∧ f 1 < f 2
        omega
      | succ j ih =>
        intro hj
        have q := h (j+1) hj
        have p := ih (by omega)
        unfold second at q
        change f (j+3) - 2*f (j+2) + f (j+1) > 0 at q
        change 0 ≤ f (j+2) ∧ f (j+2) < f (j+3)
        omega
    apply Classical.byContradiction
    intro hn
    have p := inc (n-2) (by omega)
    have r : n-2+2=n := by omega
    rw [r] at p
    omega
  have eq := constantSecond n w z
  by_cases sm : n < 2
  · intro j hj
    have h : j = 0 ∨ j = 1 := by omega
    rcases h with rfl|rfl <;> assumption
  have h : second w 0 = 0 := by
    apply Classical.byContradiction
    intro ne
    rcases (show second w 0 > 0 ∨ second w 0 < 0 from by omega) with pos|neg
    · exact sm (grows w a b d (fun j hj => by rw [eq j hj]; exact pos))
    · apply sm
      apply grows (fun j => -w j) (by simp [a]) (by simp [b]) (by simp [d])
      intro j hj
      have q := eq j hj
      unfold second at *
      dsimp only
      omega
  apply uniqueRepair n u v left anchor _ same
  unfold second at h
  dsimp [w] at h
  change u 2 - v 2 - 2*(u 1 - v 1) + (u 0 - v 0) = 0 at h
  omega

#print axioms noFlag
#print axioms telescope
#print axioms constantSecond
#print axioms uniqueRepair
#print axioms oneAnchor
end Interval
