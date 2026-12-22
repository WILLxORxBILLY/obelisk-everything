import Std
set_option autoImplicit false
namespace Controller

-- Indices 0,1,2,3 stand for starts 0,2,4,6.
abbrev Start := Fin 4
abbrev Amp := Start → Fin 512 → Int
def dark (v : Amp) := ∀ i j, v i j = 0
def live (u : Amp) := ∃ i j, u i j ≠ 0

-- Six cross-start identities from oblivious.json. The named expressions
-- are evaluations of the twisted rows at the SAME coefficient vector.
def equations (u v : Amp) : Prop :=
  let r := v 1 131 - v 1 134 - v 1 143 - v 1 163
  let s := 2 * v 1 10 - 2 * v 1 34
  let p := 4 * v 0 10 - 4 * v 0 34
  let q := v 0 137 - v 0 141 + v 0 164
  2 * u 0 137 = r + s + 2 * q ∧
  2 * u 1 137 = r - s + p + 2 * v 1 137 - 2 * v 0 141 + 2 * v 0 164 ∧
  u 1 140 = q ∧
  2 * u 2 137 = r + s + 2 * v 0 164 ∧
  2 * u 3 137 = r - s + p + 2 * v 1 141 - 2 * v 0 141 + 2 * v 0 164 ∧
  u 3 140 = q

def pivots (u : Amp) := u 0 137 = 0 ∧ u 1 137 = 0 ∧ u 1 140 = 0 ∧
    u 2 137 = 0 ∧ u 3 137 = 0 ∧ u 3 140 = 0

theorem commonDark (u v : Amp) (e : equations u v)
    (span : dark v → pivots u → dark u) (h : dark v) : ¬live u := by
  unfold dark at h
  simp only [equations, h] at e
  have z : pivots u := by unfold pivots; omega
  rintro ⟨i,j,yes⟩
  exact yes (span h z i j)

def detects (u v : Amp) (i : Start) :=
  (∀ j, v i j = 0) ∧ (∃ j, u i j ≠ 0)
def bit (i : Start) := decide (i.val % 2 = 1)

theorem oneBit {X : Type} (U V : X → Amp)
    (equ : ∀ x, equations (U x) (V x))
    (span : ∀ x, dark (V x) → pivots (U x) → dark (U x))
    (b d : X) (hb : ∀ i, bit i = false → detects (U b) (V b) i)
    (hd : ∀ i, bit i = true → detects (U d) (V d) i) :
    (¬ ∃ x, ∀ i, detects (U x) (V x) i) ∧
    (∃ f : Bool → X, ∀ i, detects (U (f (bit i))) (V (f (bit i))) i) := by
  constructor
  · rintro ⟨x,h⟩
    obtain ⟨j,hj⟩ := (h 0).2
    exact commonDark (U x) (V x) (equ x) (span x) (fun i => (h i).1) ⟨0,j,hj⟩
  · refine ⟨fun z => if z then d else b, fun i => ?_⟩
    cases h : bit i
    · exact hb i h
    · exact hd i h

#print axioms commonDark
#print axioms oneBit
end Controller

namespace Opposite
abbrev G := Fin 8
def prodQ (g a : G) : G :=
  let x := g.val % 2
  let y := g.val / 2 % 2
  let u := a.val % 2
  let v := a.val / 2 % 2
  ⟨((x ^^^ u) + 2 * (y ^^^ v) + 4 * (g.val / 4 ^^^ a.val / 4 ^^^ x*u ^^^ y*v ^^^ y*u)) % 8,by omega⟩
def inverse (a : G) : G := if a.val % 4 = 0 then a else ⟨(a.val+4)%8,by omega⟩

theorem pair : ∀ k a b : G,
    (prodQ k a = b ↔ prodQ (inverse k) b = a) ∧
    (prodQ k a = b → b.val % 2 = (k.val % 2 + a.val % 2) % 2) := by
  decide +kernel
theorem bits : ∀ k : G, inverse (inverse k) = k ∧
    (inverse k).val % 4 = k.val % 4 := by decide +kernel
-- A moved leg in the active four is matched to the reflected index 3−i
-- in the opposite active four, after undoing the turn on the first side.
def partner (a i : Nat) := (a+4+(3-(i+2)%4))%8
theorem matching : ∀ a i : Fin 4,
    partner (2*a.val) i.val = (2*a.val+4+(i.val ^^^ 1))%8 ∧
    ((i.val ^^^ 1)<2 ↔ i.val<2) := by decide +kernel
-- With the parked tags paired in this order, the difference of the
-- sign exponents is zero for any accepted offset parity.
def phase (x e a : Nat) := x * e * a
theorem phaseFour : ∀ x e f g h a b c d : Fin 2,
    (e.val+f.val+g.val+h.val)%2 = 0 →
    (phase x e a + phase x f b + phase x g c + phase x h d)%2 =
    (phase x e ((x.val+a.val)%2) + phase x f ((x.val+b.val)%2) +
     phase x g ((x.val+c.val)%2) + phase x h ((x.val+d.val)%2))%2 := by
  decide +kernel
#print axioms pair
#print axioms bits
#print axioms matching
#print axioms phaseFour
end Opposite
