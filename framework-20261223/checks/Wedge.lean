import Mathlib
/-! # Recovery on fibres is operator reconstruction in a stabilizer code

Agent-written, Dec 26, 2026. Lean 4.15.0, Mathlib v4.15.0. Every finite dimension, every field.

`V` is the space of word labels, `B` the comparison (alternating, nondegenerate: the symplectic form).
A *region* is a subspace `A`; the rest of the system is what is silent to it, `B.orthogonal A`.
A *code* is a set of checks `S` that are silent to each other. A *question* is a label `l`.
-/
open Module LinearMap LinearMap.BilinForm
namespace Wedge
variable {K V : Type*} [Field K] [AddCommGroup V] [Module K V] [FiniteDimensional K V]
variable (B : LinearMap.BilinForm K V)

/-- Obelisk's test. Worlds: labels `e` lost with the complement. Record: how `e` compares with every
check. Question: how `e` compares with `l`. The question is constant on each fibre of the record. -/
def ConstantOnFibres (S A : Submodule K V) (l : V) : Prop :=
  ∀ e ∈ B.orthogonal A, ∀ e' ∈ B.orthogonal A, (∀ s ∈ S, B s e = B s e') → B l e = B l e'

/-- Operator reconstruction: up to a check, `l` is a word that lives on `A`. -/
def Reconstructs (S A : Submodule K V) (l : V) : Prop := ∃ s ∈ S, l - s ∈ A

variable {B}

omit [FiniteDimensional K V] in
theorem reconstructs_iff_mem (S A : Submodule K V) (l : V) : Reconstructs S A l ↔ l ∈ S ⊔ A := by
  rw [Submodule.mem_sup]
  constructor
  · rintro ⟨s, hs, h⟩; exact ⟨s, hs, l - s, h, by abel⟩
  · rintro ⟨s, hs, a, ha, rfl⟩; exact ⟨s, hs, by simpa using ha⟩

omit [FiniteDimensional K V] in
theorem orthogonal_sup (S A : Submodule K V) :
    B.orthogonal (S ⊔ A) = B.orthogonal S ⊓ B.orthogonal A := by
  apply le_antisymm
  · exact le_inf (orthogonal_le le_sup_left) (orthogonal_le le_sup_right)
  · rintro x ⟨h1, h2⟩ y hy
    obtain ⟨s, hs, a, ha, rfl⟩ := Submodule.mem_sup.1 hy
    have e1 : B s x = 0 := h1 s hs
    have e2 : B a x = 0 := h2 a ha
    show B (s + a) x = 0
    rw [map_add, LinearMap.add_apply, e1, e2, add_zero]

/-- **The recovery test is reconstruction.** -/
theorem recovery_is_reconstruction (hB : B.Nondegenerate) (hr : B.IsRefl)
    (S A : Submodule K V) (l : V) : ConstantOnFibres B S A l ↔ Reconstructs S A l := by
  rw [reconstructs_iff_mem, ← orthogonal_orthogonal hB hr (S ⊔ A), orthogonal_sup]
  constructor
  · rintro h x ⟨h1, h2⟩
    have := h x h2 0 (Submodule.zero_mem _) (fun s hs => by rw [map_zero]; exact h1 s hs)
    rw [map_zero] at this
    exact hr _ _ this
  · intro h e he e' he' hs
    have hd : e - e' ∈ B.orthogonal S ⊓ B.orthogonal A :=
      ⟨fun s hsS => by show B s (e - e') = 0; rw [map_sub, hs s hsS, sub_self],
       Submodule.sub_mem _ he he'⟩
    have : B l (e - e') = 0 := hr _ _ (h _ hd)
    rwa [map_sub, sub_eq_zero] at this

omit [FiniteDimensional K V] in
/-- **No two copies.** If `l` is recovered from a region and `m` from the rest, then `l` and `m` are
silent. So two questions that are other are never both recoverable from disjoint regions. -/
theorem disjoint_regions_silent (hr : B.IsRefl) {S A : Submodule K V} (hS : S ≤ B.orthogonal S)
    {l m : V} (hl : l ∈ B.orthogonal S) (hm : m ∈ B.orthogonal S)
    (hlA : Reconstructs S A l) (hmA : Reconstructs S (B.orthogonal A) m) : B l m = 0 := by
  obtain ⟨s, hs, ha⟩ := hlA
  obtain ⟨t, ht, hb⟩ := hmA
  have h1 : B (l - s) (m - t) = 0 := hb _ ha
  have h2 : B s m = 0 := hm s hs
  have h3 : B l t = 0 := hr _ _ (hl t ht)
  have h4 : B s t = 0 := hS ht s hs
  simp only [map_sub, LinearMap.sub_apply, h2, h3, h4, sub_zero] at h1
  exact h1

/-- The questions a region recovers. -/
def Alg (B : LinearMap.BilinForm K V) (S A : Submodule K V) : Submodule K V := B.orthogonal S ⊓ (S ⊔ A)

/-- **Complementary recovery.** The questions the rest recovers are exactly those silent to every
question the region recovers. -/
theorem complementary_recovery (hB : B.Nondegenerate) (hr : B.IsRefl) {S A : Submodule K V}
    (hS : S ≤ B.orthogonal S) :
    B.orthogonal S ⊓ B.orthogonal (Alg B S A) = Alg B S (B.orthogonal A) := by
  have mod : Alg B S A = S ⊔ (B.orthogonal S ⊓ A) := by
    unfold Alg
    rw [inf_comm, sup_inf_assoc_of_le A hS, inf_comm A]
  have hperp : B.orthogonal (B.orthogonal S ⊓ A) = S ⊔ B.orthogonal A := by
    conv_lhs => rw [← orthogonal_orthogonal hB hr A, ← orthogonal_sup]
    exact orthogonal_orthogonal hB hr _
  rw [mod, orthogonal_sup, hperp]
  unfold Alg
  rw [← inf_assoc, inf_idem]

/-! ## Entropy of a cut counts other pairs -/

/-- The words of `L` cut down to the region `A` (their part on `A`). -/
def Cut (B : LinearMap.BilinForm K V) (L A : Submodule K V) : Submodule K V := (L ⊔ B.orthogonal A) ⊓ A

/-- What the cut words are all silent to, among themselves, is exactly the words of `L` that already
live on `A`. -/
theorem cut_radical (hB : B.Nondegenerate) (hr : B.IsRefl) {L A : Submodule K V}
    (hL : B.orthogonal L = L) (hA : A ⊓ B.orthogonal A = ⊥) :
    Cut B L A ⊓ B.orthogonal (Cut B L A) = L ⊓ A := by
  have h1 : B.orthogonal (Cut B L A) = (L ⊓ A) ⊔ B.orthogonal A := by
    have : Cut B L A = B.orthogonal ((L ⊓ A) ⊔ B.orthogonal A) := by
      rw [orthogonal_sup, orthogonal_orthogonal hB hr]
      unfold Cut
      congr 1
      have : L ⊓ A = B.orthogonal (L ⊔ B.orthogonal A) := by
        rw [orthogonal_sup, hL, orthogonal_orthogonal hB hr]
      rw [this, orthogonal_orthogonal hB hr]
    rw [this, orthogonal_orthogonal hB hr]
  rw [h1]
  unfold Cut
  have h2 : A ⊓ ((L ⊓ A) ⊔ B.orthogonal A) = L ⊓ A := by
    rw [inf_comm, sup_inf_assoc_of_le _ inf_le_right, inf_comm (B.orthogonal A), hA, sup_bot_eq]
  rw [inf_assoc, h2]
  exact inf_eq_right.2 (inf_le_left.trans le_sup_left)

/-- **Pairs across a cut.** `dim(cut words) − dim(their radical) = dim A − 2·dim(words of L on A)`.
For `n_A` cells `dim A = 2 n_A`, and `n_A − dim(L on A)` is the entanglement entropy in bits
(Fattal et al. 2004). So the cut words hold exactly that many pairs that are other. -/
theorem cut_pairs (hB : B.Nondegenerate) (hr : B.IsRefl) {L A : Submodule K V}
    (hL : B.orthogonal L = L) (hA : A ⊓ B.orthogonal A = ⊥) :
    finrank K (Cut B L A) + finrank K (L ⊓ A : Submodule K V) = finrank K A := by
  have hsup : A ⊔ B.orthogonal A = ⊤ := by
    have := (isCompl_orthogonal_iff_disjoint (B := B) hr (W := A)).2 (disjoint_iff.2 hA)
    exact this.sup_eq_top
  have e1 : finrank K (Cut B L A) + finrank K V
      = finrank K (L ⊔ B.orthogonal A : Submodule K V) + finrank K A := by
    have := Submodule.finrank_sup_add_finrank_inf_eq (L ⊔ B.orthogonal A) A
    have ht : (L ⊔ B.orthogonal A) ⊔ A = ⊤ := by
      rw [sup_assoc, sup_comm (B.orthogonal A), hsup, sup_top_eq]
    rw [ht, finrank_top] at this
    unfold Cut; omega
  have e2 : finrank K (L ⊓ A : Submodule K V) + finrank K (L ⊔ B.orthogonal A : Submodule K V)
      = finrank K V := by
    have hq : L ⊓ A = B.orthogonal (L ⊔ B.orthogonal A) := by
      rw [orthogonal_sup, hL, orthogonal_orthogonal hB hr]
    rw [hq, finrank_orthogonal hB hr]
    have := Submodule.finrank_le (L ⊔ B.orthogonal A)
    omega
  omega

/-- **Both sides hold the same number of pairs.** -/
theorem cut_symmetric (hB : B.Nondegenerate) (hr : B.IsRefl) {L A : Submodule K V}
    (hL : B.orthogonal L = L) :
    finrank K A + 2 * finrank K (L ⊓ B.orthogonal A : Submodule K V)
      = finrank K (B.orthogonal A) + 2 * finrank K (L ⊓ A : Submodule K V) := by
  have hq : L ⊓ A = B.orthogonal (L ⊔ B.orthogonal A) := by
    rw [orthogonal_sup, hL, orthogonal_orthogonal hB hr]
  have a1 := finrank_orthogonal hB hr (L ⊔ B.orthogonal A)
  rw [← hq] at a1
  have a2 := Submodule.finrank_sup_add_finrank_inf_eq L (B.orthogonal A)
  have a3 := finrank_orthogonal hB hr L
  rw [hL] at a3
  have a4 := finrank_orthogonal hB hr A
  have b1 := Submodule.finrank_le (L ⊔ B.orthogonal A)
  have b2 := Submodule.finrank_le L
  have b3 := Submodule.finrank_le A
  omega

/-! ## Who can change the count -/

/-- The turn by `a`. -/
def T (B : LinearMap.BilinForm K V) (a : V) : V →ₗ[K] V := LinearMap.id + (B.flip a).smulRight a

omit [FiniteDimensional K V] in
theorem T_apply (a x : V) : T B a x = x + B x a • a := rfl

omit [FiniteDimensional K V] in
theorem T_injective (ha : B.IsAlt) (a : V) : Function.Injective (T B a) := by
  rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
  intro x hx
  rw [T_apply] at hx
  have h1 : B (x + B x a • a) a = 0 := by rw [hx]; simp
  have h2 : B a a = 0 := ha a
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, h2, smul_zero,
    add_zero] at h1
  rwa [h1, zero_smul, add_zero] at hx

omit [FiniteDimensional K V] in
/-- **A local turn never changes the pairs across a cut.** An actor inside `A`, or inside the rest,
leaves `dim(words on A)` as it was. -/
theorem local_turn_keeps (ha : B.IsAlt) (L A : Submodule K V) {a : V}
    (h : a ∈ A ∨ a ∈ B.orthogonal A) :
    finrank K ((L.map (T B a)) ⊓ A : Submodule K V) = finrank K (L ⊓ A : Submodule K V) := by
  have key : (L.map (T B a)) ⊓ A = (L ⊓ A).map (T B a) := by
    ext y
    constructor
    · rintro ⟨⟨x, hx, rfl⟩, hy⟩
      refine ⟨x, ⟨hx, ?_⟩, rfl⟩
      rw [SetLike.mem_coe, T_apply] at hy
      rcases h with h | h
      · have := A.sub_mem hy (A.smul_mem (B x a) h)
        simpa using this
      · by_cases hz : B x a = 0
        · simpa [hz] using hy
        · -- then x + c a ∈ A with a silent to A forces B x a = 0
          have h0 : B (x + B x a • a) a = 0 := h _ hy
          have h2 : B a a = 0 := ha a
          simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, h2,
            smul_zero, add_zero] at h0
          exact absurd h0 hz
    · rintro ⟨x, ⟨hx, hxA⟩, rfl⟩
      refine ⟨⟨x, hx, rfl⟩, ?_⟩
      rw [SetLike.mem_coe, T_apply]
      rcases h with h | h
      · exact A.add_mem hxA (A.smul_mem _ h)
      · have : B x a = 0 := h x hxA
        rw [this, zero_smul, add_zero]; exact hxA
  rw [key]
  exact (LinearEquiv.finrank_eq (Submodule.equivMapOfInjective _ (T_injective ha a) (L ⊓ A))).symm

/-- **One firing moves the count by at most one.** Whatever the actor, a turn removes at most one
independent word from the region (here), and adds at most one (`one_turn_one_pair_back`). So `S(A)`
changes by at most one per firing. -/
theorem one_turn_one_pair (L A : Submodule K V) (a : V) :
    finrank K (L ⊓ A : Submodule K V) ≤ finrank K ((L.map (T B a)) ⊓ A : Submodule K V) + 1 := by
  set W : Submodule K V := L ⊓ A
  let f : W →ₗ[K] K := (B.flip a).domRestrict W
  have h1 := LinearMap.finrank_range_add_finrank_ker f
  have h2 : finrank K (LinearMap.range f) ≤ 1 := by
    have := Submodule.finrank_le (LinearMap.range f); simpa using this
  have h3 : finrank K (LinearMap.ker f) ≤ finrank K ((L.map (T B a)) ⊓ A : Submodule K V) := by
    have hle : (LinearMap.ker f).map W.subtype ≤ (L.map (T B a)) ⊓ A := by
      rintro _ ⟨⟨x, hx⟩, hk, rfl⟩
      have h0 : B x a = 0 := hk
      refine ⟨⟨x, hx.1, ?_⟩, hx.2⟩
      rw [T_apply, h0, zero_smul, add_zero]; rfl
    calc finrank K (LinearMap.ker f) = finrank K ((LinearMap.ker f).map W.subtype) :=
          LinearEquiv.finrank_eq (Submodule.equivMapOfInjective _ W.injective_subtype _)
      _ ≤ _ := Submodule.finrank_mono hle
  omega

theorem one_turn_one_pair_back (ha : B.IsAlt) (L A : Submodule K V) (a : V) :
    finrank K ((L.map (T B a)) ⊓ A : Submodule K V) ≤ finrank K (L ⊓ A : Submodule K V) + 1 := by
  set W : Submodule K V := (L.map (T B a)) ⊓ A
  let f : W →ₗ[K] K := (B.flip a).domRestrict W
  have h1 := LinearMap.finrank_range_add_finrank_ker f
  have h2 : finrank K (LinearMap.range f) ≤ 1 := by
    have := Submodule.finrank_le (LinearMap.range f); simpa using this
  have h3 : finrank K (LinearMap.ker f) ≤ finrank K (L ⊓ A : Submodule K V) := by
    have hle : (LinearMap.ker f).map W.subtype ≤ L ⊓ A := by
      rintro _ ⟨⟨y, hy⟩, hk, rfl⟩
      obtain ⟨x, hx, hxy⟩ := hy.1
      have h0 : B y a = 0 := hk
      have h4 : B a a = 0 := ha a
      have h5 : B x a = 0 := by
        have : B (x + B x a • a) a = 0 := by rw [← T_apply, hxy]; exact h0
        simpa [h4] using this
      have h6 : y = x := by rw [← hxy, T_apply, h5, zero_smul, add_zero]
      exact ⟨by show y ∈ L; rw [h6]; exact hx, hy.2⟩
    calc finrank K (LinearMap.ker f) = finrank K ((LinearMap.ker f).map W.subtype) :=
          LinearEquiv.finrank_eq (Submodule.equivMapOfInjective _ W.injective_subtype _)
      _ ≤ _ := Submodule.finrank_mono hle
  omega

end Wedge

#print axioms Wedge.recovery_is_reconstruction
#print axioms Wedge.disjoint_regions_silent
#print axioms Wedge.complementary_recovery
#print axioms Wedge.cut_radical
#print axioms Wedge.cut_pairs
#print axioms Wedge.cut_symmetric
#print axioms Wedge.local_turn_keeps
#print axioms Wedge.one_turn_one_pair
#print axioms Wedge.one_turn_one_pair_back
