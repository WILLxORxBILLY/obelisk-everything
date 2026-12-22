import ObeliskV6.Analysis.Substrate.SharedPortDetector

/-! # Guard entries for `ObeliskV6.Analysis.Substrate.SharedPortDetector`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Analysis.Substrate.SharedPortDetector — `ObeliskV6/Analysis/Substrate/SharedPortDetector.lean` -/

/--
info: def ObeliskV6.Analysis.Substrate.SharedPortDetector.N.{u_1, u_2} : {K : Type u_1} →
  [inst : Field K] →
    {V : Type u_2} →
      [inst_1 : AddCommGroup V] → [inst_2 : Module K V] → Module.End K V → Module.End K V → Submodule K V :=
fun {K : Type u_1} [Field K] {V : Type u_2} [AddCommGroup V] [Module K V] (A B : Module.End K V) =>
  ⨅ (k : ℕ), ⨅ (l : ℕ), LinearMap.ker (A ^ (k + 1) * B ^ (l + 1) - B ^ (l + 1) * A ^ (k + 1))
-/
#guard_msgs in
#print ObeliskV6.Analysis.Substrate.SharedPortDetector.N

/--
info: 'ObeliskV6.Analysis.Substrate.SharedPortDetector.mem_N' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Substrate.SharedPortDetector.mem_N

/--
info: ObeliskV6.Analysis.Substrate.SharedPortDetector.mem_N.{u_1, u_2} {K : Type u_1} [Field K] {V : Type u_2}
  [AddCommGroup V] [Module K V] (A B : Module.End K V) (v : V) :
  v ∈ ObeliskV6.Analysis.Substrate.SharedPortDetector.N A B ↔
    ∀ (k l : ℕ), (A ^ (k + 1) : V → V) ((B ^ (l + 1) : V → V) v) = (B ^ (l + 1) : V → V) ((A ^ (k + 1) : V → V) v)
-/
#guard_msgs in
#check ObeliskV6.Analysis.Substrate.SharedPortDetector.mem_N

/--
info: 'ObeliskV6.Analysis.Substrate.SharedPortDetector.N_invariant' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Substrate.SharedPortDetector.N_invariant

/--
info: ObeliskV6.Analysis.Substrate.SharedPortDetector.N_invariant.{u_1, u_2} {K : Type u_1} [Field K] {V : Type u_2}
  [AddCommGroup V] [Module K V] (A B : Module.End K V) :
  (∀ v ∈ ObeliskV6.Analysis.Substrate.SharedPortDetector.N A B,
      (A : V → V) v ∈ ObeliskV6.Analysis.Substrate.SharedPortDetector.N A B) ∧
    (∀ v ∈ ObeliskV6.Analysis.Substrate.SharedPortDetector.N A B,
        (B : V → V) v ∈ ObeliskV6.Analysis.Substrate.SharedPortDetector.N A B) ∧
      ∀ v ∈ ObeliskV6.Analysis.Substrate.SharedPortDetector.N A B,
        (A : V → V) ((B : V → V) v) = (B : V → V) ((A : V → V) v)
-/
#guard_msgs in
#check ObeliskV6.Analysis.Substrate.SharedPortDetector.N_invariant

/--
info: 'ObeliskV6.Analysis.Substrate.SharedPortDetector.common_of_commuting' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Substrate.SharedPortDetector.common_of_commuting

/--
info: ObeliskV6.Analysis.Substrate.SharedPortDetector.common_of_commuting.{u_1, u_2} {K : Type u_1} [Field K] {V : Type u_2}
  [AddCommGroup V] [Module K V] [IsAlgClosed K] [FiniteDimensional K V] (A B : Module.End K V) (W : Submodule K V)
  (hW : W ≠ ⊥) (hA : ∀ v ∈ W, (A : V → V) v ∈ W) (hB : ∀ v ∈ W, (B : V → V) v ∈ W)
  (hc : ∀ v ∈ W, (A : V → V) ((B : V → V) v) = (B : V → V) ((A : V → V) v)) :
  ∃ v ∈ W, v ≠ 0 ∧ ∃ (α : K) (β : K), (A : V → V) v = α • v ∧ (B : V → V) v = β • v
-/
#guard_msgs in
#check ObeliskV6.Analysis.Substrate.SharedPortDetector.common_of_commuting

/--
info: 'ObeliskV6.Analysis.Substrate.SharedPortDetector.shemesh' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Substrate.SharedPortDetector.shemesh

/--
info: ObeliskV6.Analysis.Substrate.SharedPortDetector.shemesh.{u_1, u_2} {K : Type u_1} [Field K] {V : Type u_2}
  [AddCommGroup V] [Module K V] [IsAlgClosed K] [FiniteDimensional K V] (A B : Module.End K V) :
  (∃ (v : V), v ≠ 0 ∧ ∃ (α : K) (β : K), (A : V → V) v = α • v ∧ (B : V → V) v = β • v) ↔
    ObeliskV6.Analysis.Substrate.SharedPortDetector.N A B ≠ ⊥
-/
#guard_msgs in
#check ObeliskV6.Analysis.Substrate.SharedPortDetector.shemesh

/--
info: 'ObeliskV6.Analysis.Substrate.SharedPortDetector.shemesh_matrix' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Substrate.SharedPortDetector.shemesh_matrix

/--
info: ObeliskV6.Analysis.Substrate.SharedPortDetector.shemesh_matrix (n : ℕ) (A B : Matrix (Fin n) (Fin n) ℂ) :
  (∃ (v : Fin n → ℂ), v ≠ 0 ∧ ∃ (α : ℂ) (β : ℂ), A.mulVec v = α • v ∧ B.mulVec v = β • v) ↔
    ∃ (v : Fin n → ℂ), v ≠ 0 ∧ ∀ (k l : ℕ), (A ^ (k + 1) * B ^ (l + 1)).mulVec v = (B ^ (l + 1) * A ^ (k + 1)).mulVec v
-/
#guard_msgs in
#check ObeliskV6.Analysis.Substrate.SharedPortDetector.shemesh_matrix
