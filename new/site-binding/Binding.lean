import Operational
namespace Binding
open Operational

/-- Any realizer of a decision on observations must agree across aliases. -/
theorem factors {H O D : Type} [Nonempty D] (observe : H → O) (goal : H → D) :
    (∃ f : O → D, ∀ h, f (observe h) = goal h) ↔
    (∀ h k, observe h = observe k → goal h = goal k) := by
  constructor
  · rintro ⟨f, g⟩ h k e
    rw [← g h, ← g k, e]
  · intro h
    classical
    let f (o : O) := if he : ∃ t, observe t = o then goal (Classical.choose he)
                      else Classical.choice (inferInstance : Nonempty D)
    refine ⟨f, ?_⟩
    intro x
    have he : ∃ t, observe t = observe x := ⟨x, rfl⟩
    unfold f
    rw [dite_eq_left he]
    exact h _ _ (Classical.choose_spec he)

theorem noBinding {X O : Type} (x : X) (visible : X → O) :
    ¬ ∃ f : O → Bool, ∀ h : X × Bool, f (visible h.1) = h.2 := by
  rintro ⟨f,g⟩
  have t : f (visible x) = true := g (x,true)
  have s : f (visible x) = false := g (x,false)
  rw [t] at s
  contradiction

/-- Atomic difference at the intended target. A miss has the same read as a skip. -/
theorem atomic : ∀ served hit aperture : Bool,
    ((served && hit) && aperture) = true ↔ served = true ∧ hit = true ∧ aperture = true := by
  decide +kernel

theorem restore : ∀ old fire : Bool, ((old ^^ fire) ^^ fire) = old := by decide +kernel
theorem hidden : ∀ x y : Bool, ((x ^^ true) ^^ (y ^^ true)) = (x ^^ y) := by decide +kernel

abbrev V := BitVec 8
def b (x y : V) : Bool :=
  let z := (((x &&& 85) <<< 1) ||| ((x &&& 170) >>> 1)) &&& y
  z.getLsbD 0 ^^ z.getLsbD 1 ^^ z.getLsbD 2 ^^ z.getLsbD 3 ^^
  z.getLsbD 4 ^^ z.getLsbD 5 ^^ z.getLsbD 6 ^^ z.getLsbD 7
def q (x : V) : Bool :=
  let z := x &&& (x >>> 1)
  z.getLsbD 0 ^^ z.getLsbD 2 ^^ z.getLsbD 4 ^^ z.getLsbD 6 ^^ x.getLsbD 6
def detected (x : V) := b 251 x || b 71 x || b 93 x || b 116 x

theorem detector : ∀ x : V, q x = true → detected x = true := by decide +kernel
theorem blind : q 71 = false ∧ detected 71 = false ∧ b 128 71 = true := by decide +kernel
theorem pulses : ∀ x : BitVec 3, x.toNat < 6 →
    detected (1 <<< x.toNat) = true := by decide +kernel

/-- One nonzero factor in a cancellative product suffices to recover the address. -/
theorem sparse {I Y K : Type} (mix : I → Y → K) (zero : Y)
    (cancel : ∀ a c y, y ≠ zero → mix a y = mix c y → a = c)
    (i j : I) (x y : Y) (h : x ≠ zero)
    (eq : (x,mix i x) = (y,mix j y)) : i = j ∧ x = y := by
  obtain ⟨rfl, g⟩ := Prod.mk.inj eq
  exact ⟨cancel _ _ _ h g,rfl⟩

/-- Given the radical-contact vector, nonsingularity is one affine equation
    on the corrected internal comparisons. Here the first coefficient is one. -/
theorem pivot : ∀ a b x y z : Bool,
    (x ^^ (a && y) ^^ (b && z)) = true ↔ x = (true ^^ (a && y) ^^ (b && z)) := by
  decide +kernel

def three (a b c j : Col) : Bool :=
  !unique a b c j && (dot5 a j ^^ dot5 b j ^^ dot5 c j)
def reduced (a b c : Col) : Bool :=
  unique a b c 2 && three a b c 3 && unique a b c 5 && !unique a b c 9 && three a b c 24
set_option maxRecDepth 16384
set_option maxHeartbeats 14000000
theorem candidates : ∀ a b c : Col, a ≤ b → b ≤ c → reduced a b c = true →
    (a=9 ∧ b=10 ∧ c=21) ∨ (a=9 ∧ b=13 ∧ c=18) ∨ (a=10 ∧ b=13 ∧ c=17) ∨
    (a=10 ∧ b=17 ∧ c=21) ∨ (a=13 ∧ b=13 ∧ c=22) ∨ (a=13 ∧ b=14 ∧ c=21) ∨
    (a=14 ∧ b=21 ∧ c=21) ∨ (a=17 ∧ b=18 ∧ c=21) ∨ (a=21 ∧ b=21 ∧ c=22) := by
  decide +kernel

theorem shorter (a b c : Col) (h : BitVec 3) (ab : a ≤ b) (bc : b ≤ c)
    (charge : oddCount a b c h = 120) :
    reduced a b c = true ↔ (a=10 ∧ b=17 ∧ c=21 ∧ h=1) := by
  constructor
  · intro obs
    rcases candidates a b c ab bc obs with ⟨rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl⟩ |
      ⟨rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl⟩ |
      ⟨rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl⟩
    all_goals revert charge; revert h; decide +kernel
  · rintro ⟨rfl,rfl,rfl,rfl⟩
    decide +kernel
end Binding
#print axioms Binding.factors
#print axioms Binding.noBinding
#print axioms Binding.atomic
#print axioms Binding.restore
#print axioms Binding.hidden
#print axioms Binding.detector
#print axioms Binding.blind
#print axioms Binding.pulses
#print axioms Binding.sparse
#print axioms Binding.pivot
#print axioms Binding.candidates
#print axioms Binding.shorter
