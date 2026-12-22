import Std

/-! Each move chooses a question q and may apply ANY reversible map of the
state space preserving the q answer everywhere. The next move can choose a
different question. The identity is allowed. No finiteness assumption. -/
set_option autoImplicit false
namespace ChangeQuestion
open scoped Classical

variable {Q P Y : Type} (D : Q → P → Bool)

structure Change (q : Q) where
  act : P → P
  undo : P → P
  left : ∀ x, undo (act x) = x
  right : ∀ x, act (undo x) = x
  keep : ∀ x, D q (act x) = D q x

def Step (x y : P) := ∃ q : Q, ∃ m : Change D q, m.act x = y
def Invariant (f : P → Y) := ∀ q, ∀ m : Change D q, ∀ x, f (m.act x) = f x
def Varies (f : P → Y) := ∃ x y, f x ≠ f y

/-- Every row cuts P into the same two nonempty parts, up to a bit flip. -/
def CommonSplit :=
  ∃ r : Q, Varies (D r) ∧ ∀ q, ∃ b : Bool, ∀ x, D q x = xor b (D r x)

private noncomputable def exchange (x y z : P) :=
  if z = x then y else if z = y then x else z

private theorem twice (x y z : P) : exchange x y (exchange x y z) = z := by
  by_cases e : x = y
  · subst y
    by_cases u : z = x <;> simp [exchange,u]
  by_cases u : z = x
  · subst z
    simp [exchange,Ne.symm e]
  by_cases v : z = y
  · subst z
    simp [exchange,u]
  simp [exchange,u,v]

/-- A single transposition suffices when two states share an answer. -/
theorem step_iff (x y : P) : Step D x y ↔ ∃ q, D q x = D q y := by
  constructor
  · rintro ⟨q,m,rfl⟩
    exact ⟨q,(m.keep x).symm⟩
  · rintro ⟨q,h⟩
    have k : ∀ z, D q (exchange x y z) = D q z := by
      intro z
      unfold exchange
      split
      · subst z; exact h.symm
      · split
        · subst z; exact h
        · rfl
    exact ⟨q,⟨exchange x y,exchange x y,twice x y,twice x y,k⟩,by simp [exchange]⟩

theorem invariant_iff (f : P → Y) :
    Invariant D f ↔ ∀ q x y, D q x = D q y → f x = f y := by
  constructor
  · intro h q x y e
    obtain ⟨r,m,rfl⟩ := (step_iff D x y).mpr ⟨q,e⟩
    exact (h r m x).symm
  · exact fun h q m x => h q _ _ (m.keep x)

private theorem bits (a b c d u v : Bool) (ne : a ≠ b) (ne' : c ≠ d)
    (left : u = a → v ≠ d) (right : v = c → u ≠ b) :
    v = xor (xor c a) u := by
  revert a b c d u v
  decide

/-- If x cannot reach y in two moves, the answers at x determine every
row's orientation relative to any one reference question. -/
theorem split_of_blocked [Nonempty Q] (x y : P)
    (blocked : ¬ ∃ z, Step D x z ∧ Step D z y) : CommonSplit D := by
  have ne (q : Q) : D q x ≠ D q y := by
    intro h
    exact blocked ⟨x,(step_iff D x x).mpr ⟨q,rfl⟩,(step_iff D x y).mpr ⟨q,h⟩⟩
  obtain ⟨r⟩ := (inferInstance : Nonempty Q)
  refine ⟨r,⟨x,y,ne r⟩,fun q => ⟨xor (D q x) (D r x),fun z => ?_⟩⟩
  apply bits _ _ _ _ _ _ (ne r) (ne q)
  · intro h k
    exact blocked ⟨z,(step_iff D x z).mpr ⟨r,h.symm⟩,(step_iff D z y).mpr ⟨q,k⟩⟩
  · intro h k
    exact blocked ⟨z,(step_iff D x z).mpr ⟨q,h.symm⟩,(step_iff D z y).mpr ⟨r,k⟩⟩

theorem two_steps [Nonempty Q] (h : ¬ CommonSplit D) (x y : P) :
    ∃ z, Step D x z ∧ Step D z y :=
  Classical.byContradiction fun blocked => h (split_of_blocked D x y blocked)

/-- Without a common split, every invariant of any value type is constant. -/
theorem constant [Nonempty Q] (h : ¬ CommonSplit D) {f : P → Y} (hf : Invariant D f)
    (x y : P) : f x = f y := by
  obtain ⟨z,⟨q,m,e⟩,⟨r,n,k⟩⟩ := two_steps D h x y
  rw [← k,hf r n z,← e,hf q m x]

private theorem cancel (b u v : Bool) (h : xor b u = xor b v) : u = v := by
  revert b u v
  decide

/-- Any common split supplies its own nonconstant invariant. -/
theorem classification [Nonempty Q] :
    (∃ f : P → Bool, Invariant D f ∧ Varies f) ↔ CommonSplit D := by
  constructor
  · rintro ⟨f,hf,x,y,ne⟩
    exact Classical.byContradiction fun h => ne (constant D h hf x y)
  · rintro ⟨r,varies,flips⟩
    refine ⟨D r,(invariant_iff D _).mpr ?_,varies⟩
    intro q x y e
    obtain ⟨b,hb⟩ := flips q
    rw [hb,hb] at e
    exact cancel _ _ _ e

end ChangeQuestion
#print axioms ChangeQuestion.step_iff
#print axioms ChangeQuestion.invariant_iff
#print axioms ChangeQuestion.split_of_blocked
#print axioms ChangeQuestion.two_steps
#print axioms ChangeQuestion.constant
#print axioms ChangeQuestion.classification
