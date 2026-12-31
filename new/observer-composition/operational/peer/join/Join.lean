import Links
open Links

namespace Joined
variable {A : Type} {K : Bank A}

-- A positive pivot tells us which of the two updates was used.
def tag (a : A) (p : Int) : Option A := if p % 2 = 0 then none else some a
def weight (K : Bank A) (p : Int) : Bank A :=
  fun i a => if p % 2 = 0 then 18 * K i a else 3 * K i a

inductive Built (K : Bank A) : A → List (Option A) → (A → Int) → Prop where
  | fresh (x : A) : Built K x [] (fun i => K i x)
  | push {x w v} (old : Built K x w v) (a : A) (p : 0 < v a) :
      Built K x (tag a (v a)::w) (step (weight K (v a)) a v)

variable (d : ∀ a, K a a = 0) (h : ∀ i a, i ≠ a → 2 ≤ K i a)
include d in
theorem diag (m : Int) (a : A) : weight K m a a = 0 := by simp [weight,d]
include h in
theorem high (m : Int) (i a : A) (ne : i ≠ a) : 2 ≤ weight K m i a := by
  have := h i a ne
  unfold weight
  split <;> omega

include d h in
theorem nn {x w v} (r : Built K x w v) : ∀ i, 0 ≤ v i := by
  induction r with
  | fresh =>
    intro i
    by_cases e : i = x
    · subst i; simp [d]
    · exact Int.le_trans (by decide) (h i x e)
  | push old a p ih =>
    exact fun i => Int.le_of_lt ((minimum _ (diag d _) (high h _) a _ ih p).1 i)

include d h in
theorem unique {x w v} (r : Built K x w v) :
    ∀ {y u}, Built K y u v → x = y ∧ w = u := by
  induction r with
  | fresh =>
    intro y u s
    generalize eq : (fun i => K i x) = z at s
    cases s with
    | fresh =>
      have g := congrFun eq x
      change K x x = K x y at g
      by_cases e : x = y
      · exact ⟨e,rfl⟩
      · have := h x y e; rw [d] at g; omega
    | @push t v' old a p =>
      have f := (minimum _ (diag d (v' a)) (high h _) a _ (nn d h old) p).1 x
      rw [← eq] at f
      simp [d] at f
  | @push w v old a p ih =>
    intro y u s
    have f := minimum _ (diag d (v a)) (high h _) a _ (nn d h old) p
    generalize eq : step (weight K (v a)) a v = z at s
    cases s with
    | fresh =>
      have g := f.1 y
      rw [eq] at g
      simp [d] at g
    | @push t v' old' b p' =>
      have g := minimum _ (diag d (v' b)) (high h _) b _ (nn d h old') p'
      by_cases e : a = b
      · subst b
        have pivot := congrFun eq a
        simp only [step,diag d,Int.zero_mul,Int.add_zero] at pivot
        rw [← pivot] at eq
        have same := congrArg (undo (weight K (v a)) a) eq
        rw [(Links.reverse _ _ v (diag d _ _)).1,
            (Links.reverse _ _ v' (diag d _ _)).1] at same
        subst v'
        obtain ⟨rfl,rfl⟩ := ih old'
        exact ⟨rfl,rfl⟩
      · have small := f.2 b (Ne.symm e)
        rw [eq] at small
        exact False.elim (Int.lt_asymm small (g.2 a e))

inductive Tree (A : Type) where
  | leaf (a : A)
  | pair (left right : Tree A)
open Tree

-- Inverse order puts the root first, then the right operand.
def readBack : Tree A → List (Option A) → List (Option A)
  | leaf a,t => some a :: t
  | pair l r,t => none :: readBack r (readBack l t)

theorem completePrefix (p : Tree A) : ∀ (q : Tree A) (s t : List (Option A)),
    readBack p s = readBack q t → p = q ∧ s = t := by
  induction p with
  | leaf a =>
    intro q s t e
    cases q <;> simp [readBack] at e
    exact ⟨by rw [e.1],e.2⟩
  | pair l r il ir =>
    intro q s t e
    cases q with
    | leaf a => simp [readBack] at e
    | pair b c =>
      obtain ⟨rfl,part⟩ := ir c _ _ (List.cons.inj e).2
      obtain ⟨rfl,rfl⟩ := il b _ _ part
      exact ⟨rfl,rfl⟩

include d h in
theorem trees {x y v} {p q : Tree A} (f : Built K x (readBack p []) v)
    (g : Built K y (readBack q []) v) : x = y ∧ p = q := by
  have e := unique d h f g
  exact ⟨e.1,(completePrefix p q [] [] e.2).1⟩

#print axioms unique
#print axioms completePrefix
#print axioms trees
end Joined
