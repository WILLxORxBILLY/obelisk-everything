import Std
namespace Service
variable {A : Type}

def splice (f : A → A) (x y : A) [DecidableEq A] (i : A) :=
  if i = x then f y else if i = y then f x else f i

-- A traversal follows the destinations stored at its sources.
def path (f : A → A) (a : A) : List A → A → Prop
  | [],b => a = b
  | i::xs,b => i = a ∧ path f (f i) xs b

theorem cat {f : A → A} {a b c : A} {xs ys : List A}
    (s : path f a xs b) (t : path f b ys c) : path f a (xs++ys) c := by
  induction xs generalizing a with
  | nil => change a = b at s; exact s.symm ▸ t
  | cons u xs ih =>
    rw [path] at s
    exact ⟨s.1, ih s.2⟩

section
variable [DecidableEq A]
theorem keep {f : A → A} {a b x y : A} {xs : List A}
    (h : path f a xs b) (p : x ∉ xs) (q : y ∉ xs) :
    path (splice f x y) a xs b := by
  induction xs generalizing a with
  | nil => exact h
  | cons i is ih =>
    simp only [List.mem_cons,not_or] at p q
    rw [path] at h ⊢
    refine ⟨h.1,?_⟩
    rw [show splice f x y i = f i by simp [splice,Ne.symm p.1,Ne.symm q.1]]
    exact ih h.2 p.2 q.2

-- Joining two rings by exchanging the destinations at x and y.
theorem join {f : A → A} {x y : A} {xs ys : List A} (ne : x ≠ y)
    (s : path f (f x) xs x) (t : path f (f y) ys y)
    (a : x ∉ xs) (b : y ∉ xs) (c : x ∉ ys) (d : y ∉ ys) :
    path (splice f x y) x (x::(ys++(y::xs))) x := by
  rw [path]
  refine ⟨rfl,?_⟩
  rw [show splice f x y x = f y by simp [splice]]
  apply cat (keep t c d)
  rw [path]
  refine ⟨rfl,?_⟩
  rw [show splice f x y y = f x by simp [splice,Ne.symm ne]]
  exact keep s a b

-- The same operation on a single ring splits it at the two corners.
theorem cut {f : A → A} {x y : A} {xs ys : List A} (ne : x ≠ y)
    (s : path f (f x) xs y) (t : path f (f y) ys x)
    (a : x ∉ xs) (b : y ∉ xs) (c : x ∉ ys) (d : y ∉ ys) :
    path (splice f x y) x (x::ys) x ∧ path (splice f x y) y (y::xs) y := by
  constructor
  · rw [path]; refine ⟨rfl,?_⟩
    rw [show splice f x y x = f y by simp [splice]]
    exact keep t c d
  · rw [path]
    refine ⟨rfl,?_⟩
    rw [show splice f x y y = f x by simp [splice,Ne.symm ne]]
    exact keep s a b

end
def parity (f : A → Bool) : List A → Bool
  | [] => false
  | a::xs => f a ^^ parity f xs

theorem reorder {u v : List A} (f : A → Bool) (h : u.Perm v) :
    parity f u = parity f v := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp only [parity,ih]
  | swap x y l => simp only [parity]; cases f x <;> cases f y <;> cases parity f l <;> rfl
  | trans _ _ p q => exact p.trans q

-- Both orientations of a quotient edge carry the same sheet change.
theorem cancelPairs (f : A → Bool) (rev : A → A) (inv : ∀ a, f (rev a) = f a)
    (L : List A) : parity f (L ++ L.map rev) = false := by
  have aux : ∀ a b : List A, parity f (a++b) = (parity f a ^^ parity f b) := by
    intro a b
    induction a with
    | nil => simp [parity]
    | cons k l ih => rw [List.cons_append,parity,ih,parity,Bool.xor_assoc]
  have same : parity f (L.map rev) = parity f L := by
    induction L with
    | nil => rfl
    | cons k l ih => simp only [List.map_cons,parity,inv,ih]
  rw [aux,same]
  simp

theorem sheet (f : A → Bool) (rev : A → A) (inv : ∀ a, f (rev a) = f a)
    {L tour : List A} (p : tour.Perm (L++L.map rev)) (start : Bool) :
    (start ^^ parity f tour) = start := by
  rw [reorder f p,cancelPairs f rev inv];simp
#print axioms join
#print axioms cut
#print axioms sheet
end Service
