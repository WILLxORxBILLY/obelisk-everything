import Block
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
open WhatIsCounted Bridge
namespace Fixation
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
local notation "B" => pairD D
local notation "T" => turnProfile D
local notation "F" => produceProfile D
local infixl:65 " +ₒ " => otherProfile
variable {p x y u v m : P n} {H : P n → Prop}

-- These are predicates on supplied cases and words, not transition rules.
def Pair (x y u : P n) := Row D u x ∨ Row D u y
def Local (p : P n) (H : P n → Prop) (x u : P n) := SelfView.SameView D p H p x p u
def Stays (p : P n) (H : P n → Prop) (x : P n) : P n → List (P n) → Prop
  | _, [] => True
  | u, m::t => B m u = true ∧ Local D p H x (T m u) ∧ Stays p H x (T m u) t

theorem sameProduct (e : B m u = true) : F m u = T m u := by
  simp [produceProfile,turnProfile,e,Activity.comm m u]

include sym diag

theorem membership (h : B p x = true) (i : SelfView.Identity D p H x)
    (v : Local D p H x y) (d : ¬ Row D y x) :
    Local D p H x u ↔ Pair D x y u := by
  refine ⟨(SelfView.forced D sym diag p H h i v d).2.2.2.2 p u,?_⟩
  rw [Local,SelfView.exact D sym diag p H]
  have f := (SelfView.exact D sym diag p H).mp v
  rintro (e|e)
  · exact ⟨(e p).symm,f.2.1,(e p).symm,fun r _ => (e r).symm⟩
  · exact ⟨f.1.trans (e p).symm,f.2.1,f.2.2.1.trans (e p).symm,
      fun r k => (f.2.2.2 r k).trans (e r).symm⟩

-- From either side, a hit that remains inside this pair has just one actor row.
theorem single (e : B x y = true) (s : Pair D x y u) :
    (B m u = true ∧ Pair D x y (T m u)) ↔ Row D m (x +ₒ y) := by
  have f : B y x = true := (pairD_symm D sym y x).trans e
  constructor
  · rintro ⟨hit,pair⟩
    obtain ⟨g,k⟩ := (Selection.active_step D sym diag u (T m u) m).mp
      ⟨hit,fun _ => rfl⟩
    rcases s with a|a <;> rcases pair with b|b
    · rw [b,side D sym a,pairD_self D sym diag] at g;contradiction
    · intro r;rw [k,Routing.addR,a,b,Routing.addR]
    · intro r;rw [k,Routing.addR,a,b,Routing.addR,Bool.xor_comm]
    · rw [b,side D sym a,pairD_self D sym diag] at g;contradiction
  · intro r
    rcases s with a|a
    · have b := (Selection.active_step D sym diag u y m).mpr
        ⟨(side D sym a y).trans e,fun j => by rw [r,Routing.addR,Routing.addR,a]⟩
      exact ⟨b.1,.inr (fun j => (b.2 j).symm)⟩
    · have b := (Selection.active_step D sym diag u x m).mpr
        ⟨(side D sym a x).trans f,fun j => by rw [r,Routing.addR,Routing.addR,a,Bool.xor_comm]⟩
      exact ⟨b.1,.inl (fun j => (b.2 j).symm)⟩

theorem replacement (h : B p x = true) (i : SelfView.Identity D p H x)
    (v : Local D p H x y) (d : ¬ Row D y x) (s : Local D p H x u) :
    (B m u = true ∧ Local D p H x (F m u)) ↔ Row D m (x +ₒ y) := by
  have e := (SelfView.forced D sym diag p H h i v d).2.1
  rw [← single D sym diag e ((membership D sym diag h i v d).mp s),
      ← membership D sym diag h i v d]
  exact and_congr_right (fun hit => by rw [sameProduct D hit])

-- The result inside the class must reverse the local partner reading
-- relative to any retained starting representative.
theorem chain (h : B p x = true) (i : SelfView.Identity D p H x)
    (v : Local D p H x y) (d : ¬ Row D y x) (s : Local D p H x u) (w : List (P n)) :
    Stays D p H x u w ↔ ∀ m ∈ w, Row D m (x +ₒ y) := by
  have e := (SelfView.forced D sym diag p H h i v d).2.1
  induction w generalizing u with
  | nil => simp [Stays]
  | cons m w ih =>
    have f := single D sym diag (m:=m) e ((membership D sym diag h i v d).mp s)
    rw [← membership D sym diag h i v d] at f
    rw [Stays,List.forall_mem_cons]
    exact ⟨fun a => ⟨f.mp ⟨a.1,a.2.1⟩,(ih a.2.1).mp a.2.2⟩,
      fun a => ⟨(f.mpr a.1).1,(f.mpr a.1).2,(ih (f.mpr a.1).2).mpr a.2⟩⟩

theorem parity (h : B p x = true) (i : SelfView.Identity D p H x)
    (v : Local D p H x y) (d : ¬ Row D y x) (s : Local D p H x u)
    {w : List (P n)} (k : Stays D p H x u w) :
    Local D p H x (run D u w) ∧
      (B x (run D u w) = B x u ↔ w.length % 2 = 0) := by
  have e := (SelfView.forced D sym diag p H h i v d).2.1
  induction w generalizing u with
  | nil => exact ⟨s,by simp [run]⟩
  | cons m w ih =>
    have l := (chain D sym diag h i v d s (m::w)).mp k m List.mem_cons_self
    obtain ⟨hit,r,t⟩ := k
    obtain ⟨inside,j⟩ := ih r t
    have g : B x (T m u) = !(B x u) := by
      rw [turnProfile,ite_eq_left hit,Routing.addR,l,Routing.addR,pairD_self D sym diag,e]
      cases B x u <;> rfl
    refine ⟨inside,?_⟩
    rw [run,List.length_cons]
    have flip : (B x (run D (T m u) w) = B x u) ↔ ¬ (B x (run D (T m u) w) = B x (T m u)) := by
      rw [g];cases B x u <;> cases B x (run D (T m u) w) <;> decide
    rw [flip,j];omega

end Fixation
#print axioms Fixation.sameProduct
#print axioms Fixation.membership
#print axioms Fixation.single
#print axioms Fixation.replacement
#print axioms Fixation.chain
#print axioms Fixation.parity
