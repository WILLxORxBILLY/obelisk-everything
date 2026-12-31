import Origin
open Origin
namespace Physical
set_option autoImplicit false
variable {V : Type} (M : Rows V) (W S : V → Prop)

def word : List V → V → V
 | [], x => x
 | a::as, x => word as (turn M a x)

theorem iso (as : List V) (x y : V) :
    M.B (word M as x) (word M as y) = M.B x y := by
  induction as generalizing x y with
  | nil => rfl
  | cons a as ih => exact (ih _ _).trans (preserves M a x y)

theorem sumMem (plus : ∀ u v, W u → W v → W (M.add u v))
    (left : List V) (inside : ∀ t ∈ left, W t) (x : V)
    (hz : W M.z) :
    W (M.add (word M left x) x) := by
  induction left generalizing x with
  | nil =>
    have h : M.add x x = M.z := by
      apply M.sep
      intro v
      simp [M.lin, M.empty]
    simpa only [word,h] using hz
  | cons a as ih =>
    have p := ih (fun t ht => inside t (by simp [ht])) (turn M a x)
    simp only [word]
    unfold turn at p ⊢
    split
    · next h =>
      simp [h] at p
      have k := plus _ _ p (inside a (by simp))
      have e : ∀ y, M.add (M.add y (M.add x a)) a = M.add y x := by
        intro y
        apply M.sep
        intro v
        simp only [M.lin]
        cases M.B y v <;> cases M.B x v <;> cases M.B a v <;> rfl
      rwa [e] at k
    · next h => simpa [h] using p

theorem rigidity (a : V) (ha : W a) (active : ∃ t, W t ∧ M.B t a = true)
    (plus : ∀ u v, W u → W v → W (M.add u v)) (hz : W M.z)
    (cover : ∀ x, ∃ u, S u ∧ Same M W u x)
    (uniq : ∀ u v, S u → S v → Same M W u v → u = v)
    (as : List V) (names : ∀ t ∈ as, W t)
    (stays : ∀ x, S x → S (word M as x))
    (works : ∀ x, S x → Same M W (word M as x) (turn M a x))
    (x : V) (sx : S x) : word M as x = turn M a x := by
  have fix : ∀ u, S u → M.B u a = false → word M as u = u := by
    intro u su hu
    exact uniq _ _ (stays _ su) su (by simpa [turn, hu] using works _ su)
  let r := M.add (word M as x) (turn M a x)
  have hr : W r := by
    have e := sumMem M W plus as names x hz
    unfold r turn
    split
    · have j : ∀ y, M.add (M.add y x) a = M.add y (M.add x a) := by
        intro y
        apply M.sep
        intro v
        simp only [M.lin]
        cases M.B y v <;> cases M.B x v <;> cases M.B a v <;> rfl
      rw [← j]
      exact plus _ _ e ha
    · exact e
  have hq : Quiet M W r := by
    intro u hu
    simp [r,M.lin,works x sx u hu]
  have hh : ∀ v, M.B v a = false → M.B r v = false := by
    intro v hv
    obtain ⟨u,su,hu⟩ := cover v
    have g := hu a ha
    rw [hv] at g
    have h := iso M as x u
    rw [fix u su g] at h
    rw [M.sym, ← hu r hr, M.sym]
    simp only [r, M.lin, h, turn]
    split <;> simp [M.lin,M.sym a u,g]
  obtain ⟨t,ht,hit⟩ := active
  have all : ∀ v, M.B r v = false := by
    intro v
    cases h : M.B v a with
    | false => exact hh _ h
    | true =>
      have k := hh (M.add v t) (by simp [M.lin,h,hit])
      simpa [right, hq t ht] using k
  apply M.sep
  intro v
  have f := all v
  simp only [r,M.lin] at f
  revert f
  cases M.B (word M as x) v <;> cases M.B (turn M a x) v <;> decide
end Physical
#print axioms Physical.iso
#print axioms Physical.sumMem
#print axioms Physical.rigidity

namespace Physical
variable {Q : Type}
theorem formCriterion (C : Q → Q → Bool) (f : Q → Bool) (d : Q)
    (add : Q → Q → Q) (sym : ∀ x y, C x y = C y x) (alt : C d d = false)
    (lin : ∀ x y, C (add x d) y = (C x y ^^ C d y))
    (live : ∃ x, f x = true) :
    (∀ x y, C (if f x then add x d else x) (if f y then add y d else y) = C x y) ↔
    ((∀ y, C d y = false) ∨ (∀ y, C d y = f y)) := by
  have right : ∀ x y, C x (add y d) = (C x y ^^ C d x) := by
    intro x y
    rw [sym, lin, sym y]
  have key : ∀ x y, C (if f x then add x d else x) (if f y then add y d else y) = C x y ↔
      (f x && C d y) = (f y && C d x) := by
    intro x y
    cases h : f x <;> cases k : f y <;>
      simp only [Bool.false_eq_true, ite_false, ite_true, lin, right, alt] <;>
      cases C x y <;> cases C d y <;> cases C d x <;> decide
  simp only [key]
  constructor
  · intro h
    obtain ⟨x,hx⟩ := live
    cases e : C d x
    · left; intro y; simpa [hx,e] using h x y
    · right; intro y; simpa [hx,e] using h x y
  · rintro (h|h) x y
    · simp [h]
    · rw [h,h,Bool.and_comm]
end Physical
#print axioms Physical.formCriterion
