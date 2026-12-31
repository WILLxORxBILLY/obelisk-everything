import Std

namespace Obelisk02
variable {W R X I V : Type}

/-- One recipe for each observed record, respecting every required operation. -/
theorem select_iff (read : W → R) (ok : W → I → X → Prop) :
    (∃ f : R → X, ∀ w i, ok w i (f (read w))) ↔
    (∀ r, ∃ x : X, ∀ w, read w = r → ∀ i, ok w i x) := by
  constructor
  · rintro ⟨f,h⟩ r
    refine ⟨f r, ?_⟩
    rintro w rfl
    exact h w
  · intro h
    exact ⟨fun r => Classical.choose (h r),
      fun w i => Classical.choose_spec (h (read w)) w rfl i⟩

/-- For an additive equation, individual consistency plus record sufficiency. -/
theorem equations [Inhabited X] (read : W → R) (A : X → V) (b : W → V) :
    (∃ f : R → X, ∀ w, A (f (read w)) = b w) ↔
    (∀ w, ∃ x, A x = b w) ∧ (∀ w u, read w = read u → b w = b u) := by
  constructor
  · rintro ⟨f,h⟩
    exact ⟨fun w => ⟨_,h w⟩,fun w u e => (h w).symm.trans ((congrArg (A ∘ f) e).trans (h u))⟩
  · rintro ⟨h,g⟩
    have a : ∀ r, ∃ x, ∀ w, read w = r → A x = b w := by
      intro r
      by_cases c : ∃ u, read u = r
      · obtain ⟨u,e⟩ := c
        obtain ⟨x,hx⟩ := h u
        exact ⟨x, fun w d => hx.trans (g u w (e.trans d.symm))⟩
      · exact ⟨default, fun w d => (c ⟨w,d⟩).elim⟩
    exact ⟨fun r => Classical.choose (a r),
      fun w => Classical.choose_spec (a (read w)) w rfl⟩

/-- In a commutative product, commutation of left slices is sufficient. -/
theorem slice_iff (m : V → V → V) (symm : ∀ x y, m x y = m y x) :
    (∀ x y z, m x (m y z) = m y (m x z)) ↔
    (∀ x y z, m (m x y) z = m x (m y z)) := by
  constructor
  · intro h x y z
    rw [symm (m x y) z, h z x y, symm z y]
  · intro h x y z
    rw [← h x y z, symm x y, h y x z]

/-- Any separating family of multiplicative readings forces associativity. -/
theorem product_forces (m : V → V → V) (f : V → I → Bool)
    (sep : ∀ x y, (∀ i, f x i = f y i) → x = y)
    (mul : ∀ x y i, f (m x y) i = (f x i && f y i)) :
    ∀ x y z, m (m x y) z = m x (m y z) := by
  intro x y z
  apply sep
  intro i
  simp only [mul, Bool.and_assoc]

/-- Individually solvable constraints, compatible in pairs, fail jointly. -/
def accept (i : Fin 3) (x : Bool × Bool) : Prop :=
  if i == 0 then x.1 = false else if i == 1 then x.2 = false else x.1 != x.2

instance (i : Fin 3) (x : Bool × Bool) : Decidable (accept i x) := by
  unfold accept
  infer_instance

theorem triple :
    (∀ i j, ∃ x y, accept i (x,y) ∧ accept j (x,y)) ∧ ¬ ∃ x y, ∀ i, accept i (x,y) := by decide

#print axioms select_iff
#print axioms equations
#print axioms slice_iff
#print axioms product_forces
#print axioms triple
end Obelisk02

namespace Obelisk02
-- Isolated endpoint and phase component of the verified surface table.
abbrev LiftBit := Bool × Bool
def combine (x y : LiftBit) : LiftBit :=
  (x.1 ^^ y.1, x.2 ^^ y.2 ^^ (x.1 && y.1))

theorem carryAssoc (x y z : LiftBit) :
    combine (combine x y) z = combine x (combine y z) := by
  obtain ⟨a,b⟩ := x
  obtain ⟨c,d⟩ := y
  obtain ⟨e,f⟩ := z
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> rfl

theorem carrySquare (x : LiftBit) : combine x x = (false,x.1) := by
  obtain ⟨a,b⟩ := x
  cases a <;> cases b <;> rfl

theorem noSection (s : Bool → LiftBit) (over : ∀ b, (s b).1 = b) :
    ¬ (∀ b c, combine (s b) (s c) = s (b ^^ c)) := by
  intro h
  have p := h true true
  have q := h false false
  rw [carrySquare, over] at p q
  change (false,true) = s false at p
  change (false,false) = s false at q
  exact Bool.noConfusion (congrArg Prod.snd (p.trans q.symm))

theorem missingProduct (a b c : Bool) :
    ¬ (∀ x y : Bool, (a ^^ (b && x) ^^ (c && y)) = (x && y)) := by
  cases a <;> cases b <;> cases c <;> decide

#print axioms carryAssoc
#print axioms carrySquare
#print axioms noSection
#print axioms missingProduct
end Obelisk02

namespace Obelisk02
/-- The four-direction restriction criterion in Joint.md's binary parameter space. -/
theorem fourDirections (x y z w : Bool) :
    (∃ a b c : Bool, a = x ∧ b = y ∧ c = z ∧ (a ^^ b ^^ c) = w) ↔
    (x ^^ y ^^ z ^^ w) = false := by
  constructor
  · rintro ⟨a,b,c,rfl,rfl,rfl,rfl⟩
    cases a <;> cases b <;> cases c <;> rfl
  · intro h
    refine ⟨x,y,z,rfl,rfl,rfl,?_⟩
    cases x <;> cases y <;> cases z <;> cases w <;> first | rfl | contradiction

/-- The two invisible diagonal examples on the first slot. -/
theorem unseen :
    let q := fun x y z : Bool => (x && y && z) ^^ (x && y)
    let r := fun x y z : Bool => (x && y) ^^ (x && z)
    (∀ f ∈ [q,r], f false false false = false ∧ f true false false = false ∧
      f false true false = false ∧ f false false true = false ∧
      f true true true = false ∧ f true true false = true) := by
  intro q r f h
  simp only [List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl <;> decide

#print axioms fourDirections
#print axioms unseen
end Obelisk02
