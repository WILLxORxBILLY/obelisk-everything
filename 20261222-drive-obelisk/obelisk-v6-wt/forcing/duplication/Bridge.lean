import Threshold
import Projective
import Crossed

/-!
A joint possibility test, reversible register programs and exact subdivision.
The shared port interpretation, the gate catalog and admissibility of the
joint test are explicit premises.
-/
namespace Obelisk.Duplication.Machine
open Obelisk.One Function Obelisk.Recursion
noncomputable section
variable {P I : Type} [DecidableEq I] {H : Op P} {A : P → Prop} {i o e : P}

def trial (f : Bus P → Bus P) (i o e x : P) :=
  f ![x,o,i,o,e] 0 ≠ i ∧ f ![x,o,i,o,e] 1 ≠ o

/-- Only three input trials for one crossed event are required per program. -/
def Guard (H : Op P) (A : P → Prop) (i o e : P) : Prop :=
  ∀ f : Bus P → Bus P, Built H A f →
    ¬trial f i o e o → ¬trial f i o e i → ¬trial f i o e e

theorem guard_blocks (ie : i ≠ e) (oe : o ≠ e) (g : Guard H A i o e) :
    ¬Copies H A i o e := by
  rintro ⟨f,hf,hit⟩
  have eq (x : P) : trial f i o e x ↔ x ≠ i ∧ x ≠ o := by
    unfold trial
    rw [hit]
    rfl
  exact g f hf (fun h => ((eq o).mp h).2 rfl) (fun h => ((eq i).mp h).1 rfl)
    ((eq e).mpr ⟨ie.symm,oe.symm⟩)

/-- This implication uses the older signed-record exchange on a pulled-back
event. It is an assumption that the event remains an admissible detector. -/
theorem guard_of_exchange {B : Type} [AddGroup B] (x y : B)
    (pull : ∀ f : Bus P → Bus P, Built H A f →
      ∃ Q D : B → Prop, (∀ a b, (Q (a+b) ∨ Q (a-b)) ↔ (D a ∨ D b)) ∧
        (Q x ↔ trial f i o e o) ∧ (Q y ↔ trial f i o e i) ∧
        (Q (x+y) ↔ trial f i o e e)) : Guard H A i o e := by
  intro f hf first second combined
  obtain ⟨Q,D,law,l,r,u⟩ := pull f hf
  exact Crossed.exchange_null Q D law x y (first ∘ l.mp) (second ∘ r.mp) (u.mpr combined)

theorem port_laws (h : Axiom H) (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e) :
    Linear.Laws (s H) := by
  let k := (axiom_iff H).mp h
  refine ⟨fun a z => by simp, ?_, k.sym,k.twice⟩
  intro a b
  by_cases eq : a = b
  · simp [eq]
  · exact k.anchor (of_triple io ie oe) a b eq

theorem no_leak (h : Axiom H) (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
    (no : ¬Copies H A i o e) {f : Bus P → Bus P} (hf : Built H A f)
    {u v w : P} (uv : u ≠ v)
    (lo : ¬trial f i o e u) (hi : ¬trial f i o e v) : ¬trial f i o e w := by
  intro yes
  have off := mt (threshold h io ie oe).mpr no
  obtain ⟨d,hd⟩ := trace hf off
  let g (j : Fin 5) (x : P) := f ![x,o,i,o,e] j
  have same (j : Fin 5) (ne : d j ≠ 0) (x y : P) : g j x = g j y := by
    obtain ⟨p,hp⟩ := hd j
    have agree : ![x,o,i,o,e] (d j) = ![y,o,i,o,e] (d j) := by
      generalize d j = k at ne ⊢
      fin_cases k <;> first | rfl | contradiction
    unfold g
    rw [hp,hp,agree]
  have inj (j : Fin 5) (eq : d j = 0) : Injective (g j) := by
    obtain ⟨p,hp⟩ := hd j
    have act (x : P) : g j x = Linear.run (s H) p x := by unfold g; rw [hp,eq];rfl
    intro x y he
    rw [act,act] at he
    exact (Linear.run_bijective (port_laws h io ie oe) p).1 he
  change g 0 w ≠ i ∧ g 1 w ≠ o at yes
  change ¬(g 0 u ≠ i ∧ g 1 u ≠ o) at lo
  change ¬(g 0 v ≠ i ∧ g 1 v ≠ o) at hi
  by_cases a : d 0 = 0
  · have b : d 1 ≠ 0 := fun he => (by decide : (1:Fin 5) ≠ 0) (d.injective (he.trans a.symm))
    rw [same 1 b u w] at lo
    rw [same 1 b v w] at hi
    have l : g 0 u = i := by_contra fun h' => lo ⟨h',yes.2⟩
    have r : g 0 v = i := by_contra fun h' => hi ⟨h',yes.2⟩
    exact uv.symm (inj 0 a (r.trans l.symm))
  · rw [same 0 a u w] at lo
    rw [same 0 a v w] at hi
    have l : g 1 u = o := by_contra fun h' => lo ⟨yes.1,h'⟩
    have r : g 1 v = o := by_contra fun h' => hi ⟨yes.1,h'⟩
    by_cases b : d 1 = 0
    · exact uv.symm (inj 1 b (r.trans l.symm))
    · exact yes.2 ((same 1 b w u).trans l)

theorem guard_iff (h : Axiom H) (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e) :
    Guard H A i o e ↔ ¬Copies H A i o e :=
  ⟨guard_blocks ie oe, fun no _ hf => no_leak h io ie oe no hf io.symm⟩

/-- Any amount of initialized workspace is allowed. One varying output
must trace back to the unique varying input along a fixed-anchor word. -/
theorem single_path (h : Axiom H) (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
    (g : Guard H A i o e) {f : (I → P) → (I → P)} (hf : Built H A f)
    (source out : I) (init : P → I → P)
    (read : ∀ x, init x source = x)
    (other : ∀ j, j ≠ source → init o j = init i j)
    (varies : f (init o) out ≠ f (init i) out) :
    ∃ l, ∀ x, f (init x) out = Linear.run (s H) l x := by
  obtain ⟨d,hd⟩ := trace hf (mt (threshold h io ie oe).mpr (guard_blocks ie oe g))
  obtain ⟨l,hl⟩ := hd out
  have ds : d out = source := by
    by_contra ne
    exact varies (by rw [hl,hl,other _ ne])
  exact ⟨l,fun x => by rw [hl,ds,read]⟩

/-- Only the three indicated input-output values of the machine are tested.
Other registers can finish in arbitrary, input-dependent states. -/
theorem force_half {K : Type} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {H : Op (Option K)} {A : Option K → Prop} (h : Axiom H) (chart : s H = Line.S)
    (g : Guard H A none (some 0) (some 1))
    {f : (I → Option K) → (I → Option K)} (hf : Built H A f)
    (source out : I) (init : Option K → I → Option K)
    (read : ∀ x, init x source = x)
    (other : ∀ j, j ≠ source → init (some 0) j = init none j)
    (ho : f (init (some 0)) out = some 1)
    (hi : f (init none) out = some (-1))
    (he : f (init (some 1)) out = none ∨ f (init (some 1)) out = some 0) :
    ∃ t : K, HalfAt 1 1 t := by
  have varies : f (init (some 0)) out ≠ f (init none) out := by
    rw [ho,hi]
    simp only [ne_eq,Option.some.injEq]
    linarith
  obtain ⟨l,hl⟩ := single_path h (by simp) (by simp) (by simp) g hf source out init read other varies
  rw [chart] at hl
  rw [hl] at ho hi
  simp only [hl] at he
  exact Projective.quarter_of_three l ho hi he

end
end Obelisk.Duplication.Machine
#print axioms Obelisk.Duplication.Machine.guard_blocks
#print axioms Obelisk.Duplication.Machine.guard_of_exchange
#print axioms Obelisk.Duplication.Machine.guard_iff
#print axioms Obelisk.Duplication.Machine.single_path
#print axioms Obelisk.Duplication.Machine.force_half
