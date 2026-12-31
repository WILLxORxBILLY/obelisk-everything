import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Algebra.Group.Basic

/-! Two bits per product channel, after a slice equal to the identity.
This is the binary cardinality form of the three-slice commutator bound. -/
namespace SliceWidth
set_option autoImplicit false

def cell (u p q a b c : Bool) : Bool × Bool × Bool :=
  ((p && b) ^^ (q && c), (p && a) ^^ (u && c), (q && a) ^^ (u && b))

def pack (u p : Bool) (s : Bool × Bool × Bool) : Bool × Bool :=
  if u then s.2 else if p then (s.1,s.2.1) else (s.1,s.2.2)

def unpack (u p q : Bool) (s : Bool × Bool) : Bool × Bool × Bool :=
  if u then ((q && s.1) ^^ (p && s.2),s.1,s.2)
  else if p then (s.1,s.2,q && s.2)
  else (s.1,false,s.2)

theorem roundtrip : ∀ u p q a b c : Bool,
    unpack u p q (pack u p (cell u p q a b c)) = cell u p q a b c := by decide

variable {V J : Type} [AddCommGroup V]

structure Bank (V J : Type) [AddCommGroup V] where
  live : V → J → Bool
  read : (J → Bool) → V
  u : J → Bool
  p : J → Bool
  q : J → Bool
  X : V → V
  Y : V → V
  twice : ∀ a : V, a + a = 0
  linX : ∀ a b, X (a + b) = X a + X b
  linY : ∀ a b, Y (a + b) = Y a + Y b
  add : ∀ a b : J → Bool, read (fun j => a j ^^ b j) = read a + read b
  unit : ∀ a, read (fun j => u j && live a j) = a
  first : ∀ a, read (fun j => p j && live a j) = X a
  second : ∀ a, read (fun j => q j && live a j) = Y a

namespace Bank
variable (L : Bank V J)

def comm (a : V) := L.X (L.Y a) + L.Y (L.X a)
def code (a b c : V) (j : J) :=
  pack (L.u j) (L.p j) (cell (L.u j) (L.p j) (L.q j)
    (L.live a j) (L.live b j) (L.live c j))
def decode (t : J → Bool × Bool) : V × V × V :=
  let z := fun j => unpack (L.u j) (L.p j) (L.q j) (t j)
  (L.read (fun j => (z j).1), L.read (fun j => (z j).2.1), L.read (fun j => (z j).2.2))

theorem decoded (a b c : V) :
    L.decode (L.code a b c) = (L.X b + L.Y c, L.X a + c, L.Y a + b) := by
  simp only [decode, code, roundtrip]
  simp only [cell]
  have e (f g : J → Bool) := L.add f g
  rw [e (fun j => L.p j && L.live b j) (fun j => L.q j && L.live c j),
      e (fun j => L.p j && L.live a j) (fun j => L.u j && L.live c j),
      e (fun j => L.q j && L.live a j) (fun j => L.u j && L.live b j)]
  rw [L.first,L.first,L.second,L.second,L.unit,L.unit]

theorem separate (a b c : V) :
    L.decode (L.code a (L.Y a+b) (L.X a+c)) =
      (L.comm a + (L.X b + L.Y c), c,b) := by
  rw [L.decoded, L.linX,L.linY,← add_assoc (L.X a), ← add_assoc (L.Y a),
      L.twice,L.twice,zero_add,zero_add]
  unfold comm
  congr 1
  ac_rfl

theorem bound {I : Type} [Fintype I] [Fintype V] [Fintype J] [DecidableEq J]
    (a : I → V) (inj : Function.Injective (fun i => L.comm (a i))) :
    Fintype.card I * (Fintype.card V * Fintype.card V) ≤ 4 ^ Fintype.card J := by
  let send : I × V × V → J → Bool × Bool :=
    fun t => L.code (a t.1) (L.Y (a t.1) + t.2.1) (L.X (a t.1) + t.2.2)
  have faithful : Function.Injective send := by
    rintro ⟨i,b,c⟩ ⟨j,d,e⟩ h
    have h' := congrArg L.decode h
    simp only [send,separate,Prod.mk.injEq] at h'
    obtain ⟨h1,rfl,rfl⟩ := h'
    have h2 := inj (add_right_cancel h1)
    rw [h2]
  have h := Fintype.card_le_of_injective send faithful
  rw [Fintype.card_prod,Fintype.card_prod,Fintype.card_fun,
    Fintype.card_prod,Fintype.card_bool] at h
  exact h

#print axioms roundtrip
#print axioms decoded
#print axioms separate
#print axioms bound
end Bank
end SliceWidth
