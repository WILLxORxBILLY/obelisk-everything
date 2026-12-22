import Axiom

/-!
A single occurrence of a port in an anchor of S, followed by a single
inequality observation. All tests pool alternatives by possibility (OR).
The retained-input version of the gate is an involution on pairs.
-/
namespace Obelisk.Composition.Local
open Obelisk.One Function
noncomputable section
variable {P : Type} {H : Op P}

def pair (a b x y : P) : Prop := (a = x ∧ b = y) ∨ (a = y ∧ b = x)

def hit (H : Op P) (a b p x : P) : Prop := s H a x b ≠ p

def gate (H : Op P) (a : P) (v : P × P) : P × P := (v.1, s H a v.1 v.2)

def possible (Q : P → Prop) (x y : P) : Prop := Q x ∨ Q y

def same (Q : P → Prop) (x y u v : P) : Prop := possible Q x y ↔ possible Q u v

/-- No observation of a constant or injectively relabelled single wire separates
two choices with distinct entries. This includes any fixed-anchor word. -/
theorem no_live_anchor {x y u v : P} (xy : x ≠ y) (uv : u ≠ v)
    {f : P → P} (ok : Injective f ∨ ∃ b, ∀ z, f z = b) (p : P) :
    same (fun z => f z ≠ p) x y u v := by
  rcases ok with inj | ⟨b,hb⟩
  · have yes {a b : P} (ne : a ≠ b) : f a ≠ p ∨ f b ≠ p := by
      by_cases first : f a = p
      · exact .inr (fun second => ne (inj (first.trans second.symm)))
      · exact .inl first
    exact iff_of_true (yes xy) (yes uv)
  · simp [same,possible,hb]

variable (h : Axiom H)
include h

theorem reversible (a : P) : Involutive (gate H a) := by
  rintro ⟨x,b⟩
  simp [gate,((axiom_iff H).mp h).twice]

variable (room : Room P)
include room

/-- One probe after one controlled update rejects precisely the two anchors
of the excluded pair. Here b is both the blank and the excluded reading. -/
theorem exclude_two {a b : P} (ab : a ≠ b) (x : P) :
    hit H a b b x ↔ x ≠ a ∧ x ≠ b := by
  unfold hit
  by_cases ax : a = x
  · simp [ax]
  rw [Ne, ((axiom_iff H).mp h).fixed room a x ax]
  grind

/-- All collisions of a one-anchor term at two different inputs. -/
theorem miss_pair (a b p : P) {x y : P} (xy : x ≠ y) :
    ¬ possible (hit H a b p) x y ↔ p = b ∧ (a = b ∨ pair a b x y) := by
  let k := (axiom_iff H).mp h
  have fix (z : P) : s H a z a = a := by
    by_cases e : a = z
    · simp [e]
    exact k.anchor room _ _ e
  by_cases ab : a = b
  · subst b
    simp [possible,hit,fix,eq_comm]
  have equal : ¬ possible (hit H a b p) x y ↔ s H a x b = p ∧ s H a y b = p := by
    simp [possible,hit]
  rw [equal,or_iff_right ab]
  constructor
  · rintro ⟨hx,hy⟩
    by_cases ax : a = x
    · have pb : p = b := hx.symm.trans (by simp [ax])
      have yb := ((k.fixed room a y (fun ay => xy (ax.symm.trans ay)) b).mp
        (hy.trans pb)).resolve_left (Ne.symm ab)
      exact ⟨pb,.inl ⟨ax,yb⟩⟩
    by_cases ay : a = y
    · have pb : p = b := hy.symm.trans (by simp [ay])
      have xb := ((k.fixed room a x ax b).mp (hx.trans pb)).resolve_left (Ne.symm ab)
      exact ⟨pb,.inr ⟨ay,xb⟩⟩
    have sameValue : s H a x (s H a y b) = b := by rw [hy,← hx,k.twice]
    exact False.elim ((Ne.symm ab) (((k.contact ax ay (.inl rfl) (.inl rfl) b).mp
      sameValue).resolve_left xy))
  · rintro ⟨rfl,⟨rfl,rfl⟩|⟨rfl,rfl⟩⟩
    · exact ⟨by simp,(k.fixed room _ _ ab _).mpr (.inr rfl)⟩
    · exact ⟨(k.fixed room _ _ ab _).mpr (.inr rfl),by simp⟩

/-- For any disjoint distinct-input pairs this is the exact criterion for
separation. The diagonal skip can never separate. -/
theorem separate (a b p : P) {x y u v : P} (xy : x ≠ y) (uv : u ≠ v)
    (xu : x ≠ u) (xv : x ≠ v) (yu : y ≠ u) (yv : y ≠ v) :
    ¬ same (hit H a b p) x y u v ↔ p = b ∧ (pair a b x y ∨ pair a b u v) := by
  have ex : ¬ (pair a b x y ∧ pair a b u v) := by
    rintro ⟨⟨rfl,rfl⟩|⟨rfl,rfl⟩,⟨rfl,rfl⟩|⟨rfl,rfl⟩⟩ <;> contradiction
  have neq : pair a b x y ∨ pair a b u v → a ≠ b := by
    rintro ((⟨rfl,rfl⟩|⟨rfl,rfl⟩)|(⟨rfl,rfl⟩|⟨rfl,rfl⟩))
    · exact xy
    · exact xy.symm
    · exact uv
    · exact uv.symm
  have eq : same (hit H a b p) x y u v ↔
      ((p = b ∧ (a = b ∨ pair a b x y)) ↔ (p = b ∧ (a = b ∨ pair a b u v))) := by
    rw [← miss_pair h room a b p xy,← miss_pair h room a b p uv]
    exact not_iff_not.symm
  rw [eq]
  grind

/-- Quantifying over just these one-step tests recovers every unordered pair. -/
theorem recover {x y u v : P} (xy : x ≠ y) (uv : u ≠ v) :
    (∀ a b, same (hit H a b b) x y u v) ↔ pair x y u v := by
  constructor
  · intro eq
    have miss := (miss_pair h room x y y xy).mpr ⟨rfl,.inr (.inl ⟨rfl,rfl⟩)⟩
    have other := (miss_pair h room x y y uv).mp (mt (eq x y).mpr miss)
    exact other.2.resolve_left xy
  · rintro (⟨rfl,rfl⟩|⟨rfl,rfl⟩) a b
    · exact Iff.rfl
    · exact or_comm

omit room in
theorem four_names {i o e : P} (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e) :
    let d := s H i o e
    (∀ p, same (fun z => z ≠ p) o i e d) ∧
    ¬hit H i o o o ∧ ¬hit H i o o i ∧ hit H i o o e ∧ hit H i o o d := by
  obtain ⟨di,do',de,_⟩ := h.fourth i o e io ie oe
  have eq := exclude_two h (of_triple io ie oe) io
  refine ⟨fun p => no_live_anchor io.symm de.symm (.inl injective_id) p,?_,?_,?_,?_⟩
  · intro a
    exact ((eq o).mp a).2 rfl
  · intro a
    exact ((eq i).mp a).1 rfl
  · exact (eq e).mpr ⟨ie.symm,oe.symm⟩
  · exact (eq _).mpr ⟨di,do'⟩

/-- With two occurrences of x and three table lookups a probe recognizes
exactly i. This does not use equality branching outside the original table. -/
def selector (H : Op P) (i o e x : P) : Prop :=
  s H x (s H i (s H o x i) o) e ≠ e

omit room in
theorem singleton {i o e : P} (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e) (x : P) :
    selector H i o e x ↔ x = i := by
  unfold selector
  by_cases xi : x = i
  · subst x
    let k := (axiom_iff H).mp h
    have fixed : s H o i i = i := (k.sym _ _ _).trans (k.anchor (of_triple io ie oe) i o io)
    simp [fixed,(h.fourth i o e io ie oe).2.2.1]
  · have center : s H i (s H o x i) o = x := by
      by_cases ox : o = x
      · subst x
        simp
      exact (h.fourth o x i ox io.symm xi).2.2.2.2.1
    simp [center,xi]

end
end Obelisk.Composition.Local
#print axioms Obelisk.Composition.Local.no_live_anchor
#print axioms Obelisk.Composition.Local.reversible
#print axioms Obelisk.Composition.Local.exclude_two
#print axioms Obelisk.Composition.Local.miss_pair
#print axioms Obelisk.Composition.Local.separate
#print axioms Obelisk.Composition.Local.recover
#print axioms Obelisk.Composition.Local.four_names
#print axioms Obelisk.Composition.Local.singleton
