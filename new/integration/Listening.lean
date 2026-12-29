import Std

/-! One symbol per reported event. No record for a silent event. -/
namespace Listening
set_option autoImplicit false
variable {X A Y : Type}

def run (step : X → A → X) (x : X) : List A → X
  | [] => x
  | a :: w => run step (step x a) w

def log (step : X → A → X) (showing : X → A → Bool) (x : X) : List A → List A
  | [] => []
  | a :: w =>
    let tail := log step showing (step x a) w
    if showing x a then a :: tail else tail

variable (s : X → A → X) (v : X → A → Bool) (t : Y → A → Y)

theorem run_append (x : X) (p w : List A) :
    run s x (p ++ w) = run s (run s x p) w := by
  induction p generalizing x <;> simp_all [run]

theorem log_append (x : X) (p w : List A) :
    log s v x (p ++ w) = log s v x p ++ log s v (run s x p) w := by
  induction p generalizing x with
  | nil => rfl
  | cons a p ih =>
    cases e : v x a <;> simp [run, log, e, ih]

-- Sufficiency even for arbitrary state machines. The converse compares
-- a prefix with that same prefix followed by one invisible command.
def Safe (x : X) (y : Y) : Prop :=
  ∀ (p : List A) (a : A), v (run s x p) a = false →
    t (run t y p) a = run t y p

theorem simulate (x : X) (y : Y) (ok : Safe s v t x y) (w : List A) :
    run t y (log s v x w) = run t y w := by
  induction w generalizing x y with
  | nil => rfl
  | cons a w ih =>
    have next : Safe s v t (s x a) (t y a) := fun p => ok (a :: p)
    have h := ih _ _ next
    cases e : v x a with
    | true => simpa [log, e, run] using h
    | false =>
      have k : t y a = y := ok [] a e
      rw [k] at h
      simpa [log, e, run, k] using h

theorem covers (x : X) (y : Y) :
    (∀ p q : List A, log s v x p = log s v x q → run t y p = run t y q) ↔
      Safe s v t x y := by
  constructor
  · intro h p a silent
    have same : log s v x (p ++ [a]) = log s v x p := by
      rw [log_append]
      simp [log, silent]
    have k := h _ _ same
    rw [run_append] at k
    exact k
  · intro ok p q e
    rw [← simulate s v t _ _ ok p, ← simulate s v t _ _ ok q, e]

-- A comparison signature travels with each site. Hidden steps exchange
-- equal signatures, preserving every chosen union of colour classes.
variable {I K : Type} [DecidableEq K]
variable (ends : A → I × I) (flip : A → I → I)
def transport (x : I → K) (a : A) : I → K := x ∘ flip a
def seen (x : I → K) (a : A) : Bool :=
  decide (x (ends a).1 ≠ x (ends a).2)

def meter (marked : A → Bool) (z : (I → Bool) × Bool) (a : A) :
    (I → Bool) × Bool :=
  (z.1 ∘ flip a, z.2 ^^ (marked a && seen ends z.1 a))

theorem union_log (exchange : ∀ (a : A) (i : I),
    flip a i = i ∨ (i = (ends a).1 ∧ flip a i = (ends a).2) ∨
                     (i = (ends a).2 ∧ flip a i = (ends a).1))
    (x : I → K) (select : K → Bool) (marked : A → Bool) (w : List A) :
    run (meter ends flip marked) (select ∘ x, false)
      (log (transport flip) (seen ends) x w) =
    run (meter ends flip marked) (select ∘ x, false) w := by
  apply simulate
  intro p a silent
  have proj (u : I → K) (b : Bool) :
      (run (meter ends flip marked) (select ∘ u, b) p).1 =
        select ∘ run (transport flip) u p := by
    clear silent
    induction p generalizing u b with
    | nil => rfl
    | cons c p ih =>
      exact ih (transport flip u c) _
  let z := run (meter ends flip marked) (select ∘ x, false) p
  have e : z.1 (ends a).1 = z.1 (ends a).2 := by
    simp [seen] at silent
    rw [show z.1 = _ from proj x false]
    simp [silent]
  have fix : z.1 ∘ flip a = z.1 := by
    funext i
    simp only [Function.comp_apply]
    rcases exchange a i with h | ⟨h,k⟩ | ⟨h,k⟩
    · rw [h]
    · rw [k,h,e]
    · rw [k,h,e]
  change meter ends flip marked z a = z
  simp [meter, fix, seen, e]

#print axioms covers
#print axioms union_log
end Listening
