import Std

/-!
A distinction fixed by reversal cannot be internally connected to the
reversed edge in a bipartite comparison graph. A walk records incidences
of jointly specified inequalities. Its index counts edges, not time.
-/
set_option autoImplicit false
namespace Reversal
variable {V : Type} {D : V → V → Prop} {x y z t : V} {n m : Nat}

inductive Walk (D : V → V → Prop) : V → V → Nat → Prop where
  | nil (a : V) : Walk D a a 0
  | cons {a b c : V} {k : Nat} : D a b → Walk D b c k → Walk D a c (k + 1)

def Proper (D : V → V → Prop) (b : V → Bool) : Prop :=
  ∀ a c, D a c → b a ≠ b c

theorem Walk.append (p : Walk D x y n) (q : Walk D y z m) :
    Walk D x z (n + m) := by
  induction p with
  | nil => simpa using q
  | cons e _ ih =>
    rw [Nat.succ_add]
    exact .cons e (ih q)

theorem Walk.reverse (p : Walk D x y n) (sym : ∀ a c, D a c → D c a) :
    Walk D y x n := by
  induction p with
  | nil => exact .nil _
  | cons e _ ih => exact ih.append (.cons (sym _ _ e) (.nil _))

theorem Walk.map (p : Walk D x y n) {s : V → V}
    (pres : ∀ a c, D a c → D (s a) (s c)) : Walk D (s x) (s y) n := by
  induction p with
  | nil => exact .nil _
  | cons e _ ih => exact .cons (pres _ _ e) ih

theorem Walk.parity (p : Walk D x y n) {b : V → Bool} (h : Proper D b) :
    b x = b y ↔ n % 2 = 0 := by
  induction p with
  | nil => simp
  | @cons a c d k e _ ih =>
    have ne := h a c e
    revert ne ih
    cases b a <;> cases b c <;> cases b d <;> simp <;> omega

theorem no_binary (loop : Walk D x x (n + n + 1)) :
    ¬∃ b : V → Bool, Proper D b := by
  rintro ⟨b,h⟩
  have bad := (loop.parity h).mp rfl
  omega

/-- It suffices for s to preserve edges and send x to a neighbor y.
    Neither bijectivity nor an involution is needed. The shared anchor t
    may even move, as long as its image returns by an even walk. -/
theorem odd_of_even_anchor (sym : ∀ a c, D a c → D c a)
    {s : V → V} (pres : ∀ a c, D a c → D (s a) (s c))
    (xy : D x y) (move : s x = y) (p : Walk D x t n)
    (back : Walk D (s t) t (m + m)) :
    Walk D x x ((n + m) + (n + m) + 1) := by
  have q := p.map pres
  rw [move] at q
  rw [show (n + m) + (n + m) = n + (m + m) + n by omega]
  exact .cons xy ((q.append back).append (p.reverse sym))

theorem odd_of_fixed (sym : ∀ a c, D a c → D c a)
    {s : V → V} (pres : ∀ a c, D a c → D (s a) (s c))
    (xy : D x y) (move : s x = y) (fixed : s t = t) (p : Walk D x t n) :
    Walk D x x (n + n + 1) :=
  odd_of_even_anchor (m := 0) sym pres xy move p (by rw [fixed]; exact .nil _)

theorem no_binary_of_fixed (sym : ∀ a c, D a c → D c a)
    {s : V → V} (pres : ∀ a c, D a c → D (s a) (s c))
    (xy : D x y) (move : s x = y) (fixed : s t = t) (p : Walk D x t n) :
    ¬∃ b : V → Bool, Proper D b :=
  no_binary (odd_of_fixed sym pres xy move fixed p)

/-- Only a single unordered edge needs a name. The path to that name
    is a separate input and has arbitrary length. -/
theorem unordered_record (sym : ∀ a c, D a c → D c a)
    {s : V → V} (pres : ∀ a c, D a c → D (s a) (s c))
    (xy : D x y) (swap : s x = y) (swap' : s y = x)
    (r : V → V → V) (unordered : r x y = r y x)
    (respects : s (r x y) = r (s x) (s y)) (p : Walk D x (r x y) n) :
    Walk D x x (n + n + 1) ∧ ¬∃ b : V → Bool, Proper D b := by
  have fixed : s (r x y) = r x y := by rw [respects, swap, swap', ← unordered]
  have loop := odd_of_fixed sym pres xy swap fixed p
  exact ⟨loop,no_binary loop⟩

end Reversal
#print axioms Reversal.Walk.parity
#print axioms Reversal.odd_of_even_anchor
#print axioms Reversal.odd_of_fixed
#print axioms Reversal.no_binary_of_fixed
#print axioms Reversal.unordered_record
