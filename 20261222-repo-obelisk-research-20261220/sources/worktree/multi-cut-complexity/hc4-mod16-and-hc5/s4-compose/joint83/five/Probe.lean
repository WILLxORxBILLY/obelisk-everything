import Obelisk
open Obelisk
namespace Five
#print axioms Obelisk.recovery_iff_constant_on_fibres
theorem restore (p l r m n q : Bool) :
    (p && l && r) ^^ (l && m) ^^ (r && n) ^^ q =
    (p && l && r) ^^ (l && ((p && r) ^^ m)) ^^ (r && ((p && l) ^^ n)) ^^ q := by
  revert p l r m n q
  decide
#print axioms restore
theorem wick (a b c d e f u v : Bool) :
    ((BinarySign.crossing a b) ^^ c ^^
      ((a ^^ d) && (b ^^ e)) ^^ (f && u) ^^ (f && v)) =
    (c ^^ (a && e) ^^ (b && d) ^^ (d && e) ^^ (f && u) ^^ (f && v)) := by
  rw [BinarySign.crossing_eq_and]
  revert a b c d e f u v
  decide
#print axioms wick
theorem unique {A B : Type} (measure : A → B) (inj : Function.Injective measure)
    (target : A → Bool) :
    ∃ decode : {y // ∃ x, measure x = y} → Bool, ∀ x, decode ⟨measure x,x,rfl⟩ = target x := by
  apply (recovery_iff_constant_on_fibres measure target).mpr
  exact fun _ _ eq => congrArg target (inj eq)
#print axioms unique
theorem only {A B I : Type} (measure : A → B) (inj : Function.Injective measure)
    (x y : I → A) (eq : ∀ i, measure (x i) = measure (y i)) : x = y := by
  exact funext (fun i => inj (eq i))
#print axioms only
theorem collision : ¬ ∃ d : {y // ∃ _x : Bool, (0:Nat) = y} → Bool,
    ∀ x : Bool, d ⟨0,x,rfl⟩ = x := by
  intro hd
  exact Bool.false_ne_true ((recovery_iff_constant_on_fibres (fun (_ : Bool) => (0 : Nat)) id).mp hd false true rfl)
#print axioms collision
theorem restoreBit (x : Bool) : ((0:Nat),x).2=x := rfl
#print axioms restoreBit
end Five
