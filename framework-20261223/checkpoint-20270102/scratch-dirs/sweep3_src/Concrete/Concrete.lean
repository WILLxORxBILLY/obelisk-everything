import Closure
import Twice
import Linear

/-! Both input-count arguments apply to the same concrete harmonic table. -/
namespace Obelisk.Recursion.Line

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

theorem rules : Twice.Rules (S (K := K)) := by
  refine ⟨fun _ => rfl, fun _ => rfl, fun _ _ => rfl, ?_, ?_, ?_⟩
  · intro a h
    have ne : a ≠ -a := fun e => h (by linarith)
    simp [S,ne]
  · intro a h
    have ne : a ≠ -a := fun e => h (by linarith)
    simp [S,ne,ray]
  · intro a x ha hx
    have ne : a ≠ -a := fun e => ha (by linarith)
    have hd : 2*x-a- -a ≠ 0 := fun e => hx (by linarith)
    rw [S,ite_eq_right ne,ray,ite_eq_right hd]
    congr 1
    field_simp
    ring

theorem double : Twice.D S = Option.map (fun x : K => 2*x) :=
  Twice.double rules

theorem translation : Twice.F (S (K := K)) = Twice.translate :=
  Twice.translation rules

theorem swap : Twice.J (S (K := K)) = Twice.reverseTranslate :=
  Twice.swap rules

private theorem finite_inverse (a b x : K) (hne : a ≠ b) (hd : 2*x-a-b ≠ 0) :
    let y := ((a+b)*x-2*a*b)/(2*x-a-b)
    ray (2*y-a-b) ((a+b)*y-2*a*b) = some x := by
  let y := ((a+b)*x-2*a*b)/(2*x-a-b)
  have ed : 2*y-a-b = (a-b)^2/(2*x-a-b) := by
    unfold y
    field_simp
    ring
  have hy : 2*y-a-b ≠ 0 := ed.symm ▸ div_ne_zero (pow_ne_zero _ (sub_ne_zero.mpr hne)) hd
  change ray (2*y-a-b) ((a+b)*y-2*a*b) = some x
  rw [ray,ite_eq_right hy,Option.some.injEq,div_eq_iff hy]
  have eq : y*(2*x-a-b) = (a+b)*x-2*a*b := div_mul_cancel₀ _ hd
  linear_combination -eq

theorem laws : Linear.Laws (S (K := K)) := by
  constructor
  · intro a z
    cases a <;> simp [S]
  · intro a b
    cases a with
    | none => cases b <;> rfl
    | some a =>
      cases b with
      | none =>
        simp [S]
        ring
      | some b =>
        by_cases h : a = b
        · simp [S,h]
        have ne : 2*a-a-b ≠ 0 := fun e => h (by linarith)
        rw [S,ite_eq_right h,ray,ite_eq_right ne,Option.some.injEq,div_eq_iff ne]
        ring
  · intro a b z
    cases a with
    | none => cases b <;> rfl
    | some a =>
      cases b with
      | none => rfl
      | some b =>
        by_cases h : a = b
        · rw [h]
        cases z with
        | none => simp [S,h,Ne.symm h,add_comm]
        | some x =>
          rw [S,S,ite_eq_right h,ite_eq_right (Ne.symm h)]
          congr 1 <;> ring
  · intro a b z
    cases a with
    | none => cases b <;> cases z <;> simp [S]
    | some a =>
      cases b with
      | none => cases z <;> simp [S]
      | some b =>
        by_cases h : a = b
        · simp [S,h]
        cases z with
        | none =>
          have hz : 2*((a+b)/2)-a-b = 0 := by ring
          simp [S,h,ray,hz]
        | some x =>
          by_cases d : 2*x-a-b = 0
          · have e : (a+b)/2 = x := by linarith
            simp [S,h,ray,d,e]
          rw [S,ite_eq_right h,ray,ite_eq_right d,S,ite_eq_right h]
          exact finite_inverse a b x h d

end Obelisk.Recursion.Line
#print axioms Obelisk.Recursion.Line.rules
#print axioms Obelisk.Recursion.Line.double
#print axioms Obelisk.Recursion.Line.translation
#print axioms Obelisk.Recursion.Line.swap
#print axioms Obelisk.Recursion.Line.laws
