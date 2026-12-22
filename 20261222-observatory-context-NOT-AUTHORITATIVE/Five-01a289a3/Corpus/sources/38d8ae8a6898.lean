import Partner

/-! Real rational Kraus forms, without assuming trace preservation.
The coefficient at (x,y) multiplying the input entry (i,j) is a
finite sum of products A[x,i] A[y,j]. -/
namespace Duality
open Halfway
open Resolve (sum sumCong)

def gram : List PairVec → I → I → I → I → Rat
| [],_,_,_,_ => 0
| A::L,x,i,y,j => A x i * A y j + gram L x i y j
def eval (L : List PairVec) (v : PairVec) : PairVec := fun x y =>
  sum fun i => sum fun j => gram L x i y j * v i j
def Kraus (g : Map2) := ∃ L, g = eval L

theorem singleton (x : I) (f : I → Rat) :
    sum (fun i => if i = x then f i else 0) = f x := by
  rcases cases4 x with h|h|h|h <;> subst x <;> simp [sum] <;> grind

theorem entry (L : List PairVec) (i j x y : I) :
    eval L (box i j) x y = gram L x i y j := by
  have e (a b : I) : gram L x a y b * box i j a b =
      if a = i then (if b = j then gram L x a y b else 0) else 0 := by
    unfold box; grind
  unfold eval
  have t (a : I) : sum (fun b => gram L x a y b * box i j a b) =
      if a = i then gram L x a y j else 0 := by
    rw [sumCong (e a)]
    by_cases d : a = i
    · simp only [d,ite_true]
      exact singleton j _
    · simp [d,sum] <;> grind
  rw [sumCong t]
  exact singleton i _

theorem sq (x : Rat) : 0 ≤ x*x := by
  by_cases e : 0 ≤ x
  · exact Rat.mul_nonneg e e
  have d : 0 ≤ -x := by grind
  have u := Rat.mul_nonneg d d
  grind

theorem nonnegative (L : List PairVec) (x i : I) : 0 ≤ gram L x i x i := by
  induction L with
  | nil => exact Rat.le_refl
  | cons A L ih =>
    have q : 0 ≤ A x i * A x i := sq (A x i)
    rw [gram]
    grind

theorem rowZero (L : List PairVec) (x i y j : I) (e : gram L x i x i = 0) :
    gram L x i y j = 0 ∧ gram L y j x i = 0 := by
  induction L with
  | nil => exact ⟨rfl,rfl⟩
  | cons A L ih =>
    have n := nonnegative L x i
    rw [gram] at e
    have q := sq (A x i)
    have z : A x i * A x i = 0 := by grind
    have h : A x i = 0 := (Rat.mul_eq_zero.mp z).elim id id
    have d : gram L x i x i = 0 := by rw [h] at e; grind
    obtain ⟨q,r⟩ := ih d
    simp only [gram,h,q,r]; constructor <;> grind

theorem controlled (L : List PairVec) (h : ∀ i, eval L (box i i) = box i i)
    (v : PairVec) (x y : I) :
    eval L v x y = gram L x x y y * v x y := by
  have z (i x : I) (e : i ≠ x) : gram L x i x i = 0 := by
    rw [← entry,h]
    simp [box,Ne.symm e]
  have q (i : I) : sum (fun j => gram L x i y j * v i j) =
      if i = x then gram L x i y y * v i y else 0 := by
    by_cases a : i = x
    · rw [ite_eq_left a,← singleton y (fun j => gram L x i y j * v i j)]
      apply sumCong
      intro j
      by_cases b : j = y
      · simp [b]
      rw [(rowZero L y j x i (z j y b)).2]
      simp [b] <;> grind
    · have k (j) := (rowZero L x i y j (z i x a)).1
      simp [k,a,sum] <;> grind
  unfold eval
  rw [sumCong q]
  exact singleton x _

def uniform : PairVec := fun _ _ => 1
def five (g : Map2) := (∀ i, g (box i i) = box i i) ∧ g uniform = signed uniform
theorem rigidity {g : Map2} (e : Kraus g) (a : five g) : g = signed := by
  obtain ⟨L,rfl⟩ := e
  funext v x y
  have c := congrFun (congrFun a.2 x) y
  rw [controlled L a.1] at c ⊢
  unfold signed uniform at *
  by_cases h : parity x = parity y <;> by_cases d : y = x <;> simp [h,d] at c ⊢ <;> grind

theorem squareTest (L : List PairVec) : 0 ≤ witness (eval L) := by
  unfold witness
  simp only [entry]
  induction L with
  | nil => simp [gram] <;> grind
  | cons A L ih =>
    have u : 0 ≤ (A 0 2 + A 2 0)*(A 0 2 + A 2 0) := sq _
    simp only [gram]
    grind

def branch (s : Fin 2) (x i : I) : Rat :=
  if x = i ∧ parity x = s then (if x.val < 2 then 1 else -1) else 0

theorem realizes : Kraus signed := by
  let L := [branch 0,branch 1]
  have basis (x i y j : I) : gram L x i y j =
      if i = x then (if j = y then signed uniform x y else 0) else 0 := by
    by_cases u : i = x
    · subst i
      by_cases w : j = y
      · subst j
        rcases cases4 x with b|b|b|b <;> rcases cases4 y with c|c|c|c <;>
          subst x <;> subst y <;> simp [gram,L,branch,parity,Fin.ofNat,signed,uniform] <;> grind
      · simp [gram,L,branch,w,Ne.symm w] <;> grind
    · simp [gram,L,branch,u,Ne.symm u] <;> grind
  refine ⟨L,?_⟩
  funext v x y
  have m (i) : sum (fun j => gram L x i y j * v i j) =
      if i = x then signed uniform x y * v i y else 0 := by
    by_cases k : i = x
    · rw [ite_eq_left k,← singleton y (fun j => signed uniform x y * v i j)]
      apply sumCong
      intro j
      rw [basis]
      split <;> (try split) <;> grind
    · simp [basis,k,sum] <;> grind
  unfold eval
  rw [sumCong m,singleton x (fun i => signed uniform x y * v i y)]
  simp only [signed,uniform]
  split <;> (try split) <;> grind
end Duality
#print axioms Duality.singleton
#print axioms Duality.entry
#print axioms Duality.nonnegative
#print axioms Duality.rowZero
#print axioms Duality.controlled
#print axioms Duality.rigidity
#print axioms Duality.squareTest
#print axioms Duality.realizes
#print axioms Duality.sq
