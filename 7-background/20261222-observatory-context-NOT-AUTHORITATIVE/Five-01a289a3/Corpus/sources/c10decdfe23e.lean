import Seam

/-! A summary of open relations must be usable when a homogeneous relation
is attached at either port. It need not be injective or linear. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Bond
open Context
set_option maxHeartbeats 7000000
abbrev Read := G → Rel → Rec

def Glues (E : Read) (L R : Side) :=
  ∀ g h v,
    E (gmul h g) (join (edge h blank) (edge g v)) = L.act h (E g (edge g v)) ∧
    E (gmul g h) (join (edge g v) (edge h blank)) = R.act h (E g (edge g v))

def atZero (E : Read) (v : Rec) := E 0 (edge 0 v)
def Separate (E : Read) := atZero E markBit ≠ atZero E (plusR markBit signBit)
def Faithful (E : Read) := ∀ x y, atZero E x = atZero E y → x = y

theorem identityPort (v : Rec) : edge 0 v = slip v := by
  funext u w; apply propext
  rw [slip_law]
  unfold edge
  rw [normal, sides.2.2,show (aa 0 == 1) = false by decide,shear_zero]

theorem relations (E : Read) (L R : Side) (h : Glues E L R) (p : G) (v : Rec) :
    E p (edge p v) = L.act p (atZero E v) ∧
    E p (edge p (parity.act p v)) = R.act p (atZero E v) := by
  have a := (h 0 p v).1
  have b := (h 0 p v).2
  have idG : ∀ g : G, gmul 0 g = g ∧ gmul g 0 = g := by decide
  rw [glue,(idG p).2,parity.fixed,(unit v).2] at a
  rw [glue,(idG p).1,(unit _).1] at b
  exact ⟨a,b⟩

-- No preferred frame. The two actions must be conjugate through the
-- actual signal carried by the homogeneous bond.
theorem bridge (E : Read) (L R : Side) (h : Glues E L R) (p : G) (v : Rec) :
    L.act p (atZero E (parity.act p v)) = R.act p (atZero E v) :=
  (relations _ _ _ h p (parity.act p v)).1.symm.trans (relations _ _ _ h p v).2

theorem separation (E : Read) (L R : Side) (h : Glues E L R) (p : G) :
    L.act p (atZero E markBit) ≠ R.act p (atZero E markBit) ↔
    aa p = 1 ∧ Separate E := by
  rw [← bridge E L R h, Separate]
  have inj (x y : Rec) : L.act p x = L.act p y ↔ x = y :=
    ⟨L.inject p _ _,congrArg _⟩
  rw [Ne,inj,normal,sides.2.2]
  by_cases e : aa p = 1
  · simp only [e,beq_self_eq_true,true_and]
    rfl
  · have he : (aa p == 1) = false := by simpa using e
    simp [he,e,shear_zero]

theorem faithful_split (E : Read) (hf : Faithful E) : Separate E :=
  fun e => (by decide : markBit ≠ plusR markBit signBit) (hf _ _ e)

theorem forced (E : Read) (L R : Side) (h : Glues E L R) (hs : Separate E) :
    ∀ p : G, code L p ≠ code R p ↔ aa p = 1 := by
  have key := (separation _ _ _ h tt).mpr ⟨by decide,hs⟩
  have bit : (atZero E markBit).1 = true := by
    cases e : atZero E markBit with
    | mk m d =>
      cases m
      · rw [e,L.fixed,R.fixed] at key
        contradiction
      · rfl
  intro p
  have test := separation _ _ _ h p
  rw [and_iff_left hs,normal,normal] at test
  have diff : ∀ x y d : Bool, shear x (true,d) ≠ shear y (true,d) ↔ x ≠ y := by decide
  have eu : atZero E markBit = (true,(atZero E markBit).2) := Prod.ext bit rfl
  rw [eu,diff] at test
  exact test

-- Both ports may be unnamed. Requiring stability under local changes
-- and preserving just the pure sign already entails separation.
def Stable (E : Read) :=
  ∀ u v w, atZero E u = atZero E v → atZero E (plusR u w) = atZero E (plusR v w)

theorem only_loss (E : Read) (h : Stable E) :
    Separate E ↔ atZero E blank ≠ atZero E signBit := by
  constructor
  · intro hs eq
    have e := h _ _ markBit eq
    rw [(unit _).2,commR signBit] at e
    exact hs e
  · intro hn eq
    have e := h _ _ markBit eq
    exact hn e

-- If either placement is lost, every sign is lost, including the
-- distinction between empty and a pure sign.
theorem symmetric_loss (E : Read) (S : Side) (h : Glues E S S) (stable : Stable E) :
    ∀ v, atZero E v = atZero E (plusR v signBit) := by
  have e : atZero E blank = atZero E signBit := by
    apply Classical.byContradiction
    intro hn
    exact ((forced E S S h ((only_loss _ stable).mpr hn) tt).mpr (by decide)) rfl
  intro v
  have eq := stable _ _ v e
  rw [(unit _).2,commR signBit] at eq
  exact eq

#print axioms bridge
#print axioms separation
#print axioms forced
#print axioms only_loss
#print axioms symmetric_loss
end TwistStudy.Bond
