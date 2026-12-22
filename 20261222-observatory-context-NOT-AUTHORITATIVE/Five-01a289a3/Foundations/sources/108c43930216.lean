import Proof
namespace Arrow
open Imprint
set_option autoImplicit false
section
variable {X : Type} [DecidableEq X]
abbrev Rel (X : Type) := X → X → Bool
def flip (a b x : X) := if x = a then b else if x = b then a else x
def braid (r : Rel X) (a b : X) :=
  exchange (exchange (exchange r a b) b a) a b
theorem transpose (r : Rel X) (a b : X) (n : a ≠ b)
    (d : ∀ i, r i i = false) (s : ∀ i j, r i j = r j i) (x y : X) :
    braid r a b x y = r (flip a b x) (flip a b y) := by
  by_cases h : x = y
  · subst y; simp [braid,exchange,d]
  by_cases xa : x = a <;> by_cases xb : x = b <;>
    by_cases ya : y = a <;> by_cases yb : y = b
  all_goals try have ax : a ≠ x := Ne.symm xa
  all_goals try have bx : b ≠ x := Ne.symm xb
  all_goals try have ay : a ≠ y := Ne.symm ya
  all_goals try have byy : b ≠ y := Ne.symm yb
  all_goals simp_all [flip,braid,exchange,Ne.symm n]
  all_goals first | (cases r a y <;> cases r b y <;> rfl) | (cases r a x <;> cases r b x <;> rfl)
theorem legal (r : Rel X) (a b : X) (n : a ≠ b)
    (d : ∀ i, r i i = false) (s : ∀ i j, r i j = r j i) (e : r a b = true) :
    exchange r a b b a = true ∧ exchange (exchange r a b) b a a b = true := by
  simp [exchange,n,Ne.symm n,d,s b a,e]

theorem six (r : Rel X) (a b : X) (n : a ≠ b)
    (d : ∀ i, r i i = false) (s : ∀ i j, r i j = r j i) (e : r a b = true) :
    let t := braid r a b
    (exchange r a b b a = true ∧ exchange (exchange r a b) b a a b = true) ∧
    t b a = true ∧ exchange t b a a b = true ∧
    exchange (exchange t b a) a b b a = true ∧ braid t b a = r := by
  let t := braid r a b
  have td (i : X) : t i i = false := by unfold t; rw [transpose r a b n d s,d]
  have ts (i j : X) : t i j = t j i := by
    unfold t
    rw [transpose r a b n d s,transpose r a b n d s,s]
  have te : t b a = true := by
    unfold t
    rw [transpose r a b n d s]
    simp [flip,Ne.symm n,e]
  have h := legal t b a (Ne.symm n) td ts te
  refine ⟨legal r a b n d s e,te,h.1,h.2,?_⟩
  funext i j
  have inv (k : X) : flip a b (flip b a k) = k := by
    by_cases m : k = a <;> by_cases p : k = b <;> simp_all [flip]
  rw [transpose t b a (Ne.symm n) td ts]
  unfold t
  rw [transpose r a b n d s,inv,inv]
end

-- Same state, different first recipients, even excluding an immediate repeat.
-- 'six' proves legality of the two words when their first edges exist.
section
variable {X : Type} [DecidableEq X]
theorem collision (r : Rel X) (a b : X) (n : a ≠ b)
    (d : ∀ i, r i i = false) (s : ∀ i j, r i j = r j i) (e : r a b = true) :
    let read := fun t : Bool => if t then braid (braid r b a) a b else braid (braid r a b) b a
    let target := fun t : Bool => if t then a else b
    ¬ Rec read target ∧ ∀ (Z : Type) (tag : Bool → Z),
      Rec (fun t => (read t,tag t)) target ↔ tag false ≠ tag true := by
  intro read target
  have u := (six r a b n d s e).2.2.2.2
  have v := (six r b a (Ne.symm n) d s ((s b a).trans e)).2.2.2.2
  have eq : read false = read true := u.trans v.symm
  have ne : target false ≠ target true := Ne.symm n
  constructor
  · intro h
    exact ne ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ eq)
  intro Z tag
  constructor
  · intro h l
    exact ne ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ (Prod.ext eq l))
  · intro l
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j h
    have f : tag i = tag j := (Prod.mk.inj h).2
    cases i <;> cases j
    · rfl
    · exact (l f).elim
    · exact (l f.symm).elim
    · rfl
end

#print axioms six
#print axioms collision
end Arrow
