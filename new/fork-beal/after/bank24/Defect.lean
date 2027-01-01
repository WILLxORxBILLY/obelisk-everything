import Protected

/- An integer linear test of signs. No normalization, distribution or
   translation symmetry is required of the test. -/
namespace ForkBeal.Defect
set_option autoImplicit false
variable {X I : Type} {A : Bank X} {u v w : Wire X}

theorem separate (f : Free (adjoin A w) u) :
    Free A u ∨ ∃ a, Free A a ∧ u = fun x => a x ^^ w x := by
  induction f with
  | raw hv =>
    rcases hv with h|rfl
    · exact .inl (.raw h)
    · exact .inr ⟨_,.bit false,by funext x; simp⟩
  | bit b => exact .inl (.bit b)
  | @other a b _ _ l r =>
    rcases l with l|⟨i,l,rfl⟩ <;> rcases r with r|⟨j,r,rfl⟩
    · exact .inl (l.other r)
    · exact .inr ⟨_,l.other r,by funext x; simp only [Bool.xor_assoc]⟩
    · right
      refine ⟨_,l.other r,?_⟩
      funext x
      dsimp only
      cases i x <;> cases b x <;> cases w x <;> rfl
    · left
      have eq : (fun x => (i x ^^ w x) ^^ (j x ^^ w x)) = (fun x => i x ^^ j x) := by
        funext x
        cases i x <;> cases j x <;> cases w x <;> rfl
      rw [eq]
      exact l.other r

variable {T : (X → Int) → Int} {d s : Int}
def Additive (T : (X → Int) → Int) : Prop :=
  ∀ a b, T (fun x => a x + b x) = T a + T b
def score (T : (X → Int) → Int) (f : Wire X) : Int := T (fun x => sign (f x))
def Control (T : (X → Int) → Int) (d s : Int) (A : Bank X) : Prop :=
  ∀ f, Free A f → d ∣ s * score T f

theorem expand (lin : Additive T) (a b c : Wire X) :
    2 * score T (fun x => a x ^^ change b c x) =
      score T a + score T (fun x => a x ^^ b x) +
      score T (fun x => a x ^^ c x) +
      score T (fun x => ((a x ^^ b x) ^^ c x) ^^ true) := by
  unfold score
  rw [Int.two_mul, ← lin, ← lin, ← lin, ← lin]
  apply congrArg T
  funext x
  unfold change
  dsimp only
  cases a x <;> cases b x <;> cases c x <;> decide

theorem step (lin : Additive T) (base : Control T d s A)
    (hu : Free A u) (hv : Free A v) :
    Control T d (s*2) (adjoin A (change u v)) := by
  intro f h
  rcases separate h with e|⟨a,ha,rfl⟩
  · rw [Int.mul_comm s 2, Int.mul_assoc]
    exact Int.dvd_mul_of_dvd_right (base _ e)
  · rw [Int.mul_assoc, expand lin, Int.mul_add, Int.mul_add, Int.mul_add]
    exact Int.dvd_add (Int.dvd_add (Int.dvd_add
      (base _ ha) (base _ (ha.other hu))) (base _ (ha.other hv)))
      (base _ (((ha.other hu).other hv).other (.bit true)))

theorem scaled {n : Nat} {O : I → Wire X} (lin : Additive T)
    (p : Can A n O) (base : Control T d s A) (i : I) :
    d ∣ s * 2^n * score T (O i) := by
  induction p generalizing s with
  | done h =>
    rw [Int.pow_zero, Int.mul_one]
    exact base _ (h _)
  | pay a b _ ih =>
    rw [Int.pow_succ, Int.mul_comm _ 2, ← Int.mul_assoc]
    exact ih (step lin base a b)

/-- A k-product lower bound from divisibility on the entire initial affine
    bank and one demanded output of exact 2-adic order k. -/
theorem price {k : Nat} {j : Int} {O : I → Wire X}
    (lin : Additive T) (base : ∀ f, Free A f → (4:Int)^k ∣ score T f)
    (i : I) (exactScore : score T (O i) = 2^k * (2*j+1)) :
    Lower A O k := by
  intro n prog
  have start : Control T (4^k) 1 A := by
    intro f hf
    rw [Int.one_mul]
    exact base f hf
  have h := scaled lin prog start i
  rw [Int.one_mul, exactScore, ← Int.mul_assoc, ← Int.pow_add] at h
  have p : (4:Int)^k = 2^(2*k) := by rw [Int.pow_mul]; rfl
  apply Nat.le_of_not_gt
  intro lt
  have split : 2*k = n+k + (k-n-1+1) := by omega
  rw [p, split, Int.pow_add, Int.mul_dvd_mul_iff_left (Int.pow_ne_zero (by decide))] at h
  obtain ⟨z,hz⟩ := h
  rw [Int.pow_succ, Int.mul_comm _ 2, Int.mul_assoc] at hz
  omega

#print axioms separate
#print axioms expand
#print axioms step
#print axioms scaled
#print axioms price
end ForkBeal.Defect
