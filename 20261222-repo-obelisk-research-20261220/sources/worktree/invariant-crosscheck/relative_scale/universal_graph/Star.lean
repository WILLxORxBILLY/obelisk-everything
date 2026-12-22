import Hull
import PrevRigidity

namespace Blind
open Obelisk.One PortPairs PortChoice Anonymous Classical
noncomputable section
variable {P V : Type} {H : Op P}

structure Star (G : Graph V) (T : V → V ≃ V) (S : V → Prop) : Prop where
  once : perfect G S
  stable : ∀ t x, S t → S x → S (T t x)
  middle : ∀ x y, S x → S y → x ≠ y → ∃! t, S t ∧ T t x = y

section
variable (h : Axiom H) (m : Room P)
include h
theorem image_fix (t x : Act H) {p : P} (fp : x.val p = p) :
    (turn h t x).val (t.val p) = t.val p := by
  change t.val (x.val (t.val (t.val p))) = _
  rw [twice h t,fp]

theorem turn_twice (t : Act H) : Function.Involutive (turn h t) := by
  intro x
  apply Subtype.ext
  funext p
  change t.val (t.val (x.val (t.val (t.val p)))) = _
  rw [twice h t,twice h t]

include m
theorem original (a : P) : Star OrderFree (turn h) (Through H a) := by
  refine ⟨fun x => unique_hit h m x a,?_,?_⟩
  · intro t x ta xa
    have e := image_fix h t x xa
    change t.val a = a at ta
    rwa [ta] at e
  intro x y xa ya xy
  obtain ⟨b,ab,rfl⟩ := rebase h m x xa
  obtain ⟨c,ac,rfl⟩ := rebase h m y ya
  have bc : b ≠ c := by rintro rfl; exact xy rfl
  obtain ⟨t,⟨cellt,ta⟩,u⟩ := unique_hit h m (pair H bc) a
  have adj := cellt.resolve_left (by
    intro eq
    rw [← eq,fixed h m] at ta
    exact ta.elim ab ac)
  have tb := (switch h m t bc).mp ((PortChoice.reverse _ _).mp adj)
  have act {z : Act H} (za : z.val a = a) : turn h z (pair H ab) = pair H ac ↔ z.val b = c := by
    have k := image_fix h z (pair H ab) ((fixed h m ab b).mpr (.inr rfl))
    constructor
    · intro w
      rw [w,fixed h m] at k
      exact k.resolve_left (fun e => ab ((motion h z).injective (za.trans e.symm)))
    · intro e
      have l := image_fix h z (pair H ab) ((fixed h m ab a).mpr (.inl rfl))
      rw [za] at l
      rw [e] at k
      exact (fixes_both h m _ ac).mp ⟨l,k⟩
  refine ⟨t,⟨ta,(act ta).mpr tb⟩,?_⟩
  rintro z ⟨za,w⟩
  exact u _ ⟨.inr ((PortChoice.reverse _ _).mpr ((switch h m z bc).mpr ((act za).mp w))),za⟩
end

section
variable {h : Axiom H} (m : Room P) {S : Act H → Prop} (c : Star OrderFree (turn h) S)
include m c
theorem unique_swap {a b : P} (ab : a ≠ b) (t u : Act H) (st : S t) (su : S u)
    (ta : t.val a = b) (ua : u.val a = b) : t = u :=
  (c.once (pair H ab)).unique
    ⟨.inr ((PortChoice.reverse _ _).mpr ((switch h m t ab).mpr ta)),st⟩
    ⟨.inr ((PortChoice.reverse _ _).mpr ((switch h m u ab).mpr ua)),su⟩

theorem no_swap {a b : P} (ab : a ≠ b) (sx : S (pair H ab)) (t : Act H) (st : S t) :
    t.val a ≠ b := by
  intro ta
  have u := (switch h m t ab).mpr ta
  exact u.1 ((c.once (pair H ab)).unique ⟨.inr ((PortChoice.reverse _ _).mp u),st⟩
    ⟨.inl rfl,sx⟩)

def leaf (S : Act H → Prop) (x : Act H) (a : P) :=
  ∀ y, S y → y.val a = a → y = x

theorem at_most_one {a b : P} (ab : a ≠ b) (sx : S (pair H ab)) (nb : ¬ leaf S (pair H ab) b)
    (y w : Act H) (sy : S y) (sw : S w) (ya : y.val a = a) (wa : w.val a = a)
    (ny : y ≠ pair H ab) (nw : w ≠ pair H ab) : y = w := by
  unfold leaf at nb
  push Not at nb
  obtain ⟨z,sz,zb,nz⟩ := nb
  obtain ⟨d,bd,rfl⟩ := rebase h m z zb
  have ad : a ≠ d := by
    rintro rfl
    exact nz ((fixes_both h m _ ab).mp
      ⟨(fixed h m bd _).mpr (.inr rfl),(fixed h m bd _).mpr (.inl rfl)⟩)
  have go (v) (sv : S v) (va : v.val a = a) (nv : v ≠ pair H ab) :
      ∃ t, S t ∧ turn h t v = pair H bd ∧ t.val a = d := by
    have ne : v ≠ pair H bd := fun e => nv ((fixes_both h m _ ab).mp
      ⟨va,by rw [e]; exact (fixed h m bd b).mpr (.inl rfl)⟩)
    obtain ⟨t,⟨st,tv⟩,_⟩ := c.middle v _ sv sz ne
    have hit := image_fix h t v va
    rw [tv,fixed h m] at hit
    exact ⟨t,st,tv,hit.resolve_left (no_swap m c ab sx t st)⟩
  obtain ⟨t,st,ty,ta⟩ := go y sy ya ny
  obtain ⟨u,su,uw,ua⟩ := go w sw wa nw
  have eq := unique_swap m c ad t u st su ta ua
  subst u
  exact (turn h t).injective (ty.trans uw.symm)

theorem one_leaf {a b : P} (ab : a ≠ b) (sx : S (pair H ab)) :
    leaf S (pair H ab) a ∨ leaf S (pair H ab) b := by
  by_cases nb : leaf S (pair H ab) b
  · exact .inr nb
  left
  intro y sy ya
  by_contra ny
  let x := pair H ab
  have xa := (fixed h m ab a).mpr (.inl rfl)
  have w := image_fix h x y ya
  change x.val a = a at xa
  rw [xa] at w
  have nw : turn h x y ≠ x := fun e => ny ((turn h x).injective
    (e.trans ((turn_fixed h x x).mpr (.inl rfl)).symm))
  have eq := at_most_one m c ab sx nb _ _ (c.stable _ _ sx sy) sy w ya nw ny
  have adj := ((turn_fixed h x y).mp eq).resolve_left (Ne.symm ny)
  exact ny ((c.once x).unique ⟨.inr adj,sy⟩ ⟨.inl rfl,sx⟩)
end
end
end Blind
-- AUDIT
#print axioms Blind.image_fix
#print axioms Blind.turn_twice
#print axioms Blind.original
#print axioms Blind.unique_swap
#print axioms Blind.no_swap
#print axioms Blind.at_most_one
#print axioms Blind.one_leaf
