import Std

/-!
Two readings of recursively comparing answers. In a single evaluation,
every term has a Boolean value. Across probes the very same term defines
a function. The latter distinction does not assume that several probes
are jointly available in a physical record.
-/
set_option autoImplicit false
namespace ReadingsCounter

/-- e is the name of agreement. The other name denotes disagreement. -/
def compareBit (e x y : Bool) := xor e (xor x y)

theorem compare_law (e x y : Bool) : compareBit e x y = e ↔ x = y := by
  cases e <;> cases x <;> cases y <;> decide

theorem only_rule (e : Bool) (f : Bool → Bool → Bool)
    (law : ∀ x y, f x y = e ↔ x = y) : f = compareBit e := by
  funext x y
  have h := law x y
  revert h
  generalize f x y = z
  cases e <;> cases x <;> cases y <;> cases z <;> decide

theorem symmetric (e x y : Bool) : compareBit e x y = compareBit e y x := by
  cases x <;> cases y <;> rfl

/-- Complementing only the two inputs leaves their comparison unchanged. -/
theorem fixed_output (e x y : Bool) : compareBit e (!x) (!y) = compareBit e x y := by
  cases x <;> cases y <;> rfl

/-- Complementing the code of agreement as well transports the whole rule. -/
theorem reverse_rule (e x y : Bool) :
    compareBit (!e) (!x) (!y) = !(compareBit e x y) := by
  cases e <;> cases x <;> cases y <;> rfl

/-- A single fixed, symmetric, internally valued rule cannot commute with
the transposition of its two possible names. Symmetry of the family is weaker. -/
theorem no_fixed_rule (f : Bool → Bool → Bool)
    (sym : ∀ x y, f x y = f y x) :
    ¬ (∀ x y, f (!x) (!y) = !(f x y)) := by
  intro h
  have bad : f false true = !(f false true) := (sym false true).trans (h false true)
  cases e : f false true <;> rw [e] at bad <;> contradiction

inductive Term (V : Type) where
  | atom (x : V)
  | compare (p q : Term V)

variable {V : Type}

def eval (e : Bool) (input : V → Bool) : Term V → Bool
  | .atom x => input x
  | .compare p q => compareBit e (eval e input p) (eval e input q)

theorem reverse_eval (e : Bool) (input : V → Bool) (p : Term V) :
    eval (!e) (fun x => !(input x)) p = !(eval e input p) := by
  induction p with
  | atom => rfl
  | compare p q hp hq => rw [eval, hp, hq, reverse_rule, eval]

def Different (e : Bool) (input : V → Bool) (p q : Term V) :=
  eval e input p ≠ eval e input q

theorem reverse_differences (e : Bool) (input : V → Bool) (p q : Term V) :
    Different (!e) (fun x => !(input x)) p q ↔ Different e input p q := by
  unfold Different
  rw [reverse_eval, reverse_eval]
  cases eval e input p <;> cases eval e input q <;> decide

/-- Every relabeling of the two names transports the family of models. -/
theorem relabel_eval (s : Bool → Bool) (inj : ∀ x y, s x = s y → x = y)
    (e : Bool) (input : V → Bool) (p : Term V) :
    eval (s e) (fun x => s (input x)) p = s (eval e input p) := by
  have ne : s false ≠ s true := fun h => Bool.false_ne_true (inj false true h)
  have cases_s : s = id ∨ s = Bool.not := by
    cases h : s false <;> cases k : s true
    · exact False.elim (ne (h.trans k.symm))
    · left; funext x; cases x <;> assumption
    · right; funext x; cases x <;> assumption
    · exact False.elim (ne (h.trans k.symm))
  rcases cases_s with rfl|rfl
  · rfl
  · exact reverse_eval e input p

def Bipartite {W : Type} (D : W → W → Prop) :=
  ∃ c : W → Bool, ∀ x y, D x y → c x ≠ c y

/-- All finite expressions, of arbitrarily large depth, use the same cut. -/
theorem binary_at_every_depth (e : Bool) (input : V → Bool) :
    Bipartite (Different e input) :=
  ⟨eval e input, fun _ _ h => h⟩

private theorem alternating (c : Nat → Bool) (n : Nat)
    (step : ∀ i, i < n → c i ≠ c (i + 1)) :
    (c n = c 0 ↔ n % 2 = 0) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have old := ih (fun i h => step i (by omega))
    have last := step n (by omega)
    have flip (a b z : Bool) (h : a ≠ b) : b = z ↔ ¬ a = z := by
      revert h
      cases a <;> cases b <;> cases z <;> decide
    rw [flip _ _ _ last, old]
    omega

theorem no_odd_walk (e : Bool) (input : V → Bool) (walk : Nat → Term V) (n : Nat)
    (step : ∀ i, i < n → Different e input (walk i) (walk (i + 1)))
    (closed : walk n = walk 0) : n % 2 = 0 :=
  (alternating (fun i => eval e input (walk i)) n step).mp (congrArg (eval e input) closed)

section Profiles
abbrev Word := Bool × Bool

/-- Two leaves name the endpoints. No Boolean constants occur as term constructors. -/
def expr : Word → Term Bool
  | (false, true) => .atom false
  | (true, false) => .atom true
  | (true, true) => .compare (.atom false) (.atom true)
  | (false, false) => .compare (.atom false) (.atom false)

variable {D : V → V → Bool} {a b : V}

def profile (D : V → V → Bool) (a b : V) (w : Word) (t : V) : Bool :=
  eval false (fun i => if i then D b t else D a t) (expr w)

theorem four_profiles (irr : ∀ t, D t t = false) (sym : ∀ x y, D x y = D y x)
    (edge : D a b = true) (w : Word) :
    (profile D a b w a, profile D a b w b) = w := by
  have rev : D b a = true := (sym b a).trans edge
  rcases w with ⟨_|_,_|_⟩ <;>
    simp only [profile, expr, eval, compareBit, irr, rev, edge] <;> rfl

/-- A probe-independent code that answers either endpoint query must
distinguish the four profiles. No simultaneous evaluation is assumed. -/
theorem common_code {R : Type} (irr : ∀ t, D t t = false)
    (sym : ∀ x y, D x y = D y x) (edge : D a b = true)
    (code : Word → R) (read : R → V → Bool)
    (recovers : ∀ w t, (t = a ∨ t = b) → read (code w) t = profile D a b w t)
    {u v : Word} (eq : code u = code v) : u = v := by
  have eqAt (t : V) (ht : t = a ∨ t = b) : profile D a b u t = profile D a b v t := by
    rw [← recovers u t ht, ← recovers v t ht, eq]
  calc
    u = _ := (four_profiles irr sym edge u).symm
    _ = (profile D a b v a, profile D a b v b) := by
      rw [eqAt a (.inl rfl), eqAt b (.inr rfl)]
    _ = v := four_profiles irr sym edge v

/-- A single probe sees only a cut on the four profiles. -/
theorem one_probe (D : V → V → Bool) (a b t : V) :
    Bipartite (fun u v : Word => profile D a b u t ≠ profile D a b v t) :=
  ⟨fun w => profile D a b w t, fun _ _ h => h⟩

def Across (D : V → V → Bool) (a b : V) (u v : Word) : Prop :=
  profile D a b u a ≠ profile D a b v a ∨ profile D a b u b ≠ profile D a b v b

/-- Each edge may use a different probe. The union is the complete graph. -/
theorem complete (irr : ∀ t, D t t = false) (sym : ∀ x y, D x y = D y x)
    (edge : D a b = true) (u v : Word) : Across D a b u v ↔ u ≠ v := by
  constructor
  · rintro (h|h) eq <;> subst v <;> exact h rfl
  · intro ne
    by_cases h : profile D a b u a = profile D a b v a
    · right
      intro k
      apply ne
      calc
        u = _ := (four_profiles irr sym edge u).symm
        _ = (profile D a b v a, profile D a b v b) := by rw [h, k]
        _ = v := four_profiles irr sym edge v
    · exact .inl h

theorem no_common_cut (irr : ∀ t, D t t = false) (sym : ∀ x y, D x y = D y x)
    (edge : D a b = true) : ¬ Bipartite (Across D a b) := by
  rintro ⟨c,h⟩
  let p : Word := (false,true)
  let q : Word := (true,false)
  let r : Word := (true,true)
  have neq (x y : Word) (n : x ≠ y) := h x y ((complete irr sym edge x y).mpr n)
  have tri (x y z : Bool) : x ≠ y → y ≠ z → x ≠ z → False := by
    cases x <;> cases y <;> cases z <;> decide
  exact tri (c p) (c q) (c r) (neq p q (by decide)) (neq q r (by decide))
    (neq p r (by decide))

end Profiles
end ReadingsCounter

#print axioms ReadingsCounter.only_rule
#print axioms ReadingsCounter.no_fixed_rule
#print axioms ReadingsCounter.reverse_eval
#print axioms ReadingsCounter.reverse_differences
#print axioms ReadingsCounter.relabel_eval
#print axioms ReadingsCounter.binary_at_every_depth
#print axioms ReadingsCounter.no_odd_walk
#print axioms ReadingsCounter.four_profiles
#print axioms ReadingsCounter.common_code
#print axioms ReadingsCounter.one_probe
#print axioms ReadingsCounter.complete
#print axioms ReadingsCounter.no_common_cut
