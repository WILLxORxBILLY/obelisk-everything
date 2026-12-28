-- Isolated proof of the fibre equivalence. No project imports.
namespace Obelisk
variable {X Y Z : Type}
theorem recovery_iff_constant_on_fibres (read : X → Y) (target : X → Z) :
    (∃ decode : {y // ∃ x, read x = y} → Z, ∀ x, decode ⟨read x, x, rfl⟩ = target x) ↔
    (∀ x x', read x = read x' → target x = target x') := by
  constructor
  · rintro ⟨decode, correct⟩ x x' same
    rw [← correct x, ← correct x']
    exact congrArg decode (Subtype.ext same)
  · intro constant
    refine ⟨fun y => target (Classical.choose y.property), ?_⟩
    intro x
    exact constant _ x (Classical.choose_spec (show ∃ x', read x' = read x from ⟨x, rfl⟩))
end Obelisk

namespace Additive
variable {X Y Z I : Type}
theorem coverage (read : X → Y) (target : X → I → Z) (visible : I → Prop)
    (seen : ∀ i, visible i → ∀ x y, read x = read y → target x i = target y i)
    (missed : ∀ i, ¬visible i → ∃ x y, read x = read y ∧ target x i ≠ target y i) :
    (∃ decode : {y // ∃ x, read x = y} → I → Z, ∀ x, decode ⟨read x, x, rfl⟩ = target x)
      ↔ ∀ i, visible i := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h i
    apply Classical.byContradiction
    intro m
    obtain ⟨x,y,e,ne⟩ := missed i m
    exact ne (congrFun (h x y e) i)
  · intro h x y e
    exact funext (fun i => seen i (h i) x y e)

-- Descent of a linear assignment through an arbitrary surjection
-- is the same fibre criterion, applied to formal sums of sections.
theorem linearDescent (toAmbient : X → Y) (label : X → Z) (sum : X → X → X)
    (zeroY : Y) (zeroZ : Z) (atZero : ∃ t, toAmbient t = zeroY ∧ label t = zeroZ)
    (cancelY : ∀ x y, toAmbient (sum x y) = zeroY ↔ toAmbient x = toAmbient y)
    (cancelZ : ∀ x y, label (sum x y) = zeroZ ↔ label x = label y) :
    (∃ decode : {y // ∃ x, toAmbient x = y} → Z, ∀ x, decode ⟨toAmbient x, x, rfl⟩ = label x)
    ↔ (∀ x, toAmbient x = zeroY → label x = zeroZ) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  obtain ⟨t,ht,hz⟩ := atZero
  constructor
  · intro h x k
    exact (h x t (k.trans ht.symm)).trans hz
  · intro h x y k
    exact (cancelZ x y).mp (h _ ((cancelY x y).mpr k))
-- A scalar quadratic vanishing on sections, with a nonzero mixed
-- polarization between them, rules out every common forced subspace.
theorem separation {V : Type} (sum : V → V → V) (qs : (V → Bool) → Prop)
    (A B : V → Prop) (q : V → Bool) (hq : qs q)
    (xy : ∃ x y, A x ∧ B y ∧ q (sum x y) = true) :
    ¬ ∃ W : V → Prop,
      (∀ x, A x → W x) ∧ (∀ y, B y → W y) ∧
      (∀ x y, W x → W y → W (sum x y)) ∧
      (∀ f, qs f → ∀ z, W z → f z = false) := by
  rintro ⟨W,ha,hb,hc,forced⟩
  obtain ⟨x,y,hx,hy,eq⟩ := xy
  have hz := forced q hq _ (hc _ _ (ha x hx) (hb y hy))
  rw [eq] at hz
  contradiction

-- On a fibre {a,a+p}, with p singular, the two tests are one
-- nonsingularity test and one linear polar equation.
theorem pairTest {V : Type} (add : V → V → V) (q : V → Bool)
    (B : V → V → Bool)
    (polar : ∀ a b, q (add a b) = xor (xor (q a) (q b)) (B a b))
    (a p : V) (hp : q p = false) :
    (q a = true ∧ q (add a p) = true) ↔ (q a = true ∧ B a p = false) := by
  rw [polar, hp]
  cases q a <;> cases B a p <;> decide

def minus (a b c d : Bool) : Bool :=
  xor (xor (xor (a && b) (a && c)) (xor (a && d) (b && c)))
     (xor (b && d) (c && d))
def cap (a b c d : Bool) : Bool :=
  match a,b,c,d with
  | true,false,false,false | false,true,false,false | false,false,true,false
  | false,false,false,true | true,true,true,true => true
  | _,_,_,_ => false

theorem fivePoints : ∀ a b c d : Bool,
    (minus a b c d = false ∧ (a || b || c || d) = true) ↔ cap a b c d = true := by
  decide

theorem noTriple : ∀ a b c d e f g h : Bool,
    cap a b c d = true → cap e f g h = true →
    cap (xor a e) (xor b f) (xor c g) (xor d h) = false := by
  decide

theorem oddRelation : ∀ a b c d t : Bool,
    xor a t = false → xor b t = false → xor c t = false → xor d t = false →
    xor (xor (xor (xor a b) c) d) t = true →
    a = true ∧ b = true ∧ c = true ∧ d = true ∧ t = true := by
  decide

#print axioms coverage
#print axioms linearDescent
#print axioms separation
#print axioms pairTest
#print axioms fivePoints
#print axioms noTriple
#print axioms oddRelation
end Additive
