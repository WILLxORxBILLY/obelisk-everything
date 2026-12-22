import Mathlib.Algebra.Group.Torsion
import Mathlib.Tactic.Abel
import Mathlib.Data.ZMod.Basic

/-! Signed records with singleton and pair interactions. We allow arbitrary
sets of records and any abelian group of readings, including torsion. All
input lists are finite. There is no division or choice of scalar field.
-/

namespace Forcing.Bridges.Interactions

variable {A G : Type*} [AddCommGroup G]

def row (k : A → A → G) (x : A) : List A → G
  | [] => 0
  | y :: ys => k x y + row k x ys

/-- Sum over all ordered positions, with the diagonal included when xs = ys. -/
def cross (k : A → A → G) : List A → List A → G
  | [], _ => 0
  | x :: xs, ys => row k x ys + cross k xs ys

/-- Each pair of distinct positions occurs exactly once. Labels may repeat. -/
def terms (f : A → G) (k : A → A → G) : List A → G
  | [] => 0
  | x :: xs => f x + row k x xs + terms f k xs

/-- The constant offset is recovered at the empty input. -/
def reading (c : G) (f : A → G) (k : A → A → G) (xs : List A) : G := c + terms f k xs

variable {f : A → G} {k : A → A → G} {R : A → A} {c : G}

def Sym (k : A → A → G) := ∀ x y, k x y = k y x

theorem row_perm {xs ys : List A} (p : xs.Perm ys) (x : A) :
    row k x xs = row k x ys := by
  induction p with
  | nil => rfl
  | cons _ _ ih => simp only [row,ih]
  | swap => simp only [row]; abel
  | trans _ _ h g => exact h.trans g

theorem unordered (s : Sym k) {xs ys : List A} (p : xs.Perm ys) :
    reading c f k xs = reading c f k ys := by
  unfold reading
  apply congrArg (c + ·)
  induction p with
  | nil => rfl
  | cons x p ih => simp only [terms,row_perm p x,ih]
  | swap x y => simp only [terms,row,s x y]; abel
  | trans _ _ h g => exact h.trans g

theorem row_append (x : A) (xs ys : List A) :
    row k x (xs ++ ys) = row k x xs + row k x ys := by
  induction xs with
  | nil => simp [row]
  | cons _ _ ih => simp only [List.cons_append,row,ih,add_assoc]

theorem append (xs ys : List A) :
    terms f k (xs ++ ys) = terms f k xs + terms f k ys + cross k xs ys := by
  induction xs with
  | nil => simp [terms,cross]
  | cons _ _ ih =>
    simp only [List.cons_append,terms,cross,row_append,ih]
    abel

theorem cross_cons (s : Sym k) (xs ys : List A) (y : A) :
    cross k xs (y::ys) = row k y xs + cross k xs ys := by
  induction xs with
  | nil => simp [cross,row]
  | cons x _ ih =>
    simp only [cross,row,ih,s x y]
    abel

/-- Full context assumptions. Arbitrary positions reduce to the two at the
front by permutation invariance. -/
structure Valid (R : A → A) (w : List A → G) : Prop where
  cancel : ∀ x xs, w (x::R x::xs) = w xs
  reverse : ∀ xs, w (xs.map R) = w xs

/-- Tests require no more than one spectator. -/
structure Local (R : A → A) (w : List A → G) : Prop where
  pair : ∀ x, w [x,R x] = w []
  triple : ∀ x y, w [x,R x,y] = w [y]
  single : ∀ x, w [R x] = w [x]

structure Coefficients (R : A → A) (f : A → G) (k : A → A → G) : Prop where
  odd : ∀ x y, k (R x) y = - k x y
  even : ∀ x, f (R x) = f x
  diag : ∀ x, k x x = f x + f x

theorem Valid.local (h : Valid R (reading c f k)) : Local R (reading c f k) :=
  ⟨fun x => h.cancel x [],fun x y => h.cancel x [y],fun x => h.reverse [x]⟩

theorem Local.coefficients (h : Local R (reading c f k)) (s : Sym k) :
    Coefficients R f k := by
  have u (x : A) : f x + k x (R x) + f (R x) = 0 := by
    simpa only [terms,row,add_zero] using add_left_cancel (h.pair x)
  have e (x : A) : f (R x) = f x := by
    simpa only [reading,terms,row,add_zero,add_right_inj] using h.single x
  have odd (x y : A) : k (R x) y = - k x y := by
    have t := h.triple x y
    simp only [reading,terms,row,add_zero] at t
    apply add_eq_zero_iff_eq_neg.mp
    calc
      _ = (c + (f x + (k x (R x) + k x y) + (f (R x) + k (R x) y + f y))) -
          (c + f y) - (f x + k x (R x) + f (R x)) := by abel
      _ = 0 := by rw [t,u,sub_self,sub_zero]
  refine ⟨odd,e,fun x => ?_⟩
  have t := u x
  rw [s x (R x),odd,e] at t
  exact (sub_eq_zero.mp (show f x + f x - k x x = 0 by
    calc
      _ = f x + -k x x + f x := by abel
      _ = 0 := t)).symm

theorem Coefficients.row_odd (h : Coefficients R f k) (x : A) (ys : List A) :
    row k (R x) ys = -row k x ys := by
  induction ys with
  | nil => simp [row]
  | cons _ _ ih => simp only [row,h.odd,ih]; abel

theorem Coefficients.row_map (h : Coefficients R f k) (s : Sym k) (x : A) (ys : List A) :
    row k x (ys.map R) = -row k x ys := by
  induction ys with
  | nil => simp [row]
  | cons y _ ih =>
    simp only [List.map_cons,row,ih]
    rw [s x (R y),h.odd,s y x]
    abel

theorem Coefficients.cross_map (h : Coefficients R f k) (s : Sym k) (xs ys : List A) :
    cross k xs (ys.map R) = -cross k xs ys := by
  induction xs with
  | nil => simp [cross]
  | cons _ _ ih => simp only [cross,h.row_map s,ih]; abel

theorem Coefficients.map (h : Coefficients R f k) (s : Sym k) (xs : List A) :
    terms f k (xs.map R) = terms f k xs := by
  induction xs with
  | nil => rfl
  | cons _ _ ih =>
    simp only [List.map_cons,terms,h.even,h.row_odd,h.row_map s,neg_neg,ih]

theorem Coefficients.valid (h : Coefficients R f k) (s : Sym k) :
    Valid R (reading c f k) := by
  constructor
  · intro x xs
    simp only [reading,terms,row]
    rw [s x (R x),h.odd,h.diag,h.even,h.row_odd]
    abel
  · intro xs
    exact congrArg (c + ·) (h.map s xs)

theorem local_iff (s : Sym k) :
    Local R (reading c f k) ↔ Valid R (reading c f k) :=
  ⟨fun h => (h.coefficients s).valid s, Valid.local⟩

theorem coeff_iff (s : Sym k) :
    Valid R (reading c f k) ↔ Coefficients R f k :=
  ⟨fun h => h.local.coefficients s,fun h => h.valid s⟩

/-- Pooling follows from the finite local tests over any abelian output
group, without cancellation of repeated copies of an output. -/
theorem pooling (s : Sym k) (a : Local R (reading c f k)) (xs ys : List A) :
    reading c f k (xs ++ ys) + reading c f k (xs ++ ys.map R) =
    (reading c f k xs + reading c f k xs) + (reading c f k ys + reading c f k ys) - (c+c) := by
  have h := a.coefficients s
  simp only [reading,append,h.cross_map s,h.map s]
  abel

/-- The entire ordered-pair sum, including the diagonal, is twice the
reading above baseline. No division is needed to state the identity. -/
theorem ordered (s : Sym k) (a : Local R (reading c f k)) (xs : List A) :
    (reading c f k xs - c) + (reading c f k xs - c) = cross k xs xs := by
  simp only [reading,add_sub_cancel_left]
  induction xs with
  | nil => simp [terms,cross]
  | cons x xs ih =>
    rw [cross,cross_cons s, row,(a.coefficients s).diag,← ih,terms]
    abel

theorem recover_single (x : A) : reading c f k [x] - reading c f k [] = f x := by
  simp [reading,terms,row]

theorem recover_pair (x y : A) :
    reading c f k [x,y] + reading c f k [] - (reading c f k [x] + reading c f k [y]) =
      k x y := by
  simp only [reading,terms,row]
  abel

theorem unique {d : G} {g : A → G} {p : A → A → G}
    (h : reading c f k = reading d g p) : c = d ∧ f = g ∧ k = p := by
  refine ⟨by simpa only [reading,terms,add_zero] using congrFun h [],?_,?_⟩
  · funext x
    rw [← recover_single (c:=c) (f:=f) (k:=k) x,h,recover_single]
  · funext x y
    rw [← recover_pair (c:=c) (f:=f) (k:=k) x y,h,recover_pair]

theorem singleton_only (cancel : Function.Injective (fun a : G => a+a))
    (a : Local R (reading c f (fun _ _ => 0))) (xs : List A) :
    reading c f (fun _ _ => 0) xs = c := by
  have t := ordered (fun _ _ => rfl) a xs
  have all (ys : List A) : cross (fun _ _ => (0:G)) ys ys = 0 := by
    have p (x : A) (zs : List A) : row (fun _ _ => (0:G)) x zs = 0 := by
      induction zs with
      | nil => rfl
      | cons _ _ ih => rw [row,ih,add_zero]
    suffices q : ∀ zs, cross (fun _ _ => (0:G)) zs ys = 0 from q ys
    intro zs
    induction zs with
    | nil => rfl
    | cons _ _ ih => rw [cross,p,ih,add_zero]
  apply sub_eq_zero.mp
  apply cancel
  exact t.trans ((all xs).trans (add_zero _).symm)


/-- With a reversible nonempty pair, the quadratic case is genuinely
attainable on any set. A single orbit can carry all the variation. -/
theorem pair_suffices (inv : Function.Involutive R) {a : A} (free : R a ≠ a) :
    ∃ (p : A → ℤ) (b : A → A → ℤ), Sym b ∧ Valid R (reading 0 p b) ∧
      reading 0 p b [a] ≠ reading 0 p b [] := by
  classical
  let s (x : A) : ℤ := (if x = a then 1 else 0) - (if R x = a then 1 else 0)
  have neg (x : A) : s (R x) = -s x := by simp only [s,inv x,neg_sub]
  let p (x : A) := s x * s x
  let b (x y : A) := s x * s y + s x * s y
  have sym : Sym b := fun x y => by simp only [b,mul_comm (s x) (s y)]
  have coeff : Coefficients R p b := by
    refine ⟨fun x y => ?_,fun x => ?_,fun _ => rfl⟩
    · simp only [b,neg,neg_mul,neg_add]
    · simp only [p,neg,neg_mul,mul_neg,neg_neg]
  refine ⟨p,b,sym,coeff.valid sym,?_⟩
  simp [reading,terms,row,p,s,free]

/-- The three displayed local conditions are independent in the class of
singleton and unordered pair sums. One reversal orbit suffices to check
each deletion. -/
theorem irredundant :
    (∃ (p : Bool → ℤ) (b : Bool → Bool → ℤ), Sym b ∧
      (∀ x, reading 0 p b [!x] = reading 0 p b [x]) ∧
      (∀ x y, reading 0 p b [x,!x,y] = reading 0 p b [y]) ∧
      reading 0 p b [false,true] ≠ reading 0 p b []) ∧
    (∃ (p : Bool → ℤ) (b : Bool → Bool → ℤ), Sym b ∧
      (∀ x, reading 0 p b [!x] = reading 0 p b [x]) ∧
      (∀ x, reading 0 p b [x,!x] = reading 0 p b []) ∧
      reading 0 p b [false,true,false] ≠ reading 0 p b [false]) ∧
    (∃ (p : Bool → ℤ) (b : Bool → Bool → ℤ), Sym b ∧
      (∀ x, reading 0 p b [x,!x] = reading 0 p b []) ∧
      (∀ x y, reading 0 p b [x,!x,y] = reading 0 p b [y]) ∧
      reading 0 p b [false] ≠ reading 0 p b [true]) := by
  refine ⟨⟨fun _ => 3,fun _ _ => -2,fun _ _ => rfl,?_⟩,
    ⟨fun _ => 1,fun _ _ => -2,fun _ _ => rfl,?_⟩,
    ⟨fun t => if t then 1 else -1,fun _ _ => 0,fun _ _ => rfl,?_⟩⟩ <;> decide

/-- If equal doubled readings do not imply equal readings, a singleton
response survives even with full cancellation and reversal. -/
theorem parity :
    let w := reading (0 : ZMod 2) (fun _ : Bool => 1) (fun _ _ => 0)
    Valid Bool.not w ∧ w [false] ≠ w [] := by
  refine ⟨(local_iff (fun _ _ => rfl)).mp ⟨?_,?_,?_⟩,?_⟩ <;> decide

end Forcing.Bridges.Interactions
#print axioms Forcing.Bridges.Interactions.unordered
#print axioms Forcing.Bridges.Interactions.local_iff
#print axioms Forcing.Bridges.Interactions.coeff_iff
#print axioms Forcing.Bridges.Interactions.pooling
#print axioms Forcing.Bridges.Interactions.ordered
#print axioms Forcing.Bridges.Interactions.unique
#print axioms Forcing.Bridges.Interactions.singleton_only
#print axioms Forcing.Bridges.Interactions.pair_suffices
#print axioms Forcing.Bridges.Interactions.irredundant
#print axioms Forcing.Bridges.Interactions.parity
