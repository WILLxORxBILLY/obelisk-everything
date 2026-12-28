import Mathlib

/-!
Three meanings and arbitrary sets of states reading as each meaning.
Only pairs of distinct meanings are tested. The action on all other pairs
is left unrestricted. No associativity, identity, inverse or symmetry
operation on states is assumed.
-/
set_option autoImplicit false
namespace Minimal

inductive Meaning | X | Y | Z deriving DecidableEq
open Meaning
instance : Fintype Meaning := ⟨{X,Y,Z},by intro i; cases i <;> simp⟩

/-- Only values at distinct inputs enter the hypotheses. -/
def third : Meaning → Meaning → Meaning
  | X,Y | Y,X => Z
  | Y,Z | Z,Y => X
  | Z,X | X,Z => Y
  | i,_ => i

theorem third_symm : ∀ i j, third i j = third j i := by decide +kernel
theorem third_other : ∀ i j, i ≠ j → i ≠ third i j ∧ third i (third i j) = j := by
  decide +kernel
theorem third_reaches : ∀ k, ∃ i j, i ≠ j ∧ third i j = k := by decide +kernel

variable {S : Type*} {L : S → Meaning} {op : S → S → S}
abbrev Fibre (L : S → Meaning) (i : Meaning) := {u : S // L u = i}
abbrev Coordinates (L : S → Meaning) := ∀ i, Bool ≃ Fibre L i

/-- Recovery is injectivity on active inputs with the other input fixed. -/
structure Rule (L : S → Meaning) (op : S → S → S) : Prop where
  target : ∀ u v, L u ≠ L v → L (op u v) = third (L u) (L v)
  order : ∀ u v, L u ≠ L v → op u v ≠ op v u
  fixedLeft : ∀ u v w, L u ≠ L v → L u ≠ L w → op u v = op u w → v = w
  fixedRight : ∀ u v w, L u ≠ L w → L v ≠ L w → op u w = op v w → u = v

variable (R : Rule L op) (all : Function.Surjective L)
include R

/-- The two orders give two distinct states in the output fibre itself. -/
theorem output_nontrivial (u v : S) (h : L u ≠ L v) :
    Nontrivial (Fibre L (third (L u) (L v))) := by
  refine ⟨⟨⟨op u v,R.target u v h⟩,
    ⟨op v u,(R.target v u h.symm).trans (third_symm _ _)⟩,?_⟩⟩
  exact fun e => R.order u v h (congrArg Subtype.val e)

/-- A single active pair already supplies all three meanings. -/
theorem all_of_pair (u v : S) (h : L u ≠ L v) : Function.Surjective L := by
  have cases : ∀ i j k, i ≠ j → k = i ∨ k = j ∨ k = third i j := by decide +kernel
  intro k
  rcases cases _ _ k h with e | e | e
  · exact ⟨u,e.symm⟩
  · exact ⟨v,e.symm⟩
  · exact ⟨op u v,(R.target u v h).trans e.symm⟩

include all

theorem nontrivial_fibre (i : Meaning) : Nontrivial (Fibre L i) := by
  obtain ⟨j,k,ne,rfl⟩ := third_reaches i
  obtain ⟨u,rfl⟩ := all j
  obtain ⟨v,rfl⟩ := all k
  exact output_nontrivial R u v ne

/-- Fix a state of the third meaning on the right. This embeds one
fibre into the other. No finiteness or surjectivity of this map is needed. -/
theorem embeds (i j : Meaning) : Nonempty (Fibre L i ↪ Fibre L j) := by
  by_cases eq : i = j
  · subst j
    exact ⟨Function.Embedding.refl _⟩
  obtain ⟨z,hz⟩ := all (third i j)
  have active (u : Fibre L i) : L u.val ≠ L z := by
    rw [u.property,hz]
    exact (third_other i j eq).1
  have dest (u : Fibre L i) : L (op u.val z) = j := by
    rw [R.target _ _ (active u),u.property,hz]
    exact (third_other i j eq).2
  refine ⟨⟨fun u => ⟨op u.val z,dest u⟩,?_⟩⟩
  intro u v e
  exact Subtype.ext (R.fixedRight _ _ _ (active u) (active v) (congrArg Subtype.val e))

/-- Two embeddings give equipotence even for infinite fibres. -/
theorem equipotent (i j : Meaning) : Nonempty (Fibre L i ≃ Fibre L j) := by
  obtain ⟨f⟩ := embeds R all i j
  obtain ⟨g⟩ := embeds R all j i
  exact Function.Embedding.antisymm f g

/-- Boolean coordinates can be chosen on all fibres from a single pair.
The particular choice of coordinates need not be unique. -/
noncomputable def coordinates (i : Meaning) (e : Bool ≃ Fibre L i) : Coordinates L :=
  fun j => e.trans (Classical.choice (equipotent R all i j))

theorem two_everywhere (i : Meaning) [Fintype (Fibre L i)] (h : Fintype.card (Fibre L i) = 2) :
    Nonempty (Coordinates L) := by
  exact ⟨coordinates R all i (Fintype.equivOfCardEq (Fintype.card_bool.trans h.symm))⟩

theorem fibre_lower [Fintype S] (i : Meaning) : 2 ≤ Fintype.card (Fibre L i) := by
  have : Nontrivial (Fibre L i) := nontrivial_fibre R all i
  exact Fintype.one_lt_card

theorem six_lower [Fintype S] : 6 ≤ Fintype.card S := by
  rw [← Fintype.card_congr (Equiv.sigmaFiberEquiv L), Fintype.card_sigma]
  have count : Fintype.card Meaning = 3 := by decide +kernel
  calc
    6 = ∑ _ : Meaning, (2:ℕ) := by simp [count]
    _ ≤ _ := Finset.sum_le_sum fun i _ => fibre_lower R all i

omit all
omit R

def read (e : Coordinates L) (u : S) : Bool := (e (L u)).symm ⟨u,rfl⟩

theorem decode (e : Coordinates L) {u : S} {i : Meaning} (h : L u = i) :
    (e i (read e u)).val = u := by
  subst i
  simp [read]

def table (op : S → S → S) (e : Coordinates L) (i j : Meaning) (a b : Bool) :=
  read e (op (e i a).val (e j b).val)

def offset (op : S → S → S) (e : Coordinates L) (i j : Meaning) :=
  table op e i j false false

private theorem latin_xor : ∀ f : Bool → Bool → Bool,
    (∀ a, f a false ≠ f a true) → (∀ b, f false b ≠ f true b) →
    ∀ a b, f a b = xor (xor a b) (f false false) := by decide +kernel

include R

theorem decode_table (e : Coordinates L) (i j : Meaning) (ne : i ≠ j) (a b : Bool) :
    (e (third i j) (table op e i j a b)).val = op (e i a).val (e j b).val := by
  apply decode
  have active : L (e i a).val ≠ L (e j b).val := by rw [(e i a).property,(e j b).property]; exact ne
  rw [R.target _ _ active,(e i a).property,(e j b).property]

/-- Any independent choice of the two labels in each fibre gives XOR
with a constant on each ordered pair of distinct meanings. -/
theorem normal_form (e : Coordinates L) (i j : Meaning) (ne : i ≠ j) (a b : Bool) :
    op (e i a).val (e j b).val =
      (e (third i j) (xor (xor a b) (offset op e i j))).val := by
  have active (u v : Bool) : L (e i u).val ≠ L (e j v).val := by
    rw [(e i u).property,(e j v).property]
    exact ne
  have same (u v w z : Bool) (h : table op e i j u v = table op e i j w z) :
      op (e i u).val (e j v).val = op (e i w).val (e j z).val := by
    rw [← decode_table R e i j ne u v,← decode_table R e i j ne w z,h]
  have rows (u : Bool) : table op e i j u false ≠ table op e i j u true := by
    intro h
    have he := R.fixedLeft _ _ _ (active u false) (active u true) (same _ _ _ _ h)
    exact Bool.false_ne_true ((e j).injective (Subtype.ext he))
  have cols (v : Bool) : table op e i j false v ≠ table op e i j true v := by
    intro h
    have he := R.fixedRight _ _ _ (active false v) (active true v) (same _ _ _ _ h)
    exact Bool.false_ne_true ((e i).injective (Subtype.ext he))
  rw [← decode_table R e i j ne a b,latin_xor _ rows cols a b]
  rfl

theorem reverse_offset (e : Coordinates L) (i j : Meaning) (ne : i ≠ j) :
    offset op e j i = !(offset op e i j) := by
  have active : L (e i false).val ≠ L (e j false).val := by
    rw [(e i false).property,(e j false).property]
    exact ne
  have different := R.order _ _ active
  rw [← decode_table R e i j ne,← decode_table R e j i ne.symm,third_symm j i] at different
  have apart : offset op e j i ≠ offset op e i j := by
    intro he
    exact different (congrArg (fun b => (e (third i j) b).val) he.symm)
  revert apart
  cases offset op e j i <;> cases offset op e i j <;> decide

#print axioms output_nontrivial
#print axioms all_of_pair
#print axioms nontrivial_fibre
#print axioms equipotent
#print axioms two_everywhere
#print axioms six_lower
#print axioms normal_form
#print axioms reverse_offset
end Minimal
