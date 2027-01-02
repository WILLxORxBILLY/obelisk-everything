import PxWord
set_option autoImplicit false
namespace PauliWord
open Obelisk.BinarySign Signed
variable {n : ℕ}
def gate (a r w : Word n) := cliff a (cliff r w)
def squareDelta (a r p w : Word n) : Bool :=
  (skew w a && !(skew a p)) ^^ (skew w r && !(skew r p))
def commDelta (a b r p q w : Word n) : Bool :=
  (skew w b && skew b p) ^^ (skew w a && skew a q) ^^
    (skew w r && (skew r p ^^ skew r q))

theorem bumpIff (u : Bool) (w : Word n) : bump (phase u) w = w ↔ u = false := by
  cases u
  · exact iff_of_true (bump_zero _) rfl
  exact iff_of_false (phase_ne _) (by decide)

theorem quietCliff (a b w : Word n) (h : skew a b = false) :
    cliff a (cliff b w) = cliff b (cliff a w) := by
  have ba : skew b a = false := (skew_swap _ _).trans h
  have e : a.mul b = b.mul a := by rw [commuteSign a b,h]; exact bump_zero _
  unfold cliff
  cases x : skew w a <;> cases y : skew w b <;>
    simp only [Bool.false_eq_true,ite_false,ite_true]
  · rw [x,y]; rfl
  · rw [show skew (bump 1 (w.mul b)) a = false from
      (skew_mul _ _ _).trans (by rw [x,ba]; rfl),y]; rfl
  · rw [show skew (bump 1 (w.mul a)) b = false from
      (skew_mul _ _ _).trans (by rw [y,h]; rfl),x]; rfl
  · rw [show skew (bump 1 (w.mul b)) a = true from
      (skew_mul _ _ _).trans (by rw [x,ba]; rfl),
      show skew (bump 1 (w.mul a)) b = true from
      (skew_mul _ _ _).trans (by rw [y,h]; rfl)]
    simp only [ite_true,bump_left,grouping,e]

theorem quietGate (a b r w : Word n)
    (ra : skew r a = false) (rb : skew r b = false) (ab : skew a b = false) :
    gate a r (gate b r w) = gate b r (gate a r w) := by
  unfold gate
  rw [quietCliff r b _ rb,quietCliff r a _ ra,quietCliff a b _ ab]

theorem gateSquare (a r w : Word n) (ha : axis a) (hr : axis r)
    (ra : skew r a = false) :
    gate a r (gate a r w) = bump (phase (skew w a ^^ skew w r)) w := by
  unfold gate
  rw [quietCliff r a _ ra,cliff_square _ _ hr,cliff_square _ _ ha]
  change bump (phase (skew w a)) (bump (phase (skew w r)) w) = _
  rw [bump_bump,phase_xor,add_comm]

theorem composition (a b r p q w : Word n) :
    act a r p (act b r q w) =
    bump (phase (skew (gate a r (gate b r w)) p ^^ skew (gate b r w) q))
      (gate a r (gate b r w)) := by
  change act a r p (bump (phase (skew (gate b r w) q)) (gate b r w)) = _
  rw [actBump,phase_xor]
  unfold act
  rw [bump_bump]
  rfl

theorem gatePair (a r w p : Word n) (ra : skew r a = false) :
    skew (gate a r w) p =
    ((skew w p ^^ (skew w a && skew a p)) ^^ (skew w r && skew r p)) := by
  unfold gate
  rw [exact_probe _ _ _ _ ra,cliff_pair]

theorem squareRule (a r p w : Word n) (ha : axis a) (hr : axis r)
    (ra : skew r a = false) :
    act a r p (act a r p w) = bump (phase (squareDelta a r p w)) w := by
  rw [composition,gateSquare a r w ha hr ra,gatePair a r w p ra]
  rw [show skew (bump (phase (skew w a ^^ skew w r)) w) p = skew w p from rfl,
    bump_bump,← phase_xor]
  congr 2
  exact (by decide +kernel : ∀ u v x y z : Bool,
    ((u ^^ v) ^^ (x ^^ ((x ^^ (u && y)) ^^ (v && z)))) = ((u && !y) ^^ (v && !z))) _ _ _ _ _

set_option maxHeartbeats 2000000 in
theorem commRule (a b r p q w : Word n)
    (ra : skew r a = false) (rb : skew r b = false) (ab : skew a b = false) :
    act a r p (act b r q w) = bump (phase (commDelta a b r p q w))
      (act b r q (act a r p w)) := by
  rw [composition,composition,quietGate a b r w ra rb ab,bump_bump,← phase_xor]
  have k (x : Word n) : skew (gate b r (gate a r w)) x =
      ((skew (gate b r w) x ^^ (skew w a && skew a x)) ^^ (skew w r && skew r x)) := by
    rw [← quietGate a b r w ra rb ab,gatePair a _ _ _ ra,gatePair b r w a rb,
      gatePair b r w r rb]
    simp [ra,skew_swap b a,ab,skew_swap b r,rb,skew_self]
  have l : skew (gate b r (gate a r w)) q =
      ((skew (gate a r w) q ^^ (skew w b && skew b q)) ^^ (skew w r && skew r q)) := by
    rw [gatePair b _ _ _ rb,gatePair a r w b ra,gatePair a r w r ra]
    simp [rb,ab,skew_swap a r,ra,skew_self]
  rw [k p,l,gatePair b r w p rb,gatePair a r w q ra,gatePair b r w q rb,gatePair a r w p ra]
  congr 2
  have diff : (skew w r && (skew r p ^^ skew r q)) =
      ((skew w r && skew r p) ^^ (skew w r && skew r q)) :=
    (by decide : ∀ a b c : Bool, (a && (b ^^ c)) = ((a && b) ^^ (a && c))) _ _ _
  unfold commDelta
  rw [diff]
  exact (by decide +kernel : ∀ x y i j g h k l : Bool,
    ((((x ^^ i ^^ k) ^^ g) ^^ k) ^^ (y ^^ h ^^ l)) =
    (((((y ^^ j ^^ l) ^^ h) ^^ l) ^^ (x ^^ g ^^ k)) ^^ (i ^^ j ^^ (k ^^ l)))) _ _ _ _ _ _ _ _

theorem squareIff (a r p : Word n) (ha : axis a) (hr : axis r)
    (ra : skew r a = false) :
    Function.Involutive (act a r p) ↔ ∀ w, squareDelta a r p w = false := by
  unfold Function.Involutive
  exact forall_congr' fun w => by rw [squareRule _ _ _ _ ha hr ra,bumpIff]

theorem commuteIff (a b r p q : Word n)
    (ra : skew r a = false) (rb : skew r b = false) (ab : skew a b = false) :
    Function.Commute (act a r p) (act b r q) ↔ ∀ w, commDelta a b r p q w = false := by
  change (∀ w, act a r p (act b r q w) = act b r q (act a r p w)) ↔ _
  exact forall_congr' fun w => by rw [commRule _ _ _ _ _ _ ra rb ab,bumpIff]

#print axioms bumpIff
#print axioms quietCliff
#print axioms quietGate
#print axioms gateSquare
#print axioms composition
#print axioms gatePair
#print axioms squareRule
#print axioms commRule
#print axioms squareIff
#print axioms commuteIff
end PauliWord
