import Triangle
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Fixation
open WhatIsCounted Bridge
namespace Participation
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable (seed : Nat → P n)
variable {S : Nat → Prop} {h t : List Act} {i j k u v : Item} {q : Act} {x y : P n}
local notation "B" => pairD D
local notation "T" => turnProfile D
local notation "F" => produceProfile D
local infixl:65 " +ₒ " => otherProfile
local notation "M" => meaning D seed
local notation "pos" => positive D seed
local notation "O" => out D seed
def NoUse (j : Item) (t : List Act) := ∀ r ∈ t, r.1 ≠ j ∧ r.2 ≠ j
def DeepInside (S : Nat → Prop) (h : List Act) (x y : P n) (j : Item) :=
  ∀ d : Nat, ∃ t, Runs S pos h t ∧ NoUse j t ∧ Within D seed x y t ∧
    ∃ i, present S (h ++ t) i ∧ d ≤ depth i

theorem noNest (a : k ≠ j) (b : i ≠ j) (c : ∀ r, Item.made k r ≠ j) (d : Nat) :
    NoUse j (nest k i d) := by
  induction d generalizing i with
  | zero => intro _ m;contradiction
  | succ d ih =>
    intro q m
    rw [nest] at m
    rcases List.mem_cons.mp m with rfl|m
    · exact ⟨a,b⟩
    · exact ih (c i) _ m

include sym diag
-- Unrestricted continuation. Even from just two inputs, reversing the
-- parents supplies another name, and then all depths avoid the old name.
theorem reverse (g : B (M u) (M v) = true) (a : present S h u) (b : present S h v)
    (d : Nat) :
    let w := (v,u) :: nest (.made v u) u d
    Runs S pos h w ∧ NoUse (.made u v) w ∧
      ∃ j, present S (h ++ w) j ∧ d ≤ depth j := by
  have hit := (pairD_symm D sym _ _).trans g
  have neq : v ≠ u := by intro e;rw [e,pairD_self D sym diag] at g;contradiction
  have actor : Row D (M (.made v u)) (M u +ₒ M v) := by
    change Row D (F (M v) (M u)) _
    rw [produceProfile,ite_eq_left hit,Activity.comm];intro;rfl
  have old : present S (h ++ [(v,u)]) u :=
    present_mono (fun _ m => List.mem_append.mpr (.inl m)) u a
  have new : present S (h ++ [(v,u)]) (.made v u) :=
    List.mem_append.mpr (.inr List.mem_cons_self)
  obtain ⟨r,_,j,m,s⟩ := deeper D sym diag seed g (.inl (fun _ => rfl)) actor old new d
  have lu : u ≠ .made u v := by
    intro e;have k := congrArg depth e;rw [depth] at k;omega
  have lv : v ≠ .made u v := by
    intro e;have k := congrArg depth e;rw [depth] at k;omega
  have vu : Item.made v u ≠ u := by
    intro e;have k := congrArg depth e;rw [depth] at k;omega
  refine ⟨(runs_cons _ _ _).mpr ⟨⟨b,a,hit⟩,r⟩,?_,j,by simpa using m,by omega⟩
  intro q mem
  rcases List.mem_cons.mp mem with rfl|l
  · exact ⟨lv,lu⟩
  · exact noNest (k:=.made v u) (fun e => neq (Item.made.inj e).1) lu
      (fun _ e => vu (Item.made.inj e).1) d _ l

theorem notPartner (e : B x y = true) (a : Pair D x y (M i))
    (r : Row D (M j) (x +ₒ y)) : i ≠ j := by
  intro eq
  subst i
  rcases a with s|s
  · have g := (s x).symm.trans (r x)
    rw [Routing.addR,pairD_self D sym diag,e] at g;contradiction
  · have g := (s y).symm.trans (r y)
    rw [Routing.addR,pairD_self D sym diag,pairD_symm D sym y x,e] at g;contradiction

-- In a continuation restricted to the two rows, a name for their
-- difference can be avoided indefinitely exactly when another exists.
theorem inside (e : B x y = true) (a : Pair D x y (M i)) (v : present S h i)
    (actor : Row D (M j) (x +ₒ y)) (ok : Allowed S pos h) :
    DeepInside D seed S h x y j ↔
    ∃ k, present S h k ∧ Row D (M k) (x +ₒ y) ∧ k ≠ j := by
  constructor
  · intro big
    obtain ⟨w,g,nf,f,t,m,d⟩ := big (bound h + 2)
    have r := (Past.suffix_iff ok _).mpr g
    cases t with
    | start _ => simp [depth] at d
    | made l b =>
      have z : (l,b) ∈ h ++ w := m
      have l0 := Past.old_ready r z
      have outside : (l,b) ∈ w := (List.mem_append.mp z).resolve_left
        (fun old => by have p := previous (S:=S) (h:=h) (i:=.made l b) old;omega)
      have avoid := nf (l,b) outside
      rw [depth] at d
      by_cases old : present S h l
      · have dl := previous old
        have fb : ¬ present S h b := fun p => by have db := previous p;omega
        have s := branch D sym diag seed e f r l0.2.1 fb (k:=l) (j:=.made l b) (.inr ⟨outside,rfl⟩)
        exact ⟨l,s.1,s.2.1,avoid.1⟩
      · have s := branch D sym diag seed e f r l0.1 old (k:=b) (j:=.made l b) (.inl ⟨outside,rfl⟩)
        exact ⟨b,s.1,s.2.1,avoid.2⟩
  · rintro ⟨k,old,z,ne⟩ d
    obtain ⟨s,f,t,m,n⟩ := deeper D sym diag seed e a z v old d
    have avoid : ∀ l, Pair D x y (M l) → NoUse j (nest k l d) := by
      clear m n f s
      induction d with
      | zero => intro _ _ _ m;contradiction
      | succ d ih =>
        intro l b q mem
        rw [nest] at mem
        rcases List.mem_cons.mp mem with rfl|mem
        · exact ⟨ne,notPartner D sym diag seed e b actor⟩
        · obtain ⟨hit,pair⟩ := (single D sym diag e b).mpr z
          have p : Pair D x y (M (.made k l)) := by
            change Pair D x y (F (M k) (M l))
            rw [sameProduct D hit];exact pair
          exact ih _ p q mem
    exact ⟨_,s,avoid i a,f,t,m,by omega⟩

end Participation
#print axioms Participation.noNest
#print axioms Participation.reverse
#print axioms Participation.notPartner
#print axioms Participation.inside
