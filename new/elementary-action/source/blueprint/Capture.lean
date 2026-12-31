import Field
open Sparse
namespace Active
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

def rail (x : Bool) : V := if x then 1 else 0
def act (p : Fin 4) : V := ⟨17 + 64*p.val, by omega⟩
def site (b : Bool) : V := if b then 3 else 1

theorem phase : ∀ (p : Fin 4) (b : Bool) (k : Fin 3),
  let a := act p
  let x := site b
  let r := turn a x
  q a = true ∧ B a x = true ∧ turn a r = x ∧
  bit (add r x) 4 = true ∧
  bit (add (turn x 32) 32) 1 = b ∧
  ((enc (k.val+1) x ^^^ enc (k.val+1) r) / 4) % 16 =
    p.val + 4*(k.val+1) := by decide

theorem split (p t : Fin 4) (k j : Fin 3)
    (h : p.val + 4*(k.val+1) = t.val + 4*(j.val+1)) :
    p = t ∧ k = j := by
  constructor <;> apply Fin.ext <;> omega

theorem increment : ∀ l h : Bool,
  let num := fun a b : Bool => a.toNat + 2*b.toNat
  num (!l) (h ^^ l) = (num l h + 1) % 4 := by decide

theorem controlled : ∀ x y z : Bool,
  let u := turn 17 (rail y)
  let s := add (rail z) u
  let v := turn (rail x) u
  add s v = rail (z ^^ (x && y)) ∧
  turn 17 (turn (rail x) v) = rail y := by decide

theorem adder : ∀ a b c : Bool,
  let u := b ^^ a
  let v := c ^^ a
  let carry := a ^^ (u && v)
  let back := carry ^^ (u && v)
  let orig := v ^^ back
  let low := u ^^ orig
  orig = c ∧ back = a ∧
  low.toNat + 2*carry.toNat = a.toNat + b.toNat + c.toNat := by decide

#print axioms phase
#print axioms split
#print axioms increment
#print axioms controlled
#print axioms adder
end Active
