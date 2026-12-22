import CrossingOrder

/-! Remove the denominator restriction from the obstruction. M is an
additive abelian group. The map from sixteenths need only respect sums
and turns and keep a half-turn nonzero. Other phases in M are unrestricted. -/
namespace Cross.Phases
open Junction Lean.Grind
set_option maxHeartbeats 1200000
variable {M : Type} [IntModule M]

structure Scale (M : Type) [IntModule M] where
  f : Int → M
  add : ∀ x y, f (x+y) = f x + f y
  turns : ∀ x, Zero x → f x = 0
  half : f 8 ≠ 0

def clock16 : Scale (Fin 16) where
  f x := Fin.ofNat 16 (x%16).toNat
  add x y := by
    apply Fin.ext
    simp only [Fin.val_add,Fin.val_ofNat]
    omega
  turns x e := by unfold Zero at e; rw [e]; rfl
  half := by decide

variable (S : Scale M)
theorem sub (x y : Int) : S.f (x-y) = S.f x - S.f y := by
  have h := S.add (x-y) y
  rw [show x-y+y=x by omega] at h
  grind

abbrev LineM (M : Type) := K4 → K4 → M
def law (F : Obj) (p : LineM M) :=
  ∀ x y z, p y z - p x z + p x y = S.f (2*(F (turn x) (turn y) (turn z)-F x y z))

theorem castLaw {F : Obj} {p : Arrow} (e : Exchanges F p) :
    law S F (fun x y => S.f (p x y)) := by
  intro x y z
  have h := S.turns _ (e.1 x y z)
  rw [sub,S.add,sub] at h
  dsimp only
  grind

/-- The four-step obstruction only needs the generator equation, plus
the existence of a comparison of four steps with identity which agrees
at adjacent rows. It does not restrict intermediate comparison phases. -/
theorem fourSum {F : Obj} {p : Arrow} (f : invariant F halfTurn) (e : Exchanges F p) {v : LineM M}
    (u : law S F v) :
    v 0 1 + v 1 2 + v 2 3 + v 3 0 = S.f (readSquare p) := by
  have l := castLaw S e
  let d := fun x y => v x y - S.f (p x y)
  have rel (x y z : K4) : d y z - d x z + d x y = 0 := by
    have a := u x y z
    have b := l x y z
    simp only [d] at *
    grind
  have closed : d 0 1 + d 1 2 + d 2 3 + d 3 0 = 0 := by
    have i := rel 0 0 0
    have j := rel 0 1 2
    have k := rel 0 2 3
    have m := rel 0 3 0
    grind
  have a := e.2 0 1
  have b := e.2 1 2
  change (p 2 3 - p 0 1)%16 = 0 at a
  change (p 3 0 - p 1 2)%16 = 0 at b
  have h : Zero (p 0 1 + p 1 2 + p 2 3 + p 3 0 - readSquare p) := by
    have i := twiceLag f e
    change readSquare p = (2*((p 0 1 + p 1 2)%16))%16 at i
    unfold Zero
    omega
  have t := S.turns _ h
  simp only [sub,S.add] at t
  unfold d at closed
  grind

/-- A necessary fragment of any normalized weak cyclic system. Keep
arbitrary values for maps and comparison cells. Use only the equations
for adjoining 1 and for comparing the two ways of composing 1,i,1. -/
structure Fragment (F : Obj) (L : Nat → LineM M) (c : Nat → Nat → K4 → M) : Prop where
  gen : law S F (L 1)
  endMap : ∀ x y, L 4 x y = 0
  endCells : ∀ x, c 1 4 x = 0 ∧ c 4 1 x = 0
  fill : ∀ i x y, c i 1 y - c i 1 x - L (i+1) x y + L i x y +
    L 1 (atRow i x) (atRow i y) = 0
  assoc : ∀ i x, c 1 i x + c (i+1) 1 x - c i 1 (turn x) - c 1 (i+1) x = 0

theorem forceZero {F : Obj} {L : Nat → LineM M} {c : Nat → Nat → K4 → M}
    (h : Fragment S F L c) : L 1 0 1 + L 1 1 2 + L 1 2 3 + L 1 3 0 = 0 := by
  have a := h.fill 1 0 1
  have b := h.fill 2 0 1
  have d := h.fill 3 0 1
  have x := h.assoc 1 0
  have y := h.assoc 2 0
  have z := h.assoc 3 0
  obtain ⟨u,v⟩ := h.endCells 0
  have e := h.endMap 0 1
  simp only [show atRow 1 0 = 1 by rfl,show atRow 1 1 = 2 by rfl,
    show atRow 2 0 = 2 by rfl,show atRow 2 1 = 3 by rfl,
    show atRow 3 0 = 3 by rfl,show atRow 3 1 = 0 by rfl,
    show turn 0 = 1 by rfl, Nat.reduceAdd] at a b d x y z
  grind

theorem obstruction (B : Box 1) (s r : Bool) (L : Nat → LineM M)
    (c : Nat → Nat → K4 → M) : ¬ Fragment S (route B s r) L c := by
  intro h
  obtain ⟨p,e⟩ := (square B s r).1
  have k := fourSum S (fixedHalf B s r) e h.gen
  rw [forceZero S h,(square B s r).2 p e] at k
  exact S.half k.symm

end Cross.Phases
#print axioms Cross.Phases.sub
#print axioms Cross.Phases.castLaw
#print axioms Cross.Phases.fourSum
#print axioms Cross.Phases.forceZero
#print axioms Cross.Phases.obstruction
