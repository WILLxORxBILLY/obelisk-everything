import Incidence

/-!
# Recover the comparison and both endpoints from the cell table alone

The carrier is the full bounded label domain, including labels incident to no cells.
The relation C is observed on ordered pairs, including every diagonal entry.
No distinguished label, comparison, spacing or algebra is supplied.
-/
namespace AxiomBackend.Recover
open ObeliskChoice
variable {B : Type} (C : B → B → Prop)

/-- The representation target uses the front end's actual Law and Cell. -/
structure Realizes (p : B → B → B) (a b : B) : Prop where
  law : Law p
  first : ∀ x, Before p a x
  last : ∀ x, Before p x b
  cell : ∀ x y, C x y ↔ Cell p a b x y

def Read (x y : B) : Prop := ¬ C x x ∨ C x y

open Classical in
noncomputable def table (x y : B) : B := if Read C x y then x else y

def Missing : Prop := ∃ x, ¬ C x x
def Sole : Prop := ∀ x y, ¬ C x x → ¬ C y y → x = y
def Source : Prop := ∀ x y, C x y → C x x
def Target : Prop := ∀ x y, C x y → C y y
def Compares : Prop := ∀ x y, C x x → C y y → C x y ∨ C y x
def Separates : Prop := ∀ x y, C x y → C y x → x = y
def Chains : Prop := ∀ x y z, C x y → C y z → C x z
def FinalColumn : Prop := ∃ b, ∀ x, C x x → C x b

def Local : Prop :=
  Missing C ∧ Sole C ∧ Source C ∧ Target C ∧ Compares C ∧ Separates C ∧ Chains C

def Observable : Prop := Local C ∧ FinalColumn C

namespace Realizes
variable {C} {p q : B → B → B} {a b u v : B} (h : Realizes C p a b)
include h

theorem diagonal (x : B) : C x x ↔ x ≠ a :=
  ⟨fun e => ((h.cell x x).mp e).1,
    fun ne => (h.cell x x).mpr ⟨ne, h.first x, refl p h.law x, h.last x⟩⟩

theorem first_iff (x : B) : x = a ↔ ¬ C x x := by
  rw [h.diagonal]
  exact ⟨fun eq n => n eq, Classical.byContradiction⟩

theorem comparison (x y : B) : Before p x y ↔ Read C x y := by
  constructor
  · intro xy
    by_cases e : x = a
    · exact Or.inl ((h.first_iff x).mp e)
    · exact Or.inr ((h.cell x y).mpr ⟨e, h.first x, xy, h.last y⟩)
  · rintro (no | yes)
    · rw [(h.first_iff x).mpr no]
      exact h.first y
    · exact ((h.cell x y).mp yes).2.2.1

theorem last_iff (y : B) : y = b ↔ ∀ x, C x x → C x y := by
  constructor
  · rintro rfl x hx
    exact (h.cell _ _).mpr ⟨(h.diagonal x).mp hx, h.first x, h.last x, h.last _⟩
  · intro col
    apply antisymm p h.law (h.last y)
    apply (h.comparison _ _).mpr
    by_cases bb : C b b
    · exact .inr (col _ bb)
    · exact .inl bb

theorem table_eq : p = table C := by
  funext x y
  unfold table
  split
  · exact (h.comparison _ _).mpr (by assumption)
  · rename_i nr
    rcases pair p h.law x y with t | t
    · exact False.elim (nr ((h.comparison _ _).mp t.1))
    · exact t.1

theorem unique (other : Realizes C q u v) : p = q ∧ a = u ∧ b = v :=
  ⟨h.table_eq.trans other.table_eq.symm,
   (other.first_iff a).mpr ((h.first_iff a).mp rfl),
   (other.last_iff b).mpr ((h.last_iff b).mp rfl)⟩

theorem endpoints_distinct : a ≠ b ↔ ∃ x y : B, x ≠ y := by
  refine ⟨fun ne => ⟨a, b, ne⟩, ?_⟩
  rintro ⟨x, y, ne⟩ eq
  subst b
  exact ne ((antisymm p h.law (h.last x) (h.first x)).trans
    (antisymm p h.law (h.first y) (h.last y)))

theorem observable : Observable C := by
  refine ⟨⟨⟨a, (h.first_iff _).mp rfl⟩, ?_, ?_, ?_, ?_, ?_, ?_⟩,
    ⟨b, (h.last_iff b).mp rfl⟩⟩
  · intro x y nx ny
    exact ((h.first_iff _).mpr nx).trans ((h.first_iff _).mpr ny).symm
  · intro x y xy
    exact (h.diagonal _).mpr ((h.cell _ _).mp xy).1
  · intro x y xy
    obtain ⟨ne, ax, le, _⟩ := (h.cell _ _).mp xy
    apply (h.diagonal _).mpr
    intro e
    subst y
    exact ne (antisymm p h.law le ax)
  · intro x y xx yy
    rcases total p h.law x y with l | r
    · exact Or.inl (((h.comparison _ _).mp l).resolve_left (fun n => n xx))
    · exact Or.inr (((h.comparison _ _).mp r).resolve_left (fun n => n yy))
  · intro x y xy yx
    exact antisymm p h.law ((h.cell _ _).mp xy).2.2.1 ((h.cell _ _).mp yx).2.2.1
  · intro x y z xy yz
    obtain ⟨ne, ax, le, _⟩ := (h.cell _ _).mp xy
    exact (h.cell _ _).mpr ⟨ne, ax, trans p h.law le ((h.cell _ _).mp yz).2.2.1, h.last z⟩
end Realizes

theorem before_table (x y : B) : Before (table C) x y ↔ Read C x y := by
  unfold Before table
  split
  · exact iff_of_true rfl (by assumption)
  · rename_i n
    refine iff_of_false (fun eq => ?_) n
    subst y
    exact n ((Classical.em (C x x)).elim Or.inr Or.inl)

theorem table_law (l : Local C) : Law (table C) := by
  obtain ⟨_, sole, _, dst, cmp, sep, chain⟩ := l
  have all (x y : B) : Read C x y ∨ Read C y x := by
    by_cases xx : C x x
    · by_cases yy : C y y
      · exact (cmp x y xx yy).imp Or.inr Or.inr
      · exact Or.inr (.inl yy)
    · exact Or.inl (.inl xx)
  have anti (x y : B) : Read C x y → Read C y x → x = y := by
    rintro (nx | xy) (ny | yx)
    · exact sole x y nx ny
    · exact False.elim (nx (dst y x yx))
    · exact False.elim (ny (dst x y xy))
    · exact sep x y xy yx
  apply (iff_chain _).mpr
  simp only [before_table]
  refine ⟨?_, all, anti, ?_, ?_⟩
  · intro x
    exact (all x x).elim id id
  · rintro x y z (nx | xy) (ny | yz)
    · exact .inl nx
    · exact .inl nx
    · exact False.elim (ny (dst x y xy))
    · exact .inr (chain x y z xy yz)
  · intro x y
    have := all x y
    have := anti x y
    unfold table
    split <;> split <;> grind

theorem build (l : Local C) {a b : B} (gap : ¬ C a a) (col : ∀ x, C x x → C x b) :
    Realizes C (table C) a b := by
  have law := table_law C l
  obtain ⟨_, sole, src, _, _, _, _⟩ := l
  have first (x : B) := (before_table C a x).mpr (.inl gap)
  have last (x : B) : Before (table C) x b := by
    by_cases xx : C x x
    · exact (before_table _ _ _).mpr (.inr (col x xx))
    · exact (before_table _ _ _).mpr (.inl xx)
  refine ⟨law, first, last, ?_⟩
  intro x y
  constructor
  · intro xy
    exact ⟨fun e => gap (e ▸ src x y xy), first x, (before_table _ _ _).mpr (.inr xy), last y⟩
  · rintro ⟨ne, _, le, _⟩
    exact ((before_table _ _ _).mp le).resolve_left (fun n => ne (sole x a n gap))

theorem exact_basis : Observable C ↔ ∃ p a b, Realizes C p a b := by
  constructor
  · rintro ⟨l, b, col⟩
    obtain ⟨a, gap⟩ := l.1
    exact ⟨_, a, b, build C l gap col⟩
  · rintro ⟨_, _, _, h⟩
    exact h.observable

/-- Enumeration suffices. No order on the list is needed. -/
theorem finite_basis (xs : List B) (covers : ∀ x, x ∈ xs) :
    Local C ↔ ∃ p a b, Realizes C p a b := by
  constructor
  · intro l
    obtain ⟨a, gap⟩ := l.1
    obtain ⟨_, b, _, _, hi⟩ := ends _ (table_law C l) a xs
    refine ⟨_, a, b, build C l gap ?_⟩
    intro x xx
    exact ((before_table _ _ _).mp (hi x (.inr (covers x))).2).resolve_left (fun n => n xx)
  · rintro ⟨_, _, _, h⟩
    exact h.observable.1

#print axioms Realizes.comparison
#print axioms Realizes.unique
#print axioms exact_basis
#print axioms finite_basis

/-! Independent deletions. Each of the first seven tables has a final column.
Their finite sizes are witnesses, with no minimal-size claim. -/
namespace Witness
set_option synthInstance.maxSize 8192

def full (x y : Fin 2) := x ≤ y
def gaps (x y : Fin 3) := x = 2 ∧ y = 2
def outgoing (x y : Fin 2) := x ≤ y ∧ y ≠ 0
def incoming (x _ : Fin 2) := x ≠ 0
def fork (x y : Fin 4) := x ≠ 0 ∧ (x = y ∨ y = 3)
def tied (x y : Fin 3) := x ≠ 0 ∧ y ≠ 0
def cycle (x y : Fin 5) := x ≠ 0 ∧ (x = y ∨ y = 4 ∨
  (x = 1 ∧ y = 2) ∨ (x = 2 ∧ y = 3) ∨ (x = 3 ∧ y = 1))

theorem drop_missing :
    ¬ Missing full ∧ Sole full ∧ Source full ∧ Target full ∧ Compares full ∧
    Separates full ∧ Chains full ∧ FinalColumn full := by
  unfold Missing Sole Source Target Compares Separates Chains FinalColumn full
  decide

theorem drop_sole :
    Missing gaps ∧ ¬ Sole gaps ∧ Source gaps ∧ Target gaps ∧ Compares gaps ∧
    Separates gaps ∧ Chains gaps ∧ FinalColumn gaps := by
  unfold Missing Sole Source Target Compares Separates Chains FinalColumn gaps
  decide

theorem drop_source :
    Missing outgoing ∧ Sole outgoing ∧ ¬ Source outgoing ∧ Target outgoing ∧
    Compares outgoing ∧ Separates outgoing ∧ Chains outgoing ∧ FinalColumn outgoing := by
  unfold Missing Sole Source Target Compares Separates Chains FinalColumn outgoing
  decide

theorem drop_target :
    Missing incoming ∧ Sole incoming ∧ Source incoming ∧ ¬ Target incoming ∧
    Compares incoming ∧ Separates incoming ∧ Chains incoming ∧ FinalColumn incoming := by
  unfold Missing Sole Source Target Compares Separates Chains FinalColumn incoming
  decide

theorem drop_compares :
    Missing fork ∧ Sole fork ∧ Source fork ∧ Target fork ∧ ¬ Compares fork ∧
    Separates fork ∧ Chains fork ∧ FinalColumn fork := by
  unfold Missing Sole Source Target Compares Separates Chains FinalColumn fork
  decide

theorem drop_separates :
    Missing tied ∧ Sole tied ∧ Source tied ∧ Target tied ∧ Compares tied ∧
    ¬ Separates tied ∧ Chains tied ∧ FinalColumn tied := by
  unfold Missing Sole Source Target Compares Separates Chains FinalColumn tied
  decide

theorem drop_chains :
    Missing cycle ∧ Sole cycle ∧ Source cycle ∧ Target cycle ∧ Compares cycle ∧
    Separates cycle ∧ ¬ Chains cycle ∧ FinalColumn cycle := by
  unfold Missing Sole Source Target Compares Separates Chains FinalColumn cycle
  decide

/-- The natural numbers have no last label. -/
def infinite (x y : Nat) := 0 < x ∧ x ≤ y

theorem drop_final : Local infinite ∧ ¬ FinalColumn infinite := by
  unfold Local Missing Sole Source Target Compares Separates Chains FinalColumn infinite
  refine ⟨⟨⟨0, by decide⟩, ?_, ?_, ?_, ?_, ?_, ?_⟩, ?_⟩
  · intro x y hx hy
    omega
  · intro x y h
    omega
  · intro x y h
    omega
  · intro x y hx hy
    omega
  · intro x y hxy hyx
    omega
  · intro x y z hxy hyz
    omega
  · rintro ⟨b, hb⟩
    exact Nat.not_succ_le_self b (hb (b + 1) ⟨Nat.zero_lt_succ _, Nat.le_refl _⟩).2

#print axioms drop_missing
#print axioms drop_sole
#print axioms drop_source
#print axioms drop_target
#print axioms drop_compares
#print axioms drop_separates
#print axioms drop_chains
#print axioms drop_final
end Witness
end AxiomBackend.Recover
