import Moving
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
variable {S : Nat → Prop} {h t : List Act} {x y : P n} {i j k : Item}
local notation "M" => meaning D seed
local notation "pos" => positive D seed
local notation "O" => out D seed

def Within (x y : P n) (t : List Act) := ∀ q ∈ t, Pair D x y (O q)

-- A causal link is literal operand use, in either order. Its two
-- endpoints are an earlier item and the item built using that item.
def Link (t : List Act) (i k j : Item) :=
  ((i,k) ∈ t ∧ j = .made i k) ∨ ((k,i) ∈ t ∧ j = .made k i)

-- Number of causal links consisting entirely of newly available
-- construction names, ignoring chronological gaps and repeats.
inductive Path (S : Nat → Prop) (h t : List Act) : Item → Nat → Prop where
  | start {i : Item} : ¬ present S h i → present S (h ++ t) i → Path S h t i 0
  | more {i k j : Item} {l : Nat} : Path S h t i l → Link t i k j → ¬ present S h j →
      Path S h t j (l+1)

theorem fresh {l} (p : Path S h t i l) : ¬ present S h i ∧ present S (h ++ t) i := by
  cases p with
  | start a b => exact ⟨a,b⟩
  | more _ r a =>
    refine ⟨a,?_⟩
    rcases r with ⟨m,rfl⟩|⟨m,rfl⟩ <;> exact List.mem_append.mpr (.inr m)

theorem recent (u : Within D seed x y t) (e : present S (h ++ t) i) (f : ¬ present S h i) :
    Pair D x y (M i) := by
  cases i with
  | start _ => exact (f e).elim
  | made l r =>
    have m : (l,r) ∈ h ++ t := e
    exact u (l,r) ((List.mem_append.mp m).resolve_left f)

include sym diag
theorem externalActor (e : B x y = true) (u : Within D seed x y t)
    (v : present S (h ++ t) k) (r : Row D (M k) (x +ₒ y)) : present S h k := by
  apply Classical.byContradiction
  intro f
  have l : B x (M k) = true := by rw [r,Routing.addR,pairD_self D sym diag,e];rfl
  have w : B y (M k) = true := by
    rw [r,Routing.addR,pairD_symm D sym y x,e,pairD_self D sym diag];rfl
  rcases recent D seed u v f with a|a
  · rw [a,pairD_self D sym diag] at l;contradiction
  · rw [a,pairD_self D sym diag] at w;contradiction

-- If a new item feeds another act inside the pair, the other
-- operand must already be available before the whole suffix.
theorem branch (e : B x y = true) (u : Within D seed x y t)
    (r : Allowed S pos (h ++ t)) (v : present S (h ++ t) i) (f : ¬ present S h i)
    (link : Link t i k j) :
    present S h k ∧ Row D (M k) (x +ₒ y) ∧ B (M i) (M j) = true ∧ M j = T (M k) (M i) := by
  have b := recent D seed u v f
  have a : present S (h ++ t) k ∧ B (M k) (M i) = true ∧
      M j = T (M k) (M i) ∧ Pair D x y (M j) := by
    rcases link with ⟨m,rfl⟩|⟨m,rfl⟩
    · have l := Past.old_ready r (p:=(i,k)) (List.mem_append.mpr (.inr m))
      have g : B (M i) (M k) = true := l.2.2
      have d := (pairD_symm D sym (M k) (M i)).trans g
      refine ⟨l.2.1,d,?_,u (i,k) m⟩
      change F (M i) (M k) = _
      rw [produceProfile,turnProfile,ite_eq_left g,ite_eq_left d]
    · have l := Past.old_ready r (p:=(k,i)) (List.mem_append.mpr (.inr m))
      have g : B (M k) (M i) = true := l.2.2
      exact ⟨l.1,g,sameProduct D g,u (k,i) m⟩
  obtain ⟨old,hit,eq,inside⟩ := a
  have w := (single D sym diag e b).mp ⟨hit,eq ▸ inside⟩
  exact ⟨externalActor D sym diag seed e u old w,w,
    ((Selection.active_step D sym diag _ _ _).mp ⟨hit,fun _ => by rw [eq]⟩).1,eq⟩

-- Standalone counting argument. The list is an upper bound and may
-- contain duplicates. It does not posit any firing policy.
omit sym diag in
def pairs (l : List Item) := l.flatMap fun a => l.map fun b => Item.made a b

omit sym diag in
def pool (l : List Item) : Nat → List Item
  | 0 => l
  | d+1 => l ++ pairs (pool l d)

omit sym diag in
theorem large {l : List Item} (base : ∀ i, present S h i → i ∈ l)
    (valid : Allowed S pos (h ++ t)) (d : Nat)
    (v : present S (h ++ t) i) (outside : i ∉ pool l d) : Path S h t i d := by
  induction d generalizing i with
  | zero => exact .start (fun e => outside (base i e)) v
  | succ d ih =>
    have f : ¬ present S h i := fun e => outside (List.mem_append.mpr (.inl (base i e)))
    cases i with
    | start _ => exact (f v).elim
    | made a b =>
      have m : (a,b) ∈ h ++ t := v
      have tmem := (List.mem_append.mp m).resolve_left f
      have q := Past.old_ready valid m
      by_cases aIn : a ∈ pool l d
      · have bOut : b ∉ pool l d := by
          intro bIn
          exact outside (List.mem_append.mpr (.inr (List.mem_flatMap.mpr
            ⟨a,aIn,List.mem_map.mpr ⟨b,bIn,rfl⟩⟩)))
        exact .more (ih q.2.1 bOut) (k:=a) (.inr ⟨tmem,rfl⟩) f
      · exact .more (ih q.1 aIn) (k:=b) (.inl ⟨tmem,rfl⟩) f

omit sym diag in
theorem unbounded {l more : List Item} (base : ∀ i, present S h i → i ∈ l)
    (valid : Allowed S pos (h ++ t)) (d : Nat)
    (ne : more.Nodup) (v : ∀ i ∈ more, present S (h ++ t) i)
    (big : (pool l d).length < more.length) : ∃ i, Path S h t i d := by
  apply Classical.byContradiction
  intro no
  have sub : more ⊆ pool l d := by
    intro i mem
    apply Classical.byContradiction
    exact fun out => no ⟨i,large D seed base valid d (v i mem) out⟩
  exact (Nat.not_lt_of_le (ne.length_le_of_subset sub)) big

end Fixation
#print axioms Fixation.fresh
#print axioms Fixation.recent
#print axioms Fixation.externalActor
#print axioms Fixation.branch
#print axioms Fixation.large
#print axioms Fixation.unbounded
