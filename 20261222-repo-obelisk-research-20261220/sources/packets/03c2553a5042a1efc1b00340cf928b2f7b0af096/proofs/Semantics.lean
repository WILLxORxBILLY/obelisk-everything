import Mathlib.Data.Set.Lattice.Bounded
import Mathlib.Data.Set.Lattice.Disjoint
import Mathlib.Data.Set.Lattice.Image
import Mathlib.Data.Set.Lattice.Indexed
import Mathlib.Data.Set.Lattice.Order
import Mathlib.Data.Finset.Basic

/-!
# Semantic-core certificate

This file formalizes finite-package compatibility over an arbitrary belief type.
No truth valuation is present: `World K` means a finite package admitted by a
downward-closed family, not a truth assignment or a complete theory.

The set-theoretic theorems do not require the belief type to be finite or
countable.  Only packages are finite (`Finset`).  The finite/countable scope in
the prose source belongs to the separate sector-enumeration drawing, which is
not asserted here.
-/

namespace SemanticsCertificate

/-- A compatibility interface for finite packages. -/
structure CompatComplex (B : Type*) [DecidableEq B] where
  family : Set (Finset B)
  empty_mem : (∅ : Finset B) ∈ family
  downward : ∀ {A F : Finset B}, A ∈ family → F ⊆ A → F ∈ family

namespace CompatComplex

variable {B : Type*} [DecidableEq B]

/-- Compatibility worlds are admitted finite packages, not truth assignments. -/
abbrev World (K : CompatComplex B) := {A : Finset B // A ∈ K.family}

/-- Fine region in which a belief token occurs. -/
def beliefRegion (K : CompatComplex B) (b : B) : Set K.World :=
  {w | b ∈ w.1}

/-- Fine region in which an entire finite package occurs. -/
def packageRegion (K : CompatComplex B) (F : Finset B) : Set K.World :=
  {w | F ⊆ w.1}

/-- The package region is exactly the intersection of its unary regions. -/
theorem packageRegion_eq_iInter (K : CompatComplex B) (F : Finset B) :
    K.packageRegion F = ⋂ b : ↥F, K.beliefRegion b.1 := by
  ext w
  constructor
  · intro h
    change F ⊆ w.1 at h
    rw [Set.mem_iInter]
    intro b
    change b.1 ∈ w.1
    exact h b.2
  · intro h
    change F ⊆ w.1
    intro b hb
    have hb' := Set.mem_iInter.mp h ⟨b, hb⟩
    exact hb'

/-- Finite joint nonrejection is equivalent to nonempty package region. -/
theorem mem_family_iff_packageRegion_nonempty (K : CompatComplex B) (F : Finset B) :
    F ∈ K.family ↔ (K.packageRegion F).Nonempty := by
  constructor
  · intro hF
    exact ⟨⟨F, hF⟩, Finset.Subset.rfl⟩
  · rintro ⟨A, hFA⟩
    exact K.downward A.property hFA

/-- Exact finite joint theorem, stated as nonempty finite intersection. -/
theorem mem_family_iff_iInter_nonempty (K : CompatComplex B) (F : Finset B) :
    F ∈ K.family ↔ (⋂ b : ↥F, K.beliefRegion b.1).Nonempty := by
  rw [← K.packageRegion_eq_iInter F]
  exact K.mem_family_iff_packageRegion_nonempty F

/-- The empty package has a nonempty region, witnessed by the empty world. -/
theorem empty_package_nonempty (K : CompatComplex B) :
    (K.packageRegion ∅).Nonempty :=
  (K.mem_family_iff_packageRegion_nonempty ∅).mp K.empty_mem

end CompatComplex

section DirectImage

variable {X Y Z I : Type*}

/-- Existential direct image used for a declared resolution map. -/
def directImage (q : X → Y) (U : Set X) : Set Y := q '' U

/-- Direct image reflects and preserves nonemptiness exactly. -/
theorem directImage_nonempty_iff (q : X → Y) (U : Set X) :
    (directImage q U).Nonempty ↔ U.Nonempty := by
  constructor
  · rintro ⟨y, x, hx, rfl⟩
    exact ⟨x, hx⟩
  · rintro ⟨x, hx⟩
    exact ⟨q x, x, hx, rfl⟩

/-- Direct image reflects and preserves emptiness exactly. -/
theorem directImage_eq_empty_iff (q : X → Y) (U : Set X) :
    directImage q U = ∅ ↔ U = ∅ := by
  rw [← Set.not_nonempty_iff_eq_empty, ← Set.not_nonempty_iff_eq_empty,
    directImage_nonempty_iff]

/-- Direct image preserves arbitrary unions exactly. -/
theorem directImage_iUnion (q : X → Y) (U : I → Set X) :
    directImage q (⋃ i, U i) = ⋃ i, directImage q (U i) := by
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩
    rcases Set.mem_iUnion.mp hx with ⟨i, hxi⟩
    exact Set.mem_iUnion.mpr ⟨i, ⟨x, hxi, rfl⟩⟩
  · intro hy
    rcases Set.mem_iUnion.mp hy with ⟨i, x, hxi, rfl⟩
    exact ⟨x, Set.mem_iUnion.mpr ⟨i, hxi⟩, rfl⟩

/-- Direct image preserves binary unions exactly. -/
theorem directImage_union (q : X → Y) (U V : Set X) :
    directImage q (U ∪ V) = directImage q U ∪ directImage q V := by
  ext y
  constructor
  · rintro ⟨x, hxU | hxV, rfl⟩
    · exact Or.inl ⟨x, hxU, rfl⟩
    · exact Or.inr ⟨x, hxV, rfl⟩
  · rintro (⟨x, hx, rfl⟩ | ⟨x, hx, rfl⟩)
    · exact ⟨x, Or.inl hx, rfl⟩
    · exact ⟨x, Or.inr hx, rfl⟩

/-- For arbitrary intersections only the sound direction holds in general. -/
theorem directImage_iInter_subset (q : X → Y) (U : I → Set X) :
    directImage q (⋂ i, U i) ⊆ ⋂ i, directImage q (U i) := by
  rintro y ⟨x, hx, rfl⟩
  simp only [Set.mem_iInter] at hx ⊢
  intro i
  exact ⟨x, hx i, rfl⟩

/-- Binary specialization of the one-way intersection law. -/
theorem directImage_inter_subset (q : X → Y) (U V : Set X) :
    directImage q (U ∩ V) ⊆ directImage q U ∩ directImage q V := by
  rintro y ⟨x, ⟨hxU, hxV⟩, rfl⟩
  exact ⟨⟨x, hxU, rfl⟩, ⟨x, hxV, rfl⟩⟩

/-- Resolution/refinement maps compose exactly on every region. -/
theorem directImage_comp (q : X → Y) (r : Y → Z) (U : Set X) :
    directImage r (directImage q U) = directImage (r ∘ q) U := by
  ext z
  constructor
  · rintro ⟨y, ⟨x, hx, rfl⟩, rfl⟩
    exact ⟨x, hx, rfl⟩
  · rintro ⟨x, hx, rfl⟩
    exact ⟨q x, ⟨x, hx, rfl⟩, rfl⟩

/-- A declared quotient/resolution map; surjectivity labels the intended scope. -/
structure Resolution (X Y : Type*) where
  map : X → Y
  onto : Function.Surjective map

/-- A typed semantic-content/contact record.  Its coordinates need not share a carrier. -/
structure ContentContact (B Sem Contact : Type*) where
  content : B → Set Sem
  contact : B → Contact

/-- The product-typed representation keyed by the same belief token. -/
def ContentContact.pairMap (R : ContentContact B Sem Contact) :
    B → Set Sem × Contact := fun b => (R.content b, R.contact b)

@[simp] theorem ContentContact.pairMap_fst (R : ContentContact B Sem Contact) (b : B) :
    (R.pairMap b).1 = R.content b := rfl

@[simp] theorem ContentContact.pairMap_snd (R : ContentContact B Sem Contact) (b : B) :
    (R.pairMap b).2 = R.contact b := rfl

end DirectImage

section ConcreteWitness

/-- Three belief labels for a nonvacuous compatibility complex. -/
inductive Belief where
  | p | n | r
  deriving DecidableEq, Repr

open Belief

/-- Packages are admitted exactly when they do not contain both `p` and `n`. -/
def witnessFamily : Set (Finset Belief) :=
  {F | ¬ (p ∈ F ∧ n ∈ F)}

/-- Explicit downward-closed, nonempty compatibility family. -/
def witnessComplex : CompatComplex Belief where
  family := witnessFamily
  empty_mem := by simp [witnessFamily]
  downward := by
    intro A F hA hFA hpn
    exact hA ⟨hFA hpn.1, hFA hpn.2⟩

abbrev WitnessWorld := witnessComplex.World

/-- Explicit compatibility worlds witnessing separate nonrejection. -/
def pWorld : WitnessWorld := ⟨{p}, by simp [witnessComplex, witnessFamily]⟩
def nWorld : WitnessWorld := ⟨{n}, by simp [witnessComplex, witnessFamily]⟩
def rWorld : WitnessWorld := ⟨{r}, by simp [witnessComplex, witnessFamily]⟩
def prWorld : WitnessWorld := ⟨{p, r}, by simp [witnessComplex, witnessFamily]⟩
def nrWorld : WitnessWorld := ⟨{n, r}, by simp [witnessComplex, witnessFamily]⟩

/-- Each named unary region is genuinely inhabited. -/
theorem unary_regions_nonempty :
    (witnessComplex.beliefRegion p).Nonempty ∧
    (witnessComplex.beliefRegion n).Nonempty ∧
    (witnessComplex.beliefRegion r).Nonempty := by
  exact ⟨⟨pWorld, by simp [CompatComplex.beliefRegion, pWorld]⟩,
    ⟨⟨nWorld, by simp [CompatComplex.beliefRegion, nWorld]⟩,
     ⟨rWorld, by simp [CompatComplex.beliefRegion, rWorld]⟩⟩⟩

/-- `r` is jointly compatible with either side of the incompatible pair. -/
theorem nontrivial_joint_instances :
    ({p, r} : Finset Belief) ∈ witnessComplex.family ∧
    ({n, r} : Finset Belief) ∈ witnessComplex.family := by
  constructor <;> simp [witnessComplex, witnessFamily]

/-- The package `{p,n}` is rejected. -/
theorem incompatible_pair :
    ({p, n} : Finset Belief) ∉ witnessComplex.family := by
  simp [witnessComplex, witnessFamily]

/-- Consequently the exact fine regions for `p` and `n` are disjoint. -/
theorem incompatible_regions_empty :
    witnessComplex.beliefRegion p ∩ witnessComplex.beliefRegion n = ∅ := by
  ext w
  constructor
  · rintro ⟨hp, hn⟩
    exact (w.property ⟨hp, hn⟩).elim
  · intro h
    cases h

/-- Total coarse resolution: every compatibility world is sent to one cell. -/
def coarse : WitnessWorld → Unit := fun _ => ()

/-- The total coarse map is a surjective declared resolution. -/
def coarseResolution : Resolution WitnessWorld Unit where
  map := coarse
  onto := by intro y; exact ⟨pWorld, Subsingleton.elim _ _⟩

/-- Separate coarse unary images overlap, despite exact incompatibility. -/
theorem separate_coarse_images_overlap :
    (directImage coarse (witnessComplex.beliefRegion p) ∩
      directImage coarse (witnessComplex.beliefRegion n)).Nonempty := by
  refine ⟨(), ?_, ?_⟩
  · exact ⟨pWorld, by simp [CompatComplex.beliefRegion, pWorld], rfl⟩
  · exact ⟨nWorld, by simp [CompatComplex.beliefRegion, nWorld], rfl⟩

/-- The correctly propagated joint image is nevertheless empty. -/
theorem joint_coarse_image_empty :
    directImage coarse
      (witnessComplex.beliefRegion p ∩ witnessComplex.beliefRegion n) = ∅ := by
  rw [directImage_eq_empty_iff]
  exact incompatible_regions_empty

/-- Kernel-checked loss witness: unary overlap does not recover conjunction. -/
theorem coarse_unary_overlap_but_joint_empty :
    (directImage coarse (witnessComplex.beliefRegion p) ∩
      directImage coarse (witnessComplex.beliefRegion n)).Nonempty ∧
    directImage coarse
      (witnessComplex.beliefRegion p ∩ witnessComplex.beliefRegion n) = ∅ :=
  ⟨separate_coarse_images_overlap, joint_coarse_image_empty⟩

/-- The generic exact finite-joint theorem applies to this nonvacuous instance. -/
theorem witness_exact_finite_joint (F : Finset Belief) :
    F ∈ witnessComplex.family ↔
      (⋂ b : ↥F, witnessComplex.beliefRegion b.1).Nonempty :=
  witnessComplex.mem_family_iff_iInter_nonempty F

end ConcreteWitness

-- Axiom audits for the semantic core and concrete loss witness.
#print axioms CompatComplex.packageRegion_eq_iInter
#print axioms CompatComplex.mem_family_iff_packageRegion_nonempty
#print axioms CompatComplex.mem_family_iff_iInter_nonempty
#print axioms directImage_nonempty_iff
#print axioms directImage_eq_empty_iff
#print axioms directImage_iUnion
#print axioms directImage_iInter_subset
#print axioms directImage_comp
#print axioms incompatible_pair
#print axioms incompatible_regions_empty
#print axioms coarse_unary_overlap_but_joint_empty
#print axioms witness_exact_finite_joint

/-- Executable smoke verifier; theorem checking occurs before this entry point runs. -/
def runVerifier : IO Unit := do
  IO.println "semantic certificate: kernel checked"
  IO.println "instance: p,n unary images overlap at coarse Unit resolution"
  IO.println "instance: direct image of their exact joint region is empty"
  IO.println "scope: arbitrary belief types; finite packages via Finset"

end SemanticsCertificate

/-- Root executable entry point for `lean --run Certificate.lean`. -/
def main : IO Unit := SemanticsCertificate.runVerifier
