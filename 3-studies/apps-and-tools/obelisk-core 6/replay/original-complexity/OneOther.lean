import Std

/- Standalone Lean 4.36.0. No project dependencies.
   The law is OneLaw.Law from one-law/Other.lean, with an explicit inhabitant.
   This file proves semantic equisatisfiability, not the Cook-Levin theorem. -/
namespace OneOther

variable {B : Type} {s : B → B}
def Law (s : B → B) : Prop := ∀ x y, s x = y ↔ x ≠ y

theorem other (h : Law s) (x : B) : s x ≠ x :=
  Ne.symm ((h x _).mp rfl)

theorem exhaust (h : Law s) (a x : B) : x = a ∨ x = s a := by
  by_cases e : x = a
  · exact Or.inl e
  · exact Or.inr ((h a x).mpr (Ne.symm e)).symm

theorem twice (h : Law s) (a : B) : s (s a) = a :=
  (h _ _).mpr (other h a)

def val (s : B → B) (a : B) (b : Bool) := if b then s a else a

theorem values (h : Law s) (a : B) :
    (∀ i j, val s a i = val s a j ↔ i = j) ∧ (∀ x, ∃ b, val s a b = x) := by
  constructor
  · intro i j
    cases i <;> cases j <;> simp [val, other h, Ne.symm (other h a)] at *
  · intro x
    rcases exhaust h a x with e | e
    · exact ⟨false,e.symm⟩
    · exact ⟨true,e.symm⟩

def hit (s : B → B) (x y z : B) : Prop :=
  s x = y ∨ s y = z ∨ s z = x

def nae (x y z : Bool) : Prop := x ≠ y ∨ y ≠ z ∨ z ≠ x

theorem translate (h : Law s) (a : B) (i j k : Bool) :
    hit s (val s a i) (val s a j) (val s a k) ↔ nae i j k := by
  unfold Law at h
  simp only [hit, nae, h, ne_eq, (values h a).1]

abbrev Lit := Nat × Bool  -- true denotes the negated occurrence
abbrev Clause := Lit × Lit × Lit
def readLit (v : Nat → Bool) (p : Lit) := xor (v p.1) p.2
def sat (F : List Clause) : Prop :=
  ∃ v : Nat → Bool, ∀ c ∈ F,
    readLit v c.1 = true ∨ readLit v c.2.1 = true ∨ readLit v c.2.2 = true

inductive Node where
  | ref
  | lit (p : Lit)
  | aux (c : Clause) (neg : Bool)
abbrev Test := Node × Node × Node
def guardLit (p : Lit) : Test :=
  (.lit (p.1,false), .lit (p.1,false), .lit (p.1,true))
def gadget (c : Clause) : List Test :=
  [guardLit c.1, guardLit c.2.1, guardLit c.2.2,
   (.aux c false, .aux c false, .aux c true),
   (.lit c.1, .lit c.2.1, .aux c false),
   (.aux c true, .lit c.2.2, .ref)]
def compile (F : List Clause) := F.flatMap gadget
def holds (f : Node → Bool) (t : Test) := nae (f t.1) (f t.2.1) (f t.2.2)
def extend (v : Nat → Bool) : Node → Bool
  | .ref => false
  | .lit l => readLit v l
  | .aux c b => xor (!(readLit v c.1 || readLit v c.2.1)) b

theorem size (F : List Clause) : (compile F).length = 6 * F.length := by
  induction F with
  | nil => rfl
  | cons x xs ih =>
    simp only [compile, List.flatMap_cons, List.length_append, List.length_cons] at *
    have hx : (gadget x).length = 6 := rfl
    omega

theorem guard_true (v : Nat → Bool) (l : Lit) : holds (extend v) (guardLit l) := by
  simp [holds, guardLit, extend, readLit, nae]

theorem forward (v : Nat → Bool) (c : Clause)
    (hc : readLit v c.1 = true ∨ readLit v c.2.1 = true ∨ readLit v c.2.2 = true) :
    ∀ t ∈ gadget c, holds (extend v) t := by
  simp only [gadget, List.forall_mem_cons, guard_true, true_and]
  simp only [holds, extend]
  generalize readLit v c.1 = a, readLit v c.2.1 = b, readLit v c.2.2 = d at *
  cases a <;> cases b <;> cases d <;> simp [nae] at *

def extract (f : Node → Bool) (i : Nat) := xor (f (.lit (i,false))) (f .ref)

theorem link (f : Node → Bool) (l : Lit) (ht : holds f (guardLit l)) :
    readLit (extract f) l = xor (f (.lit l)) (f .ref) := by
  rcases l with ⟨i,b⟩
  simp only [holds, guardLit, nae] at ht
  simp only [readLit, extract]
  cases b
  · simp
  · generalize f (.lit (i,false)) = x, f (.lit (i,true)) = y, f .ref = z at *
    cases x <;> cases y <;> cases z <;> simp_all

theorem back_core (a b c u w r : Bool)
    (h1 : nae u u w) (h2 : nae a b u) (h3 : nae w c r) :
    xor a r = true ∨ xor b r = true ∨ xor c r = true := by
  cases r <;> cases a <;> cases b <;> cases c <;> cases u <;> cases w <;> simp [nae] at *

theorem back (f : Node → Bool) (c : Clause) (ht : ∀ t ∈ gadget c, holds f t) :
    readLit (extract f) c.1 = true ∨ readLit (extract f) c.2.1 = true ∨
    readLit (extract f) c.2.2 = true := by
  simp only [gadget, List.forall_mem_cons] at ht
  obtain ⟨h1,h2,h3,h4,h5,h6,_⟩ := ht
  rw [link f _ h1,link f _ h2,link f _ h3]
  exact back_core _ _ _ _ _ _ h4 h5 h6

def realization (s : B → B) (T : List Test) : Prop :=
  ∃ f : Node → B, ∀ t ∈ T, hit s (f t.1) (f t.2.1) (f t.2.2)

theorem reduction (h : Law s) (a : B) (F : List Clause) :
    sat F ↔ realization s (compile F) := by
  constructor
  · rintro ⟨v,hv⟩
    refine ⟨fun i => val s a (extend v i), ?_⟩
    intro t ht
    obtain ⟨c,hc,hct⟩ := List.mem_flatMap.mp ht
    exact (translate h a _ _ _).mpr (forward v c (hv c hc) t hct)
  · rintro ⟨g,hg⟩
    let f := fun i => Classical.choose ((values h a).2 (g i))
    have hf : ∀ i, val s a (f i) = g i := fun i => Classical.choose_spec ((values h a).2 (g i))
    refine ⟨extract f, ?_⟩
    intro c hc
    apply back f c
    intro t ht
    apply (translate h a _ _ _).mp
    simp only [hf]
    exact hg t (List.mem_flatMap.mpr ⟨c,hc,ht⟩)

#print axioms size
#print axioms reduction
end OneOther

namespace OneOther

-- Any number of pairs. A Boolean orientation reverses across every pair.
theorem matchingReduction {B : Type} (s : B → B) (a : B)
    (inv : ∀ x, s (s x) = x) (color : B → Bool)
    (flip : ∀ x, color (s x) = !(color x)) (F : List Clause) :
    sat F ↔ realization s (compile F) := by
  constructor
  · rintro ⟨v,hv⟩
    refine ⟨fun i => val s a (extend v i), ?_⟩
    intro t ht
    obtain ⟨c,hc,hct⟩ := List.mem_flatMap.mp ht
    have lift : ∀ i j k, nae i j k → hit s (val s a i) (val s a j) (val s a k) := by
      intro i j k
      cases i <;> cases j <;> cases k <;> simp [nae, hit, val, inv]
    exact lift _ _ _ (forward v c (hv c hc) t hct)
  · rintro ⟨g,hg⟩
    have diff : ∀ x y, s x = y → color x ≠ color y := by
      rintro x _ rfl
      rw [flip]
      cases color x <;> decide
    refine ⟨extract (color ∘ g), ?_⟩
    intro c hc
    apply back (color ∘ g) c
    intro t ht
    rcases hg t (List.mem_flatMap.mpr ⟨c,hc,ht⟩) with he|he|he
    · exact Or.inl (diff _ _ he)
    · exact Or.inr (Or.inl (diff _ _ he))
    · exact Or.inr (Or.inr (diff _ _ he))

-- Exhaust the four equality patterns of three positions, without naming a truth orientation.
-- Each Bool is the acceptance decision on one of the patterns.
def table3 (all first second third x y z : Bool) : Bool :=
  if x == y then (if y == z then all else third)
  else if x == z then second else first

-- When constant assignments fail, each rule is empty, NAE, or a conjunction
-- of equalities and disequalities (including just one comparison).
def simple (first second third x y z : Bool) : Prop :=
  match first, second, third with
  | false,false,false => False
  | true,false,false => y = z ∧ x ≠ y
  | false,true,false => x = z ∧ y ≠ x
  | false,false,true => x = y ∧ z ≠ x
  | true,true,false => x ≠ y
  | true,false,true => x ≠ z
  | false,true,true => y ≠ z
  | true,true,true => nae x y z

theorem tableCases (a b c x y z : Bool) :
    table3 false a b c x y z = true ↔ simple a b c x y z := by
  cases a <;> cases b <;> cases c <;> cases x <;> cases y <;> cases z <;>
    simp [table3, simple, nae]

theorem constantCase (a b c x : Bool) : table3 true a b c x x x = true := by
  simp [table3]

theorem allPatterns (R : Bool → Bool → Bool → Bool)
    (h : ∀ x y z, R (!x) (!y) (!z) = R x y z) (x y z : Bool) :
    R x y z = table3 (R false false false) (R true false false)
      (R false true false) (R false false true) x y z := by
  have h0 := h false false false
  have h1 := h true false false
  have h2 := h false true false
  have h3 := h false false true
  cases x <;> cases y <;> cases z <;> simp [table3] <;> first | exact h0 | exact h1 | exact h2 | exact h3

#print axioms matchingReduction
#print axioms allPatterns
#print axioms constantCase
#print axioms tableCases
end OneOther
