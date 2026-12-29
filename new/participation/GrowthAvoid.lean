import Depth
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
open WhatIsCounted Bridge Fixation
namespace AvoidGrowth
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable (seed : Nat → P n) (q : P n)
variable {S : Nat → Prop} {h t : List Act} {i k : Item}
local notation "B" => pairD D
local notation "F" => produceProfile D
local notation "M" => meaning D seed
local notation "O" => out D seed
local notation "pos" => positive D seed

-- Restrictions on a supplied suffix. Only operands are tested. Emitting
-- the excluded row is allowed, even when that row was absent initially.
def Safe (a : Act) := (¬ Row D (M a.1) q) ∧ (¬ Row D (M a.2) q)
def Avoids (w : List Act) := ∀ a ∈ w, Safe D seed q a
def Opportunity (S : Nat → Prop) (h : List Act) :=
  ∃ a, ready S pos h a ∧ Safe D seed q a ∧ ¬ Row D (O a) q
def Unbounded (S : Nat → Prop) (h : List Act) :=
  ∀ d : Nat, ∃ w, Allowed S pos (h ++ w) ∧ Avoids D seed q w ∧
    ∃ j, present S (h ++ w) j ∧ d ≤ depth j

-- If no initial pair passes the test, everything produced is excluded.
-- The proof retains the full construction name of every usable operand.
theorem blocked (miss : ¬ Opportunity D seed q S h)
    (r : Runs S pos h t) (f : Avoids D seed q t) :
    ∀ a ∈ t, ready S pos h a ∧ Row D (O a) q := by
  have aux : ∀ w l : List Act, Runs S pos l w → Avoids D seed q w →
      (∀ j, present S l j → (¬ Row D (M j) q) → present S h j) →
      ∀ a ∈ w, ready S pos h a ∧ Row D (O a) q := by
    intro w
    induction w with
    | nil => simp
    | cons a w ih =>
      intro l run safe old
      obtain ⟨start,rest⟩ := (runs_cons _ _ _).mp run
      have m := safe a List.mem_cons_self
      have now : ready S pos h a :=
        ⟨old _ start.1 m.1,old _ start.2.1 m.2,start.2.2⟩
      have eq : Row D (O a) q :=
        Classical.byContradiction (fun ne => miss ⟨a,now,m,ne⟩)
      have more : ∀ j, present S (l ++ [a]) j → (¬ Row D (M j) q) → present S h j := by
        intro j p ne
        apply old j _ ne
        cases j with
        | start _ => exact p
        | made u v =>
          rcases List.mem_append.mp (show (u,v) ∈ l ++ [a] from p) with e|e
          · exact e
          · have z := List.mem_singleton.mp e
            subst a
            exact (ne eq).elim
      intro b k
      rcases List.mem_cons.mp k with rfl|bIn
      · exact ⟨now,eq⟩
      · exact ih _ rest (fun e g => safe e (List.mem_cons_of_mem _ g)) more _ bIn
  exact aux t h r f (fun _ p _ => p)

theorem ceiling (miss : ¬ Opportunity D seed q S h)
    (r : Runs S pos h t) (f : Avoids D seed q t) (p : present S (h ++ t) i) :
    depth i ≤ bound h + 1 := by
  cases i with
  | start _ => exact Nat.zero_le _
  | made u v =>
    rcases List.mem_append.mp (show (u,v) ∈ h ++ t from p) with old|mem
    · exact Nat.le.step (previous (i:=.made u v) (S:=S) (h:=h) old)
    · have e := (blocked D seed q miss r f _ mem).1
      have du := previous e.1
      have dv := previous e.2.1
      change depth u ≤ bound h at du
      change depth v ≤ bound h at dv
      rw [depth];omega

include sym diag

-- One fixed old actor gives a whole family of permitted words. Their
-- outputs alternate between the other old operand and the first result.
theorem build (hit : B (M k) (M i) = true) (a : ¬ Row D (M k) q)
    (b : ¬ Row D (M i) q) (c : ¬ Row D (F (M k) (M i)) q)
    (u : present S h i) (v : present S h k) (l : Nat) :
    Runs S pos h (nest k i l) ∧ Avoids D seed q (nest k i l) ∧
      (∀ e ∈ nest k i l, ¬ Row D (O e) q) ∧
      ∃ j, present S (h ++ nest k i l) j ∧ depth i + l ≤ depth j := by
  have e := (incident D sym diag hit).2
  have actor : Row D (M k) (otherProfile (M i) (F (M k) (M i))) := by
    rw [produceProfile,ite_eq_left hit,Activity.comm (M k) (M i),Activity.cancel]
    exact fun _ => rfl
  obtain ⟨r,f,d⟩ := deeper D sym diag seed e (.inl (fun _ => rfl)) actor u v l
  have outside : ∀ e ∈ nest k i l, ¬ Row D (O e) q := by
    intro w mem row
    rcases f w mem with t|t
    · exact b (fun z => (t z).symm.trans (row z))
    · exact c (fun z => (t z).symm.trans (row z))
  refine ⟨r,?_,outside,d⟩
  -- Every right input is either the original i or a preceding output.
  have inputs : ∀ j m, (¬ Row D (M j) q) →
      (∀ e ∈ nest k j m, ¬ Row D (O e) q) → Avoids D seed q (nest k j m) := by
    intro j m
    induction m generalizing j with
    | zero => intro _ _ e mem; contradiction
    | succ m ih =>
      intro ne all w mem
      rw [nest] at mem all
      rcases List.mem_cons.mp mem with rfl|mem
      · exact ⟨a,ne⟩
      · exact ih (.made k j) (all (k,j) List.mem_cons_self)
          (fun e g => all e (List.mem_cons_of_mem _ g)) w mem
  exact inputs i l b outside

-- This concerns construction depth, with arbitrary intervening acts.
-- There is no condition on the rows of outputs in the definition.
theorem depth_iff (r : Allowed S pos h) :
    Unbounded D seed q S h ↔ Opportunity D seed q S h := by
  constructor
  · intro all
    apply Classical.byContradiction
    intro no
    obtain ⟨w,g,f,j,p,big⟩ := all (bound h + 2)
    have small := ceiling D seed q no ((Past.suffix_iff r w).mp g) f p
    omega
  · rintro ⟨⟨k,i⟩,readyNow,avoid,ne⟩ d
    obtain ⟨run,f,_,j,p,l⟩ := build D sym diag seed q (k:=k) (i:=i)
      readyNow.2.2 avoid.1 avoid.2 ne readyNow.2.1 readyNow.1 d
    exact ⟨_,(Past.suffix_iff r _).mpr run,f,j,p,by omega⟩

end AvoidGrowth
#print axioms AvoidGrowth.blocked
#print axioms AvoidGrowth.ceiling
#print axioms AvoidGrowth.build
#print axioms AvoidGrowth.depth_iff
