import Branches
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
open WhatIsCounted Bridge
namespace Fixation
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
local notation "B" => pairD D
local notation "T" => turnProfile D
local notation "F" => produceProfile D
local infixl:65 " +ₒ " => otherProfile
variable (seed : Nat → P n) {S : Nat → Prop} {h t : List Act} {x y : P n} {i k : Item}
local notation "M" => meaning D seed
local notation "pos" => positive D seed

def bound : List Act → Nat
  | [] => 0
  | q::w => max (depth (Suffix.result q)) (bound w)

theorem previous (v : present S h i) : depth i ≤ bound h := by
  cases i with
  | start _ => exact Nat.zero_le _
  | made a b =>
    change (a,b) ∈ h at v
    induction h with
    | nil => contradiction
    | cons q h ih =>
      rw [bound]
      rcases List.mem_cons.mp v with rfl|m
      · exact Nat.le_max_left _ _
      · exact Nat.le_trans (ih m) (Nat.le_max_right _ _)

-- A single proposed family of input words, using literal nested items.
def nest (k i : Item) : Nat → List Act
  | 0 => []
  | l+1 => (k,i) :: nest k (.made k i) l

include sym diag
theorem deeper (e : B x y = true) (a : Pair D x y (M i))
    (b : Row D (M k) (x +ₒ y)) (u : present S h i) (v : present S h k) (l : Nat) :
    Runs S pos h (nest k i l) ∧ Within D seed x y (nest k i l) ∧
      ∃ j, present S (h ++ nest k i l) j ∧ depth i + l ≤ depth j := by
  induction l generalizing h i with
  | zero => exact ⟨Past.nilRuns _,by simp [Within,nest],i,by simpa [nest],Nat.le_refl _⟩
  | succ l ih =>
    obtain ⟨hit,next⟩ := (single D sym diag e a).mpr b
    have g : Pair D x y (M (.made k i)) := by
      change Pair D x y (F (M k) (M i))
      rw [sameProduct D hit];exact next
    have w : present S (h ++ [(k,i)]) (.made k i) :=
      List.mem_append.mpr (.inr List.mem_cons_self)
    have vk : present S (h ++ [(k,i)]) k :=
      present_mono (fun _ m => List.mem_append.mpr (.inl m)) k v
    obtain ⟨r,f,j,m,jl⟩ := ih g w vk
    rw [nest,runs_cons]
    refine ⟨⟨⟨v,u,hit⟩,r⟩,?_,j,by simpa using m,?_⟩
    · intro q z
      rcases List.mem_cons.mp z with rfl|mem
      · exact g
      · exact f q mem
    · rw [depth] at jl;omega

-- The other operand in a deep act must be an old representative of x+y.
theorem need (e : B x y = true) (r : Allowed S pos (h ++ t)) (f : Within D seed x y t)
    (v : present S (h ++ t) i) (big : bound h + 1 < depth i) :
    ∃ k, present S h k ∧ Row D (M k) (x +ₒ y) := by
  cases i with
  | start _ => simp [depth] at big
  | made a b =>
    have mem : (a,b) ∈ h ++ t := v
    have m := Past.old_ready r mem
    have outside : (a,b) ∈ t := (List.mem_append.mp mem).resolve_left
      (fun old => by have d := previous (S:=S) (h:=h) (i:=.made a b) old;omega)
    rw [depth] at big
    by_cases old : present S h a
    · have da := previous old
      have fb : ¬ present S h b := fun w => by have db := previous w;omega
      have z := branch D sym diag seed e f r m.2.1 fb (k:=a) (j:=.made a b) (.inr ⟨outside,rfl⟩)
      exact ⟨a,z.1,z.2.1⟩
    · have z := branch D sym diag seed e f r m.1 old (k:=b) (j:=.made a b) (.inl ⟨outside,rfl⟩)
      exact ⟨b,z.1,z.2.1⟩

-- No finiteness of the initial seed set is needed for this depth test.
theorem depth_iff (e : B x y = true) (a : Pair D x y (M i))
    (r : Allowed S pos h) (v : present S h i) :
    (∀ d : Nat, ∃ t, Allowed S pos (h ++ t) ∧ Within D seed x y t ∧
      ∃ j, present S (h ++ t) j ∧ d ≤ depth j) ↔
    ∃ k, present S h k ∧ Row D (M k) (x +ₒ y) := by
  constructor
  · intro all
    obtain ⟨t,g,f,j,w,high⟩ := all (bound h + 2)
    exact need D sym diag seed e g f w high
  · rintro ⟨k,old,b⟩ d
    obtain ⟨l,f,j,w,m⟩ := deeper D sym diag seed e a b v old d
    exact ⟨_,(Past.suffix_iff r _).mpr l,f,j,w,by omega⟩

end Fixation
#print axioms Fixation.previous
#print axioms Fixation.deeper
#print axioms Fixation.need
#print axioms Fixation.depth_iff
