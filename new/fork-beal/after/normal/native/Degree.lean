import Init

/-!
A binary tree of affine tests with affine leaves has Boolean degree at
most its depth plus one. The derivatives below need only a set of shifts.
Coordinate flips on a binary cube are the intended instance. The AND of
n+1 coordinates is realized at depth n, and no smaller depth suffices.
-/

namespace Transfer
set_option autoImplicit false

variable {X I : Type} {s : I → X → X} {n : Nat} {f g : X → Bool}

def diff (s : I → X → X) (i : I) (f : X → Bool) (x : X) : Bool :=
  f (s i x) ^^ f x

def low (s : I → X → X) : Nat → (X → Bool) → Prop
  | 0, f => ∃ b, f = fun _ => b
  | n+1, f => ∀ i, low s n (diff s i f)

theorem constLow (s : I → X → X) (n : Nat) (b : Bool) :
    low s n (fun _ => b) := by
  induction n generalizing b with
  | zero => exact ⟨b, rfl⟩
  | succ n ih =>
    intro i
    have e : diff s i (fun _ => b) = (fun _ => false) := by
      funext x
      simp [diff]
    rw [e]
    exact ih false

theorem weaken (h : low s n f) : low s (n+1) f := by
  induction n generalizing f with
  | zero =>
    obtain ⟨b, rfl⟩ := h
    exact constLow _ _ _
  | succ n ih =>
    intro i
    exact ih (h i)

theorem xorLow (a : low s n f) (b : low s n g) :
    low s n (fun x => f x ^^ g x) := by
  induction n generalizing f g with
  | zero =>
    obtain ⟨u, rfl⟩ := a
    obtain ⟨v, rfl⟩ := b
    exact ⟨u ^^ v, rfl⟩
  | succ n ih =>
    intro i
    have h : diff s i (fun x => f x ^^ g x) =
        (fun x => diff s i f x ^^ diff s i g x) := by
      funext x
      simp only [diff]
      cases f (s i x) <;> cases g (s i x) <;> cases f x <;> cases g x <;> rfl
    rw [h]
    exact ih (a i) (b i)

theorem scaleLow (a : low s 0 f) (b : low s n g) :
    low s n (fun x => f x && g x) := by
  obtain ⟨c, rfl⟩ := a
  cases c
  · exact constLow _ _ false
  · simpa using b

theorem andLow (a : low s 1 f) (b : low s n g) :
    low s (n+1) (fun x => f x && g x) := by
  induction n generalizing f g with
  | zero =>
    obtain ⟨u, rfl⟩ := b
    cases u
    · simpa using constLow s 1 false
    · simpa using a
  | succ n ih =>
    intro i
    have h : diff s i (fun x => f x && g x) =
        (fun x => (diff s i f x && g x) ^^ ((f x ^^ diff s i f x) && diff s i g x)) := by
      funext x
      simp only [diff]
      cases f (s i x) <;> cases g (s i x) <;> cases f x <;> cases g x <;> rfl
    rw [h]
    exact xorLow (scaleLow (a i) b) (ih (xorLow a (weaken (a i))) (b i))

/-- Affine queries with arbitrary history dependence and one affine final answer. -/
inductive Tree (s : I → X → X) : Nat → (X → Bool) → Prop where
  | leaf {n : Nat} {f : X → Bool} : low s 1 f → Tree s n f
  | split {n : Nat} {a f g : X → Bool} : low s 1 a → Tree s n f → Tree s n g →
      Tree s (n+1) (fun x => if a x then f x else g x)

theorem degree (h : Tree s n f) : low s (n+1) f := by
  induction h with
  | @leaf n f ha =>
    induction n with
    | zero => exact ha
    | succ _ ih => exact weaken ih
  | @split n a f g ha _ _ hf hg =>
    have k : (fun x => if a x then f x else g x) =
        (fun x => g x ^^ (a x && (f x ^^ g x))) := by
      funext x
      cases a x <;> cases f x <;> cases g x <;> rfl
    rw [k]
    exact xorLow (weaken hg) (andLow ha (xorLow hf hg))

abbrev Input := Nat → Bool

def flip (i : Nat) (x : Input) (j : Nat) : Bool := if i = j then !(x j) else x j

def allOn : Nat → Input → Bool
  | 0, _ => true
  | n+1, x => allOn n x && x n

theorem coordinate (j : Nat) : low flip 1 (fun x => x j) := by
  intro i
  refine ⟨decide (i = j), ?_⟩
  funext x
  by_cases h : i = j <;> cases e : x j <;> simp [diff, flip, h, e]

theorem attainable (n : Nat) : Tree flip n (allOn (n+1)) := by
  induction n with
  | zero =>
    have e : allOn 1 = (fun x => x 0) := by
      funext x
      simp [allOn]
    rw [e]
    exact .leaf (coordinate _)
  | succ n ih =>
    have e : allOn (n+2) =
        (fun x => if x (n+1) then allOn (n+1) x else false) := by
      funext x
      rw [allOn]
      cases x (n+1) <;> simp
    rw [e]
    exact .split (coordinate _) ih (.leaf (constLow _ _ _))

theorem preserved (x : Input) {n i : Nat} (h : n ≤ i) :
    allOn n (flip i x) = allOn n x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [allOn, allOn, ih (Nat.le_of_succ_le h)]
    simp [flip, Nat.ne_of_gt h]

theorem peel (n : Nat) : diff flip n (allOn (n+1)) = allOn n := by
  funext x
  unfold diff
  rw [allOn, allOn, preserved x (Nat.le_refl n)]
  simp only [flip, ↓reduceIte]
  cases allOn n x <;> cases x n <;> rfl

theorem exactDegree (n : Nat) : ¬low flip n (allOn (n+1)) := by
  induction n with
  | zero =>
    intro h
    obtain ⟨b, hb⟩ := h
    have h₀ := congrFun hb (fun _ => false)
    have h₁ := congrFun hb (fun _ => true)
    cases b <;> simp [allOn] at h₀ h₁
  | succ n ih =>
    intro h
    have hh := h (n+1)
    rw [peel] at hh
    exact ih hh

theorem necessary (m n : Nat) (h : Tree flip m (allOn (n+1))) : n ≤ m := by
  apply Decidable.byContradiction
  intro h'
  have hle : m + 1 ≤ n := Nat.lt_of_not_ge h'
  have hstep : ∀ k, m + 1 ≤ k → low flip k (allOn (n+1)) := by
    intro k hk
    induction hk with
    | refl => exact degree h
    | step _ ih => exact weaken ih
  exact exactDegree n (hstep n hle)

#print axioms andLow
#print axioms degree
#print axioms attainable
#print axioms peel
#print axioms exactDegree
#print axioms necessary
end Transfer
