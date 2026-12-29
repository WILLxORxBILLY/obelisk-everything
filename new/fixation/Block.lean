import LinksSelf
import Trap
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
open WhatIsCounted Bridge
namespace Fixation
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
local notation "B" => pairD D
local notation "T" => turnProfile D
local notation "F" => produceProfile D
local infixl:65 " +ₒ " => otherProfile
variable (seed : Nat → P n)
variable {S : Nat → Prop} {h t : List Act} {q : Act} {x y u v : P n}
local notation "M" => meaning D seed
local notation "pos" => positive D seed

def out (q : Act) := M (Suffix.result q)
local notation "O" => out D seed
def Flat (x : P n) (t : List Act) := ∀ q ∈ t, Row D (O q) x

include sym diag
theorem incident (hit : B u v = true) :
    B u (F u v) = true ∧ B v (F u v) = true := by
  have k := (pairD_symm D sym v u).trans hit
  simp [produceProfile,hit,Routing.addR,pairD_self D sym diag,k]

theorem inputs (hit : pos q) (r : Row D (O q) x) :
    B (M q.1) x = true ∧ B (M q.2) x = true := by
  rw [← r,← r (M q.2)]
  exact incident D sym diag hit

-- Look back from any input that sees x. No act whose output row is
-- x could have supplied that input, even by a different item name.
theorem before {i : Item} (f : Flat D seed x t) (s : present S (h ++ t) i)
    (e : B (M i) x = true) : present S h i := by
  cases i with
  | start _ => exact s
  | made l r =>
    rcases List.mem_append.mp (show (l,r) ∈ h ++ t from s) with k|k
    · exact k
    · have z : Row D (M (.made l r)) x := f (l,r) k
      rw [← z,pairD_self D sym diag] at e
      contradiction

-- Characterization of all constant-output positive suffixes. 'ready'
-- refers to the original history h, even for late members of the suffix.
theorem block :
    (Runs S pos h t ∧ Flat D seed x t) ↔
      ∀ q ∈ t, ready S pos h q ∧ Row D (O q) x := by
  constructor
  · rintro ⟨run,f⟩ q mem
    obtain ⟨l,r,w⟩ := List.append_of_mem mem
    have k := run l q r w
    have j := inputs D sym diag seed k.2.2 (f q mem)
    have sub : Flat D seed x l :=
      fun a b => f a (by rw [w];exact List.mem_append.mpr (.inl b))
    exact ⟨⟨before D sym diag seed sub k.1 j.1,before D sym diag seed sub k.2.1 j.2,k.2.2⟩,f q mem⟩
  · intro all
    refine ⟨?_,fun q m => (all q m).2⟩
    intro l q r e
    exact ready_mono (fun _ m => List.mem_append.mpr (.inl m))
      (all q (by rw [e];simp)).1

theorem repeatable :
    (∀ k : Nat, ∃ t, t.length = k ∧ Runs S pos h t ∧ Flat D seed x t) ↔
      ∃ q, ready S pos h q ∧ Row D (O q) x := by
  constructor
  · intro w
    obtain ⟨t,e,r,f⟩ := w 1
    cases t with
    | nil => contradiction
    | cons q t => exact ⟨q,(block D sym diag seed).mp ⟨r,f⟩ q List.mem_cons_self⟩
  · rintro ⟨q,r,f⟩ k
    refine ⟨List.replicate k q,List.length_replicate,(block D sym diag seed).mpr ?_⟩
    intro a m
    have i := (List.mem_replicate.mp m).2
    subst a
    exact ⟨r,f⟩

-- The extra exact-permission condition removes precisely the acts
-- that have not previously occurred. Arbitrary repeats survive.
theorem permission (valid : Allowed S pos h) :
    (Allowed S pos (h ++ t) ∧ Flat D seed x t ∧ Past.SameFuture S pos h (h ++ t)) ↔
    ∀ q ∈ t, q ∈ h ∧ Row D (O q) x := by
  rw [Past.suffix_iff valid]
  constructor
  · rintro ⟨r,f,l⟩ q m
    exact ⟨(Past.same_after_iff (available D sym diag seed) valid r).mp l q m,f q m⟩
  · intro sub
    have k := (block D sym diag seed (S:=S) (h:=h) (t:=t) (x:=x)).mpr
      (fun q m => ⟨Past.old_ready valid (sub q m).1,(sub q m).2⟩)
    exact ⟨k.1,k.2,(Past.same_after_iff (available D sym diag seed) valid k.1).mpr
      (fun q m => (sub q m).1)⟩

-- A fixed observation can force repeat behavior once the decision
-- to use an old act has been supplied. No controller is installed.
omit sym diag in
theorem lock {choose : List Act → Option Act}
    (reads : ∀ k, Allowed S pos k → Past.SameFuture S pos h k → choose h = choose k)
    (valid : Allowed S pos h) (old : q ∈ h) (picked : choose h = some q)
    (run : Runs S pos h t) (follow : Trap.Follows id choose h t) :
    t = List.replicate t.length q ∧ Flat D seed (O q) t ∧ choose (h ++ t) = some q := by
  obtain ⟨_,e,w⟩ := Trap.exactLock reads old picked run follow valid
  refine ⟨w,?_,e⟩
  intro a i
  have g := (List.eq_replicate_iff.mp w).2 a i
  rw [g]; intro; rfl

end Fixation
#print axioms Fixation.incident
#print axioms Fixation.inputs
#print axioms Fixation.before
#print axioms Fixation.block
#print axioms Fixation.repeatable
#print axioms Fixation.permission
#print axioms Fixation.lock
