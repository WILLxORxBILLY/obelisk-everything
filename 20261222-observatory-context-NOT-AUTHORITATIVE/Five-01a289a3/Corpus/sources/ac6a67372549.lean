import Access
namespace Access
open Polynomial

def depth : Word → ℕ
  | .record | .fixed _ => 0
  | .gate a b c => max (max (depth a) (depth b)) (depth c) + 1

def bound (p : Port ℚ[X]) (m : ℕ) :=
  p.1.natDegree ≤ m ∧ p.2.natDegree ≤ m

theorem degreeAct {p q r : Port ℚ[X]} {m : ℕ}
    (a : bound p m) (b : bound q m) (c : bound r m) :
    bound (act p q r) (3*m) := by
  have s : (p.1*q.2+q.1*p.2).natDegree ≤ m+m :=
    (natDegree_add_le _ _).trans (max_le
      (natDegree_mul_le.trans (Nat.add_le_add a.1 b.2))
      (natDegree_mul_le.trans (Nat.add_le_add b.1 a.2)))
  have t : (2 : ℚ[X]).natDegree = 0 := by norm_num
  have triple (u v w : ℚ[X]) (hu : u.natDegree ≤ m)
      (hv : v.natDegree ≤ m) (hw : w.natDegree ≤ m) :
      (2*u*v*w).natDegree ≤ 3*m := by
    have hu' := (natDegree_mul_le (p := (2 : ℚ[X])) (q := u))
    have hv' := (natDegree_mul_le (p := 2*u) (q := v))
    exact natDegree_mul_le.trans (by omega)
  unfold act
  split
  · exact ⟨c.1.trans (by omega),c.2.trans (by omega)⟩
  · exact ⟨(natDegree_sub_le _ _).trans (max_le
      (natDegree_mul_le.trans ((Nat.add_le_add s c.1).trans (by omega)))
      (triple _ _ _ a.1 b.1 c.2)),
      (natDegree_sub_le _ _).trans (max_le (triple _ _ _ a.2 b.2 c.1)
      (natDegree_mul_le.trans ((Nat.add_le_add s c.2).trans (by omega))))⟩

theorem rootBudget {p q : Port ℚ[X]} {m : ℕ} (a : bound p m) (b : bound q m) :
    ∃ bad : Finset ℚ, bad.card ≤ 2*m ∧ ∀ x ∉ bad,
      det (atX x p) (atX x q) = 0 ↔ det p q = 0 := by
  refine ⟨(det p q).roots.toFinset,?_,?_⟩
  · apply (Multiset.toFinset_card_le _).trans
    apply (card_roots' _).trans
    unfold det
    rw [two_mul]
    exact (natDegree_sub_le _ _).trans (max_le
      (natDegree_mul_le.trans (Nat.add_le_add a.1 b.2))
      (natDegree_mul_le.trans (Nat.add_le_add b.1 a.2)))
  · intro x hx
    have eq : det (atX x p) (atX x q) = (det p q).eval x := by simp [det,atX]
    rw [eq]
    constructor
    · intro e
      by_contra ne
      exact hx (Multiset.mem_toFinset.mpr ((mem_roots ne).mpr e))
    · intro e; simp [e]

theorem certificate (d : ℕ) (w : Word) (hw : depth w ≤ d) :
    bound (generic w) (3^d) ∧ ∃ bad : Finset ℚ, bad.card ≤ d*3^d ∧
      ∀ x ∉ bad, value x w = atX x (generic w) := by
  induction d generalizing w with
  | zero =>
    cases w with
    | record => exact ⟨by simp [bound,generic],∅,by simp,by simp [value,atX,generic]⟩
    | fixed p => exact ⟨by simp [bound,generic],∅,by simp,by simp [value,atX,generic]⟩
    | gate => simp [depth] at hw
  | succ d ih =>
    cases w with
    | record => exact ⟨by simp [bound,generic]; exact Nat.succ_le_of_lt (by positivity),∅,by simp,by simp [value,atX,generic]⟩
    | fixed p => exact ⟨by simp [bound,generic],∅,by simp,by simp [value,atX,generic]⟩
    | gate a b c =>
      simp only [depth] at hw
      obtain ⟨p,A,ka,ha⟩ := ih a (by omega)
      obtain ⟨q,B,kb,hb⟩ := ih b (by omega)
      obtain ⟨r,D,kd,hc⟩ := ih c (by omega)
      obtain ⟨E,ke,he⟩ := rootBudget p q
      refine ⟨by rw [generic,pow_succ']; exact degreeAct p q r,A ∪ B ∪ D ∪ E,?_,?_⟩
      · have u := Finset.card_union_le A B
        have v := Finset.card_union_le (A ∪ B) D
        have t := Finset.card_union_le (A ∪ B ∪ D) E
        rw [pow_succ,add_mul,one_mul,← mul_assoc]
        omega
      · intro x hx
        simp only [Finset.mem_union,not_or] at hx
        rw [value,generic,ha x hx.1.1.1,hb x hx.1.1.2,hc x hx.1.2]
        simp only [act,he x hx.2]
        split
        · rfl
        · simp [raw,atX]

theorem budget (d : ℕ) (q : Query) (h₁ : depth q.1 ≤ d) (h₂ : depth q.2 ≤ d) :
    ∃ bad : Finset ℚ, bad.card ≤ (2*d+2)*3^d ∧
      ∀ x y : ℚ, x ∉ bad → y ∉ bad → holds x q = holds y q := by
  obtain ⟨p,A,ka,a⟩ := certificate d _ h₁
  obtain ⟨r,B,kb,b⟩ := certificate d _ h₂
  obtain ⟨D,kd,s⟩ := rootBudget p r
  refine ⟨A ∪ B ∪ D,?_,fun x y hx hy => ?_⟩
  · have u := Finset.card_union_le A B
    have v := Finset.card_union_le (A ∪ B) D
    rw [add_mul,mul_assoc]
    omega
  · simp only [Finset.mem_union,not_or] at hx hy
    unfold holds
    rw [a x hx.1.1,b x hx.1.2,a y hy.1.1,b y hy.1.2,propext (s x hx.2),propext (s y hy.2)]

#print axioms budget
#print axioms hidden
#print axioms repaired
end Access
