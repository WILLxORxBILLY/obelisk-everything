import Optimum
open Finset
open scoped InnerProductSpace ComplexConjugate
noncomputable section
namespace Cube
variable {D : Type} [DecidableEq D] [Fintype D]

lemma moveP (i : Site D) (u v : Ket D) : ⟪P i u,v⟫_ℂ = ⟪u,P i v⟫_ℂ := by
  rw [dot,dot]
  cases e : i.1
  · refine sum_congr rfl fun z _ => ?_
    cases a : z i.2 <;> simp [P,e,signZ,a]
  · exact Fintype.sum_equiv (swapBits i.2) _ _ fun z => by simp [P,e,swapBits]

lemma sameSide (u : Ket D) (i j : Site D) (h : i.1 = j.1) :
    conj ⟪P i u,P j u⟫_ℂ = ⟪P i u,P j u⟫_ℂ := by
  have p : P j (P i u) = P i (P j u) := by
    ext z
    cases e : j.1
    · simp [P,h,e,mul_left_comm]
    · have t : shift i.2 (shift j.2 z) = shift j.2 (shift i.2 z) := by
        funext k
        by_cases a : k ∈ hood i.2 <;> by_cases b : k ∈ hood j.2 <;> simp [shift,a,b]
      simp [P,h,e,t]
  rw [inner_conj_symm,moveP,moveP,p]

def pairOp (i j : Site D) (u : Ket D) : Ket D :=
  if j ∈ nb i then Complex.I • P i (P j u) else P i (P j u)

lemma pure (u : Ket D) (i j : Site D) :
    conj ⟪P i u,P j u⟫_ℂ = (if j ∈ nb i then -1 else 1) * ⟪P i u,P j u⟫_ℂ := by
  by_cases e : i.1 = j.1
  · simp [sameSide u i j e, show j ∉ nb i by simp [support,e]]
  obtain ⟨a,x⟩ := i
  obtain ⟨b,y⟩ := j
  cases a <;> cases b <;> simp only at e <;> try contradiction
  · have eq : (true,y) ∈ nb (false,x) ↔ x ∈ hood y := by simp [support,near]
    simpa only [eq] using phase x y u
  · have eq : (false,y) ∈ nb (true,x) ↔ y ∈ hood x := by simp [support,near,incSym x y]
    have p := congrArg (starRingEnd ℂ) (phase y x u)
    rw [map_mul,inner_conj_symm,inner_conj_symm] at p
    by_cases b : y ∈ hood x <;> simp [eq,b] at p ⊢ <;> exact p

lemma pairReal (u : Ket D) (i j : Site D) :
    ⟪u,pairOp i j u⟫_ℂ = ((⟪u,pairOp i j u⟫_ℂ).re : ℂ) ∧
      |(⟪u,pairOp i j u⟫_ℂ).re| = corr u i j := by
  have t := pure u i j
  have a : conj ⟪u,pairOp i j u⟫_ℂ = ⟪u,pairOp i j u⟫_ℂ := by
    unfold pairOp
    split_ifs with h
    · rw [inner_smul_right,← moveP,map_mul,t,ite_eq_left h]
      simp
    · rw [← moveP,t,ite_eq_right h,one_mul]
  have e : ⟪u,pairOp i j u⟫_ℂ = ((⟪u,pairOp i j u⟫_ℂ).re : ℂ) := by
    have k := congrArg Complex.im a
    simp only [Complex.conj_im] at k
    exact Complex.ext rfl (by rw [Complex.ofReal_im]; linarith)
  refine ⟨e,?_⟩
  have b : ‖⟪u,pairOp i j u⟫_ℂ‖ = corr u i j := by
    unfold pairOp corr
    split <;> simp [inner_smul_right,moveP]
  rw [e,Complex.norm_real,Real.norm_eq_abs] at b
  exact b

def signed (w : Law D) (s : Site D → Site D → Bool) (u : Ket D) :=
  ∑ i, ∑ j, w.q i j * (if s i j then 1 else -1) * (⟪u,pairOp i j u⟫_ℂ).re

theorem alignment (w : Law D) (u : Ket D) :
    IsGreatest (Set.range (fun s => |signed w s u|)) (payoff w u) := by
  have nn : 0 ≤ payoff w u := sum_nonneg fun i _ =>
    sum_nonneg fun j _ => mul_nonneg (w.nn i j) (norm_nonneg _)
  constructor
  · refine ⟨fun i j => decide (0 ≤ (⟪u,pairOp i j u⟫_ℂ).re),?_⟩
    suffices h : signed w (fun i j => decide (0 ≤ (⟪u,pairOp i j u⟫_ℂ).re)) u = payoff w u by
      exact (congrArg abs h).trans (abs_of_nonneg nn)
    refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
    rw [← (pairReal u i j).2]
    simp only [decide_eq_true_eq]
    split_ifs with h
    · rw [abs_of_nonneg h,mul_one]
    · rw [abs_of_neg (lt_of_not_ge h)]
      ring
  · rintro _ ⟨s,rfl⟩
    refine (abs_sum_le_sum_abs ..).trans (sum_le_sum fun i _ => ?_)
    refine (abs_sum_le_sum_abs ..).trans (sum_le_sum fun j _ => ?_)
    rw [abs_mul,abs_mul,abs_of_nonneg (w.nn i j),(pairReal u i j).2]
    split <;> simp

#print axioms moveP
#print axioms sameSide
#print axioms pure
#print axioms pairReal
#print axioms alignment
#print axioms Wfloor

def signedValues (w : Law D) : Set ℝ :=
  {v | ∃ (u : Ket D) (s : Site D → Site D → Bool), ‖u‖ = 1 ∧ |signed w s u| = v}

theorem signedEquality (w : Law D) : sSup (signedValues w) = g w := by
  have sub : values w ⊆ signedValues w := by
    rintro _ ⟨u,hu,rfl⟩
    obtain ⟨s,hs⟩ := (alignment w u).1
    exact ⟨u,s,hu,hs⟩
  obtain ⟨u,_,hu,_⟩ := axes (D := D)
  have n : (values w).Nonempty := ⟨_,u,hu,rfl⟩
  have l : ∀ x ∈ signedValues w, x ≤ g w := by
    rintro _ ⟨v,s,hv,rfl⟩
    exact ((alignment w v).2 (Set.mem_range_self s)).trans (valueBound w v hv)
  exact le_antisymm (csSup_le (n.mono sub) l) (csSup_le_csSup ⟨_,l⟩ n sub)

def signedG (D : Type) [DecidableEq D] [Fintype D] :=
  sInf (Set.range (fun w : Law D => sSup (signedValues w)))

theorem sharpSigned [Nonempty D] :
    1/6 ≤ Real.sqrt (Fintype.card D) * signedG D ∧
      Real.sqrt (Fintype.card D) * signedG D ≤ 2 := by
  simp only [signedG,signedEquality]
  exact sharpExponent

#print axioms signedEquality
#print axioms sharpSigned
end Cube
