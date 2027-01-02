import Obstruction
/- Formal translation algebra on the actual Radial.Series, without a
completion or topology. Each coefficient sees only finitely many terms. -/
noncomputable section
set_option autoImplicit false
open Finset
namespace Radial
open scoped Classical
abbrev Op (d : ℕ) := Module.End ℚ (Series d)
variable {d : ℕ}

def move (n : Multi d) : Op d where
  toFun f m := if n ≤ m then f (m-n) else 0
  map_add' f g := by ext m; simp; split <;> simp
  map_smul' c f := by ext m; simp

theorem moveAt (n : Multi d) (f : Series d) (m : Multi d) :
    move n f m = if n ≤ m then f (m-n) else 0 := rfl

theorem moveSum (n k : Multi d) : move (n+k) = move n * move k := by
  ext f m
  rw [mul_apply_eq_comp,moveAt,moveAt,moveAt]
  by_cases h : n ≤ m
  · have t : n+k ≤ m ↔ k ≤ m-n := by
      simp only [Pi.le_def,Pi.add_apply,Pi.sub_apply] at *
      exact ⟨fun a i => by have := a i; omega, fun a i => by have := a i; have := h i; omega⟩
    simp only [ite_eq_left h,t]
    have g : m-(n+k) = m-n-k := by ext; simp; omega
    rw [g]
  · have t : ¬n+k ≤ m := fun a => h (le_trans le_self_add a)
    rw [ite_eq_right t,ite_eq_right h]

theorem movePow (n : Multi d) (p : ℕ) : move n ^ p = move (p • n) := by
  induction p with
  | zero => ext f m; simp [moveAt,show m - (0 : Multi d) = m by ext; simp]
  | succ p ih => rw [pow_succ,ih,succ_nsmul,moveSum]

theorem high (n : Multi d) (hn : n ≠ 0) (p : ℕ) (m : Multi d) (a : wt m < p)
    (f : Series d) : (move n ^ p) f m = 0 := by
  have g : ¬p • n ≤ m := by
    intro h
    apply hn
    funext i
    have l := h i
    have u : m i ≤ wt m := single_le_sum (fun j _ => Nat.zero_le (m j)) (mem_univ i)
    simp only [Pi.smul_apply,smul_eq_mul] at l
    by_contra b
    have t := Nat.mul_le_mul_left p (Nat.pos_of_ne_zero (show n i ≠ 0 from b))
    omega
  rw [movePow,moveAt,ite_eq_right g]

def geom (n : Multi d) : Op d where
  toFun f m := ∑ p ∈ range (wt m+1), (move n ^ p) f m
  map_add' f g := by ext m; simp [sum_add_distrib]
  map_smul' c f := by ext m; simp [mul_sum]
def moment (n : Multi d) : Op d where
  toFun f m := ∑ p ∈ range (wt m+1), (p:ℚ) * (move n ^ p) f m
  map_add' f g := by ext m; simp [mul_add,sum_add_distrib]
  map_smul' c f := by ext m; simp [mul_sum,mul_left_comm]

theorem geomAt (n : Multi d) (f : Series d) (m : Multi d) :
    geom n f m = ∑ p ∈ range (wt m+1), (move n ^ p) f m := rfl
theorem momAt (n : Multi d) (f : Series d) (m : Multi d) :
    moment n f m = ∑ p ∈ range (wt m+1), (p:ℚ)*(move n ^ p) f m := rfl

theorem rightInv (n : Multi d) (hn : n ≠ 0) : geom n * (1-move n) = 1 := by
  ext f m
  rw [mul_apply_eq_comp,geomAt]
  simp only [LinearMap.sub_apply,one_apply_eq_self,map_sub,Pi.sub_apply,
    ← mul_apply_eq_comp,← pow_succ]
  rw [sum_range_sub' (fun p => (move n ^ p) f m),high n hn (wt m+1) m (by omega)]
  simp

theorem momCancel (n : Multi d) (hn : n ≠ 0) :
    moment n * (1-move n) = geom n - 1 := by
  ext f m
  rw [mul_apply_eq_comp,momAt,LinearMap.sub_apply,LinearMap.sub_apply,Pi.sub_apply,geomAt]
  simp only [one_apply_eq_self,map_sub,Pi.sub_apply,
    ← mul_apply_eq_comp,← pow_succ,mul_sub,sum_sub_distrib]
  rw [sum_range_succ' (fun p => (p:ℚ)*(move n^p) f m),
    sum_range_succ (fun p => (p:ℚ)*(move n^(p+1)) f m),
    sum_range_succ' (fun p => (move n^p) f m),high n hn (wt m+1) m (by omega)]
  simp [add_mul,sum_add_distrib]

theorem leftInv (n : Multi d) (hn : n ≠ 0) : (1-move n)*geom n = 1 := by
    ext f m
    rw [mul_apply_eq_comp,LinearMap.sub_apply,one_apply_eq_self,Pi.sub_apply]
    rw [geomAt,moveAt]
    split
    next b =>
      have u : wt (m-n) ≤ wt m := sum_le_sum fun i _ => Nat.sub_le _ _
      have eq : geom n f (m-n) = ∑ p ∈ range (wt m+1), (move n ^ p) f (m-n) := by
        rw [geomAt]
        exact sum_subset (range_mono (by omega)) fun p _ a => high n hn _ _ (by simp at a; omega) _
      rw [eq]
      have r (p : ℕ) : (move n ^ p) f (m-n) = (move n ^ (p+1)) f m := by
        rw [pow_succ',mul_apply_eq_comp,moveAt,ite_eq_left b]
      simp_rw [r]
      rw [← sum_sub_distrib,sum_range_sub' (fun p => (move n ^ p) f m),
        high n hn (wt m+1) m (by omega)]
      simp
    next b =>
      rw [sum_range_succ']
      have r (p : ℕ) : (move n ^ (p+1)) f m = 0 := by
        rw [pow_succ',mul_apply_eq_comp,moveAt,ite_eq_right b]
      simp [r]

theorem commuteMove (n : Multi d) (hn : n ≠ 0) (A : Op d)
    (h : A * move n = move n * A) : A * geom n = geom n * A := by
  have e : (1-move n)*A = A*(1-move n) := by rw [sub_mul,mul_sub,one_mul,mul_one,h]
  have l : geom n * (1-move n) * A = geom n * A * (1-move n) := by rw [mul_assoc,e,mul_assoc]
  rw [rightInv n hn,one_mul] at l
  calc
    _ = geom n * A * (1-move n) * geom n := by rw [← l]
    _ = _ := by rw [mul_assoc,leftInv n hn,mul_one]


theorem momentEq (n : Multi d) (hn : n ≠ 0) : moment n = geom n ^ 2 - geom n := by
  have h := congrArg (fun x : Op d => x * geom n) (momCancel n hn)
  simpa only [mul_assoc,leftInv n hn,mul_one,sub_mul,one_mul,pow_two] using h

abbrev C (d : ℕ) := Subring.centralizer (Set.range (@move d))
def Scalars (d : ℕ) := ↥(Subring.center (C d))
instance : CommRing (Scalars d) := inferInstanceAs (CommRing ↥(Subring.center (C d)))
def op (d : ℕ) : Scalars d →+* Op d := (C d).subtype.comp (Subring.center (C d)).subtype
instance : Module (Scalars d) (Series d) := Module.compHom _ (op d)
theorem opInj : Function.Injective (op d) :=
  fun _ _ h => Subtype.ext (Subtype.ext h)
theorem act (a : Scalars d) (x : Series d) : a • x = op d a x := rfl
theorem central (n : Multi d) : move n ∈ C d := by
  rw [C,Subring.mem_centralizer_iff]
  rintro _ ⟨m,rfl⟩
  rw [← moveSum,← moveSum,add_comm]

def mon (n : Multi d) : Scalars d :=
  ⟨⟨move n,central n⟩, Subring.mem_center_iff.mpr fun g =>
    Subtype.ext ((Subring.mem_centralizer_iff.mp g.property _ ⟨n,rfl⟩).symm)⟩

def inverseMon (n : Multi d) (hn : n ≠ 0) : Scalars d :=
    ⟨⟨geom n,by
      rw [C,Subring.mem_centralizer_iff]
      rintro _ ⟨m,rfl⟩
      exact commuteMove n hn _ (Subring.mem_centralizer_iff.mp (central n) _ ⟨m,rfl⟩)⟩,
      Subring.mem_center_iff.mpr fun g =>
        Subtype.ext (commuteMove n hn _ (Subring.mem_centralizer_iff.mp g.property _ ⟨n,rfl⟩).symm)⟩

def geo (n : Multi d) : Scalars d := if hn : n = 0 then 0 else inverseMon n hn

theorem opGeo (n : Multi d) (hn : n ≠ 0) : op d (geo n) = geom n := by
  unfold geo
  split
  · contradiction
  · rfl
theorem monSum (n k : Multi d) : mon (n+k) = mon n * mon k := by
  apply opInj
  rw [map_mul]
  exact moveSum _ _
theorem invGeo (n : Multi d) (hn : n ≠ 0) : (1-mon n)*geo n = 1 := by
  apply opInj
  rw [map_mul,map_sub (op d),map_one,opGeo _ hn]
  exact leftInv n hn

#print axioms moveSum
#print axioms movePow
#print axioms high
#print axioms momentEq
#print axioms opGeo
#print axioms invGeo
end Radial
