import ObeliskV6.Bridges.QuaternionFourClass
/-! Counterexample to the common round-trip claim when order sensitivity
means some pair fails to commute. The normal form is a^u b^v c^r.
Here c is central, c²=a²=b² and ba=c²ab. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace RoundTripAudit
set_option maxHeartbeats 4000000

def a : G := 1
def b : G := 2
def c : G := 4
def s : G := 8
def u (g : G) := g.val % 2
def v (g : G) := g.val / 2 % 2
def r (g : G) := g.val / 4
def mul (g h : G) : G :=
  let e := u g * u h + v g * v h + v g * u h
  ⟨((u g + u h)%2 + 2*((v g + v h)%2) + 4*((r g + r h + 2*e)%4))%16, by omega⟩

def vis (g : G) : Nat := (u g + r g)%2 + 2*((v g + r g)%2)
def cpow : Fin 4 → G := fun n =>
  if n = 0 then 0 else if n = 1 then c else if n = 2 then mul c c else mul (mul c c) c

theorem laws : (∀ g h k, mul (mul g h) k = mul g (mul h k)) ∧
    (∀ g, mul 0 g = g ∧ mul g 0 = g ∧ ∃ h, mul g h = 0 ∧ mul h g = 0) := by decide +kernel

theorem generated : ∀ g : G, ∃ i j : Bool, ∃ t : Fin 4,
    mul (mul (if i then a else 0) (if j then b else 0)) (cpow t) = g := by decide +kernel

theorem projection : (∀ g, vis g < 4) ∧ (∀ g h, vis (mul g h) = (vis g ^^^ vis h)) ∧
    vis 0 = 0 ∧ vis a = 1 ∧ vis b = 2 ∧ vis c = 3 := by decide +kernel

theorem tests : s ≠ 0 ∧ mul a a = s ∧ mul b b = s ∧ mul c c = s ∧
    mul a b ≠ mul b a ∧
    mul (mul a b) c ≠ 0 ∧ mul (mul a c) b ≠ 0 ∧
    mul (mul b a) c ≠ 0 ∧ mul (mul b c) a ≠ 0 ∧
    mul (mul c a) b ≠ 0 ∧ mul (mul c b) a ≠ 0 := by decide +kernel

theorem failure : vis (mul (mul a b) c) = 0 ∧
    mul a (mul (mul a b) c) ≠ mul (mul (mul a b) c) a ∧
    (∀ g, mul c g = mul g c) ∧ mul (mul c c) (mul c c) = 0 := by decide +kernel

theorem no_iso (f : G → G) (inj : ∀ x y, f x = f y → x = y)
    (onto : ∀ y, ∃ x, f x = y) (hom : ∀ x y, f (mul x y) = gmul (f x) (f y)) : False := by
  have cen : ∀ y, gmul (f c) y = gmul y (f c) := by
    intro y
    obtain ⟨x,rfl⟩ := onto y
    rw [← hom, ← hom, failure.2.2.1 x]
  have exponent : ∀ x : G, (∀ y, gmul x y = gmul y x) → gmul x x = 0 := by decide +kernel
  have idemp : ∀ x : G, gmul x x = x → x = 0 := by decide +kernel
  have h0 : f 0 = 0 := idemp _ (by rw [← hom]; rfl)
  have hc : f (mul c c) = f 0 := by rw [hom, exponent _ cen, h0]
  exact tests.1 (tests.2.2.2.1.symm.trans (inj _ _ hc))

#print axioms laws
#print axioms generated
#print axioms projection
#print axioms tests
#print axioms failure
#print axioms no_iso
end RoundTripAudit
