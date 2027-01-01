import Std
set_option autoImplicit false
namespace Resident

theorem indist {H O : Type} (read : H → O) (want : H → Prop) (a b : H)
    (same : read a = read b) (yes : want a) (no : ¬ want b) :
    ¬ ∃ d : O → Prop, ∀ h, d (read h) ↔ want h := by
  rintro ⟨d, hd⟩
  have h := (hd a).mpr yes
  rw [same] at h
  exact no ((hd b).mp h)

variable {X : Type}
def Safe (a : X → X) (k : X → Prop) (r : X → X → Prop) :=
  ∀ x y, k x → k y → ¬ r y (a x)
theorem decideCut (a : X → X) (k : X → Prop) (r : X → X → Prop) :
    (∃ test : X → Prop, (∀ x, k x → test (a x)) ∧
      (∀ y z, k y → r y z → ¬ test z)) ↔ Safe a k r := by
  constructor
  · rintro ⟨_,h,g⟩ x y hx hy bad
    exact g y _ hy bad (h x hx)
  · intro ok
    refine ⟨fun z => ∃ x, k x ∧ z = a x, fun x hx => ⟨x,hx,rfl⟩, ?_⟩
    rintro y _ hy hz ⟨x,hx,rfl⟩
    exact ok x y hx hy hz

theorem reverseCut (a : X → X) (k : X → Prop) (r : X → X → Prop)
    (inv : ∀ x, a (a x) = x) (sym : ∀ x y, r x y → r y x) :
    Safe a k r ↔ Safe a (fun z => k (a z)) r := by
  constructor
  · intro ok x y hx hy bad
    apply ok (a y) (a x) hy hx
    rw [inv]
    exact sym _ _ bad
  · intro ok x y hx hy bad
    apply ok (a y) (a x) (by simpa only [inv] using hy) (by simpa only [inv] using hx)
    rw [inv]
    exact sym _ _ bad

theorem noSkip (a : X → X) (k : X → Prop) (r : X → X → Prop)
    (ok : Safe a k r) (idle : ∀ x, r x x) (z : X) (hz : k z) :
    ¬ k (a z) := fun hy => ok z (a z) hz hy (idle (a z))

theorem clone (a : X → X) (k : X → Prop) (r : X → X → Prop)
    (same : ∀ x, r x (a x)) (z : X) (hz : k z) : ¬ Safe a k r :=
  fun ok => ok z z hz hz (same z)

-- Restrict X to the active affine half, c to a rival preserving it.
theorem invariant (a c : X → X) (k : X → Prop)
    (partition : ∀ x, k (a x) ↔ ¬ k x) (inv : ∀ x, a (a x) = x) :
    (∀ x, k x → ¬ ∃ y, k y ∧ c x = a y) ↔
    ∀ x, k x → k (c x) := by
  constructor
  · intro ok x hx
    exact Classical.byContradiction fun h => ok x hx
      ⟨a (c x), (partition _).mpr h, (inv _).symm⟩
  · rintro ok x hx ⟨y,hy,eq⟩
    have h := ok x hx
    rw [eq] at h
    exact (partition _).mp h hy

-- Coordinates at the line. cm=B(m,c), cs=B(s,c), hit=B(c,Z).
theorem outward : ∀ cm cs hit : Bool, (cm = false → cs = false) →
    ((true ^^ (hit && cm)) && (hit && cs)) = false := by decide
theorem inward : ∀ cm cs hit : Bool, (cm = false → cs = false) →
    ((true ^^ (hit && cm)) && !(true ^^ (hit && cs))) = false := by decide
def decode (a b c d : Bool) := (c ^^ !a, d ^^ b ^^ !a)
theorem payload : ∀ a b, decode a b true true = (a, b ^^ a) := by decide
theorem undo : ∀ a b, decode a (b ^^ a) true true = (a,b) := by decide
theorem rival {n : Nat} (w z m c : BitVec n) (hit : Bool)
    (ne : w ≠ z ^^^ m) (eq : (if hit then w ^^^ c else w) = z ^^^ m) :
    hit = true ∧ c = w ^^^ z ^^^ m := by
  cases hit
  · exact (ne eq).elim
  · refine ⟨rfl, ?_⟩
    change w ^^^ c = z ^^^ m at eq
    rw [BitVec.xor_assoc, ← eq, ← BitVec.xor_assoc, BitVec.xor_self, BitVec.zero_xor]

def R (t : X → X → X) (p : X × X) := (t p.1 p.2, p.1)
def I (t : X → X → X) (p : X × X) := (p.2, t p.2 p.1)
theorem openClose (t : X → X → X) (inv : ∀ a b, t a (t a b) = b) (p : X × X) :
    I t (R t p) = p := by simp [I,R,inv]
theorem closePreimage (t : X → X → X) (inv : ∀ a b, t a (t a b) = b) (x y z : X) :
    t x z = y ↔ z = t x y := by
  constructor
  · intro h
    rw [← h, inv]
  · rintro rfl
    apply inv

#print axioms indist
#print axioms decideCut
#print axioms reverseCut
#print axioms noSkip
#print axioms clone
#print axioms invariant
#print axioms outward
#print axioms inward
#print axioms payload
#print axioms undo
#print axioms rival
#print axioms openClose
#print axioms closePreimage
end Resident
