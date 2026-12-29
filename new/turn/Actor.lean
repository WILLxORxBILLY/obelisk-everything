import Grammar
import Consequences
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified
namespace Actor
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
local notation "B" => pairD D
local notation "T" => turnProfile D
local infixl:65 " +ₒ " => otherProfile

include sym diag
-- If neither argument supplies a positive comparison with x,
-- no nesting of the binary profile constructors yields a positive actor.
theorem silent (s : Grammar.Term) (a x : P n) (q : B a x = false) :
    B (Grammar.eval D a x s) x = false := by
  rw [pairD_symm D sym,Grammar.normal D sym diag,Grammar.lin_read,
    pairD_self D sym diag,pairD_symm D sym x a,q]
  simp

theorem alone (s : Grammar.Term) (x : P n) :
    B (Grammar.eval D x x s) x = false :=
  silent D sym diag s x x (pairD_self D sym diag x)

-- The actor selector itself may be a nested term. If the update preserves
-- all comparisons and the selector offers even one positive hit at a,
-- the chosen actor is exactly a at EVERY positive target.
theorem actor_choice (s : Grammar.Term) (a b : P n)
    (g : Geometry.Keeps D (fun x => T (Grammar.eval D a x s) x))
    (hit : B (Grammar.eval D a b s) b = true) :
    (∀ r x, T (Grammar.eval D r x s) x = T r x) ∧
    (∀ r x, B r x = true → Grammar.eval D r x s = r) ∧
    (∀ r x, B (Grammar.eval D r x s) x = B r x) := by
  have ab : B a b = true := by
    cases z : B a b with
    | true => rfl
    | false => rw [silent D sym diag s a b z] at hit; contradiction
  let t := Grammar.Term.turn s .target
  have moved : Grammar.eval D a b t ≠ b := by
    intro e
    have k : B b (T (Grammar.eval D a b s) b) = true := by
      rw [turnProfile,ite_eq_left hit,Routing.addR,pairD_self D sym diag,
          pairD_symm D sym b _,hit];rfl
    change B b (Grammar.eval D a b t) = true at k
    rw [e,pairD_self D sym diag] at k; contradiction
  have same : ∀ r x, T (Grammar.eval D r x s) x = T r x :=
    Grammar.motion D sym diag a ⟨b,ab⟩ t g ⟨a,b,moved⟩
  have picks (r x) (e : B r x = true) : Grammar.eval D r x s = r := by
    have m := same r x
    rw [turnProfile,turnProfile,ite_eq_left e] at m
    split at m
    · have v := congrArg (otherProfile x) m
      rwa [Activity.cancel,Activity.cancel] at v
    · have v := congrArg (pairD D x) m
      rw [Routing.addR,pairD_self D sym diag,pairD_symm D sym x r,e] at v
      contradiction
  refine ⟨same,picks,fun r x => ?_⟩
  cases e : B r x with
  | true => rw [picks _ _ e,e]
  | false => exact silent D sym diag s r x e

-- For comparison, allowing a completely arbitrary rule but requiring
-- a choice that is invariant under every turn fixing x is another,
-- explicitly conditional, obstruction to positive selection from x alone.
theorem no_invariant (x s : P n) (pos : B s x = true) :
    T x x = x ∧ Geometry.Keeps D (T x) ∧ ¬ Distance.Row D (T x s) s := by
  refine ⟨by simp [turnProfile,pairD_self D sym diag],Turns.invariant D sym diag x,?_⟩
  intro g
  have u := g s
  have h := (pairD_symm D sym x s).trans pos
  rw [turnProfile,ite_eq_left h,Routing.addR,pairD_self D sym diag,pos] at u
  contradiction
end Actor
#print axioms Actor.silent
#print axioms Actor.alone
#print axioms Actor.actor_choice
#print axioms Actor.no_invariant
