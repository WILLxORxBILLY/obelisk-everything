import Std

/- R u v b records the discrepancy b of the two matching maps along one
   transported edge. Include the inverse comparison as well. -/
namespace Network
variable {V : Type} {R : V → V → Bool → Prop}

inductive Walk (R : V → V → Bool → Prop) : V → V → Bool → Prop
| nil (x) : Walk R x x false
| edge {x y b} : R x y b → Walk R x y b
| join {x y z a b} : Walk R x y a → Walk R y z b → Walk R x z (a ^^ b)

def Sym (R : V → V → Bool → Prop) := ∀ ⦃x y b⦄, R x y b → R y x b
def Flat (R : V → V → Bool → Prop) := ∀ ⦃x a⦄, Walk R x x a → a = false
def Gauged (R : V → V → Bool → Prop) (f : V → Bool) :=
  ∀ ⦃x y b⦄, R x y b → b = (f x ^^ f y)

theorem rev (h : Sym R) {x y b} (w : Walk R x y b) : Walk R y x b := by
  induction w with
  | nil => exact .nil _
  | edge e => exact .edge (h e)
  | @join _ _ _ a b _ _ i j =>
    rw [show (a ^^ b) = (b ^^ a) by cases a <;> cases b <;> rfl]
    exact .join j i

theorem telescope {f} (hf : Gauged R f) {x y b} (w : Walk R x y b) :
    b = (f x ^^ f y) := by
  induction w with
  | nil x => cases f x <;> rfl
  | edge e => exact hf e
  | @join x y z _ _ _ _ i j =>
    rw [i,j]
    cases f x <;> cases f y <;> cases f z <;> rfl

def conn (R : V → V → Bool → Prop) (s : Sym R) : Setoid V where
  r x y := ∃ b, Walk R x y b
  iseqv := {
    refl := fun x => ⟨_, .nil x⟩
    symm := by rintro x y ⟨_,w⟩; exact ⟨_, rev s w⟩
    trans := by rintro x y z ⟨_,w⟩ ⟨_,v⟩; exact ⟨_, .join w v⟩ }

theorem network (s : Sym R) : (∃ f, Gauged R f) ↔ Flat R := by
  constructor
  · rintro ⟨f,h⟩ x b w
    rw [telescope h w]
    cases f x <;> rfl
  · intro flat
    let cell : V → Quotient (conn R s) := Quotient.mk (conn R s)
    let rep := fun c : Quotient (conn R s) => Classical.choose (Quotient.exists_rep c)
    let root := fun x => rep (cell x)
    have paths (x) : ∃ a, Walk R (root x) x a :=
      @Quotient.exact _ (conn R s) _ _ (Classical.choose_spec (Quotient.exists_rep (cell x)))
    let f := fun x => Classical.choose (paths x)
    have toV (x) : Walk R (root x) x (f x) := Classical.choose_spec (paths x)
    refine ⟨f, ?_⟩
    intro x y b e
    have same : cell x = cell y := Quotient.sound ⟨_, Walk.edge e⟩
    have back : Walk R y (root x) (f y) := by
      change Walk R y (rep (cell x)) (f y)
      rw [same]
      exact rev s (toV y)
    have z := flat (.join (.join (toV x) (.edge e)) back)
    revert z
    cases f x <;> cases f y <;> cases b <;> decide

theorem freedom {f g} (a : Gauged R f) (b : Gauged R g)
    {x y d} (path : Walk R x y d) : (f x ^^ g x) = (f y ^^ g y) := by
  have eq := (telescope a path).symm.trans (telescope b path)
  revert eq
  cases f x <;> cases g x <;> cases f y <;> cases g y <;> decide

theorem square : ∀ (old new x y : Bool),
    (∀ u, ((u ^^ old) ^^ y) = ((u ^^ x) ^^ new)) ↔
    (old ^^ new) = (x ^^ y) := by decide +kernel

/-- Two named central lines share q. A page touching both, missing q,
    must contain both remaining ends. No two distinct pages can do so. -/
theorem page {P : Type} (p q r : P) (C : P → Prop)
    (left : C p ∨ C q) (right : C q ∨ C r)
    (pr : p ≠ r) (two : ∀ a b z, C a → C b → C z → a ≠ b → z=a ∨ z=b)
    (miss : ¬ C q) : ∀ z, C z ↔ z=p ∨ z=r := by
  have cp := left.resolve_right miss
  have cr := right.resolve_left miss
  intro z
  refine ⟨fun hz => two p r z cp cr hz pr, ?_⟩
  rintro (rfl | rfl)
  · exact cp
  · exact cr

theorem onePage {P I : Type} (p q r : P) (C : I → P → Prop)
    (left : ∀ i, C i p ∨ C i q) (right : ∀ i, C i q ∨ C i r)
    (pr : p ≠ r) (two : ∀ i a b z, C i a → C i b → C i z → a ≠ b → z=a ∨ z=b)
    (unique : ∀ i j, (∀ z, C i z ↔ C j z) → i=j)
    {i j} (a : ¬ C i q) (b : ¬ C j q) : i=j := by
  apply unique
  intro z
  exact (page p q r _ (left i) (right i) pr (two i) a z).trans
    (page p q r _ (left j) (right j) pr (two j) b z).symm

theorem capacity {X S L Y : Type} (side : X → S) (code : X → L) (goal : X → Y) :
    (∃ d : S → L → Option Y, ∀ x, d (side x) (code x) = some (goal x)) ↔
    (∀ x y, side x = side y → code x = code y → goal x = goal y) := by
  constructor
  · rintro ⟨d,ok⟩ x y e f
    have h := ok x
    rw [e, f, ok y] at h
    exact (Option.some.inj h).symm
  · intro h
    classical
    let hits := fun s l => ∃ x, side x = s ∧ code x = l
    refine ⟨fun s l => if t : hits s l then some (goal (Classical.choose t)) else none, ?_⟩
    intro x
    have u : hits (side x) (code x) := ⟨x,rfl,rfl⟩
    simp only [dite_eq_left u]
    exact congrArg some (h _ _ (Classical.choose_spec u).1 (Classical.choose_spec u).2)

theorem noRecovery {X C A : Type} (cut : X → C) (step : C → A → C)
    {x y} (tie : cut x = cut y) (actions : List A) :
    actions.foldl step (cut x) = actions.foldl step (cut y) := by rw [tie]
/-- With a nonempty menu of releases determined just by the current state,
    all-return preservation forces the class to factor through the state. -/
theorem splice {X C Y : Type} (cut : X → C) (cls : X → Y)
    (allowed : C → Y → Prop)
    (live : ∀ x, ∃ y, allowed (cut x) y)
    (preserve : ∀ x y, allowed (cut x) y → cls x = y)
    {x z} (tie : cut x = cut z) : cls x = cls z := by
  obtain ⟨y,h⟩ := live x
  have hx := preserve x y h
  rw [tie] at h
  exact hx.trans (preserve z y h).symm

/-- Equality of pairwise differences leaves just a possible total flip. -/
theorem erasedSpine {I : Type} (a b : I → Bool) (i : I)
    (obs : ∀ u v, (a u ^^ a v) = (b u ^^ b v)) :
    ∀ j, b j = (a j ^^ (a i ^^ b i)) := by
  intro j
  have h := obs i j
  revert h
  cases a i <;> cases a j <;> cases b i <;> cases b j <;> decide

end Network
#print axioms Network.splice
#print axioms Network.erasedSpine
#print axioms Network.network
#print axioms Network.telescope
#print axioms Network.freedom
#print axioms Network.square
#print axioms Network.onePage
#print axioms Network.capacity
#print axioms Network.noRecovery
