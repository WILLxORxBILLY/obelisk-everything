import Polar
/- At the comb, the graded derivatives of the highest line span the
entire block. The only nonvanishing inputs are the rank-two derivatives. -/
set_option autoImplicit false
noncomputable section
open Fibers Polar Grading
namespace Osculating
variable {d : ℕ}

abbrev Ops (d : ℕ) := Fin d → Module.End ℂ (Fiber d)
def iter (T : Ops d) : List (Fin d) → Fiber d
  | [] => ket (top d)
  | i :: w => T i (iter T w)

/-- Intertwining by inertia and a single scalar reading per oriented
rank-two edge. No other matrix coefficient is specified. -/
structure Test (T : Ops d) : Prop where
  equiv : ∀ i k v, rotate (generator omega k) (T i v) =
    (if i = k then Polar.z else 1) • T i (rotate (generator omega k) v)
  live : ∀ (i : Fin d) (a : Ch d), label a i = true → mate i a ≠ a →
    T i (ket a) (mate i a) ≠ 0

variable {T : Ops d}

theorem char (g : Inertia d) (a : Ch d) : rotate g (ket a) = phase g a • ket a := by
  funext b
  change phase g b * ket a b = phase g a * ket a b
  by_cases eq : b = a
  · rw [eq]
  simp [ket,eq]

theorem forced (h : Test T) {i : Fin d} {a : Ch d} (hi : label a i = true)
    (ne : mate i a ≠ a) :
    T i (ket a) = T i (ket a) (mate i a) • ket (mate i a) := by
  apply line omega (show omega.val.val ≠ 1 from distinct)
  rw [Hodge.Splitting.criterion]
  intro k
  rw [h.equiv,char,map_smul,smul_smul,generator_phase,generator_phase,
    Polar.read i k a _ (Polar.flip i a ne)]
  by_cases e : i = k
  · subst k
    simp [hi,show omega.val.val = Polar.z from rfl]
  · simp [e]

theorem predecessor (b : Ch d) (hb : 0 < vacua b.val) : ∃ a, Lower a b := by
  have cut (x : Ch d) (q : 0 < vacua x.val) :
      ∃ y, Lower y x := by
    have aux (l : List Bool) (n : ℕ) (pos : 0 < vacua l)
        (eq : x.val = List.replicate n true ++ l) : ∃ y, Lower y x := by
      induction l generalizing n with
      | nil => simp [vacua] at pos
      | cons c l ih =>
        cases c with
        | true =>
          apply ih (n+1) (by simpa [vacua] using pos)
          rw [eq,List.replicate_add,List.append_assoc]; rfl
        | false =>
          have front (m : ℕ) (s : List Bool) :
              separated true (List.replicate m true ++ s) = separated true s := by
            induction m with
            | zero => rfl
            | succ m h => simp [List.replicate_succ,separated,h]
          obtain ⟨len,valid⟩ := (Fibers.mem _).mp x.property
          rw [eq,front,separated,Bool.and_eq_true_iff] at valid
          have rest : separated true l := by
            have v := valid.2
            cases l with
            | nil => rfl
            | cons c l =>
              simp only [separated,Bool.and_eq_true_iff] at v ⊢
              exact ⟨rfl,v.2⟩
          refine ⟨⟨List.replicate n true ++ true :: l,(Fibers.mem _).mpr ⟨?_,?_⟩⟩,
            List.replicate n true,l,rfl,eq⟩
          · rw [eq] at len
            simpa using len
          · rw [front,separated,Bool.and_eq_true_iff]; exact ⟨rfl,rest⟩
    exact aux x.val 0 q rfl
  exact cut b hb

theorem depthStep {a b : Ch d} (s : Lower a b) : vacua b.val = vacua a.val + 1 := by
  obtain ⟨u,v,p,q⟩ := s
  rw [p,q,Polar.count,Polar.count]
  simp [vacua]; omega

theorem baseCase {b : Ch d} (h : vacua b.val = 0) : b = top d := by
  have aux (l : List Bool) (hl : vacua l = 0) : l = List.replicate l.length true := by
    induction l with
    | nil => rfl
    | cons c l ih =>
      cases c with
      | false => simp [vacua] at hl
      | true =>
        simp only [vacua,Bool.not_true,Bool.toNat_false,zero_add] at hl
        rw [List.length_cons,List.replicate_succ,← ih hl]
  apply Subtype.ext
  exact (aux _ h).trans (by rw [Polar.len]; rfl)

theorem cyclic (h : Test T) (b : Ch d) :
    ∃ w : List (Fin d), w.length = vacua b.val ∧
    ∃ c : ℂ, c ≠ 0 ∧ iter T w = c • ket b := by
  suffices ∀ j : ℕ, ∀ a : Ch d, vacua a.val = j →
      ∃ w : List (Fin d), w.length = j ∧ ∃ c : ℂ, c ≠ 0 ∧ iter T w = c • ket a
      from this _ _ rfl
  intro j
  induction j with
  | zero =>
    intro a ha
    exact ⟨[],rfl,1,one_ne_zero,by rw [baseCase ha,one_smul]; rfl⟩
  | succ j ih =>
    intro a ha
    obtain ⟨b',step⟩ := predecessor a (by omega)
    have len := depthStep step
    obtain ⟨w,hw,c,hc,ev⟩ := ih b' (by omega)
    obtain ⟨i,rfl,ne,hi⟩ := lowerMate step
    refine ⟨i::w,by simp [hw],c*T i (ket b') (mate i b'),
      mul_ne_zero hc (h.live _ _ hi ne),?_⟩
    rw [iter,ev,map_smul,← smul_smul]
    exact congrArg (fun v => c • v) (forced h hi ne)

def jets (T : Ops d) (j : ℕ) :=
  Submodule.span ℂ {x | ∃ w : List (Fin d), w.length = j ∧ iter T w = x}

theorem fills (h : Test T) (j : ℕ) : E d j ≤ jets T j := by
  intro x hx
  rw [ket_expand x]
  apply Submodule.sum_mem
  intro a _
  by_cases e : vacua a.val = j
  · obtain ⟨w,hw,c,hc,ev⟩ := cyclic h a
    have inside : c • ket a ∈ jets T j := Submodule.subset_span ⟨w,hw.trans e,ev⟩
    have := (jets T j).smul_mem c⁻¹ inside
    rw [inv_smul_smul₀ hc] at this
    exact (jets T j).smul_mem _ this
  · rw [hx a e,zero_smul]
    exact Submodule.zero_mem _

theorem exhaustive (h : Test T) (grade : ∀ (j : ℕ) i, ∀ x ∈ E d j, T i x ∈ E d (j+1))
    (j : ℕ) : jets T j = E d j := by
  refine le_antisymm (Submodule.span_le.mpr ?_) (fills h j)
  rintro _ ⟨w,rfl,rfl⟩
  induction w with
  | nil =>
    have aux (n : ℕ) : vacua (List.replicate n true) = 0 := by
      induction n with
      | zero => rfl
      | succ n ih => simp [List.replicate_succ,vacua,ih]
    intro a ha
    exact ite_eq_right (fun e : a = top d => ha (e.symm ▸ (show vacua (top d).val = 0 from aux d)))
  | cons i w ih => exact grade _ i _ ih

#print axioms forced
#print axioms cyclic
#print axioms fills
#print axioms exhaustive
end Osculating
