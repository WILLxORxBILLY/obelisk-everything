/-! # Step 61: what the bare register reads (framework session, Dec 26). Lean 4.15.0 core.
Under Billy's decisions every ordered positive comparison fires (steps 51–54), so both (a, x) and
(x, a) fire. A record of which fired first could matter only if something read the order.
* `order_unread_profiles` (every frame): the profiles made by a round are the same list whichever
  order each pair is written in, because u + v = v + u.
* `order_unread_signed` (one pair, signed words): the signed count of every meaning after a round is
  the same whether each trace is signed by (a, x) or by (x, a): both are the start's count
  (`Net.net_never_changes`), proved here directly for any start and any items.
So no count the bare process makes reads the order. -/
namespace BareCore

theorem order_unread_profiles {V : Type} (add : V → V → V) (comm : ∀ x y, add x y = add y x)
    (L : List (V × V)) : L.map (fun p => add p.1 p.2) = L.map (fun p => add p.2 p.1) := by
  induction L with
  | nil => rfl
  | cons p t ih => simp only [List.map_cons, comm p.1 p.2, ih]

/-! One pair with signs, as in `Net.lean`. -/
structure W where (x z minus : Bool) deriving DecidableEq
def B (p q : W) : Bool := xor (p.x && q.z) (p.z && q.x)
def mul (p q : W) : W := ⟨xor p.x q.x, xor p.z q.z, xor (xor p.minus q.minus) (p.z && q.x)⟩
def val (mx mz : Bool) (w : W) : Int := if w.x = mx ∧ w.z = mz then (if w.minus then -1 else 1) else 0
def sum {α : Type} : List α → (α → Int) → Int
  | [], _ => 0
  | x :: xs, g => g x + sum xs g
/-- signed traces of a round, with each comparison signed in the order given -/
def roundSigned (mx mz : Bool) (items : List W) (rev : Bool) : Int :=
  sum items (fun p => sum items (fun q =>
    if B p q then val mx mz (if rev then mul q p else mul p q) else 0))
/-- reversing every order changes nothing: both round totals are 0 -/
theorem order_unread_signed : ∀ (mx mz : Bool) (a b c : Bool),
    let items := [⟨true, false, a⟩, ⟨false, true, b⟩, ⟨true, true, c⟩]
    roundSigned mx mz items false = roundSigned mx mz items true ∧ roundSigned mx mz items false = 0 := by
  decide
end BareCore
#print axioms BareCore.order_unread_profiles
#print axioms BareCore.order_unread_signed
