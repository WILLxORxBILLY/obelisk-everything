import Obelisk.Recovery
import Mathlib.Data.Fintype.Prod
namespace Sharp
abbrev P := Bool × Bool
def a : P := (true,false)
def b : P := (false,true)
def c : P := (true,true)
def cmp (u x : P) := (u.1 && x.2) ^^ (u.2 && x.1)
def t (u x : P) : P := if cmp u x then (u.1 ^^ x.1,u.2 ^^ x.2) else x
def menu (flag : Bool) (u : P) := u == a || u == b || (flag && u == c)
def closed (f : Bool) := ∀ u v : P, menu f u = true → menu f v = true → menu f (t v u) = true
instance (f : Bool) : Decidable (closed f) := by unfold closed; infer_instance
theorem exactMenu : ∀ f : Bool, closed f ↔ f = true := by decide
theorem composite : ∀ x : P, t b (t a (t b x)) = t c x := by decide
theorem sameOutcome : ∀ u v x : P, t v (t u x) = t (t v u) (t v x) := by decide
def fire (u v x : P) := cmp u x || cmp v (t u x)
theorem invariant : ∀ u v x : P, fire u v x = fire v (t v u) x := by decide
theorem difference : cmp c c = false ∧ fire b a c = true := by decide
-- Shared Boolean coordinate, profile-dependent legal domain
def valid (x : P) (h : Bool) : Prop := x = a ∨ h = false
def mem (u x : P) (h : Bool) := if cmp u x then false else h
theorem closedDomain (u x : P) (h : Bool) (ok : valid x h) :
    valid (t u x) (mem u x h) := by
  cases e : cmp u x
  · simpa [mem,t,e] using ok
  · exact Or.inr (by simp [mem,e])
def pairM (u v x : P) (h : Bool) := mem v (t u x) (mem u x h)
theorem pairEq (u v x : P) (h : Bool) :
    pairM u v x h = if fire u v x then false else h := by
  unfold pairM mem fire
  cases cmp u x <;> cases cmp v (t u x) <;> rfl
theorem typedCross (u v x : P) (h : Bool) :
    (t v (t u x), pairM u v x h) = (t (t v u) (t v x),pairM v (t v u) x h) := by
  rw [pairEq,pairEq,invariant,sameOutcome]
def longM (x : P) (h : Bool) := mem b (t a (t b x)) (pairM b a x h)
theorem legalFusion (x : P) (h : Bool) (ok : valid x h) :
    (t b (t a (t b x)),longM x h) = (t c x,mem c x h) := by
  rw [composite]
  rcases ok with e|e
  · subst x; rfl
  · subst h
    have z (i j : P) : mem i j false = false := by simp [mem]
    simp [longM,pairM,z]
theorem outside : ¬ valid c true ∧ longM c true ≠ mem c c true := by
  unfold valid
  decide
theorem inside : valid a true ∧ (t b (t b a),pairM b b a true) = (a,false) ∧
    t b a = c ∧ t c a = b := by
  unfold valid
  decide
-- All four states are reached from (a,true) by [], [b,b], [b], [c].
def states : Fin 4 → P × Bool
 | 0 => (a,true)
 | 1 => (a,false)
 | 2 => (c,false)
 | _ => (b,false)
theorem exactRepair {Y : Type} (record : Fin 4 → Y) :
    (∃ d : {y // ∃ i, record i = y} → P × Bool, ∀ i, d ⟨record i,i,rfl⟩ = states i)
      ↔ Function.Injective record := by
  rw [Obelisk.recovery_iff_constant_on_fibres record states]
  have hi : ∀ i j : Fin 4, states i = states j → i = j := by decide
  exact ⟨fun h i j e => hi i j (h i j e),fun h _ _ e => congrArg states (h e)⟩
#print axioms closedDomain
#print axioms typedCross
#print axioms legalFusion
#print axioms outside
#print axioms inside
#print axioms exactRepair
end Sharp
