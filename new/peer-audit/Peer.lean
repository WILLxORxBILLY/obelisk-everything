import Std
set_option autoImplicit false
namespace Peer
class Bank (V : Type) extends Zero V, Add V where
  B : V → V → Bool
  silent : ∀ x, B x x = false
  recp : ∀ x y, B x y = B y x
  lin : ∀ x y z, B (x+y) z = (B x z ^^ B y z)
  zeroB : ∀ x, B 0 x = false
  unit : ∀ x : V, x + 0 = x
  cancel : ∀ x y : V, (x+y)+y=x
  comm : ∀ x y : V, x+y=y+x

open Bank
variable {V : Type} [Bank V]
def turn (x y : V) : V := (if B x y then x else 0) + y
def P (x y : V) : V := turn x y + y
theorem coord (x y : V) : P x y = if B x y then x else 0 := cancel _ _
theorem zeroRight (x : V) : B x 0 = false := by rw [recp,zeroB]
theorem right (x y z : V) : B x (y+z) = (B x y ^^ B x z) := by
  rw [recp,lin,recp y,recp z]

theorem readTurn (w u v : V) :
    B w (turn u v) = ((B u v && B w u) ^^ B w v) := by
  unfold turn
  rw [right]
  cases h : B u v <;> simp [zeroRight]

theorem calibrated (w u v : V) (hot : B w u = true) :
    B w (P u v) = B u v := by
  rw [coord]
  cases h : B u v <;> simp [hot,zeroRight]

-- A raw row may be unchanged. One positive operand lets the peer read the changed edge.
theorem direct (w a b w' a' b' : V)
    (d : B a b ≠ B a' b') (g : B w a = true) (g' : B w' a' = true)
    (h : B w b = B w' b') :
    B w (turn a b) ≠ B w' (turn a' b') := by
  rw [readTurn,readTurn,g,g',h]
  cases B w' b' <;> simp_all

-- No independence, common basis or nondegeneracy premises.
theorem wake (w a b r w' a' b' r' : V)
    (d : B a b ≠ B a' b') (h : B w a = B w' a') (k : B w b = B w' b')
    (l : B w r = true) (m : B w' r' = true) :
    B w (turn a b) ≠ B w' (turn a' b') ∨
    B w (turn r b) ≠ B w' (turn r' b') ∨
    B w (turn (a+r) b) ≠ B w' (turn (a'+r') b') := by
  cases ha : B w a with
  | true => exact Or.inl (direct _ _ _ _ _ _ d ha (h.symm.trans ha) k)
  | false =>
    right
    by_cases hr : B r b = B r' b'
    · have diff : B (a+r) b ≠ B (a'+r') b' := by
        rw [lin,lin,hr]
        cases B r' b' <;> simp_all
      exact Or.inr (direct _ _ _ _ _ _ diff (by rw [right,ha,l];rfl)
        (by rw [right,← h,ha,m];rfl) k)
    · exact Or.inl (direct _ _ _ _ _ _ hr l m k)

-- Positive-basis calibration and a separating negative control.
theorem basis (w r x : V) (l : B w r = true) :
    B w (if B w x then x else x+r) = true := by
  cases h : B w x <;> simp [right,h,l]

inductive Query (I : Type) where
  | arg : I → Query I
  | add : Query I → Query I → Query I
  | act : Query I → Query I → Query I
open Query
variable {I : Type}
def val (X : I → V) : Query I → V
  | arg i => X i
  | add a b => val X a + val X b
  | act a b => turn (val X a) (val X b)

theorem dark (w : V) (X : I → V) (h : ∀ i, B w (X i) = false) (t : Query I) :
    B w (val X t) = false := by
  induction t with
  | arg i => exact h i
  | add a b ha hb => simp only [val,right,ha,hb];rfl
  | act a b ha hb => simp [val,readTurn,ha,hb]

#print axioms readTurn
#print axioms calibrated
#print axioms direct
#print axioms wake
#print axioms basis
#print axioms dark
end Peer
