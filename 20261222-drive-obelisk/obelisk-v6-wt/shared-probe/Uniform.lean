import Selection

/-! Pool all twelve different-question counts to a single integer.
This is the native charge table, including its neutral question.
The construction witnesses sharpness for arbitrary rational mixtures. -/
namespace SharedProbe.Charge
open ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable
set_option autoImplicit false

def pooled (w : Table) := (settings.map fun z => disagrees w z.1 z.2).sum

theorem raw (w : Table) : pooled w = score w zero := by
  have e (x y : G) : read zero zero x y = false := by revert x y; decide
  unfold pooled score
  simp only [complement,e,Bool.false_eq_true,↓reduceIte]

/-- For unequal probes the pooled bit is exactly balanced. The two
equal-probe cases have counts 0 and 8. -/
theorem only_three (p q : G) :
    pooled [(p,q)] = if p = q then (if p = zero then 0 else 8) else 6 := by
  revert p q
  decide +kernel

theorem bounds (w : Table) :
    6 * w.length ≤ pooled w + 6 * matched w ∧
    pooled w ≤ 6 * w.length + 2 * matched w := by
  have sub : w.count (zero,zero) ≤ matched w := by
    induction w with
    | nil => exact Nat.le_refl _
    | cons z tail ih =>
      unfold matched at ih ⊢
      rw [List.filter_cons,List.count_cons]
      by_cases e : z = (zero,zero)
      · subst z
        simp
        omega
      · simp only [beq_iff_eq,decide_eq_true_eq,e,↓reduceIte]
        split <;> try omega
        rw [List.length_cons]
        omega
  have h := score_identity w zero
  rw [raw]
  omega

theorem necessary_match (w : Table) (bias : pooled w ≠ 6 * w.length) :
    0 < matched w := by
  have h := bounds w
  omega

theorem add_pooled (u v : Table) : pooled (u ++ v) = pooled u + pooled v := by
  rw [raw,raw,raw,plus]

theorem copies (n : Nat) (p q : G) :
    pooled (List.replicate n (p,q)) = n * pooled [(p,q)] ∧
    matched (List.replicate n (p,q)) = if p = q then n else 0 := by
  induction n with
  | zero => simp [show pooled [] = 0 from rfl,show matched [] = 0 from rfl]
  | succ n ih =>
    rw [List.replicate_succ,show (p,q)::List.replicate n (p,q) =
        [(p,q)] ++ List.replicate n (p,q) from rfl,add_pooled,ih.1]
    constructor
    · rw [Nat.succ_mul,Nat.add_comm]
    · have h := ih.2
      unfold matched at h ⊢
      rw [List.filter_append,List.length_append,h]
      by_cases eq : p = q <;> simp [eq,Nat.add_comm]

/-- m matching and n different pairs attain the lower or upper rate. -/
theorem tight (m n : Nat) (p : G) :
    ∃ w : Table, w.length = m+n ∧ matched w = m ∧
      pooled w = m * (if p = zero then 0 else 8) + n * 6 := by
  refine ⟨List.replicate m (p,p) ++ List.replicate n (zero,gX),by simp,?_,?_⟩
  · have h := (copies m p p).2
    have g := (copies n zero gX).2
    unfold matched at h g ⊢
    rw [List.filter_append,List.length_append,h,g]
    simp [show zero ≠ gX by decide]
  · rw [add_pooled,(copies m p p).1,(copies n zero gX).1,only_three,only_three]
    simp [show zero ≠ gX by decide]

theorem five : pooled exampleA = 24 ∧ pooled exampleB = 24 ∧
    ∀ w : Table, w.length = 5 → pooled w = 24 → 0 < matched w := by
  refine ⟨by decide,by decide,?_⟩
  intro w n k
  exact necessary_match w (by omega)
end SharedProbe.Charge
#print axioms SharedProbe.Charge.only_three
#print axioms SharedProbe.Charge.bounds
#print axioms SharedProbe.Charge.necessary_match
#print axioms SharedProbe.Charge.tight
#print axioms SharedProbe.Charge.five
