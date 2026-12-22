import Contacts

namespace PortPairs
open Obelisk.One Classical
noncomputable section
variable {P : Type} {H : Op P} {a b c : P}

/-- After excluding equal actions, an overlap-only rule has two free entries.
    By shared, they correspond to one and zero common fixed points. -/
def rule (one zero : Bool) (f g : Act H) : Bool :=
  if f = g then false else if B f g then one else zero

theorem rule_sym (i j : Bool) (f g : Act H) : rule i j f g = rule i j g f := by
  unfold rule
  by_cases same : f = g
  · rw [same]
  · simp only [ite_eq_right same,ite_eq_right (Ne.symm same),sym f g]

theorem separated (h : Axiom H) (m : Room P) {f g : Act H}
    (k : rule false true f g = true) {p : P} (gp : g.val p = p) : f.val p ≠ p := by
  by_cases same : f = g
  · simp [rule,same] at k
  intro fp
  have yes := (shared h m f g).mpr ⟨⟨p,fp,gp⟩,same⟩
  simp [rule,yes] at k

theorem reject_disjoint (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) (i : Bool) :
    ¬ Collective.Test (rule (H := H) i true) := by
  have m := of_triple ab ac bc
  let d := s H a b c
  have k := h.fourth a b c ab ac bc
  have cd : c ≠ d := Ne.symm k.2.2.1
  have da : d ≠ a := k.1
  have db : d ≠ b := k.2.1
  let f := pair H ab
  let g := pair H cd
  have never (p) : f.val p ≠ g.val p := nowhere h ab ac bc p
  have fg : f ≠ g := by intro eq; exact never a (by rw [eq])
  have no : B f g = false := by
    apply decide_eq_false
    rintro ⟨p,hp,_⟩
    exact never p hp
  have pos : rule i true f g = true := by simp [rule,fg,no]
  have silent (t : Act H) : rule i true t t = false := by simp [rule]
  intro test
  obtain ⟨w,e⟩ := ((Collective.iffTest _ (rule_sym i true) silent).mpr test) f g pos
  have wf : rule i true w f = true := by rw [e,silent,rule_sym i true g f,pos]; rfl
  have wg : rule i true w g = true := by rw [e,silent,pos]; rfl
  have cross (x : P) (ax : a ≠ x) (xb : x ≠ b) (xg : g.val x = x) : w = pair H ax := by
    let t := pair H ax
    have ft : B f t = true := corner h m ab ax xb.symm
    have fa := (fixed h m ab a).mpr (.inl rfl)
    have ta : t.val a = a := (fixed h m ax a).mpr (.inl rfl)
    have tx : t.val x = x := (fixed h m ax x).mpr (.inr rfl)
    have gt : B g t = true := by
      apply (shared h m g t).mpr
      refine ⟨⟨x,xg,tx⟩,?_⟩
      intro eq
      exact never a (fa.trans (by rw [eq,ta]))
    have fn' : f ≠ t := ((shared h m f t).mp ft).2
    have gn : g ≠ t := ((shared h m g t).mp gt).2
    have wt : rule i true w t = false := by
      rw [e]; simp [rule,ft,gt,fn',gn]
    by_contra n
    have nt : w ≠ t := n
    cases i with
    | true => simp [rule,nt] at wt
    | false =>
      have u : B w t = true := by simpa [rule,nt] using wt
      obtain ⟨⟨p,wp,tp⟩,_⟩ := (shared h m w t).mp u
      rcases (fixed h m ax p).mp tp with rfl|rfl
      · exact separated h m wf fa wp
      · exact separated h m wg xg wp
  have wc := cross c ac bc.symm ((fixed h m cd c).mpr (.inl rfl))
  have wd := cross d da.symm db ((fixed h m cd d).mpr (.inr rfl))
  exact ((shared h m _ _).mp (corner h m ac da.symm cd)).2 (wc.symm.trans wd)

theorem unique_rule (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) (i j : Bool) :
    ((∃ f g : Act H, rule i j f g = true) ∧ Collective.Test (rule (H := H) i j)) ↔
    i = true ∧ j = false := by
  constructor
  · rintro ⟨⟨f,g,k⟩,test⟩
    cases j with
    | true => exact (reject_disjoint h ab ac bc i test).elim
    | false =>
      cases i with
      | true => exact ⟨rfl,rfl⟩
      | false => simp [rule] at k
  · rintro ⟨rfl,rfl⟩
    have eq : rule (H := H) true false = B := by
      funext f g
      by_cases fg : f = g
      · simp [rule,fg,diag]
      · simp [rule,fg]
    rw [eq]
    have m := of_triple ab ac bc
    exact ⟨⟨_,_,corner h m ab ac bc⟩,restoration h m⟩
end
end PortPairs
-- AUDIT
#print axioms PortPairs.rule_sym
#print axioms PortPairs.separated
#print axioms PortPairs.reject_disjoint
#print axioms PortPairs.unique_rule
