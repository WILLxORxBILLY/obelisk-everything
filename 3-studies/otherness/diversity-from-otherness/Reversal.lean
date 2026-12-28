import Std

namespace Reversal

variable {X A : Type}

def signature (B : X → X → A) (F : X → X) := fun x => B x (F x)

theorem reverse (B : X → X → A) (sym : ∀ x y, B x y = B y x)
    (F G : X → X) (pres : ∀ x y, B (F x) (F y) = B x y)
    (inv : ∀ x, F (G x) = x) : signature B F = signature B G := by
  funext x
  change B x (F x) = B x (G x)
  rw [sym x (F x)]
  simpa only [inv] using pres x (G x)

theorem expose (B : X → X → A) (F G : X → X) (D : (X → X) → Prop)
    (transport : ∀ t x, ∃ h, D h ∧ h t = x ∧ ∀ u v, B (h u) (h v) = B u v)
    (separate : ∀ u v, u ≠ v → ∃ t, B t u ≠ B t v)
    (diff : ∃ x, F x ≠ G x) :
    ∃ h, D h ∧ signature B (h ∘ F) ≠ signature B (h ∘ G) := by
  obtain ⟨x,hx⟩ := diff
  obtain ⟨t,ht⟩ := separate _ _ hx
  obtain ⟨h,hd,he,hb⟩ := transport t x
  refine ⟨h,hd,fun eq => ht ?_⟩
  rw [← hb t (F x), ← hb t (G x), he]
  exact congrFun eq x

theorem collision (B : X → X → A) (sym : ∀ x y, B x y = B y x)
    (p q : X → X) (hp : ∀ x, p (p x) = x) (hq : ∀ x, q (q x) = x)
    (bp : ∀ x y, B (p x) (p y) = B x y)
    (bq : ∀ x y, B (q x) (q y) = B x y)
    (diff : ∃ x, p (q x) ≠ q (p x)) :
    p ∘ q ≠ q ∘ p ∧ signature B (p ∘ q) = signature B (q ∘ p) := by
  constructor
  · obtain ⟨x,ne⟩ := diff
    exact fun eq => ne (congrFun eq x)
  · apply reverse B sym
    · intro x y
      simp only [Function.comp_apply,bp,bq]
    · intro x
      simp only [Function.comp_apply,hp,hq]

-- The orbit comparison of a pair of orthogonal flips with probe bits u,v.
def two (u v : Bool) := xor (u && u) (v && v)

-- x tests a,b,h with bits u,v,t. The three pairs give one signature.
theorem triple (u v t : Bool) :
    two u v = two t (xor (xor u v) t) ∧
    two u v = two (xor u t) (xor v t) ∧
    two u v = xor u v := by
  cases u <;> cases v <;> cases t <;> decide

-- A mark z pairing to one with c sees a different displacement in
-- each pair. Coordinates of that displacement are tested against a,h.
def readDisplacement (i j : Bool) (ai hi aj hj : Bool) :=
  (xor (i && ai) (j && aj), xor (i && hi) (j && hj))

theorem three_distinct (u v t : Bool) (odd : xor u v = true) :
    let p := readDisplacement u v false true false true
    let q := readDisplacement t (xor (xor u v) t) true false true false
    let r := readDisplacement (xor u t) (xor v t) true true true true
    p = (false,true) ∧ q = (true,false) ∧ r = (true,true) := by
  cases u <;> cases v <;> cases t <;> first | decide | contradiction

-- No vector space, addition, cardinality, or symmetry of the assignment
-- a ↦ T a is needed. Neighborhoods are exactly the moved sets.
theorem otherness (B : X → X → Bool) (T : X → X → X)
    (sym : ∀ x y, B x y = B y x)
    (sep : ∀ x y, (∀ t, B x t = B y t) → x = y)
    (inv : ∀ a x, T a (T a x) = x)
    (pres : ∀ a x y, B (T a x) (T a y) = B x y)
    (active : ∀ a x, B a x = true ↔ T a x ≠ x)
    (a b : X) (edge : B a b = true) :
    let F := T a ∘ T b
    let G := T b ∘ T a
    F ≠ G ∧ signature B F = signature B G ∧
      (∀ x, F x = x ↔ G x = x) ∧
      ¬ (∀ x, T a (F x) = x ↔ T a (G x) = x) := by
  have hidden := reverse B sym (T a ∘ T b) (T b ∘ T a)
    (by intro x y; simp only [Function.comp_apply,pres])
    (by intro x; simp only [Function.comp_apply,inv])
  have reveal : ¬ (∀ x, T a (T a (T b x)) = x ↔ T a (T b (T a x)) = x) := by
    intro eq
    apply (active a b).mp edge
    apply sep
    intro x
    have he := eq x
    rw [inv] at he
    have h : T b x = x ↔ T b (T a x) = T a x := by
      constructor
      · intro e
        have f := congrArg (T a) (he.mp e)
        rwa [inv] at f
      · intro e
        apply he.mpr
        rw [e,inv]
    have hq := pres a b (T a x)
    rw [inv] at hq
    rw [hq]
    apply Bool.eq_iff_iff.mpr
    rw [active,active]
    exact not_congr h.symm
  refine ⟨?_, hidden, ?_, reveal⟩
  · intro eq
    apply reveal
    intro x
    change T a ((T a ∘ T b) x) = x ↔ T a ((T b ∘ T a) x) = x
    rw [eq]
  · intro x
    simp only [Function.comp_apply]
    constructor
    · intro e
      have h := congrArg (T b ∘ T a) e
      simp only [Function.comp_apply,inv] at h
      exact h.symm
    · intro e
      have h := congrArg (T a ∘ T b) e
      simp only [Function.comp_apply,inv] at h
      exact h.symm
-- One moved point and a fixed-point test that tells its endpoints apart.
-- Neither a vector space nor a comparison function occurs.
theorem minimal (p q : X → X) (left : ∀ x, p (p x) = x)
    (right : ∀ x, q (q x) = x) (x : X)
    (witness : ¬ (q x = x ↔ q (p x) = p x)) :
    p ∘ q ≠ q ∘ p ∧
    (∀ t, (p ∘ q) t = t ↔ (q ∘ p) t = t) ∧
    ¬ ((p ∘ (p ∘ q)) x = x ↔ (p ∘ (q ∘ p)) x = x) := by
  have h : ∀ t, p (q (p t)) = t ↔ q (p t) = p t := by
    intro t
    constructor
    · intro e
      have f := congrArg p e
      rwa [left] at f
    · intro e
      rw [e,left]
  have ne : ¬ ((p ∘ (p ∘ q)) x = x ↔ (p ∘ (q ∘ p)) x = x) := by
    simp only [Function.comp_apply,left,h]
    exact witness
  refine ⟨fun eq => ne (by rw [eq]), ?_, ne⟩
  intro t
  simp only [Function.comp_apply]
  constructor
  · intro e
    have f := congrArg (q ∘ p) e
    simp only [Function.comp_apply,left,right] at f
    exact f.symm
  · intro e
    have f := congrArg (p ∘ q) e
    simp only [Function.comp_apply,left,right] at f
    exact f.symm
end Reversal
