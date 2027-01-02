import Access
namespace Birth
open Access LoopPair Device Four
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 16000000
set_option synthInstance.maxSize 1800
set_option synthInstance.maxHeartbeats 4000000

/-- Round n is the state before update n. Use the proven return at round 14. -/
def atRound (n : Nat) (a b : Bool) : S :=
  if n < 8 then path a b n else act^[n-8] (shifted a b)
def y (n : Nat) (a b : Bool) := (atRound n a b).2
def axis (n : Nat) (a b : Bool) := q (atRound n a b).swap

/-- Even arbitrary decoders fail if the answer changes on a fibre. -/
def blocked {R : Type} (f : Bool → Bool → R) : Prop :=
  f false false = f false true ∨ f false false = f true false ∨
  f true true = f false true ∨ f true true = f true false

theorem obstruction {R : Type} {f : Bool → Bool → R} (h : blocked f) :
    ¬ ∃ read : R → Bool, ∀ i j, read (f i j) = (i ^^ j) := by
  rintro ⟨read,hread⟩
  rcases h with h|h|h|h <;> have bad := congrArg read h <;>
    rw [hread,hread] at bad <;> contradiction

theorem untilEight (n : Nat) (hn : n < 8) (a b : Bool) :
    y n a b = y n false b ∧ axis n a b = axis n false b := by
  have h := (local_path a b n).2
  unfold y axis atRound
  simp only [ite_eq_left hn]
  exact ⟨congrArg Prod.fst h,congrArg (fun z => z.2.2.1) h⟩

theorem before_state : ∀ n : Fin 7, blocked (y (8+n.val)) := by
  unfold blocked
  decide +kernel
theorem before_axis : ∀ n : Fin 8, blocked (axis (8+n.val)) := by
  unfold blocked
  decide +kernel

theorem early (n : Nat) (hn : n < 15) : blocked (y n) := by
  by_cases h : n < 8
  · exact Or.inr (Or.inl (untilEight n h true false).1.symm)
  · have t := before_state ⟨n-8,by omega⟩
    change blocked (y (8+(n-8))) at t
    rwa [show 8 + (n-8) = n by omega] at t

theorem earlyAction (n : Nat) (hn : n < 16) : blocked (axis n) := by
  by_cases h : n < 8
  · exact Or.inr (Or.inl (untilEight n h true false).2.symm)
  · have t := before_axis ⟨n-8,by omega⟩
    change blocked (axis (8+(n-8))) at t
    rwa [show 8 + (n-8) = n by omega] at t

theorem first : ∀ i j : Bool,
    pair (y 15 i j) A = (i ^^ j) ∧
    recorded (y 15 i j) = !j ∧
    axis 15 i j = (if i then B else linked) ∧
    recorded (y 16 i j) = (i ^^ j) ∧
    pair (y 16 i j) A = !(i ^^ j) ∧
    (axis 16 i j = A ↔ i = j) := by decide +kernel

/-- Both abstract probes name the same answer on the actual four cases.
Projection to one bit forgets the orientation of the change. -/
def cost (x : Bool) : Int := if x then 1 else 0
theorem unsigned : ¬ ∃ score : Bool → Int, ∀ a b : Bool,
    score (a ^^ b) = cost a - cost b := by
  rintro ⟨score,h⟩
  have s := h true false
  have t := h false true
  change score true = 1 - 0 at s
  change score true = 0 - 1 at t
  omega

#print axioms obstruction
#print axioms early
#print axioms earlyAction
#print axioms first
#print axioms unsigned
end Birth

namespace Birth
open Access LoopPair Device Four
set_option maxRecDepth 30000
set_option maxHeartbeats 16000000
set_option synthInstance.maxSize 1800

/-- Exactly one axis per value of the mismatch, with different axes
for the two values. This is stronger than decodability. -/
def code (n : Nat) := ∃ f : Bool → X, f false ≠ f true ∧
    ∀ i j : Bool, axis n i j = f (i ^^ j)

theorem precode (n : Nat) (h : n < 18) : ¬ code n := by
  rintro ⟨f,ne,ident⟩
  by_cases hn : n < 16
  · have bad := earlyAction n hn
    unfold blocked at bad
    simp only [ident] at bad
    rcases bad with b|b|b|b <;> exact ne b
  · have split : n = 16 ∨ n = 17 := by omega
    have diff : axis n false true ≠ axis n true false := by
      rcases split with h|h <;> subst n <;> decide +kernel
    apply diff
    rw [ident,ident]
    rfl

theorem exact18 : ∀ i j : Bool, axis 18 i j = (if i ^^ j then A else C) := by
  decide +kernel
theorem code18 : code 18 := by
  exact ⟨fun b => if b then A else C, by decide +kernel,exact18⟩
theorem profile (i j : Bool) (z : X) :
    pair (axis 18 i j) z = (pair C z ^^ ((i ^^ j) && pair (plus A C) z)) := by
  rw [exact18]
  exact (by decide +kernel : ∀ b : Bool, ∀ t : X,
    pair (if b then A else C) t = (pair C t ^^ (b && pair (plus A C) t))) _ _
#print axioms precode
#print axioms code18
#print axioms profile
end Birth

namespace Birth
open Device Four LoopPair
set_option maxHeartbeats 16000000
set_option synthInstance.maxSize 2000
/-- Direct sum comparison on the joint charge. No joint reader is supplied. -/
def joint (s v : S) := pair s.1 v.1 ^^ pair s.2 v.2
theorem globalQuestion (s : S) :
    joint s (old,old) = (past s.1 ^^ past s.2) := rfl
theorem symmetric : ∀ x r : X, pair x r = pair r x := by decide +kernel
theorem effect : ∀ q ∈ menu5, ∀ x r : X, pair (turn q x) r =
    (pair x r ^^ (pair x q && pair q r)) := by decide +kernel
theorem forecast (q : X) (allowed : q ∈ menu5) (x r : X) :
    pair (turn q x) r = pair x (turn q r) := by
  rw [effect q allowed, symmetric x (turn q r), effect q allowed, symmetric r x,
      symmetric r q, symmetric q x, Bool.and_comm]
#print axioms globalQuestion
#print axioms forecast
end Birth
