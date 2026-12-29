import TwoIsForced

/-!
A single carrying transposition that fixes the third fibre pointwise.
For order-distinguishing products all outside periods are multiples
of four. An injective such map forces every finite outside fibre even.
-/
namespace Period
open TwoIsForced
set_option autoImplicit false

def flip (i j : M) := if j = i then j else third j i

theorem twice (i j : M) : flip i (flip i j) = j := by
  cases i <;> cases j <;> rfl

theorem moves (i j : M) (h : j ≠ i) : j ≠ flip i j ∧ third j (flip i j) = i := by
  revert h
  cases i <;> cases j <;> decide

theorem symmetric (i j : M) : third i j = third j i := by
  cases i <;> cases j <;> rfl

def Order (R : Reading) : Prop :=
  ∀ x y, R.m x ≠ R.m y → R.op x y ≠ R.op y x

def Carries (R : Reading) (T : R.S → R.S) : Prop :=
  ∀ x y, R.m x ≠ R.m y → T (R.op x y) = R.op (T x) (T y)

structure Lift (R : Reading) (i : M) (T : R.S → R.S) : Prop where
  acts : ∀ x, R.m (T x) = flip i (R.m x)
  fixes : ∀ x, R.m x = i → T x = x
  carries : Carries R T

variable {R : Reading} {i : M} {T : R.S → R.S}

theorem right (c : R.S) (h : Carries R (R.turn c)) : Lift R (R.m c) (R.turn c) := by
  refine ⟨?_,?_,h⟩
  · intro x
    unfold Reading.turn flip
    split
    · rfl
    · exact R.m_op _ _ (by assumption)
  · intro x e
    simp [Reading.turn,e]

theorem left (c : R.S) (h : Carries R (R.turnFirst c)) :
    Lift R (R.m c) (R.turnFirst c) := by
  refine ⟨?_,?_,h⟩
  · intro x
    unfold Reading.turnFirst flip
    split
    · rfl
    · rename_i ne
      rw [R.m_op _ _ (Ne.symm ne),symmetric]
  · intro x e
    simp [Reading.turnFirst,e]

def power {S : Type} (g : S → S) : Nat → S → S
  | 0,x => x
  | n+1,x => g (power g n x)

theorem add {S : Type} (g : S → S) (m n : Nat) (x : S) :
    power g (m+n) x = power g n (power g m x) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Nat.add_succ,power,ih]; rfl

namespace Lift
variable (h : Lift R i T)
include h

theorem means (n : Nat) (x : R.S) :
    R.m (power T n x) = if n % 2 = 0 then R.m x else flip i (R.m x) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [power,h.acts,ih]
    by_cases e : n % 2 = 0
    · rw [if_pos e,if_neg (by omega)]
    · rw [if_neg e,twice,if_pos (by omega)]

theorem preserved (n : Nat) (x y : R.S) (ne : R.m x ≠ R.m y) :
    R.m (power T n x) ≠ R.m (power T n y) := by
  rw [h.means,h.means]
  split
  · exact ne
  · intro e
    exact ne (by rw [← twice i (R.m x),e,twice])

theorem products (n : Nat) (x y : R.S) (ne : R.m x ≠ R.m y) :
    power T n (R.op x y) = R.op (power T n x) (power T n y) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [power,ih,h.carries _ _ (h.preserved _ _ _ ne)]; rfl

/-- No injectivity, generation or finiteness is needed for the period bound. -/
theorem period (o : Order R) (x : R.S) (active : R.m x ≠ i)
    (n : Nat) (back : power T n x = x) : 4 ∣ n := by
  have even : n % 2 = 0 := by
    apply Classical.byContradiction
    intro bad
    have a := h.means n x
    rw [back,if_neg bad] at a
    exact (moves i _ active).1 a
  let k := n / 2
  have split : k + k = n := by omega
  have hold : k % 2 = 0 := by
    apply Classical.byContradiction
    intro odd
    let y := power T k x
    have my : R.m y = flip i (R.m x) := (h.means k x).trans (if_neg odd)
    have ne : R.m x ≠ R.m y := my.symm ▸ (moves i _ active).1
    have e : power T k y = x := by unfold y; rw [← add,split,back]
    have prod : R.m (R.op x y) = i := by
      rw [R.m_op x y ne,my]
      exact (moves i _ active).2
    have fixed (m : Nat) : power T m (R.op x y) = R.op x y := by
      induction m with
      | zero => rfl
      | succ m ih => rw [power,ih,h.fixes _ prod]
    have eq := (fixed k).symm.trans (h.products k x y ne)
    rw [e] at eq
    exact o x y ne eq
  omega

end Lift

/-! A finite counting argument independent of cycle decomposition. -/
section Counting
variable {S : Type}

private theorem perm {xs ys : List S} (nd : xs.Nodup) (sub : ∀ x ∈ xs, x ∈ ys)
    (len : xs.length = ys.length) : xs.Perm ys := by
  letI := Classical.typeDecidableEq S
  induction xs generalizing ys with
  | nil =>
    have e : ys = [] := List.length_eq_zero.mp len.symm
    rw [e]
  | cons x xs ih =>
    have m := sub x (by simp)
    obtain ⟨nx,nd⟩ := List.nodup_cons.mp nd
    apply List.Perm.trans _ (List.perm_cons_erase m).symm
    apply List.Perm.cons
    apply ih nd
    · intro y hy
      have ne : y ≠ x := by intro e; exact nx (e ▸ hy)
      exact (List.mem_erase_of_ne ne).mpr (sub _ (List.mem_cons.mpr (.inr hy)))
    · rw [List.length_erase_of_mem m,← len]; rfl

private theorem reindex (xs : List S) (nd : xs.Nodup)
    (d : S → S) (inj : ∀ x y, d x = d y → x = y)
    (closed : ∀ x ∈ xs, d x ∈ xs) : (xs.map d).Perm xs := by
  apply perm _ _ (List.length_map _ _)
  · clear closed
    induction xs with
    | nil => exact List.nodup_nil
    | cons x xs ih =>
      obtain ⟨nx,nd⟩ := List.nodup_cons.mp nd
      refine List.nodup_cons.mpr ⟨?_,ih nd⟩
      intro m
      obtain ⟨y,hy,e⟩ := List.mem_map.mp m
      exact nx (inj y x e ▸ hy)
  · intro y hy
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hy
    exact closed x hx

private def sum (xs : List S) (f : S → Nat) := xs.foldr (fun x r => f x + r) 0

private theorem sum_perm {xs ys : List S} (p : xs.Perm ys) (f : S → Nat) :
    sum xs f = sum ys f := by
  induction p with
  | nil => rfl
  | cons a _ ih => exact congrArg (fun n => f a + n) ih
  | swap a b xs => exact Nat.add_left_comm _ _ _
  | trans _ _ ih jh => exact ih.trans jh

private theorem sum_congr {xs : List S} {f g : S → Nat} (h : ∀ x ∈ xs, f x = g x) :
    sum xs f = sum xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    change f x + sum xs f = g x + sum xs g
    rw [h x (by simp),ih (fun y m => h y (List.mem_cons.mpr (.inr m)))]

private theorem sum_add (xs : List S) (f g : S → Nat) :
    sum xs (fun x => f x + g x) = sum xs f + sum xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    change f x + g x + sum xs _ = f x + sum xs f + (g x + sum xs g)
    rw [ih]
    omega

private theorem sum_constant (xs : List S) (a : Nat) :
    sum xs (fun _ => a) = xs.length * a := by
  induction xs with
  | nil => simp [sum]
  | cons x xs ih =>
    change a + sum xs _ = (xs.length + 1) * a
    rw [ih,Nat.succ_mul,Nat.add_comm]

private theorem transpose (xs ys : List S) (f : S → S → Nat) :
    sum xs (fun x => sum ys (f x)) = sum ys (fun y => sum xs (fun x => f x y)) := by
  induction xs with
  | nil => exact (by simp [sum_constant] : 0 = sum ys (fun _ => 0))
  | cons x xs ih =>
    change sum ys (f x) + sum xs _ =
      sum ys (fun y => f x y + sum xs (fun w => f w y))
    rw [ih,sum_add]

private theorem even_matrix (xs : List S) (d : S → S) (p : (xs.map d).Perm xs)
    (f : S → S → Nat) (h : ∀ x ∈ xs, ∀ y ∈ xs, f x y + f (d y) x = 1) :
    2 ∣ xs.length := by
  let m := sum xs (fun x => sum xs (f x))
  have same : sum xs (fun x => sum xs (fun y => f (d y) x)) = m := by
    rw [transpose xs xs (fun x y => f (d y) x)]
    have e := sum_perm p (fun z => sum xs (f z))
    unfold sum at *
    rw [List.foldr_map] at e
    exact e
  have e : m + m = xs.length * xs.length := by
    calc
      _ = sum xs (fun x => sum xs (f x)) + sum xs (fun x => sum xs (fun y => f (d y) x)) :=
        congrArg (fun n => m + n) same.symm
      _ = sum xs (fun _ => xs.length) := by
        rw [← sum_add]
        apply sum_congr
        intro x hx
        rw [← sum_add,sum_congr (h x hx),sum_constant,Nat.mul_one]
      _ = _ := sum_constant _ _
  have v := congrArg (fun k => k % 2) e
  change (m + m) % 2 = xs.length * xs.length % 2 at v
  rw [Nat.mul_mod] at v
  by_cases b : xs.length % 2 = 1
  · rw [b] at v
    omega
  omega
end Counting


private def before {S : Type} [DecidableEq S] (a b : S) : List S → Nat
  | [] => 0
  | z :: zs => if z = a then 1 else if z = b then 0 else before a b zs

private theorem first {S : Type} [DecidableEq S] (a b : S) (ne : a ≠ b)
    (zs : List S) (m : a ∈ zs) : before a b zs + before b a zs = 1 := by
  induction zs with
  | nil => contradiction
  | cons z zs ih =>
    by_cases e : z = a
    · subst z; simp [before,ne]
    by_cases f : z = b
    · subst z; simp [before,Ne.symm ne]
    have h : a ∈ zs := (List.mem_cons.mp m).resolve_left (Ne.symm e)
    simpa [before,e,f] using ih h

/-- An explicit finite fibre with no repetitions. -/
def Fibre (R : Reading) (j : M) (xs : List R.S) :=
  xs.Nodup ∧ ∀ x, x ∈ xs ↔ R.m x = j

/-- Injectivity makes the double turn a permutation of the listed
outside fibre. The actor's fibre need not be finite. -/
theorem Lift.even (h : Lift R i T) (o : Order R) (inj : ∀ x y, T x = T y → x = y)
    (j : M) (outside : j ≠ i) (xs : List R.S) (list : Fibre R j xs) :
    2 ∣ xs.length := by
  letI := Classical.typeDecidableEq R.S
  let d (x : R.S) := T (T x)
  let A (x y : R.S) := R.op x (T y)
  let B (x y : R.S) := R.op (T y) x
  let names := xs.flatMap (fun x => xs.map (A x))
  let f (x y : R.S) := before (A x y) (B x y) names
  have dj : ∀ x ∈ xs, d x ∈ xs := by
    intro x hx
    apply (list.2 _).mpr
    unfold d
    rw [h.acts,h.acts,twice]
    exact (list.2 _).mp hx
  have p := reindex xs list.1 d (fun x y e => inj x y (inj _ _ e)) dj
  apply even_matrix xs d p f
  intro x hx y hy
  have mx := (list.2 x).mp hx
  have my : R.m (T y) = flip i j := (h.acts y).trans (congrArg _ ((list.2 _).mp hy))
  have ne : R.m x ≠ R.m (T y) := by rw [mx,my]; exact (moves i j outside).1
  have me : R.m (A x y) = i := by
    unfold A
    rw [R.m_op _ _ ne,mx,my]
    exact (moves i j outside).2
  have me' : R.m (B x y) = i := by
    unfold B
    rw [R.m_op _ _ (Ne.symm ne),symmetric,mx,my]
    exact (moves i j outside).2
  have eq : A (d y) x = B x y := (h.carries _ _ (Ne.symm ne)).symm.trans (h.fixes _ me')
  have eq' : B (d y) x = A x y := (h.carries _ _ ne).symm.trans (h.fixes _ me)
  have seen : A x y ∈ names := List.mem_flatMap.mpr ⟨x,hx,List.mem_map.mpr ⟨y,hy,rfl⟩⟩
  unfold f
  rw [eq,eq']
  exact first _ _ (o x (T y) ne) names seen

/-- Dual of the framework's KeepsSecond. -/
def KeepsFirst (R : Reading) : Prop :=
  ∀ x y c, R.m x ≠ R.m c → R.m y ≠ R.m c → R.op x c = R.op y c → x = y

private theorem Lift.injective (h : Lift R i T)
    (k : ∀ x y, R.m x ≠ i → R.m y ≠ i → T x = T y → x = y) :
    ∀ x y, T x = T y → x = y := by
  intro x y eq
  have same : R.m x = R.m y := by
    have e := congrArg R.m eq
    rw [h.acts,h.acts] at e
    rw [← twice i (R.m x),e,twice]
  by_cases a : R.m x = i
  · rw [h.fixes x a,h.fixes y (same.symm.trans a)] at eq
    exact eq
  exact k x y a (fun b => a (same.trans b)) eq

theorem right_even (o : Order R) (k : KeepsFirst R) (c : R.S)
    (h : Carries R (R.turn c)) (j : M) (outside : j ≠ R.m c)
    (xs : List R.S) (list : Fibre R j xs) : 2 ∣ xs.length := by
  have t := right c h
  refine t.even o (t.injective ?_) j outside xs list
  intro x y a b eq
  rw [Reading.turn,Reading.turn,if_neg a,if_neg b] at eq
  exact k x y c a b eq

theorem left_even (o : Order R) (k : R.KeepsSecond) (c : R.S)
    (h : Carries R (R.turnFirst c)) (j : M) (outside : j ≠ R.m c)
    (xs : List R.S) (list : Fibre R j xs) : 2 ∣ xs.length := by
  have t := left c h
  refine t.even o (t.injective ?_) j outside xs list
  intro x y a b eq
  rw [Reading.turnFirst,Reading.turnFirst,if_neg a,if_neg b] at eq
  exact k c x y (Ne.symm a) (Ne.symm b) eq

#print axioms right
#print axioms left
#print axioms Lift.means
#print axioms Lift.products
#print axioms Lift.period
#print axioms Lift.even
#print axioms right_even
#print axioms left_even
end Period
