import Std
namespace Links
variable {A : Type}
abbrev Bank (A : Type) := A → A → Int

-- A forward crossing changes the target column. The actor column is fixed.
def step (K : Bank A) (a : A) (v : A → Int) (i : A) := v i + K i a * v a
def undo (K : Bank A) (a : A) (v : A → Int) (i : A) := v i - K i a * v a

theorem reverse (K : Bank A) (a : A) (v : A → Int) (d : K a a = 0) :
    undo K a (step K a v) = v ∧ step K a (undo K a v) = v := by
  constructor <;> funext i <;> simp [step,undo,d]

-- Left multiplication on columns and right multiplication on rows cancel.
-- r=H(u,a), s=H(a,v), z=H(u,v), H(a,a)=0.
theorem paired (r s z : Int) : z + r*s - r*(s + 0*s) = z := by grind

-- Scalar relation to an arbitrary fourth probe on both sides of
-- U_a U_b c = U_(U_a b) U_a c. p=H(a,b), q=H(b,a), t=H(a,c),
-- u=H(b,c), R=H(probe,a), S=H(probe,b), Z=H(probe,c).
theorem braidColumn (p q t u R S Z : Int) :
    Z+S*u+R*(t+p*u) = Z+R*t+(S+R*p)*((u+q*t)-q*t) := by grind

-- Same identity on outgoing relations. t=H(c,a), u=H(c,b).
theorem braidRow (p q t u R S Z : Int) :
    Z-u*S-(t-u*q)*R = Z-t*R-((u-t*p)+t*p)*(S-q*R) := by grind

theorem minimum (K : Bank A) (d : ∀ a, K a a = 0)
    (h : ∀ i a, i ≠ a → 2 ≤ K i a) (a : A) (v : A → Int)
    (n : ∀ i, 0 ≤ v i) (p : 0 < v a) :
    (∀ i, 0 < step K a v i) ∧ (∀ i, i ≠ a → step K a v a < step K a v i) := by
  have f (i : A) (ne : i ≠ a) : v a < step K a v i := by
    have g := Int.mul_le_mul_of_nonneg_right (h i a ne) (Int.le_of_lt p)
    unfold step
    have := n i
    omega
  constructor
  · intro i
    by_cases e : i = a
    · subst i; simpa [step,d] using p
    · exact Int.lt_trans p (f i e)
  · intro i ne
    have e : step K a v a = v a := by simp [step,d]
    rw [e]; exact f i ne

-- Lists are newest first. The grammar leaves the loader x free.
inductive Reach (K : Bank A) : A → List A → (A → Int) → Prop where
  | start (x : A) : Reach K x [] (fun i => K i x)
  | hit {x w v} (old : Reach K x w v) (a : A) (p : 0 < v a) :
      Reach K x (a::w) (step K a v)

variable {K : Bank A} (d : ∀ a, K a a = 0) (h : ∀ i a, i ≠ a → 2 ≤ K i a)
include d h in
theorem nonneg {x w v} (r : Reach K x w v) : ∀ i, 0 ≤ v i := by
  induction r with
  | start =>
    intro i
    by_cases e : i = x
    · subst i; simp [d]
    · exact Int.le_trans (by decide) (h i x e)
  | hit old a p ih => exact fun i => Int.le_of_lt ((minimum K d h a _ ih p).1 i)

include d h in
theorem recover {x w v} (r : Reach K x w v) :
    ∀ {y u}, Reach K y u v → x = y ∧ w = u := by
  induction r with
  | start =>
    intro y u s
    generalize eq : (fun i => K i x) = z at s
    cases s with
    | start =>
      have g := congrFun eq x
      change K x x = K x y at g
      by_cases e : x = y
      · exact ⟨e,rfl⟩
      · have := h x y e; rw [d] at g; omega
    | hit old a p =>
      have f := (minimum K d h a _ (nonneg d h old) p).1 x
      rw [← eq] at f
      simp [d] at f
  | @hit w v old a p ih =>
    intro y u s
    have f := minimum K d h a v (nonneg d h old) p
    generalize eq : step K a v = z at s
    cases s with
    | start =>
      have g := f.1 y
      rw [eq] at g
      simp [d] at g
    | @hit t v' old' b p' =>
      have g := minimum K d h b v' (nonneg d h old') p'
      by_cases e : a = b
      · subst b
        have e := congrArg (undo K a) eq
        rw [(reverse K a v (d a)).1,(reverse K a v' (d a)).1] at e
        subst v'
        obtain ⟨rfl,rfl⟩ := ih old'
        exact ⟨rfl,rfl⟩
      · have f' := f.2 b (Ne.symm e)
        rw [eq] at f'
        exact False.elim (Int.lt_asymm f' (g.2 a e))

-- A strict lift, with diagonal -2, necessarily loses doubled letters.
theorem strictSquare (L : Bank A) (a : A) (v : A → Int) (f : L a a = -2) :
    step L a (step L a v) = v := by
  funext i
  simp only [step,f]
  grind

-- Any actors acting as involutions erase the slide, regardless of dimension.
theorem lostSlide {X : Type} (F : A → X → X) (inv : ∀ a x, F a (F a x) = x)
    (a b c : A) (x : X) : F b (F a (F a x)) = F c (F c (F b x)) := by
  rw [inv,inv]

#print axioms recover
#print axioms reverse
#print axioms paired
#print axioms braidColumn
#print axioms braidRow
#print axioms strictSquare
#print axioms lostSlide
end Links
