import Axiom
namespace Contact
open Obelisk.One
variable {P : Type} {H : Op P} {u a b m : P}

noncomputable def probe (H : Op P) (u m a b : P) :=
  s H u a (s H u b m)

theorem returns (h : Axiom H) (ua : u ≠ a) (ub : u ≠ b) (um : u ≠ m) :
    probe H u m a b = m ↔ a = b :=
  (((axiom_iff H).mp h).contact ua ub (.inl rfl) (.inl rfl) m).trans
    (or_iff_left um.symm)

theorem split (h : Axiom H) (many : Room P) (ua : u ≠ a) (ub : u ≠ b) (um : u ≠ m) :
    s H u m (probe H u m a b) = probe H u m a b ↔ a = b := by
  have k := (axiom_iff H).mp h
  have away : probe H u m a b ≠ u := by
    intro e
    unfold probe at e
    have t := congrArg (s H u a) e
    rw [k.twice, k.anchor many _ _ ua] at t
    have v := congrArg (s H u b) t
    rw [k.twice, k.anchor many _ _ ub] at v
    exact um v.symm
  exact (k.fixed many u m um _).trans ((or_iff_right away).trans (returns h ua ub um))

#print axioms returns
#print axioms split
end Contact
