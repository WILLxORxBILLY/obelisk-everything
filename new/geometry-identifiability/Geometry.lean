import Std
namespace Geometry
variable {V I X Y Z : Type}

/-- Closure with positive maker steps only. -/
inductive Made (B : V → V → Prop) (add : V → V → V) (F : V → Prop) : V → Prop
| seed {a} : F a → Made B add F a
| hit {a b} : Made B add F a → Made B add F b → B a b → Made B add F (add a b)

variable {B : V → V → Prop} {add : V → V → V} {F G : V → Prop}

theorem transport {B' : X → X → Prop} {add' : X → X → X} {H : X → Prop} (u : V → X)
    (seed : ∀ x, F x → Made B' add' H (u x))
    (comp : ∀ x y, B x y → B' (u x) (u y))
    (sum : ∀ x y, B x y → u (add x y) = add' (u x) (u y))
    {x} (h : Made B add F x) : Made B' add' H (u x) := by
  induction h with
  | seed t => exact seed _ t
  | hit _ _ p l r => rw [sum _ _ p]; exact .hit l r (comp _ _ p)

theorem sub (s : ∀ v, F v → Made B add G v)
    {v} (a : Made B add F v) : Made B add G v :=
  transport id s (fun _ _ p => p) (fun _ _ _ => rfl) a

/-- One reversible positive replacement with the rest U held fixed. -/
def adjoin (U : V → Prop) (v x : V) := U x ∨ x = v

theorem slide (U : V → Prop) (a b : V) (ha : U a)
    (h : B a b) (h' : B a (add a b)) (cancel : add a (add a b) = b) (v : V) :
    Made B add (adjoin U b) v ↔ Made B add (adjoin U (add a b)) v := by
  constructor
  · apply sub
    rintro x (u | rfl)
    · exact .seed (.inl u)
    · have hh := (Made.hit (add := add) (F := adjoin U (add a x))
        (.seed (.inl ha)) (.seed (.inr rfl)) h')
      rw [cancel] at hh
      exact hh
  · apply sub
    rintro x (u | eq)
    · exact .seed (.inl u)
    · rw [eq]
      exact .hit (.seed (.inl ha)) (.seed (.inr rfl)) h

/-- Test orbits by a relation. Decoding only requires a classifying value,
    so no free choice of representatives is used here. -/
def Agree (test : I → X → Y) (panel : I → Prop) (x z : X) :=
  ∀ i, panel i → test i x = test i z

theorem identification (test : I → X → Y) (panel : I → Prop) (cls : X → Z) :
    (∀ x z, Agree test panel x z → cls x = cls z) ↔
    (∀ x z, cls x ≠ cls z → ∃ i, panel i ∧ test i x ≠ test i z) := by
  classical
  constructor
  · intro h x z ne
    apply Classical.byContradiction
    intro miss
    apply ne
    apply h
    intro i hi
    exact Classical.byContradiction fun neq => miss ⟨i, hi, neq⟩
  · intro h x z same
    apply Classical.byContradiction
    intro ne
    obtain ⟨i,hi,bad⟩ := h x z ne
    exact bad (same i hi)

/-- A rival at every missing site makes edge coverage exact.
    Rival and closed roster are separate hypotheses, as in the written proof. -/
theorem edgeCover (used : I → V → Prop) (read : I → X → Y) (target : X)
    (rival : ∀ v, ∃ z, target ≠ z ∧ ∀ i, ¬ used i v → read i target = read i z)
    (closed : ∀ z, (∀ v, ∃ i, used i v ∧ read i target = read i z) → target = z)
    (p : I → Prop) :
    (∀ z, Agree read p target z → target = z) ↔ ∀ v, ∃ i, p i ∧ used i v := by
  constructor
  · intro h v
    apply Classical.byContradiction
    intro miss
    obtain ⟨z,ne,ok⟩ := rival v
    exact ne (h z (fun i hi => ok i (fun u => miss ⟨i,hi,u⟩)))
  · intro cover z h
    apply closed
    intro v
    obtain ⟨i,hi,u⟩ := cover v
    exact ⟨i,u,h i hi⟩

/-- Locality of the rank-one update x_i ↦ x_i + a_i b_j on input j. -/
theorem locality (allowed : I → I → Prop) (axis dual : I → Bool) :
    (∀ i j, ¬ allowed i j → (axis i && dual j) = false) ↔
    (∀ i j, axis i = true → dual j = true → allowed i j) := by
  constructor
  · intro h i j a b
    apply Classical.byContradiction
    intro bad
    have eq := h i j bad
    rw [a,b] at eq
    cases eq
  · intro h i j bad
    cases hi : axis i <;> cases hj : dual j
    · rfl
    · rfl
    · rfl
    · exact False.elim (bad (h i j hi hj))

theorem quadraticTransport : ∀ qx qa b : Bool,
    ((qx ^^ (b && (qa ^^ true))) ^^ (b && (!qa))) = qx := by decide +kernel

theorem transportUnique (g : X → X) (onto : ∀ y, ∃ x, g x = y) (q p r : X → Y)
    (hp : ∀ x, p (g x) = q x) (hr : ∀ x, r (g x) = q x) :
    ∀ y, p y = r y := by
  intro y
  obtain ⟨x,rfl⟩ := onto y
  exact (hp x).trans (hr x).symm

theorem alias (read : X → Y) (step : Y → I → Y) {x z} (tie : read x = read z)
    (program : List I) : program.foldl step (read x) = program.foldl step (read z) := by
  rw [tie]

/-- If a release must select a single class on a common cut, both agree. -/
theorem release (cut : X → Y) (answer : X → Z) (ok : Y → Z → Prop)
    (live : ∀ x, ∃ z, ok (cut x) z)
    (valid : ∀ x z, ok (cut x) z → answer x = z)
    {x y} (tie : cut x = cut y) : answer x = answer y := by
  obtain ⟨z,h⟩ := live x
  have e := valid x z h
  rw [tie] at h
  exact e.trans (valid y z h).symm

/-- A binary gauge always leaves the closed matching product unchanged. -/
theorem appendSquare : ∀ p q a b c : Bool,
    ((p ^^ a ^^ b) ^^ (q ^^ b ^^ c)) = (p ^^ q ^^ a ^^ c) := by decide +kernel
end Geometry

#print axioms Geometry.transport
#print axioms Geometry.slide
#print axioms Geometry.identification
#print axioms Geometry.edgeCover
#print axioms Geometry.locality
#print axioms Geometry.quadraticTransport
#print axioms Geometry.transportUnique
#print axioms Geometry.alias
#print axioms Geometry.release
#print axioms Geometry.appendSquare

namespace Geometry

/-- Adjacency on the five pinned sites with terminal zeros. -/
def pathDual (x : BitVec 5) := (x <<< 1) ^^^ (x >>> 1)

theorem pathRadical : ∀ x : BitVec 5,
    pathDual x = 0 ↔ x = 0 ∨ x = 21 := by decide +kernel

/-- Five-bit site coordinates 0, 2 and 4 map to the three cube masks. -/
theorem sumOfPins :
    (32 ^^^ 1 ^^^ 64 : BitVec 8) = 97 ∧
    (146 ^^^ 22 ^^^ 148 : BitVec 8) = 16 := by decide +kernel

/-- Each nonzero dual coefficient must see all three sites. This version
    of the locality test uses the actual closed-neighborhood masks. -/
def pathTurnLocal (dual : BitVec 8) (neighborhood : Nat → BitVec 8) :=
    (∀ i : Fin 8, dual.getLsbD i.val = true → neighborhood i.val &&& 21 = 21)

theorem noCenterObstruction (dual : BitVec 8) (neighborhood : Nat → BitVec 8)
    (noCenter : ∀ i : Fin 8, neighborhood i.val &&& 21 ≠ 21)
    (nonsingular : ∃ i : Fin 8, dual.getLsbD i.val = true) :
    ¬ pathTurnLocal dual neighborhood := by
  intro loc
  obtain ⟨i,hi⟩ := nonsingular
  exact noCenter i (loc i hi)
end Geometry
#print axioms Geometry.pathRadical
#print axioms Geometry.sumOfPins
#print axioms Geometry.noCenterObstruction
