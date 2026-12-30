import Std
namespace Retention

-- The deterministic skeleton of F21. Include legality in view when needed.
variable {X A Y : Type}
def future (step : X → A → X) (view : X → Y) (x : X) (w : List A) :=
  view (w.foldl step x)

theorem congruence (step : X → A → X) (view : X → Y) (x y : X)
    (h : future step view x = future step view y) (a : A) :
    future step view (step x a) = future step view (step y a) := by
  funext w
  exact congrFun h (a :: w)

theorem forced_split {R : Type} (step : X → A → X) (view : X → Y)
    (encode : X → R) (read : R → List A → Y)
    (works : ∀ x w, read (encode x) w = future step view x w)
    (x y : X) (diff : future step view x ≠ future step view y) :
    encode x ≠ encode y := by
  intro h
  apply diff
  funext w
  rw [← works, ← works, h]

-- Integer tests include rational panels after positive denominator clearing.
def gram (tests : List (X → Int)) (x : X) :=
  (tests.map (fun f => (f x).natAbs * (f x).natAbs)).sum

theorem gram_zero (tests : List (X → Int)) (x : X) :
    gram tests x = 0 ↔ ∀ f ∈ tests, f x = 0 := by
  induction tests with
  | nil => simp [gram]
  | cons a l ih =>
    simp [gram, Nat.mul_eq_zero] at ih ⊢
    exact fun _ => ih

-- B = PT(I-P). Axioms in the signature are hypotheses on the supplied pairing.
theorem adjoint_block (T P Q : X → X) (pair : X → X → Int)
    (t : ∀ x y, pair (T x) y = pair x (T y))
    (p : ∀ x y, pair (P x) y = pair x (P y))
    (q : ∀ x y, pair (Q x) y = pair x (Q y)) (x y : X) :
    pair (P (T (Q x))) y = pair x (Q (T (P y))) := by rw [p,t,q]

theorem compression (T P Q : X → X) (proj : ∀ x, Q (Q x) = Q x) (x : X) :
    P (T (Q (Q (T (P x))))) = P (T (Q (T (P x)))) := by rw [proj]

-- A permutation step with deterministic output has an inverse followed by
-- branch selection equal to a Boolean mask on the original state.
def mask (f : X → Bool) (v : X → Int) (x : X) := if f x then v x else 0
def pull (s : X → X) (v : X → Int) := fun x => v (s x)
theorem transport (s t : X → X) (inv : ∀ x, t (s x) = x)
    (f : X → Bool) (v : X → Int) :
    pull s (mask f (pull t v)) = mask (fun x => f (s x)) v := by
  funext x
  simp [pull,mask,inv]

theorem sharp (f : X → Bool) (v : X → Int) :
    mask f (mask f v) = mask f v := by
  funext x
  cases h : f x <;> simp [mask,h]

theorem compatible (f g : X → Bool) (v : X → Int) :
    mask f (mask g v) = mask g (mask f v) := by
  funext x
  cases h : f x <;> cases k : g x <;> simp [mask,h,k]

-- A nontrivial repeatable split cannot be independent fair redrawing.
theorem redraw_not_sharp (mass half quarter : Nat)
    (h : mass = 2*half) (j : half = 2*quarter) (pos : 0 < mass) :
    quarter ≠ half := by omega

-- Signs and commanded turns differ exactly on odd failed-call parity.
def total (s : List Bool) := s.foldl xor false
theorem receipt (bits : List Bool) (k : Bool) :
    xor (bits.foldl xor k) (total bits) = k := by
  have l : ∀ b c : Bool, xor (bits.foldl xor b) (bits.foldl xor c) = xor b c := by
    induction bits with
    | nil => simp
    | cons a bs ih =>
      intro b c
      rw [List.foldl_cons,List.foldl_cons, ih]
      cases a <;> cases b <;> cases c <;> rfl
  simpa [total] using l k false

-- Given an output, two possible old sign values require different receipts.
theorem two_labels (old : X → Bool) (new : X → Y) (r : X → A)
    (decode : Y → A → Bool) (ok : ∀ x, decode (new x) (r x) = old x)
    (x y : X) (same : new x = new y) (diff : old x ≠ old y) : r x ≠ r y := by
  intro h
  apply diff
  rw [← ok x, ← ok y, same, h]

-- Exact two-class fibre recurrence for the two visitor letters.
def load (c : Nat → Nat × Nat) : Prop :=
  ∀ n, (c n).1 + (c n).2 ≤ (c (n+1)).1 ∧ (c n).1 + (c n).2 ≤ (c (n+1)).2
theorem copies (c : Nat → Nat × Nat) (h : load c)
    (a : 1 ≤ (c 0).1) (b : 1 ≤ (c 0).2) (n : Nat) :
    2^n ≤ (c n).1 ∧ 2^n ≤ (c n).2 := by
  induction n with
  | zero => exact ⟨a,b⟩
  | succ n ih =>
    have q := h n
    rw [Nat.pow_succ]
    omega

theorem attain : load (fun n => (2^n,2^n)) := by
  intro n
  simp only [Nat.pow_succ]
  omega

-- The delayed four-cycle has two identical pairs of destination loads.
def fibpair : Nat → Nat × Nat
  | 0 => (1,1)
  | n+1 => let a := fibpair n; (a.1+a.2, a.1)
theorem delayed (n : Nat) :
    (fibpair n).2 ≤ (fibpair n).1 ∧
    fibpair (n+1) = ((fibpair n).1+(fibpair n).2, max (fibpair n).1 (fibpair n).2) := by
  have a : (fibpair n).2 ≤ (fibpair n).1 := by
    cases n <;> simp [fibpair]
  exact ⟨a, by rw [Nat.max_eq_left a]; rfl⟩

#print axioms congruence
#print axioms forced_split
#print axioms gram_zero
#print axioms adjoint_block
#print axioms compression
#print axioms transport
#print axioms sharp
#print axioms compatible
#print axioms redraw_not_sharp
#print axioms receipt
#print axioms two_labels
#print axioms copies
#print axioms attain
#print axioms delayed
end Retention

namespace Resonance
-- A denominator-cleared coefficient a+b sqrt(3).
abbrev Coeff := Int × Int
def radial (x : Coeff) : Coeff := (2*x.1-3*x.2, 2*x.2-x.1)
def sub (x y : Coeff) : Coeff := (x.1-y.1,x.2-y.2)
def fits (s : Nat → Coeff) := ∀ t, s (t+2) =
  sub (radial (s (t+1))) (radial (radial (s t)))
theorem hidden (s : Nat → Coeff) (h : fits s) (start : s 1 = (0,0)) (i : Nat) :
    s (3*i+1) = (0,0) := by
  induction i with
  | zero => exact start
  | succ i ih =>
    let n := 3*i+1
    have e : s n = (0,0) := ih
    show s (3*(i+1)+1) = _
    rw [show 3*(i+1)+1 = n+1+2 by omega, h (n+1)]
    have z : s (n+1+1) = radial (s (n+1)) := by
      rw [h n,e]
      simp [sub, radial]
    rw [z]
    simp [sub]
#print axioms hidden
end Resonance

namespace Selector
-- A finite family of deterministic transcripts, reset to the starting state
-- after each question, isolates each distinct response type.
variable {X A O : Type}
def agrees [DecidableEq O] (ans : X → A → O) (x y : X) (qs : List A) :=
  qs.all fun a => decide (ans x a = ans y a)

theorem isolates [DecidableEq O] (ans : X → A → O) (x : X) (qs : List A)
    (sep : ∀ y, y ≠ x → ∃ a ∈ qs, ans x a ≠ ans y a) (y : X) :
    agrees ans x y qs = true ↔ y = x := by
  simp only [agrees, List.all_eq_true, decide_eq_true_eq]
  constructor
  · intro same
    by_cases h : y = x
    · exact h
    obtain ⟨a,ha,ne⟩ := sep y h
    exact False.elim (ne (same a ha))
  · intro h a _
    rw [h]

-- On a normalized extreme ray a branch selector acts by a scalar.
-- Clearing its denominator, idempotence forces a Boolean answer.
theorem boolean (n d : Nat) (eid : n*n = n*d) :
    n = 0 ∨ n = d := by
  by_cases h : n = 0
  · exact Or.inl h
  · have pos := Nat.pos_of_ne_zero h
    have hn : n = d := Nat.eq_of_mul_eq_mul_left pos eid
    exact Or.inr hn

#print axioms isolates
#print axioms boolean
end Selector
