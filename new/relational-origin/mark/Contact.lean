import Std
namespace Contact

variable {V : Type} (plus : V → V → V) (b : V → V → Bool)
def turn (a x : V) := if b a x then plus x a else x

theorem effective (cancel : ∀ x y, plus x (plus x y) = y)
    (a x : V) (h : turn plus b a x ≠ x) :
    b a x = true ∧ plus x (turn plus b a x) = a := by
  cases t : b a x
  · simp [turn,t] at h
  · simp [turn,t,cancel]

theorem metric (lin : ∀ x y z, b (plus x y) z = (b x z ^^ b y z)) (a x y : V) :
    b (turn plus b a x) y = (b x y ^^ (b a x && b a y)) := by
  cases t : b a x <;> simp [turn,t,lin]

theorem closedTriangle (lin : ∀ x y z, b (plus x y) z = (b x z ^^ b y z))
    (x y z : V) (p : b x z = true) (q : b y z = true) :
    b (plus x y) z = false := by simp [lin,p,q]

-- Indistinguishability in every comparison context equals existence of
-- a synchronous closed relation, with no assumption of observability of V.
inductive Term (I : Type) where
 | var : I → Term I
 | sum : Term I → Term I → Term I
 | gate : Term I → Term I → Term I
variable {I : Type} (X : I → V) (f g : V → V → V)
def ev : Term I → V
 | .var i => X i
 | .sum u v => plus (ev u) (ev v)
 | .gate u v => f (ev u) (ev v)
def blind : Prop := ∀ u v,
  b (ev plus X f u) (ev plus X f v) = b (ev plus X g u) (ev plus X g v)

theorem criterion : blind plus b X f g ↔
  ∃ R : V → V → Prop, (∀ i, R (X i) (X i)) ∧
    (∀ u v p q, R u v → R p q → R (plus u p) (plus v q)) ∧
    (∀ u v p q, R u v → R p q → R (f u p) (g v q)) ∧
    (∀ u v p q, R u v → R p q → b u p = b v q) := by
  constructor
  · intro h
    refine ⟨fun x y => ∃ t, ev plus X f t = x ∧ ev plus X g t = y, ?_, ?_, ?_, ?_⟩
    · intro i; exact ⟨.var i, rfl, rfl⟩
    · rintro _ _ _ _ ⟨s,rfl,rfl⟩ ⟨t,rfl,rfl⟩; exact ⟨.sum s t,rfl,rfl⟩
    · rintro _ _ _ _ ⟨s,rfl,rfl⟩ ⟨t,rfl,rfl⟩; exact ⟨.gate s t,rfl,rfl⟩
    · rintro _ _ _ _ ⟨s,rfl,rfl⟩ ⟨t,rfl,rfl⟩; exact h s t
  · rintro ⟨R,init,more,step,agree⟩
    have aux (t : Term I) : R (ev plus X f t) (ev plus X g t) := by
      induction t with
      | var i => exact init i
      | sum _ _ a d => exact more _ _ _ _ a d
      | gate _ _ a d => exact step _ _ _ _ a d
    intro u v
    exact agree _ _ _ _ (aux u) (aux v)

-- No term can split equal signatures. A single actor can be built
-- exactly when its signature is isolated. A provided true unit is explicit.
variable {A : Type} (tag : A → I → Bool)
def coord (a : A) := ev (· ^^ ·) (tag a) (· && ·)
theorem same (a d : A) (h : ∀ i, tag a i = tag d i) :
    coord tag a = coord tag d := by unfold coord; rw [funext h]
def block (unit : I) (p : I → Bool) : List I → Term I
 | [] => .var unit
 | i::is => .gate (if p i then .var i else .sum (.var unit) (.var i)) (block unit p is)
theorem evaluate (unit : I) (one : ∀ a, tag a unit = true) (p : I → Bool)
    (a : A) (is : List I) :
    coord tag a (block unit p is) = true ↔ ∀ i ∈ is, tag a i = p i := by
  induction is with
  | nil => simp [coord,block,ev,one]
  | cons i is ih =>
    unfold coord at *
    cases h : p i <;> simp [block,h,ev,one,ih]
theorem isolate (unit : I) (one : ∀ a, tag a unit = true)
    (is : List I) (all : ∀ i, i ∈ is) (a : A) :
    (∃ t, ∀ d, coord tag d t = true ↔ d = a) ↔
      ∀ d, (∀ i, tag d i = tag a i) → d = a := by
  constructor
  · rintro ⟨t,h⟩ d hd
    apply (h d).mp
    rw [same tag d a hd]
    exact (h a).mpr rfl
  · intro h
    refine ⟨block unit (tag a) is, fun d => ?_⟩
    rw [evaluate tag unit one]
    exact ⟨fun k => h d (fun i => k i (all i)), by rintro rfl i _; rfl⟩

#print axioms effective
#print axioms metric
#print axioms closedTriangle
#print axioms criterion
#print axioms same
#print axioms evaluate
#print axioms isolate
end Contact
