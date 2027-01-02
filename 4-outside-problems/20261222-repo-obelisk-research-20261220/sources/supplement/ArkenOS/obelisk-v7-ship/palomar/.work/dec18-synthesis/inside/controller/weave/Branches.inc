import Capacity
namespace Weave
open Controller
variable {I X Y : Type} {b j : Nat}

-- A single tag chosen before an arbitrary branch. Each branch has its own
-- program. The same label must make every branch independently reversible.
def Shared (l : X ↪ Row j) (r : Y × Tag b ↪ Row j) (f : I → X → Y) :=
  ∃ t : X → Tag b, ∀ i, Both l (fun x => r (f i x,t x))
def conflict (f : I → X → Y) (x y : X) := x ≠ y ∧ ∃ i, f i x = f i y

theorem colouring (l : X ↪ Row j) (r : Y × Tag b ↪ Row j) (f : I → X → Y) :
    Shared l r f ↔ ∃ t : X → Tag b, ∀ x y, conflict f x y → t x ≠ t y := by
  constructor
  · rintro ⟨t,h⟩
    refine ⟨t,?_⟩
    rintro x y ⟨e,i,a⟩ d
    exact e (((pair_iff l r (fun z => (f i z,t z))).mp (h i)) (Prod.ext a d))
  · rintro ⟨t,h⟩
    refine ⟨t,fun i => (pair_iff l r (fun z => (f i z,t z))).mpr ?_⟩
    intro x y e
    obtain ⟨p,q⟩ := Prod.mk.inj e
    by_contra d
    exact h x y ⟨d,i,p⟩ q

theorem coarsest [Fintype X] [DecidableEq Y]
    (l : X ↪ Row j) (r : Y × Tag b ↪ Row j) (f : I → X → Y) (endpt : I)
    (h : ∀ i, Reads (f i) (f endpt)) :
    Shared l r f ↔ Fits (f endpt) b := by
  constructor
  · rintro ⟨t,e⟩
    exact (capacity l r _).mp ⟨t,e endpt⟩
  · intro e
    obtain ⟨t,q⟩ := (code_iff _ _).mpr e
    apply (colouring l r f).mpr
    refine ⟨t,?_⟩
    rintro x y ⟨d,i,a⟩ p
    exact d (q (Prod.ext ((Obelisk.recovery_iff_constant_on_fibres _ _).mp (h i) x y a) p))

def isolate (i x : Fin 3) := decide (x = i)
def source3 : Fin 3 ↪ Row 2 where
  toFun x := fun i => decide (x = i)
  inj' := by intro x y e; simpa using congrFun e y
def layout3 (b : Nat) (hb : 2^b ≤ 4) : Bool × Tag b ↪ Row 2 where
  toFun z := (number 2).symm (⟨z.1.toNat*4+z.2.val,by
    have h := z.2.isLt
    change z.2.val < 2^b at h
    have e : z.1.toNat ≤ 1 := by cases z.1 <;> decide
    norm_num;omega⟩)
  inj' := by
    rintro ⟨x,a⟩ ⟨y,d⟩ e
    have eq := congrArg Fin.val ((number 2).symm.injective e)
    have ha : a.val < 2^b := a.isLt
    have hd : d.val < 2^b := d.isLt
    cases x <;> cases y <;> simp [Fin.ext_iff] at eq ⊢ <;> omega

theorem triangle :
    (∀ i, ∃ t : Fin 3 → Tag 1, Both source3 (fun x => layout3 1 (by decide) (isolate i x,t x))) ∧
    ¬ Shared source3 (layout3 1 (by decide)) isolate ∧
    Shared source3 (layout3 2 (by decide)) isolate := by
  refine ⟨fun i => (capacity source3 _ (isolate i)).mpr ?_,?_,?_⟩
  · fin_cases i <;> unfold Fits <;> decide +kernel
  · rw [colouring]
    rintro ⟨t,h⟩
    have all : ∀ x y, x ≠ y → conflict isolate x y := by unfold conflict;decide +kernel
    have e : Function.Injective t := fun x y d => by
      by_contra u
      exact h x y (all x y u) d
    have := Fintype.card_le_of_injective t e
    simp [Tag] at this
  · apply (colouring _ _ _).mpr
    exact ⟨fun x => x.castSucc,fun x y h e => h.1 (Fin.castSucc_injective _ e)⟩
#print axioms colouring
#print axioms coarsest
#print axioms triangle
end Weave
