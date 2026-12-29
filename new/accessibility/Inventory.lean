import AccessibleFutures
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
namespace Availability
open Five Activity
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {M : P n → Prop} {r z : P n}
variable {w v : List (P n)} {x y a b : P n}
local notation "B" => pairD D
local notation "T" => turnProfile D
local infixl:65 " +ₒ " => otherProfile
open WhatIsCounted Bridge
variable (seed : Nat → P n) {S : Nat → Prop} {h : List Act}
local notation "N" => meaning D seed
local notation "pos" => positive D seed

def Seeds (S : Nat → Prop) (z : P n) := ∃ i, S i ∧ seed i = z
def Now (S : Nat → Prop) (h : List Act) (z : P n) :=
  ∃ i, present S h i ∧ N i = z

theorem producible (i : Item) (c : Can S pos i) : Built D (Seeds seed S) (N i) := by
  induction i with
  | start j => exact initial D ⟨j,c,rfl⟩
  | made u v l r =>
    have k : B (N u) (N v) = true := c.2.2
    rw [meaning,produceProfile,ite_eq_left k]
    exact combine D (l c.1) (r c.2.1) k

theorem asItem (h : Built D (Seeds seed S) z) : ∃ i, Can S pos i ∧ N i = z := by
  obtain ⟨t,g,rfl⟩ := h
  induction t with
  | leaf a =>
    obtain ⟨i,f,e⟩ := (show Seeds seed S a from g)
    exact ⟨.start i,f,e⟩
  | join l s i j =>
    obtain ⟨a,k,e⟩ := i g.1
    obtain ⟨b,m,f⟩ := j g.2.1
    have q : B (N a) (N b) = true := by rw [e,f,g.2.2]
    exact ⟨.made a b,⟨k,m,q⟩,by rw [meaning,produceProfile,ite_eq_left q,e,f];rfl⟩

-- An existential continuation, without any hypothesis of saturation.
theorem eventual (a : Allowed S pos h) :
    (∃ t, Allowed S pos (h ++ t) ∧ Now D seed S (h ++ t) z) ↔
    Built D (Seeds seed S) z := by
  constructor
  · rintro ⟨t,g,i,p,rfl⟩
    exact producible D seed i (present_can i _ g p)
  · intro b
    obtain ⟨i,m,e⟩ := asItem D seed b
    obtain ⟨r,f⟩ := Past.realize i m
    refine ⟨Past.causes i,(Past.suffix_iff a _).mpr (runs_mono (by simp) r),i,?_,e⟩
    exact present_mono (fun _ q => List.mem_append.mpr (.inr q)) i f

theorem substitute {L : P n → Prop} (h : ∀ i, M i → Built D L i) (g : Built D M z) :
    Built D L z := by
  obtain ⟨t,s,rfl⟩ := g
  induction t with
  | leaf a => exact h a s
  | join l r i j => exact combine D (i s.1) (j s.2.1) s.2.2

theorem conserved (a : Allowed S pos h) :
    Built D (Now D seed S h) z ↔ Built D (Seeds seed S) z := by
  constructor
  · apply substitute D
    rintro _ ⟨i,p,rfl⟩
    exact producible D seed i (present_can i _ a p)
  · apply substitute D
    rintro _ ⟨i,p,rfl⟩
    exact initial D ⟨.start i,p,rfl⟩

include sym diag
theorem retained_futures (a : Allowed S pos h) :
    FutureEq D (Now D seed S h) r x y ↔ FutureEq D (Seeds seed S) r x y := by
  have e : Built D (Now D seed S h) = Built D (Seeds seed S) :=
    funext fun _ => propext (conserved D seed a)
  rw [← stable D sym diag (M:=Now D seed S h),e,stable D sym diag]

-- The same legal history offers two different immediate continuations
-- using the produced item itself.
theorem two_ready {i j : Item} (a : Allowed S pos h) (p : present S h (.made i j)) :
    Allowed S pos (h ++ [(.made i j,i)]) ∧ Allowed S pos (h ++ [(.made i j,j)]) ∧
    ¬ Row D (N i) (N j) := by
  have k := Past.old_ready a (p: (i,j) ∈ h)
  have g : B (N i) (N j) = true := k.2.2
  rw [Past.next_iff a,Past.next_iff a]
  refine ⟨⟨p,k.1,?_⟩,⟨p,k.2.1,?_⟩,?_⟩
  · change B (N (.made i j)) (N i) = true
    rw [meaning,produceProfile,ite_eq_left g,Routing.add,pairD_self D sym diag,
      pairD_symm D sym (N j) (N i),g];rfl
  · change B (N (.made i j)) (N j) = true
    rw [meaning,produceProfile,ite_eq_left g,Routing.add,pairD_self D sym diag,g];rfl
  · intro e
    have k := e (N i)
    rw [pairD_self D sym diag,g] at k;contradiction

end Availability
#print axioms Availability.producible
#print axioms Availability.asItem
#print axioms Availability.eventual
#print axioms Availability.substitute
#print axioms Availability.conserved
#print axioms Availability.retained_futures
#print axioms Availability.two_ready
