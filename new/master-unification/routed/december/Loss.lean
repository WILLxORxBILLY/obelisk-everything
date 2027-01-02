-- Constraints of disclosure by two independent tests. No imported research modules.
import Std
set_option autoImplicit false
namespace RobustAudit
variable {X S A T : Type} (old : X → S) (audit : X → A) (tag : X → T)
  (required : X → X → Prop) (close : X → X → Prop)
def allows : Prop :=
  (∀ i j, old i = old j → tag i = tag j) ∧
  (∀ i j, required i j → tag i = tag j) ∧
  (∀ i j, close i j → tag i = tag j → audit i = audit j)
theorem loop (h : allows old audit tag required close)
    (i j : X) (same : required i j) (near : close i j) : audit i = audit j :=
  h.2.2 i j near (h.2.1 i j same)

-- Active control u, v, target c,d. Drop the dummy coordinate.
abbrev Row := Bool × Bool × Bool × Bool
def gate (x : Row) : Row :=
  let (u,v,c,d) := x
  (u,v,c ^^ (u && v),d ^^ (u && v))
def panel (x : Row) : Row :=
  let (u,v,c,d) := x
  (u,u && v,u && d,u && c)
def leak (x : Row) : Fin 3 :=
  let (u,w,b,c) := panel x
  if u then if w ^^ b ^^ c then 2 else 1 else 0
abbrev near (n : Nat) (x y : Row) :=
  let (u,v,c,d) := gate x
  let (U,V,C,D) := gate y
  (u ^^ U).toNat + (v ^^ V).toNat + (c ^^ C).toNat + (d ^^ D).toNat ≤ n
set_option maxRecDepth 65536 in
theorem one : allows panel panel leak (fun i j => gate i = j) (near 1) := by
  unfold allows
  simp only [Prod.forall]
  decide
theorem two (t : Row → T) :
    ¬ allows panel panel t (fun i j => gate i = j) (near 2) := by
  intro h
  have eq := h.2.2 (true,true,false,false) (true,true,true,true)
    (by decide) (h.2.1 _ _ rfl)
  exact (by decide : panel (true,true,false,false) ≠ panel (true,true,true,true)) eq
theorem one_needs_three (t : Row → Bool) :
    ¬ allows panel panel t (fun i j => gate i = j) (near 1) := by
  intro h
  let a : Row := (false,false,false,false)
  let a' : Row := (false,false,true,false)
  let b : Row := (true,false,false,false)
  let c : Row := (true,false,true,false)
  have ab : t a ≠ t b := fun e => (by decide : panel a ≠ panel b) (h.2.2 a b (by decide) e)
  have ac : t a ≠ t c := fun e => (by decide : panel a' ≠ panel c)
    (h.2.2 a' c (by decide) ((h.1 a' a rfl).trans e))
  have bc : t b ≠ t c := fun e => (by decide : panel b ≠ panel c) (h.2.2 b c (by decide) e)
  exact (by decide : ∀ i j k : Bool, i ≠ j → i ≠ k → j ≠ k → False) _ _ _ ab ac bc
end RobustAudit
#print axioms RobustAudit.loop
#print axioms RobustAudit.one
#print axioms RobustAudit.two
#print axioms RobustAudit.one_needs_three
