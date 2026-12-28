import ForceDictionary
namespace ObeliskBridge
open ObeliskDictionary

/-- xor-fold, the shape of `profileAt` and `pairD` -/
def xs {α : Type} (l : List α) (g : α → Bool) : Bool := l.foldl (fun acc i => xor acc (g i)) false

theorem foldl_xor {α : Type} (l : List α) (g : α → Bool) (b : Bool) :
    l.foldl (fun acc i => xor acc (g i)) b = xor b (xs l g) := by
  induction l generalizing b with
  | nil => simp [xs]
  | cons a t ih =>
    simp only [xs, List.foldl_cons, Bool.false_xor]
    rw [ih, ih (g a)]; cases b <;> simp

theorem xs_nil {α : Type} (g : α → Bool) : xs [] g = false := rfl
theorem xs_cons {α : Type} (a : α) (t : List α) (g : α → Bool) : xs (a :: t) g = xor (g a) (xs t g) := by
  simp only [xs, List.foldl_cons, Bool.false_xor]; exact foldl_xor t g (g a)

theorem xs_xor {α : Type} (l : List α) (g h : α → Bool) : xs l (fun i => xor (g i) (h i)) = xor (xs l g) (xs l h) := by
  induction l with
  | nil => rfl
  | cons a t ih => rw [xs_cons, xs_cons, xs_cons, ih]; cases g a <;> cases h a <;> cases xs t g <;> cases xs t h <;> rfl

theorem xs_and_left {α : Type} (l : List α) (c : Bool) (g : α → Bool) : xs l (fun i => c && g i) = (c && xs l g) := by
  induction l with
  | nil => cases c <;> rfl
  | cons a t ih => rw [xs_cons, xs_cons, ih]; cases c <;> simp

theorem xs_and_right {α : Type} (l : List α) (c : Bool) (g : α → Bool) : xs l (fun i => g i && c) = (xs l g && c) := by
  have := xs_and_left l c g
  simp only [Bool.and_comm] at this ⊢; exact this

theorem xs_congr {α : Type} (l : List α) (g h : α → Bool) (hg : ∀ i, g i = h i) : xs l g = xs l h := by
  have : g = h := funext hg
  rw [this]

theorem xs_swap {α β : Type} (l : List α) (m : List β) (F : β → α → Bool) :
    xs l (fun j => xs m (fun i => F i j)) = xs m (fun i => xs l (fun j => F i j)) := by
  induction l with
  | nil => simp only [xs_nil]; induction m with
    | nil => rfl
    | cons b t ih => rw [xs_cons, ← ih]; rfl
  | cons a t ih =>
    rw [xs_cons, ih]
    rw [show (fun i => xs (a :: t) (fun j => F i j)) = (fun i => xor (F i a) (xs t (fun j => F i j))) from
      funext fun i => xs_cons a t _]
    rw [xs_xor]

theorem xs_symm_diag {α : Type} (l : List α) (F : α → α → Bool) (hF : ∀ i j, F i j = F j i) :
    xs l (fun j => xs l (fun i => F i j)) = xs l (fun i => F i i) := by
  induction l with
  | nil => rfl
  | cons a t ih =>
    rw [xs_cons, xs_cons, xs_cons]
    rw [show (fun j => xs (a :: t) (fun i => F i j)) = (fun j => xor (F a j) (xs t (fun i => F i j))) from
      funext fun j => xs_cons a t _]
    rw [xs_xor, ih]
    have hs : xs t (fun i => F i a) = xs t (fun j => F a j) := xs_congr t _ _ (fun i => hF i a)
    rw [hs]
    cases F a a <;> cases xs t (fun j => F a j) <;> cases xs t (fun i => F i i) <;> rfl

variable {n : Nat} (D : Fin n → Fin n → Bool)

theorem profileAt_eq (u : Fin n → Bool) (j : Fin n) : profileAt D u j = xs (List.finRange n) (fun i => u i && D i j) := rfl
theorem pairD_eq (u v : Fin n → Bool) : pairD D u v = xs (List.finRange n) (fun j => profileAt D u j && v j) := rfl

/-- the comparison is bilinear (left, with a scalar) -/
theorem pairD_comb_left (u w v : Fin n → Bool) (c : Bool) :
    pairD D (fun i => xor (u i) (c && w i)) v = xor (pairD D u v) (c && pairD D w v) := by
  have hp : ∀ j, profileAt D (fun i => xor (u i) (c && w i)) j = xor (profileAt D u j) (c && profileAt D w j) := by
    intro j
    rw [profileAt_eq, profileAt_eq, profileAt_eq, ← xs_and_left, ← xs_xor]
    apply xs_congr; intro i; cases u i <;> cases c <;> cases w i <;> cases D i j <;> rfl
  rw [pairD_eq, pairD_eq, pairD_eq, ← xs_and_left, ← xs_xor]
  apply xs_congr; intro j; rw [hp]
  cases profileAt D u j <;> cases c <;> cases profileAt D w j <;> cases v j <;> rfl

/-- the comparison is bilinear (right, with a scalar) -/
theorem pairD_comb_right (u v w : Fin n → Bool) (c : Bool) :
    pairD D u (fun j => xor (v j) (c && w j)) = xor (pairD D u v) (c && pairD D u w) := by
  rw [pairD_eq, pairD_eq, pairD_eq, ← xs_and_left, ← xs_xor]
  apply xs_congr; intro j
  cases profileAt D u j <;> cases c <;> cases v j <;> cases w j <;> rfl

theorem pairD_double (u v : Fin n → Bool) :
    pairD D u v = xs (List.finRange n) (fun j => xs (List.finRange n) (fun i => u i && D i j && v j)) := by
  rw [pairD_eq]; apply xs_congr; intro j; rw [profileAt_eq, ← xs_and_right]

/-- the comparison is symmetric when D is -/
theorem pairD_symm (hD : ∀ i j, D i j = D j i) (u v : Fin n → Bool) : pairD D u v = pairD D v u := by
  rw [pairD_double, pairD_double, xs_swap]
  apply xs_congr; intro i; apply xs_congr; intro j
  rw [hD i j]; cases u i <;> cases D j i <;> cases v j <;> rfl

/-- the comparison is silent on the diagonal when D is symmetric with silent diagonal -/
theorem pairD_self (hD : ∀ i j, D i j = D j i) (hdiag : ∀ i, D i i = false) (u : Fin n → Bool) :
    pairD D u u = false := by
  rw [pairD_double, xs_symm_diag]
  · have : ∀ i, (u i && D i i && u i) = false := fun i => by rw [hdiag]; cases u i <;> rfl
    rw [xs_congr _ _ _ this]
    induction (List.finRange n) with
    | nil => rfl
    | cons a t ih => rw [xs_cons, ih]; rfl
  · intro i j; rw [hD i j]; cases u i <;> cases D j i <;> cases u j <;> rfl
end ObeliskBridge
