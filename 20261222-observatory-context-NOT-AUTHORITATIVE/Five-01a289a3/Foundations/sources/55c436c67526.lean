import Growth
namespace Growth
open Otherness.Return
noncomputable section
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}

theorem factor (U : V ≃ₗ[F] V) (iso : ∀ x y, B (U x) (U y) = B x y)
    (q x : V) (n : ℕ) :
    (U ∘ turn B q)^[n] x = U^[n] (run B (trail U.symm q n) x) := by
  have eq (k : ℕ) (a b : V) :
      U^[k] (turn B a b) = turn B (U^[k] a) (U^[k] b) := by
    induction k with
    | zero => rfl
    | succ k ih =>
      rw [Function.iterate_succ_apply',ih,Function.iterate_succ_apply',
        Function.iterate_succ_apply']
      simp only [turn,map_add,map_smul,iso]
  induction n with
  | zero => rfl
  | succ n ih =>
    have back : U^[n] (U.symm^[n] q) = q :=
      (Function.LeftInverse.iterate (show Function.LeftInverse U U.symm from U.apply_symm_apply) n) q
    rw [Function.iterate_succ_apply',ih,Function.iterate_succ_apply',reverseOrder,eq,back]
    rfl

theorem sizeBound (w : List V) : Module.finrank F (space w) ≤ w.length := by
  classical
  have eq : space w = Submodule.span F (w.toFinset : Set V) := by
    unfold space
    congr 1
    ext v
    simp
  rw [eq]
  exact (finrank_span_finset_le_card w.toFinset).trans (List.toFinset_card_le w)

theorem exactSize {w : List V} (h : fresh w) :
    Module.finrank F (space w) = w.length := by
  induction w with
  | nil => exact Nat.eq_zero_of_le_zero (sizeBound [])
  | cons a w ih =>
    rw [fresh] at h
    have lt : space w < space (a :: w) := by
      refine lt_of_le_not_ge (Submodule.span_mono ?_) ?_
      · intro z hz
        exact List.mem_cons_of_mem _ hz
      · exact fun ge => h.1 (ge (Submodule.subset_span (List.mem_cons_self ..)))
    have : FiniteDimensional F (space (a :: w)) :=
      Module.Finite.span_of_finite F (List.finite_toSet _)
    have ne := Submodule.finrank_lt_finrank_of_lt lt
    rw [ih h.2] at ne
    exact le_antisymm (sizeBound _) ne

theorem price [FiniteDimensional F V] (alt : B.IsAlt) (nd : B.Nondegenerate)
    {w undo : List V} (h : fresh w) (restores : ∀ x, run B undo (run B w x) = x) :
    w.length ≤ undo.length := by
  rw [← exactSize h]
  exact (Submodule.finrank_mono (necessary alt nd h restores)).trans (sizeBound undo)

theorem infiniteTrail (U : V →ₗ[F] V) (q : V)
    (distinct : Function.Injective (fun n : ℕ => U^[n] q)) (n : ℕ) :
    fresh (trail U q n) := by
  have mem (k : ℕ) (v : V) :
      v ∈ trail U q k ↔ ∃ i < k, U^[i] q = v := by
    induction k with
    | zero => simp [trail]
    | succ k ih =>
      rw [trail,List.mem_cons,ih]
      constructor
      · rintro (rfl|⟨i,hi,rfl⟩)
        · exact ⟨k,by omega,rfl⟩
        exact ⟨i,by omega,rfl⟩
      · rintro ⟨i,hi,rfl⟩
        by_cases e : i = k
        · left; rw [e]
        exact .inr ⟨i,by omega,rfl⟩
  induction n with
  | zero => trivial
  | succ n ih =>
    rw [trail,fresh]
    refine ⟨?_,ih⟩
    intro dep
    let S := space (trail U q n)
    have ready (i : ℕ) (hi : i ≤ n) : U^[i] q ∈ S := by
      rcases hi.eq_or_lt with rfl|l
      · exact dep
      exact Submodule.subset_span ((mem n _).mpr ⟨i,l,rfl⟩)
    have stable : S ≤ S.comap U := by
      apply Submodule.span_le.mpr
      intro v hv
      obtain ⟨i,hi,rfl⟩ := (mem n v).mp hv
      change U (U^[i] q) ∈ S
      rw [← Function.iterate_succ_apply' U i q]
      exact ready _ hi
    have inside (i : ℕ) : U^[i] q ∈ S := by
      induction i with
      | zero => exact ready 0 (Nat.zero_le _)
      | succ i h =>
        rw [Function.iterate_succ_apply']
        exact stable h
    have : FiniteDimensional F S := Module.Finite.span_of_finite F (List.finite_toSet _)
    have : Finite S := Finite.of_injective _ (Module.finBasis F S).equivFun.injective
    have : Finite ℕ := Finite.of_injective (fun i => (⟨_,inside i⟩ : S))
      (fun i j e => distinct (congrArg Subtype.val e))
    exact not_finite ℕ

#print axioms factor
#print axioms price
#print axioms infiniteTrail
end
end Growth
