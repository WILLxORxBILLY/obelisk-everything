import Obelisk.Recovery
import Cross
import Reconstruction

namespace Silence
open Cross (Rec)
open Reconstruction
variable {V Z : Type}

-- Equal rows are precisely the positions that may be identified
-- without changing any answer, even when both arguments are replaced.
def preserves (r : Rel V) (f : V → V) := ∀ i j, r (f i) (f j) = r i j

theorem collapse (G : Graph V) (x y : V) :
    G.edge x = G.edge y ↔ ∃ f, preserves G.edge f ∧ f x = f y := by
  classical
  constructor
  · intro h
    let f (z : V) := if z = y then x else z
    have l : ∀ z, G.edge (f z) = G.edge z := by
      intro z
      by_cases e : z = y
      · simp [f,e,h]
      · simp [f,e]
    refine ⟨f,?_,by by_cases e : x = y <;> simp [f,e]⟩
    intro i j
    rw [l,G.symm i (f j),l,G.symm]
  · rintro ⟨f,k,e⟩
    funext z
    exact (k x z).symm.trans ((congrArg (fun w => G.edge w (f z)) e).trans (k y z))

theorem identityTest (G : Graph V) (t : V → Z) :
    Rec G.edge t ↔ ∀ f, preserves G.edge f → ∀ i j, f i = f j → t i = t j := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h f k i j e => h i j ((collapse G i j).mpr ⟨f,k,e⟩)
  · intro h i j e
    obtain ⟨f,k,d⟩ := (collapse G i j).mp e
    exact h f k i j d

-- This condition on dynamics is stronger than invariance under permutations.
theorem inheritance (G H : Graph V)
    (respect : ∀ f, preserves G.edge f → preserves H.edge f) :
    Rec G.edge H.edge := by
  apply (identityTest G H.edge).mpr
  exact fun f k i j h => (collapse H i j).mpr ⟨f,respect f k,h⟩

def pick (x y : V) (b : Bool) := if b then x else y

theorem two (r : Bool → Z) : Rec r id ↔ r true ≠ r false := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h e => Bool.noConfusion (h true false e)
  · intro h i j e
    cases i <;> cases j
    · rfl
    · exact False.elim (h e.symm)
    · exact False.elim (h e)
    · rfl

theorem repair {W : Type} (r : Bool → Z) (h : r true = r false) (z : Bool → W) :
    ¬Rec r id ∧ (Rec (fun b => (r b,z b)) id ↔ z true ≠ z false) := by
  have k := two (fun b => (r b,z b))
  exact ⟨fun a => (two r).mp a h,by simpa [h] using k⟩

variable [DecidableEq V] {G : Graph V}

theorem splitLeft (e : Move G) (y : V) (d : e.dst ≠ y)
    (h : G.edge e.dst = G.edge y) :
    turn G.edge e e.dst y = true ∧ turn G.edge e y y = false := by
  have s : G.edge e.src y = true := by
    rw [G.symm,← h,G.symm,e.ok]
  simp [turn,d,h,G.loop,s]

theorem first (e : Move G) (x y : V) (d : x ≠ y) (h : G.edge x = G.edge y) :
    Rec (fun b => turn G.edge e (pick x y b)) id ↔ e.dst = x ∨ e.dst = y := by
  rw [two]
  change turn G.edge e x ≠ turn G.edge e y ↔ _
  constructor
  · intro n
    by_cases i : x = e.dst
    · exact .inl i.symm
    by_cases j : y = e.dst
    · exact .inr j.symm
    apply False.elim
    apply n
    funext z
    have u : G.edge e.src x = G.edge e.src y := by rw [G.symm,h,G.symm]
    by_cases k : z = e.dst
    · subst z
      simp [turn,i,j,h,u]
    · have a : ∀ t, t ≠ e.dst → turn G.edge e t z = G.edge t z := by
        intro t ht
        by_cases m : t = z <;> simp [turn,m,k,ht,G.loop]
      rw [a x i,a y j,h]
  · rintro (rfl|rfl) n
    · have z := splitLeft e y d h
      exact Bool.noConfusion (z.1.symm.trans ((congrFun n y).trans z.2))
    · have z := splitLeft e x d.symm h.symm
      exact Bool.noConfusion (z.1.symm.trans ((congrFun n.symm x).trans z.2))

def otherMove (e : Move G) (y : V) (h : G.edge e.dst = G.edge y) : Move G :=
  ⟨e.src,y,by rw [G.symm,← h,G.symm,e.ok]⟩

def outcome (e : Move G) (y : V) (h : G.edge e.dst = G.edge y) (bit : Bool) :=
  turn G.edge (if bit then e else otherMove e y h)

theorem trace (e : Move G) (y : V) (d : e.dst ≠ y) (h : G.edge e.dst = G.edge y) :
    Rec (outcome e y h) id ↔ ∃ z, z ≠ e.dst ∧ z ≠ y ∧ G.edge e.src z = true := by
  rw [two]
  change turn G.edge e ≠ turn G.edge (otherMove e y h) ↔ _
  constructor
  · intro n
    apply Classical.byContradiction
    intro no
    have k : ∀ z, z ≠ e.dst → z ≠ y → G.edge e.src z = false := by
      intro z i j
      cases g : G.edge e.src z with
      | false => rfl
      | true => exact False.elim (no ⟨z,i,j,g⟩)
    have b : G.edge e.src y = true := (otherMove e y h).ok
    apply n
    funext i j
    by_cases ij : i = j
    · simp [turn,ij]
    by_cases m : i = e.dst
    · subst i
      by_cases u : j = y
      · subst j; simp [turn,otherMove,d,e.ok,b]
      · simp [turn,otherMove,d,ij,u,k j (Ne.symm ij) u]
    by_cases p : i = y
    · subst i
      by_cases u : j = e.dst
      · subst j; simp [turn,otherMove,d.symm,e.ok,b]
      · simp [turn,otherMove,m,ij,u,k j u (Ne.symm ij)]
    simp [turn,otherMove,m,p,ij,k i m p]
  · rintro ⟨z,i,j,t⟩ eq
    have a := congrFun (congrFun eq e.dst) z
    simp [turn,otherMove,d,Ne.symm i,j,t] at a

namespace Three
inductive P where | A | B | C deriving DecidableEq
open P
def star : Graph P where
  edge i j := xor (decide (i = C)) (decide (j = C))
  symm := by intro i j; cases i <;> cases j <;> rfl
  loop := by intro i; cases i <;> rfl
def ca : Move star := ⟨C,A,rfl⟩
def cb : Move star := ⟨C,B,rfl⟩
def triangle : Graph P where
  edge i j := decide (i ≠ j)
  symm := by intro i j; cases i <;> cases j <;> rfl
  loop := by intro i; cases i <;> rfl

theorem exampleThree :
    star.edge A = star.edge B ∧
    turn star.edge ca = triangle.edge ∧ turn star.edge cb = triangle.edge ∧
    turn triangle.edge ca = star.edge ∧ turn triangle.edge cb = star.edge ∧
    ¬Rec star.edge triangle.edge ∧ Rec triangle.edge star.edge := by
  refine ⟨?_,?_,?_,?_,?_,?_,?_⟩
  · rfl
  all_goals
    first
    | (funext i j; cases i <;> cases j <;> rfl)
    | skip
  · intro recov
    have h := (Obelisk.recovery_iff_constant_on_fibres _ _).mp recov A B rfl
    exact Bool.noConfusion (congrFun h A)
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j e
    have q := congrFun e i
    cases i <;> cases j <;> first | rfl | exact False.elim (Bool.noConfusion q)

theorem minimum (z : Bool → Z) :
    ¬Rec (outcome ca B rfl) id ∧
    (Rec (fun b => (outcome ca B rfl b,z b)) id ↔ z true ≠ z false) := by
  exact repair _ (exampleThree.2.1.trans exampleThree.2.2.1.symm) z
end Three
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms collapse
#print axioms identityTest
#print axioms inheritance
#print axioms two
#print axioms repair
#print axioms splitLeft
#print axioms first
#print axioms trace
#print axioms Three.exampleThree
#print axioms Three.minimum
end Silence

namespace Silence
open Cross (Rec)
variable {X I Y : Type}
-- A word denotes a common continuation, including the empty one.
def follow (D : I → X → X) : List I → X → X
  | [] => id
  | i :: w => follow D w ∘ D i

def profile (D : I → X → X) (r : X → Y) (x : X) := fun w => r (follow D w x)

theorem stable (D : I → X → X) (r : X → Y) :
    Rec r (profile D r) ↔ ∀ i, Rec r (r ∘ D i) := by
  constructor
  · intro h i
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro x y e
    exact congrFun ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h x y e) [i]
  · intro h
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro x y e
    funext w
    unfold profile
    induction w generalizing x y with
    | nil => exact e
    | cons i w ih =>
      exact ih (D i x) (D i y)
        ((Obelisk.recovery_iff_constant_on_fibres _ _).mp (h i) x y e)

theorem exactProfile (D : I → X → X) (r : X → Y) (x y : X) :
    Rec (fun b => profile D r (pick x y b)) id ↔
      ∃ w, r (follow D w x) ≠ r (follow D w y) := by
  rw [two]
  constructor
  · intro n
    apply Classical.byContradiction
    intro k
    exact n (funext fun w => Classical.byContradiction fun e => k ⟨w,e⟩)
  · rintro ⟨w,h⟩ e
    exact h (congrFun e w)
#print axioms stable
#print axioms exactProfile
end Silence
