import Std
set_option autoImplicit false
namespace Power52

variable {X H D A : Type}

/-- Two-point independent fibre motions make every cross-fibre identification universal. -/
theorem separated (read : (X × H) → D)
    (action : ∀ (p q r s : X × H), p.1 ≠ q.1 → r.1 ≠ s.1 →
       ∃ f : (X × H) → (X × H), f p = r ∧ f q = s ∧
       ∀ u v, read u = read v → read (f u) = read (f v))
    (p q : X × H) (different : p.1 ≠ q.1) (same : read p = read q) :
    ∀ u v, read u = read v := by
  have cross : ∀ x y, (x : X × H).1 ≠ (y : X × H).1 → read x = read y := by
    intro x y h
    obtain ⟨f, hp, hq, hf⟩ := action p q x y different h
    rw [← hp, ← hq]
    exact hf p q same
  intro u v
  by_cases a : u.1 = v.1
  · by_cases c : u.1 = p.1
    · have b : u.1 ≠ q.1 := c ▸ different
      exact (cross u q b).trans (cross q v (by rw [← a];exact Ne.symm b))
    · exact (cross u p c).trans (cross p v (by rw [← a];exact Ne.symm c))
  · exact cross u v a

theorem interruption (f : X → X) (s : X → X)
    (cancel : ∀ a b, s a = s b → a = b) (x : X) :
    s (f x) = s x ↔ f x = x :=
  ⟨cancel _ _, fun h => congrArg s h⟩

theorem two_step (d : D → D → Nat)
    (triangle : ∀ a b c, d a c ≤ d a b + d b c)
    (x y z : D) (k : Nat) (far : d x z ≥ 2*k) :
    d x y ≥ k ∨ d y z ≥ k := by
  have h := triangle x y z
  omega

theorem price (d : D → D → Nat)
    (triangle : ∀ a b c, d a c ≤ d a b + d b c)
    (zero : ∀ a, d a a = 0) (f : X → D) (step : X → A → X)
    (k : Nat) (law : ∀ x a, d (f x) (f (step x a)) ≤ k)
    (w : List A) (x : X) : d (f x) (f (w.foldl step x)) ≤ w.length*k := by
  induction w generalizing x with
  | nil => simp [zero]
  | cons a w ih =>
    simp only [List.foldl_cons, List.length_cons,Nat.add_mul,Nat.one_mul]
    have h := triangle (f x) (f (step x a)) (f (List.foldl step (step x a) w))
    have h1 := law x a
    have h2 := ih (step x a)
    omega

theorem untouched (view : X → D) (write : X → X) (decide : D → Bool)
    (x : X) (unseen : view (write x) = view x)
    (allow : decide (view x) = true) (deny : decide (view (write x)) = false) : False := by
  rw [unseen, allow] at deny
  contradiction

#print axioms separated
#print axioms interruption
#print axioms two_step
#print axioms price
#print axioms untouched
end Power52
