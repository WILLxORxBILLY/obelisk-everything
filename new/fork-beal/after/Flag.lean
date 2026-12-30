import Last
import Mathlib.Algebra.Field.ZMod
import Mathlib.LinearAlgebra.Matrix.Rank

namespace Passage.Flag
open ForkBeal Submodule
set_option autoImplicit false
variable {X I J : Type} [Fintype X] {A : Bank X} {s : Nat} {O : I → Wire X}

def sig (g : J → X → K) (u : Wire X) : J → K := fun j => answer (g j) u

theorem zeroSig {g : J → X → K} (low : ∀ j, Silent A 1 (g j))
    {u : Wire X} (free : Free A u) : sig g u = 0 := by
  funext j
  exact cutFree (low j) free

theorem collect {g : J → X → K} (prog : Can A s O)
    (S : Finset (J → K))
    (given : ∀ u, Free A u → sig g u ∈ span K (S : Set (J → K))) :
    ∃ T : Finset (J → K), T.card ≤ S.card + s ∧
      ∀ i, sig g (O i) ∈ span K (T : Set (J → K)) := by
  classical
  induction prog generalizing S with
  | done m => exact ⟨S, le_rfl, fun i => given _ (m i)⟩
  | @pay A O n u v hu hv _ ih =>
    let p := change u v
    let T := insert (sig g p) S
    have ext : ∀ a, Free (adjoin A p) a → sig g a ∈ span K (T : Set (J → K)) := by
      intro a h
      have sub : (S : Set (J → K)) ⊆ (T : Set (J → K)) :=
        fun _ m => Finset.mem_insert_of_mem m
      rcases eliminate h with m|⟨b,hb,rfl⟩
      · exact span_mono sub (given a m)
      have eq : sig g (wireXor p b) = sig g p + sig g b := funext fun _ => plus ..
      rw [eq]
      exact Submodule.add_mem _ (subset_span (Finset.mem_insert_self _ _)) (span_mono sub (given b hb))
    obtain ⟨U,c,e⟩ := ih T ext
    have h : T.card ≤ S.card + 1 := Finset.card_insert_le _ _
    exact ⟨U,by omega,e⟩

theorem thin {g : X → K} {t : Nat} (h : Silent A (t+1) g) : Silent A 1 g := by
  induction t with
  | zero => exact h
  | succ t ih => exact ih (reduce h)

theorem delay {g : J → X → K} (prog : Can A s O) (t : Nat)
    (low : ∀ j, Silent A (t+1) (g j)) :
    ∃ T : Finset (J → K), T.card ≤ s-t ∧
      ∀ i, sig g (O i) ∈ span K (T : Set (J → K)) := by
  induction prog generalizing t with
  | done m =>
    refine ⟨∅,by simp,fun i => ?_⟩
    rw [zeroSig (fun j => thin (low j)) (m i)]; exact Submodule.zero_mem _
  | @pay A O n u v a b rest ih =>
    cases t with
    | zero =>
      have z (x) (q : Free A x) : sig g x ∈ span K ((∅ : Finset (J → K)) : Set (J → K)) := by
        rw [zeroSig low q];exact Submodule.zero_mem _
      simpa using collect (Can.pay a b rest) ∅ z
    | succ t => simpa only [Nat.succ_sub_succ_eq_sub] using ih t (fun j => step (low j) a b)

def table (g : J → X → K) (O : I → Wire X) : Matrix J I K :=
  Matrix.of fun j i => answer (g j) (O i)

theorem highRank [Fintype I] (g : J → X → K) (prog : Can A s O) (t : Nat)
    (low : ∀ j, Silent A (t+1) (g j)) : (table g O).rank ≤ s-t := by
  classical
  obtain ⟨T,h,m⟩ := delay prog t low
  have sub : span K (Set.range (table g O).col) ≤ span K (T : Set (J → K)) := by
    apply span_le.mpr
    rintro _ ⟨i,rfl⟩
    exact m i
  rw [Matrix.rank_eq_finrank_span_cols]
  exact (finrank_mono sub).trans ((finrank_span_finset_le_card T).trans h)

theorem price [Fintype I] (g : J → X → K) (prog : Can A s O) (t : Nat)
    (low : ∀ j, Silent A (t+1) (g j)) (nz : 0 < (table g O).rank) :
    t + (table g O).rank ≤ s := by
  have := highRank g prog t low
  omega

#print axioms zeroSig
#print axioms collect
#print axioms delay
#print axioms highRank
#print axioms price
end Passage.Flag
