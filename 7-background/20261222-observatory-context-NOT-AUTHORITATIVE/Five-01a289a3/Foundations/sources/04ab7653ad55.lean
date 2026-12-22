import JunctionTransport

/-! Operational reading of the two computed four-line End tables. The
labels and tables are explicit inputs, independently matched to the
six intersections in junction_recovery.py. A probe asks for identity
membership on an iterate. It does not observe the line label. -/
namespace Junction.Readout
set_option maxHeartbeats 4000000
abbrev L := Fin 4
def ex (x : L) := x.val ≥ 2
instance (x : L) : Decidable (ex x) := by unfold ex; infer_instance

def mul (t : Bool) (x y : L) : L :=
  x ^^^ y ^^^ (if t ∧ ex x ∧ ex y then 1 else 0)

def digits (t : Bool) : List Nat :=
  [0,1,2,3, 1,0,3,2] ++ if t then [2,3,1,0, 3,2,0,1] else [2,3,0,1, 3,2,1,0]

theorem tables : ∀ (t : Bool) (x y : L), (digits t)[4*x.val+y.val]? = some (mul t x y).val := by
  decide +kernel

theorem laws : ∀ t, (∀ x, mul t x 0 = x ∧ mul t 0 x = x) ∧
    (∀ x y, mul t x y = mul t y x) ∧
    (∀ x y z, mul t (mul t x y) z = mul t x (mul t y z)) ∧
    (∀ x, ∃ y, mul t x y = 0) ∧
    (∀ x, mul t x x = if t ∧ ex x then 1 else 0) := by decide +kernel

def gen (b : Bool) : L := if b then 3 else 2
def iter (t e : Bool) (x : L) : Nat → L
  | 0 => x
  | n+1 => mul t (iter t e x n) (gen e)
def snapshot (t e : Bool) (x i : L) := iter t e x i.val == 0

theorem periodic (t e : Bool) (x : L) (n : Nat) :
    iter t e x (n+4) = iter t e x n := by
  induction n with
  | zero => exact (by decide +kernel : ∀ t e x, iter t e x 4 = iter t e x 0) t e x
  | succ n h => exact congrArg (fun y => mul t y (gen e)) h

def odd (f : L → Bool) := f 0 ^^ f 1 ^^ f 2 ^^ f 3

theorem parity : ∀ t e x, odd (snapshot t e x) = t := by decide +kernel

/-- Zero transcript adversary. For any missed residue there is an
untwisted trajectory and a twisted one agreeing on every other residue,
even at the same generator choice. -/
theorem missed : ∀ e k, ∃ x y, ∀ i, i ≠ k →
    snapshot false e x i = false ∧ snapshot true e y i = false := by decide +kernel

structure Input where
  twist : Bool
  choice : Bool
  initial : L

def masked (m : L → Bool) (s : Input) (i : L) :=
  m i && snapshot s.twist s.choice s.initial i

theorem exactMenu (m : L → Bool) :
    (∃ decode : {y // ∃ s, masked m s = y} → Bool,
      ∀ s, decode ⟨masked m s,s,rfl⟩ = s.twist) ↔ ∀ i, m i = true := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h i
    cases hi : m i with
    | true => rfl
    | false =>
      obtain ⟨x,y,k⟩ := missed false i
      have bad := h ⟨false,false,x⟩ ⟨true,false,y⟩ (by
        funext j
        by_cases e : j = i
        · simp [masked,e,hi]
        · simp [masked,(k j e).1,(k j e).2])
      exact False.elim (Bool.false_ne_true bad)
  · intro h x y s
    have e := congrArg odd s
    have w (a : Input) : masked m a = snapshot a.twist a.choice a.initial := by
      funext i
      simp [masked,h]
    rwa [w,w,parity,parity] at e

theorem twoSquares : (∀ t e x,
    (!(mul t x x == 0) || !(mul t (iter t e x 1) (iter t e x 1) == 0)) = t) ∧
    (∀ t, mul t 0 0 = 0) := by decide +kernel

def changing (t : Bool) : Nat → L
  | 0 => 0
  | n+1 => mul t (changing t n) (if n%2 = 0 then 2 else gen t)

theorem alternating (t : Bool) (n : Nat) :
    changing t n = if n%2 = 0 then 0 else 2 := by
  induction n with
  | zero => rfl
  | succ n h =>
    rw [changing,h]
    by_cases e : n%2 = 0
    · rw [ite_eq_left e,ite_eq_left e,ite_eq_right (by omega : (n+1)%2 ≠ 0)]
      exact (laws t).1 2 |>.2
    · rw [ite_eq_right e,ite_eq_right e,ite_eq_left (by omega : (n+1)%2 = 0)]
      exact (by decide : ∀ t, mul t 2 (gen t) = 0) t

end Junction.Readout
#print axioms Junction.Readout.tables
#print axioms Junction.Readout.laws
#print axioms Junction.Readout.periodic
#print axioms Junction.Readout.parity
#print axioms Junction.Readout.missed
#print axioms Junction.Readout.exactMenu
#print axioms Junction.Readout.twoSquares
#print axioms Junction.Readout.alternating
