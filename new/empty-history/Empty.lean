import Std
namespace EmptyHistory

theorem turnRead (old cross contact : Bool) :
    xor old (cross && contact) = (if contact then xor old cross else old) := by
  cases contact <;> cases cross <;> cases old <;> rfl

-- hit toggles by 1 xor degree parity
theorem chargeHit (old degreeOdd : Bool) :
    (xor (xor old true) degreeOdd != old) = (!degreeOdd) := by
  cases old <;> cases degreeOdd <;> rfl

def finish (initial : Bool) : List Bool → Bool
  | [] => initial
  | e::es => finish (xor initial e) es

theorem forcedSome (b : Bool) (l : List Bool) (diff : finish b l ≠ b) : true ∈ l := by
  induction l generalizing b with
  | nil => exact False.elim (diff rfl)
  | cons a l ih =>
    cases a with
    | true => simp
    | false =>
      simp [finish] at diff
      exact List.mem_cons_of_mem _ (ih b diff)

-- A silent explanation and a double hit share all extensional observations.
theorem double {X Y : Type} (update : X → X) (read : X → Y) (x : X)
    (undo : update (update x) = x) :
    ¬ ∃ detect : Y → Bool,
      detect (read x) = false ∧ detect (read (update (update x))) = true := by
  rw [undo]
  simp

-- On a legal base path, put the archive in its ready state at any eligible cut.
-- Correctness on shorter intervals and injectivity on the common tail suffice.
theorem suffixLower {M : Type} (flow : Nat → Nat → M → M)
    (ready : Nat → M) (blank : Nat → M → Bool) (eligible : Nat → Prop)
    (n : Nat)
    (split : ∀ i j, i < j → j ≤ n → flow i n (ready i) = flow j n (flow i j (ready i)))
    (cancel : ∀ j u v, j ≤ n → flow j n u = flow j n v → u = v)
    (zero : ∀ j, eligible j → blank j (ready j) = true)
    (nonempty : ∀ i j, eligible i → i < j → j ≤ n → blank j (flow i j (ready i)) = false)
    (i j : Nat) (hi : eligible i) (hj : eligible j) (lt : i < j) (le : j ≤ n) :
    flow i n (ready i) ≠ flow j n (ready j) := by
  intro eq
  rw [split i j lt le] at eq
  have same := cancel j _ _ le eq
  have e := nonempty i j hi lt le
  rw [same, zero j hj] at e
  contradiction

theorem noWrap (visits modulus : Nat) (p : 0 < visits) (h : visits < modulus) :
    visits % modulus ≠ 0 := by
  rw [Nat.mod_eq_of_lt h]
  omega

-- A deterministic time-independent silent update cannot wait and then start.
theorem noDelayedStart {X : Type} (step : X → X) (s : X)
    (run : Nat → X) (init : run 0 = s) (next : ∀ n, run (n+1) = step (run n))
    (same : step s = s) : ∀ n, run n = s := by
  intro n
  induction n with
  | zero => exact init
  | succ n ih => rw [next, ih, same]

theorem fixedChoice {S A : Type} (choose : S → A) (g : S → S) (a : A → A)
    (equiv : ∀ x, choose (g x) = a (choose x)) (x : S) (same : g x = x) :
    a (choose x) = choose x := by
  rw [← equiv, same]

#print axioms turnRead
#print axioms chargeHit
#print axioms forcedSome
#print axioms double
#print axioms suffixLower
#print axioms noWrap
#print axioms noDelayedStart
#print axioms fixedChoice
end EmptyHistory
