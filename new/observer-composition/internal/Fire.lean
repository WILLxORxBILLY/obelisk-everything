import Std
namespace Fire
set_option autoImplicit false
variable {I X Y : Type}
def run (f : I → X → X) (x : X) : List I → X
  | [] => x
  | i::is => run f (f i x) is
theorem together (f : I → X → X) (x : X) (u v : List I) :
    run f x (u ++ v) = run f (run f x u) v := by
  induction u generalizing x with
  | nil => rfl
  | cons _ _ ih => exact ih _
theorem undo (f : I → X → X) (h : ∀ i x, f i (f i x) = x)
    (x : X) (u : List I) : run f (run f x u) u.reverse = x := by
  induction u generalizing x with
  | nil => rfl
  | cons a l ih =>
    rw [List.reverse_cons, together]
    change f a (run f (run f (f a x) l) l.reverse) = x
    rw [ih,h]

def periods (u : List I) : Nat → List I
  | 0 => []
  | n+1 => (u ++ u.reverse) ++ periods u n

theorem returnAll (f : I → X → X) (h : ∀ i x, f i (f i x) = x)
    (x : X) (u : List I) (n : Nat) : run f x (periods u n) = x := by
  induction n with
  | zero => rfl
  | succ n ih => rw [periods,together,together,undo f h,ih]

-- Every block contains every bank member. At every block boundary the read is initial.
theorem fairCounter (f : I → X → X) (h : ∀ i x, f i (f i x) = x)
    (x : X) (u : List I) (view : X → Y) (y : Y) (init : view x ≠ y)
    (full : ∀ i, i ∈ u) (k : Nat) :
    (∀ i, i ∈ (u ++ u.reverse)) ∧
    ∃ n, n > k ∧ view (run f x (periods u n)) ≠ y := by
  exact ⟨fun i => List.mem_append_left _ (full i), k+1, Nat.lt_succ_self k,
    by rw [returnAll f h]; exact init⟩

-- No assumptions about a scheduler enter this identity.
theorem commute (f : I → X → X) (x : X) (u v : List I) (a b : I)
    (c : ∀ z, f a (f b z) = f b (f a z)) :
    run f x (u ++ a::b::v) = run f x (u ++ b::a::v) := by
  rw [together,together]
  simp only [run,c]

-- A reversible autonomous period with a repeated state cannot stabilize to a new answer.
def it (g : X → X) (x : X) : Nat → X
  | 0 => x
  | n+1 => g (it g x n)

theorem slide (g : X → X) (x : X) (j k : Nat) :
    it g x (j+k) = it g (it g x j) k := by
  induction k with
  | zero => rfl
  | succ k ih => rw [Nat.add_succ,it,ih,it]

theorem cycle (g : X → X) (x : X) (p : Nat) (h : it g x p = x)
    (n : Nat) : it g x (p*n) = x := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Nat.mul_succ,slide,ih,h]

theorem inherited (g : X → X) (x : X) (view : X → Y) (y : Y)
    (inj : ∀ a b, g a = g b → a = b)
    (p : Nat) (pos : 0 < p) (k : Nat) (rep : it g x (p+k) = it g x k)
    (eventual : ∃ m, ∀ j, j ≥ m → view (it g x j) = y) : view x = y := by
  have back : ∀ t, it g x (p+t) = it g x t → it g x p = x := by
    intro t
    induction t with
    | zero => intro w; exact w
    | succ t ih => intro w; exact ih (inj _ _ w)
  obtain ⟨m,h⟩ := eventual
  have lim := h (p*m) (Nat.le_mul_of_pos_left m pos)
  rwa [cycle g x p (back k rep)] at lim
#print axioms undo
#print axioms fairCounter
#print axioms commute
#print axioms inherited
end Fire
