import Collapse

/-!
A single nonconstant detector, with no assumed shape of its yes set,
suffices to read membership in an arbitrary support. This uses the
totalized exchange and two occurrences of the same input.
-/
namespace Obelisk.Composition
open Obelisk.One

variable {P : Type} {H : Op P}

noncomputable def reply (H : Op P) (i o e x : P) := s H x (s H i (s H o x i) o) e

theorem two_values (h : Axiom H) {i o e : P} (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e) :
    reply H i o e i = s H i o e ∧ ∀ x, x ≠ i → reply H i o e x = e := by
  constructor
  · have fixed := (((axiom_iff H).mp h).fixed (of_triple io ie oe) o i io.symm i).mpr (.inr rfl)
    simp [reply,fixed]
  · intro x xi
    exact by_contra (fun ne => xi ((Local.singleton h io ie oe x).mp ne))

def Informative (Q : P → Prop) : Prop := ¬∀ x y, Q x ↔ Q y

theorem orient (h : Axiom H) (room : Room P) {u v : P} (uv : u ≠ v)
    {Q : P → Prop} (ok : Informative Q) :
    ∃ a b, a ≠ b ∧ ¬Q (s H a b u) ∧ Q (s H a b v) := by
  by_contra none
  apply ok
  apply rigid h room uv Q
  intro a b ab yes
  exact by_contra fun no => none ⟨a,b,ab,no,yes⟩

theorem read_one (h : Axiom H) (room : Room P) {Q : P → Prop} (ok : Informative Q) (i : P) :
    ∃ o e a b, i ≠ o ∧ i ≠ e ∧ o ≠ e ∧ a ≠ b ∧
      ∀ x, Q (s H a b (reply H i o e x)) ↔ x = i := by
  have ex : ∃ o, i ≠ o := by
    by_contra no
    apply ok
    intro x y
    have ix : i = x := by_contra fun ne => no ⟨x,ne⟩
    have iy : i = y := by_contra fun ne => no ⟨y,ne⟩
    rw [← ix,← iy]
  obtain ⟨o,io⟩ := ex
  obtain ⟨e,ie,oe⟩ := room i o io
  obtain ⟨a,b,ab,no,yes⟩ := orient h room (h.fourth i o e io ie oe).2.2.1.symm ok
  obtain ⟨atI,away⟩ := two_values h io ie oe
  refine ⟨o,e,a,b,io,ie,oe,ab,fun x => ?_⟩
  by_cases xi : x = i
  · subst x
    rw [atI]
    exact iff_of_true yes rfl
  · rw [away x xi]
    exact iff_of_false no xi

theorem one_detector (h : Axiom H) (room : Room P) {Q : P → Prop} (ok : Informative Q)
    (A B : Set P) :
    (∀ i o e a b, i ≠ o → i ≠ e → o ≠ e → a ≠ b →
      ((∃ x ∈ A, Q (s H a b (reply H i o e x))) ↔
       (∃ x ∈ B, Q (s H a b (reply H i o e x))))) ↔ A = B := by
  constructor
  · intro all
    ext i
    obtain ⟨o,e,a,b,io,ie,oe,ab,test⟩ := read_one h room ok i
    simpa [test] using all i o e a b io ie oe ab
  · rintro rfl i o e a b _ _ _ _
    exact Iff.rfl

/-- Require the same four-name law in every choice of frame. -/
def AllFrames (H : Op P) (Q : P → Prop) := ∀ i o e, i ≠ o → i ≠ e → o ≠ e →
    Local.same Q o i e (s H i o e)

/-- The shape of an informative test is forced if all frames must balance.
This result concerns one fixed test on the carrier, with the frame varying. -/
theorem forced_probe (h : Axiom H) {Q : P → Prop} (ok : Informative Q) :
    AllFrames H Q ↔ ∃ p, ∀ x, Q x ↔ x ≠ p := by
  constructor
  · intro bal
    have ex : ∃ p, ¬Q p := by
      by_contra none
      push Not at none
      exact ok (fun x y => iff_of_true (none x) (none y))
    obtain ⟨p,no⟩ := ex
    refine ⟨p,fun x => ⟨fun yes eq => no (eq ▸ yes),fun xp => ?_⟩⟩
    by_contra bad
    have never (t : P) : ¬Q t := by
      intro yes
      have xt : x ≠ t := fun eq => bad (eq.symm ▸ yes)
      have pt : p ≠ t := fun eq => no (eq.symm ▸ yes)
      exact ((bal x p t xp xt pt).mpr (.inl yes)).elim no bad
    exact ok (fun x y => iff_of_false (never x) (never y))
  · rintro ⟨p,q⟩ i o e io ie oe
    simp only [Local.same,Local.possible,q]
    exact Local.no_live_anchor io.symm (h.fourth i o e io ie oe).2.2.1.symm
      (f := id) (.inl Function.injective_id) p

/-- One informative balanced test suffices to characterize every safe unary
map if fixed exchanges may be made immediately before detection. -/
theorem safe_iff (h : Axiom H) {Q : P → Prop} (ok : Informative Q)
    (bal : AllFrames H Q) (f : P → P) :
    (∀ a b, a ≠ b → AllFrames H (fun x => Q (s H a b (f x)))) ↔ Uniform f := by
  constructor
  · intro all
    by_cases inj : Function.Injective f
    · exact .inl inj
    have col : ∃ i o, i ≠ o ∧ f i = f o := by
      by_contra bad
      exact inj (fun {a b} eq => by_contra (fun ne => bad ⟨a,b,ne,eq⟩))
    obtain ⟨i,o,io,hit⟩ := col
    refine .inr ⟨f o,fun e => ?_⟩
    by_contra ne
    have ie : i ≠ e := fun eq => ne (eq ▸ hit)
    have oe : o ≠ e := fun eq => ne (congrArg f eq.symm)
    exact ok ((collapse h io ie oe hit.symm (Ne.symm ne) Q).mp
      (fun a b ab => all a b ab i o e io ie oe))
  · intro safe a b _ i o e io ie oe
    obtain ⟨p,q⟩ := (forced_probe h ok).mp bal
    have perm : Function.Involutive (s H a b) := ((axiom_iff H).mp h).twice a b
    simp only [Local.same,Local.possible,q]
    exact Local.no_live_anchor io.symm (h.fourth i o e io ie oe).2.2.1.symm
      (uniform_comp safe (.inl perm.injective)) p

end Obelisk.Composition
#print axioms Obelisk.Composition.two_values
#print axioms Obelisk.Composition.orient
#print axioms Obelisk.Composition.read_one
#print axioms Obelisk.Composition.one_detector
#print axioms Obelisk.Composition.forced_probe
#print axioms Obelisk.Composition.safe_iff
