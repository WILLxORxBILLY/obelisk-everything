import Preserve

/-!
Even one fixed four-name equation, required to survive an input
transformation and just one more fixed exchange, can force every
possible answer to be constant. No closure under arbitrary tests is used.
-/
namespace Obelisk.Composition
open Obelisk.One

variable {P : Type} {H : Op P}

/-- One fixed exchange can move any non-anchor to any other non-anchor. -/
theorem move_keeping (h : Axiom H) (room : Room P) {a b c : P} (ab : a ≠ b) (ac : a ≠ c) :
    ∃ r, a ≠ r ∧ s H a r a = a ∧ s H a r b = c := by
  have law := (axiom_iff H).mp h
  by_cases bc : b = c
  · subst c
    exact ⟨b,ab,law.anchor room a b ab,(law.fixed room a b ab b).mpr (.inr rfl)⟩
  obtain ⟨_,_,ra,_,swap,_⟩ := h.fourth b c a bc ab.symm ac.symm
  exact ⟨_,ra.symm,law.anchor room a _ ra.symm,swap⟩

/-- A directed implication on two different outputs, after all single
fixed exchanges, forces the test to give the same answer everywhere. -/
theorem rigid (h : Axiom H) (room : Room P) {u v : P} (uv : u ≠ v) (Q : P → Prop)
    (post : ∀ a b, a ≠ b → Q (s H a b v) → Q (s H a b u)) :
    ∀ x y, Q x ↔ Q y := by
  obtain ⟨t,ut,vt⟩ := room u v uv
  obtain ⟨_,_,dt,_,swap,back,_⟩ := h.fourth u v t uv ut vt
  have step : Q u → Q v := by
    simpa only [swap,back] using post t _ dt.symm
  have eq (x : P) : Q x ↔ Q u := by
    by_cases ux : u = x
    · rw [ux]
    obtain ⟨b,ub,fixu,vx⟩ := move_keeping h room uv ux
    have rev : Q x → Q u := by simpa only [fixu,vx] using post u b ub
    refine ⟨rev,fun yes => ?_⟩
    by_cases vx' : v = x
    · exact vx' ▸ step yes
    obtain ⟨c,vc,fixv,ux'⟩ := move_keeping h room uv.symm vx'
    have next : Q v → Q x := by simpa only [fixv,ux'] using post v c vc
    exact next (step yes)
  exact fun x y => (eq x).trans (eq y).symm

def BalancedAfter (H : Op P) (i o e : P) (f : P → P) (Q : P → Prop) : Prop :=
  ∀ a b, a ≠ b → Local.same (fun x => Q (s H a b (f x))) o i e (s H i o e)

variable {i o e : P} (h : Axiom H) (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
include h io ie oe

theorem collapse {f : P → P} (merge : f o = f i) (live : f o ≠ f e) (Q : P → Prop) :
    BalancedAfter H i o e f Q ↔ ∀ x y, Q x ↔ Q y := by
  constructor
  · intro keep
    apply rigid h (of_triple io ie oe) live Q
    intro a b ab yes
    have t : Q (s H a b (f o)) ∨ Q (s H a b (f i)) := (keep a b ab).mpr (.inl yes)
    simpa only [← merge,or_self] using t
  · intro constant a b _
    exact or_congr (constant _ _) (constant _ _)

/-- One occurrence of x, one moving anchor, one fixed exchange. -/
theorem one_collapse (Q : P → Prop) :
    BalancedAfter H i o e (fun x => s H i x o) Q ↔ ∀ x y, Q x ↔ Q y := by
  have law := (axiom_iff H).mp h
  have fixed := (law.fixed (of_triple io ie oe) i o io o).mpr (.inr rfl)
  apply collapse h io ie oe
  · simp [fixed]
  · exact fixed.trans_ne (Ne.symm ((Local.exclude_two h (of_triple io ie oe) io e).mpr
      ⟨ie.symm,oe.symm⟩))

/-- A second occurrence allows the same conclusion with distinct
anchors throughout, using the response from the squaring theorem. -/
theorem partner_collapse (Q : P → Prop) :
    BalancedAfter H i o e (paired H i o e) Q ↔ ∀ x y, Q x ↔ Q y := by
  obtain ⟨_,_,fo,fi,fe,_⟩ := paired_split h io ie oe
  exact collapse h io ie oe (fo.trans fi.symm) (by rw [fo,fe]; exact io.symm) Q

end Obelisk.Composition
#print axioms Obelisk.Composition.move_keeping
#print axioms Obelisk.Composition.rigid
#print axioms Obelisk.Composition.collapse
#print axioms Obelisk.Composition.one_collapse
#print axioms Obelisk.Composition.partner_collapse
