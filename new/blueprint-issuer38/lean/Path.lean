import Std
namespace Issuer38Path

-- Zero denotes launch, k>0 is the tag left by the last station k-1.
-- Only indices below m are read. Every j < k has received the tag, and
-- every other j either shares that block or remains fresh.
def Prefix (m k : Nat) (z : Nat → Nat) : Prop :=
  (∀ j, j < k → z j = k) ∧ (∀ j, j < m → z j = k ∨ z j = 0)

def Self (z : Nat → Nat) (j : Nat) : Prop := z j = j+1
def Hot (m : Nat) (z : Nat → Nat) (j : Nat) : Prop :=
  z j = 0 ∨ (j = 0 ∧ z j = m) ∨ (0 < j ∧ z j = j)
def Enabled (m : Nat) (z : Nat → Nat) (j : Nat) : Prop :=
  Hot m z j ∧ (j = 0 ∨ Self z (j-1))

theorem uniqueNext {m k : Nat} {z : Nat → Nat} (hm : k < m)
    (h : Prefix m k z) {j : Nat} (hj : j < m) : Enabled m z j ↔ j = k := by
  unfold Enabled Hot Self
  have e := h.2 j hj
  have f := h.2 (j-1) (by omega)
  have g := h.1 j
  have l := h.1 (j-1)
  omega

-- A static partition is encoded by equality of the block function p.
-- Prior to the first new block only the root block has been touched.
variable {B : Type} [DecidableEq B]
def state (p : Nat → B) (k j : Nat) := if p j = p 0 then k else 0
def write (p : Nat → B) (z : Nat → Nat) (k j : Nat) :=
  if p j = p k then k+1 else z j

theorem wired {m k : Nat} {p : Nat → B}
    (same : ∀ j, j < k → p j = p 0) : Prefix m k (state p k) := by
  constructor
  · intro j hj
    simp [state,same j hj]
  · intro j _
    unfold state
    split <;> simp

theorem advance {m k : Nat} {p : Nat → B}
    (same : ∀ j, j < k → p j = p 0) (inside : p k = p 0) :
    write p (state p k) k = state p (k+1) ∧ Prefix m (k+1) (state p (k+1)) := by
  constructor
  · funext j
    by_cases h : p j = p 0 <;> simp [write,state,inside,h]
  · apply wired
    intro j hj
    by_cases e : j = k
    · exact e.symm ▸ inside
    · exact same j (by omega)

theorem firstOutside {k : Nat} {p : Nat → B} (hk : 0 < k) :
    state p k k = 0 ↔ p k ≠ p 0 := by
  unfold state
  split <;> simp_all [Nat.ne_of_gt hk]

#print axioms uniqueNext
#print axioms wired
#print axioms advance
#print axioms firstOutside
end Issuer38Path
