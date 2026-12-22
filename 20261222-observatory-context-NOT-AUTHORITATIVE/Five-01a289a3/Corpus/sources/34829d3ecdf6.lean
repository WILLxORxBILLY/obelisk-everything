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

namespace Plucker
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

def dot (a b c d e f : Bool) : Bool := xor (xor (a && d) (b && e)) (c && f)
def old (a b c d e f : Bool) : Bool :=
  xor (dot a b c d e f) (xor (d || e || f) (d && e && f))
theorem shear : ∀ a b c d e f : Bool, old a b c d e f =
    dot (xor a (xor d (xor e f))) (xor b (xor e f)) (xor c f) d e f := by decide

-- A matrix of intersection dimensions between generator planes.
theorem parityTriangle (m : I → I → Nat) (family : I → Bool)
    (parity : ∀ i j, m i j % 2 = 1 ↔ family i = family j)
    (a b c : I) : (m a b + m b c + m c a) % 2 = 1 := by
  have ab := parity a b
  have bc := parity b c
  have ca := parity c a
  cases ha : family a <;> cases hb : family b <;> cases hc : family c <;>
    simp [ha, hb, hc] at ab bc ca <;> omega

-- If a maximal totally singular subspace W has a transverse lift y
-- on each member of a spanning family of sections, y lies in W.
variable {V C : Type}
theorem transverse (add : V → V → V) (f : V → Bool) (B : V → V → Bool)
    (W : V → Prop) (K : C → V → Prop) (good : C → Prop)
    (polar : ∀ x y, f (add x y) = xor (xor (f x) (f y)) (B x y))
    (bilinear : ∀ x y z, B x (add y z) = xor (B x y) (B x z))
    (closedW : ∀ x y, W x → W y → W (add x y))
    (closedK : ∀ c x y, K c x → K c y → K c (add x y))
    (zeroW : ∀ x, W x → f x = false)
    (zeroK : ∀ c x, K c x → f x = false)
    (maximal : ∀ y, (∀ x, W x → B x y = false) → W y)
    (y : V) (shift : ∀ c, good c → ∃ w, W w ∧ K c (add w y))
    (spanning : (∀ c, good c → ∀ x, W x → K c x → B x y = false) →
       ∀ x, W x → B x y = false) : W y := by
  apply maximal
  apply spanning
  intro c g x wx kx
  obtain ⟨w,ww,kw⟩ := shift c g
  have e := polar x w
  rw [zeroW _ (closedW _ _ wx ww), zeroW x wx, zeroW w ww] at e
  have b : B x w = false := by simpa using e.symm
  have h := polar x (add w y)
  rw [zeroK c _ (closedK c _ _ kx kw), zeroK c x kx, zeroK c _ kw, bilinear, b] at h
  simpa using h.symm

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
#print axioms coverage
#print axioms shear
#print axioms parityTriangle
#print axioms transverse
#print axioms linearDescent
end Plucker
