import Init
namespace Replace.Pack
set_option autoImplicit false
variable {A K : Type}
def count (f : A → Int) : List A → Int
  | [] => 0
  | x :: xs => f x + count f xs

theorem invariant (f : A → Int) {xs ys} (h : List.Perm xs ys) :
    count f xs = count f ys := by
  induction h with
  | nil => rfl
  | cons a _ ih => simp only [count,ih]
  | swap => simp only [count]; omega
  | trans _ _ ih ig => exact ih.trans ig

def Balanced (xs : List A) (f : A → Int) :=
  ∃ t : A → A, (xs.map t).Perm xs ∧ ∀ a ∈ xs, f (t a) = - f a

theorem cancel (xs : List A) (f : A → Int) (h : Balanced xs f) : count f xs = 0 := by
  obtain ⟨t,p,neg⟩ := h
  have e := invariant f p
  suffices count f (xs.map t) = -count f xs by omega
  clear e p
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    have u := neg a (by simp)
    have v := ih (fun x hx => neg x (by simp [hx]))
    simp only [List.map_cons,count]
    omega

theorem ones (xs : List A) (f : A → Int) (h : ∀ a ∈ xs, f a = 1) :
    count f xs = xs.length := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    have u := h a (by simp)
    have v := ih (fun x hx => h x (by simp [hx]))
    simp only [count,List.length_cons,Int.natCast_add,Int.natCast_one]
    omega

theorem swap (xs : List A) (ks : List K) (f : A → K → Int) :
    count (fun x => count (f x) ks) xs =
    count (fun k => count (fun x => f x k) xs) ks := by
  induction xs with
  | nil =>
    induction ks with
    | nil => rfl
    | cons k ks ih => simp only [count] at *; omega
  | cons a xs ih =>
    rw [count,ih]
    clear ih
    induction ks with
    | nil => rfl
    | cons k ks ih =>
      simp only [count] at *
      omega

/-- Rows are characters on the kernel at the seed's projected basepoint.
    Column zero is trivial. All other columns cancel over the whole base. -/
theorem bound (xs : List A) (z : K) (ks : List K) (f : A → K → Int)
    (keep : A → Bool)
    (zero : ∀ a ∈ xs, f a z = 1)
    (col : ∀ k ∈ ks, Balanced xs (fun a => f a k))
    (row : ∀ a ∈ xs, (∀ k ∈ z::ks, f a k = 1) ∨ Balanced (z::ks) (f a))
    (ok : ∀ a ∈ xs, keep a = true → ∀ k ∈ z::ks, f a k = 1) :
    (xs.filter keep).length * (z::ks).length ≤ xs.length := by
  let L := z::ks
  have a : count (fun x => count (f x) L) xs = xs.length := by
    rw [swap]
    unfold L
    rw [count,ones xs _ zero]
    suffices count (fun k => count (fun x => f x k) xs) ks = 0 by omega
    clear ok row L
    induction ks with
    | nil => rfl
    | cons k ks ih =>
      rw [count,cancel xs _ (col k (by simp)), ih (fun i hi => col i (by simp [hi]))]
      rfl
  suffices ((xs.filter keep).length : Int) * (L.length : Int) ≤
      count (fun x => count (f x) L) xs by
    rw [a,← Int.natCast_mul] at this
    exact Int.ofNat_le.mp this
  clear a zero col
  induction xs with
  | nil => simp [count]
  | cons x xs ih =>
    have lo := ih (fun y hy => row y (by simp [hy])) (fun y hy => ok y (by simp [hy]))
    rw [count,List.filter_cons]
    cases e : keep x
    · have hx : 0 ≤ count (f x) L := by
        rcases row x (by simp) with h|h
        · rw [ones _ _ h]; omega
        · rw [cancel _ _ h]; omega
      simp only [Bool.false_eq_true, ↓reduceIte]
      omega
    · have hx := ones L (f x) (ok x (by simp) e)
      simp only [↓reduceIte,List.length_cons,Int.natCast_add,Int.natCast_one,Int.add_mul,
        Int.one_mul]
      omega

theorem leaf {b s w k n : Nat} (free : 2*b+1 ≤ k+s+w)
    (base : 2^k ≤ n) (area : n * 2^k ≤ 2^(2*b)) :
    b+1 ≤ s+w ∧ n ≤ 2^(s+w-1) := by
  have kk := Nat.le_trans (Nat.mul_le_mul_right _ base) area
  rw [← Nat.pow_add] at kk
  have h : k ≤ b := by
    apply Decidable.byContradiction; intro ht
    exact Nat.not_lt_of_le kk (Nat.pow_lt_pow_right (by decide) (by omega))
  constructor
  · omega
  apply Nat.le_of_mul_le_mul_right (c:=2^k) _ (by exact Nat.pow_pos (by decide))
  rw [← Nat.pow_add]
  exact Nat.le_trans area (Nat.pow_le_pow_right (by decide) (by omega))

#print axioms invariant
#print axioms cancel
#print axioms ones
#print axioms swap
#print axioms bound
#print axioms leaf
end Replace.Pack
