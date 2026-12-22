import ObeliskV6.Analysis.Substrate.OperationalFusionIndex
import ObeliskV6.Bridges.DefectShadowAll
import Obelisk.Recovery
import Mathlib.Basic.Complex.Basic

namespace MonitoredRelay
open Matrix
noncomputable section
abbrev M := Matrix (Fin 4) (Fin 4) ℂ
def A : M := !![1,0,0,0; 0,1,0,0; 0,0,-1,0; 0,0,0,-1]
def B : M := !![1,0,0,0; 0,-1,0,0; 0,0,1,0; 0,0,0,-1]
def Q : M := !![0,0,0,1; 0,0,-1,0; 0,-1,0,0; 1,0,0,0]
def W (e : ℂ) : M := !![1,0,0,0; 0,0,e,0; 0,e,0,0; 0,0,0,1]
def form (a b c d : ℂ) : M := !![a,b,-b,a; c,d,d,-c; -c,-d,d,-c; a,b,b,-a]

set_option maxHeartbeats 1500000
theorem shape (U : M) (x : U * Q = B * U) (y : Q * U = U * A) :
    U = form (U 0 0) (U 0 1) (U 1 0) (U 1 1) := by
  have h (i j : Fin 4) := congrFun (congrFun x i) j
  have k (i j : Fin 4) := congrFun (congrFun y i) j
  have h1 := h 0 0
  have h2 := h 0 1
  have h3 := h 1 0
  have h4 := h 1 1
  have k1 := k 0 0
  have k2 := k 0 1
  have k3 := k 0 2
  have k4 := k 0 3
  have k5 := k 1 0
  have k6 := k 1 1
  have k7 := k 1 2
  have k8 := k 1 3
  simp only [Matrix.mul_apply,Fin.sum_univ_four] at h1 h2 h3 h4 k1 k2 k3 k4 k5 k6 k7 k8
  simp [A,B,Q] at h1 h2 h3 h4 k1 k2 k3 k4 k5 k6 k7 k8
  ext i j
  fin_cases i <;> fin_cases j <;> simp [form] <;> grind

theorem phase (a b c d : ℂ) (l : (form a b c d)ᴴ * form a b c d = 1)
    (r : form a b c d * (form a b c d)ᴴ = 1) :
    ∃ e : ℂ, e * star e = 1 ∧ b * e = -c := by
  have f := congrFun (congrFun l 0) 0
  have g := congrFun (congrFun r 0) 0
  simp only [Matrix.mul_apply,Fin.sum_univ_four] at f g
  simp [form] at f g
  have eq : b * star b = c * star c := by simp only [Complex.star_def]; linear_combination (g - f) / 2
  by_cases hb : b = 0
  · have hc : c = 0 := by
      rw [hb,zero_mul,eq_comm,mul_eq_zero] at eq
      simpa using eq
    exact ⟨1,by simp,by simp [hb,hc]⟩
  refine ⟨-c / b, ?_, by field_simp⟩
  rw [star_div₀,star_neg,div_mul_div_comm,neg_mul_neg,eq.symm]
  exact div_self (mul_ne_zero hb (by simpa))

theorem reverseForm (a b c d e : ℂ) (h : b*e = -c) :
    form a b c d * W e = W e * (form a b c d)ᵀ := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp only [Matrix.mul_apply,Fin.sum_univ_four] <;> simp [form,W,mul_comm e b,mul_comm e d,h]

-- Antiunitary is represented by W followed on its right by ordinary conjugation.
def bar (U : M) := Uᵀᴴ

theorem exchange (e : ℂ) (he : e * star e = 1) :
    (W e)ᴴ * W e = 1 ∧ W e * bar (W e) = 1 ∧
    W e * bar A = B * W e ∧ W e * bar B = A * W e ∧ W e * bar Q = Q * W e := by
  have he' : star e * e = 1 := (mul_comm _ _).trans he
  simp only [Complex.star_def] at he he'
  refine ⟨?_,?_,?_,?_,?_⟩ <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp only [Matrix.mul_apply,Fin.sum_univ_four] <;>
    simp [bar,W,A,B,Q,he,he']

theorem antiunitary (U : M) (l : Uᴴ * U = 1) (r : U * Uᴴ = 1)
    (b : Uᴴ * B * U = Q) (a : U * A * Uᴴ = Q) :
    ∃ e : ℂ, (W e)ᴴ * W e = 1 ∧ W e * bar (W e) = 1 ∧
      W e * bar A = B * W e ∧ W e * bar B = A * W e ∧ W e * bar Q = Q * W e ∧
      W e * bar U = Uᴴ * W e := by
  have x : U * Q = B * U := by rw [← b,← mul_assoc,← mul_assoc,r,one_mul]
  have y : Q * U = U * A := by rw [← a,mul_assoc,l,mul_one]
  have f := shape U x y
  obtain ⟨e,he,h⟩ := phase (U 0 0) (U 0 1) (U 1 0) (U 1 1)
    (by rw [← f]; exact l) (by rw [← f]; exact r)
  have rel : U * W e = W e * Uᵀ := by
    exact f.symm ▸ reverseForm _ _ _ _ _ h
  have inv : Uᵀ * bar U = 1 := by
    unfold bar
    have p := congrArg Matrix.transpose l
    rw [Matrix.transpose_mul,Matrix.transpose_one] at p
    exact p
  obtain ⟨i,j,k,m,n⟩ := exchange e he
  refine ⟨e,i,j,k,m,n,?_⟩
  calc
    W e * bar U = (Uᴴ * U) * W e * bar U := by rw [l,one_mul]
    _ = Uᴴ * W e := by rw [mul_assoc Uᴴ U,rel,mul_assoc,mul_assoc,inv,mul_one]

open Obelisk.Substrate.OperationalFusionIndex Obelisk.Substrate.FiniteInclusionIndex
open ObeliskV6.Bridges.DefectShadow ObeliskV6.Bridges.DefectShadowAll
open Obelisk.Readings.Dynamics ObeliskV6.Fusion.KramersWannier

-- m describes block sizes, not the number of sites.
theorem cost (N : ℕ) (hn : 1 ≤ N) (m : Fin (2+1) → ℕ) (hm : ∀ i, 0 < m i) :
    let F := ofCoreFusionRing (ObeliskV6.Fusion.tyRing 2 (by decide))
    let χ := tyDimChar 2 (by decide)
    let line : F.Obj := ⟨2, by decide⟩
    finiteCompleteIndex (fusionFPData F χ m hm line) = 2 ∧
    (∀ (t : F.Obj → ℝ) (ht : ∀ j, 0 < t j),
      2 ≤ finiteCompleteIndex (fusionInclusionData F χ m hm line t ht)) ∧
    finiteCompleteIndex (fusionFPData F χ m hm line) * (2:ℝ)^(N-1) = 2^N := by
  intro F χ line
  obtain ⟨a,b,_⟩ := ty_line_completeIndex_eq_n 2 (by decide) m hm
  norm_num at a b
  refine ⟨a,b,?_⟩
  rw [a,← pow_succ', Nat.sub_add_cancel hn]


-- In each of b ambient blocks, pinch into p equal subblocks of size h.
def pinch (b p h : ℕ) [NeZero p] [NeZero h] :
    InclusionData (Fin b × Fin p) (Fin b) where
  m := fun _ => h
  m_pos := fun _ => NeZero.pos h
  a := fun i j => if i.1 = j then 1 else 0
  col_nonempty := fun j => ⟨(j,0),by simp⟩
  row_nonempty := fun i => ⟨i.1,by simp⟩
  t := fun _ => 1
  t_pos := fun _ => by norm_num

theorem pinchIndex (b p h : ℕ) [NeZero b] [NeZero p] [NeZero h] :
    finiteCompleteIndex (pinch b p h) = p := by
  have block (j : Fin b) : blockIndex (pinch b p h) j = p := by
    rw [blockIndex,Fintype.sum_prod_type]
    simp [s,pinch]
  rw [finiteCompleteIndex_eq]
  unfold inclusionIndex
  apply le_antisymm
  · exact Finset.sup'_le _ _ (fun j _ => (block j).le)
  · exact (block 0).symm.le.trans
      (Finset.le_sup' (blockIndex (pinch b p h)) (Finset.mem_univ 0))

-- With k=N-1: D ⊂ M_(2^k) ⊕ M_(2^k) ⊂ M_(2^(k+1)).
theorem tower (k : ℕ) :
    finiteCompleteIndex (pinch 1 2 (2^k)) = 2 ∧
    finiteCompleteIndex (pinch 2 (2^k) 1) = (2:ℝ)^k ∧
    finiteCompleteIndex (pinch 1 (2^(k+1)) 1) =
      finiteCompleteIndex (pinch 1 2 (2^k)) * finiteCompleteIndex (pinch 2 (2^k) 1) := by
  simp [pinchIndex,pow_succ']

def recovered {X Y Z : Type} (f : X → Y) (g : X → Z) :=
  ∃ d : {y // ∃ x, f x = y} → Z, ∀ x, d ⟨f x,x,rfl⟩ = g x

-- Optimal supplement when every earlier column agrees and the later
-- probability columns are labelled by a surjective quotient q.
theorem alphabet {X Y Z H : Type} [Fintype Z] [Fintype H]
    (f : X → Y) (q : X → Z) (flat : ∀ x y, f x = f y)
    (onto : Function.Surjective q) (h : X → H)
    (r : recovered (fun x => (f x,h x)) q) :
    Fintype.card Z ≤ Fintype.card H ∧ recovered (fun x => (f x,q x)) q := by
  rw [recovered,Obelisk.recovery_iff_constant_on_fibres] at r
  refine ⟨Fintype.card_le_of_injective (h ∘ Function.surjInv onto) ?_,?_⟩
  · intro i j e
    have t := r _ _ (Prod.ext (flat (Function.surjInv onto i) (Function.surjInv onto j)) e)
    simpa only [Function.surjInv_eq] using t
  · rw [recovered,Obelisk.recovery_iff_constant_on_fibres]
    exact fun _ _ eq => congrArg Prod.snd eq

end
end MonitoredRelay
#print axioms MonitoredRelay.antiunitary
#print axioms MonitoredRelay.cost
#print axioms MonitoredRelay.alphabet
#print axioms MonitoredRelay.tower
