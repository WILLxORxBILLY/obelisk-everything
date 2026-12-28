import Terms
import Presence
import Join
import Obelisk.Recovery

set_option autoImplicit false
namespace MinimumBasis
open Recursive
open Recursive.Term

variable {A : Type}

def Positive (D : A → A → Bool) : Prop := ∃ a b, D a b = true
def Extends (D : A → A → Bool) (B : Term A → Term A → Bool) : Prop :=
  ∀ a b, B (atom a) (atom b) = D a b
def Lifts (B : Term A → Term A → Bool) : Prop :=
  ∀ s t u, B (diff s t) u = xor (B s u) (B t u)

/-- When otherness is defined as inequality of names, the two structural
    clauses follow from that interpretation and only non-vacuity is needed. -/
theorem inequality_interpretation [DecidableEq A] :
    let D := fun a b : A => decide (a ≠ b)
    Sym D ∧ Diag D ∧ (Positive D ↔ ∃ a b : A, a ≠ b) := by
  dsimp only
  refine ⟨?_, ?_, ?_⟩
  · intro a b
    apply Bool.eq_iff_iff.mpr
    simp [ne_comm]
  · intro a
    simp
  · simp [Positive]

/-- Keep atom agreement fixed. The four interface requirements are
    equivalent to the three static requirements and the canonical lift. -/
theorem exact_extension {D : A → A → Bool} {B : Term A → Term A → Bool}
    (old : Extends D B) :
    (Sym B ∧ Diag B ∧ Positive D ∧ Lifts B) ↔
      (Sym D ∧ Diag D ∧ Positive D ∧ B = pair D) := by
  constructor
  · rintro ⟨sym, diag, positive, lift⟩
    refine ⟨?_, ?_, positive, unique B sym old ?_⟩
    · intro a b
      rw [← old a b, ← old b a]
      exact sym _ _
    · intro a
      rw [← old a a]
      exact diag _
    · intro s t u
      rw [lift]
      exact xor_iff _ _
  · rintro ⟨sym, diag, positive, rfl⟩
    exact ⟨symmetric sym, alternating sym diag, positive, left⟩

section Deletions
open Bool
def edge : Bool → Bool → Bool := xor

/-- It even has the same two-name atom table as the canonical extension. -/
def atomProbesOnly (s : Term Bool) : Term Bool → Bool
  | .atom b => pair edge s (.atom b)
  | .diff _ _ => false

theorem drop_reciprocity :
    Extends edge atomProbesOnly ∧ Diag atomProbesOnly ∧ Positive edge ∧
      Lifts atomProbesOnly ∧ ¬ Sym atomProbesOnly := by
  refine ⟨fun _ _ => rfl, ?_, ⟨false,true,rfl⟩, ?_, ?_⟩
  · intro s
    cases s with
    | atom a => cases a <;> rfl
    | diff => rfl
  · intro s t u
    cases u <;> rfl
  · intro h
    exact Bool.noConfusion (h (diff (atom false) (atom true)) (atom false))

def loud : Bool → Bool → Bool := fun _ _ => true
theorem drop_silence :
    Extends loud (pair loud) ∧ Sym (pair loud) ∧ Positive loud ∧
      Lifts (pair loud) ∧ ¬ Diag (pair loud) := by
  refine ⟨fun _ _ => rfl, symmetric (fun _ _ => rfl), ⟨false,true,rfl⟩, left, ?_⟩
  exact fun h => Bool.noConfusion (h (atom false))

theorem unsplit_loud_pair :
    Same loud (atom false) (atom true) ∧
      ∀ t, pair loud (diff (atom false) (atom true)) t = false := by
  refine ⟨fun _ => rfl, ?_⟩
  intro t
  have h := (complete _ _).mp (show Same loud (atom false) (atom true) from fun _ => rfl) t
  rw [left, h]
  simp

def zeroTable : Bool → Bool → Bool := fun _ _ => false
theorem drop_positivity :
    Extends zeroTable (pair zeroTable) ∧ Sym (pair zeroTable) ∧
      Diag (pair zeroTable) ∧ Lifts (pair zeroTable) ∧ ¬ Positive zeroTable :=
  ⟨fun _ _ => rfl, symmetric (fun _ _ => rfl), alternating (fun _ _ => rfl) (fun _ => rfl),
    left, fun ⟨_,_,h⟩ => Bool.noConfusion h⟩

theorem all_silent (s t : Term Bool) : pair zeroTable s t = false := by
  have reading : ∀ u : Term Bool, read (fun _ => false) u = false := by
    intro u
    induction u with
    | atom => rfl
    | diff x y hx hy => simp [Recursive.read, hx, hy]
  unfold pair
  have h (a : Bool) : read (zeroTable a) t = false := reading t
  rw [show (fun a => read (zeroTable a) t) = fun _ => false from funext h]
  exact reading s

def atomsOnly : Term Bool → Term Bool → Bool
  | .atom a, .atom b => edge a b
  | _, _ => false

theorem drop_lift :
    Extends edge atomsOnly ∧ Sym atomsOnly ∧ Diag atomsOnly ∧ Positive edge ∧
      ¬ Lifts atomsOnly := by
  refine ⟨fun _ _ => rfl, ?_, ?_, ⟨false,true,rfl⟩, ?_⟩
  · intro s t
    cases s <;> cases t <;> simp [atomsOnly,edge,Bool.xor_comm]
  · intro s
    cases s with
    | atom a => cases a <;> rfl
    | diff => rfl
  · intro h
    exact Bool.noConfusion (h (atom false) (atom true) (atom false))

/-- With the lift already defined by recursion, this directed atom table
    shows that dropping static reciprocity also loses composite silence. -/
def directed (a b : Bool) := !a && b

theorem drop_static_reciprocity :
    Diag directed ∧ Positive directed ∧ ¬ Sym directed ∧
      pair directed (diff (atom false) (atom true)) (diff (atom false) (atom true)) = true := by
  refine ⟨?_, ⟨false,true,rfl⟩, ?_, rfl⟩
  · intro a
    cases a <;> rfl
  · exact fun h => Bool.noConfusion (h false true)
end Deletions

/-- Both models have the complete original recursive record. The third
    profile is an extra original representative only in the second model. -/
theorem original_representation_is_free :
    let m : Term Bool := diff (atom false) (atom true)
    let q : Unit → Term Bool := fun _ => m
    ¬ Presence.present edge m ∧
      Presence.present (Presence.extend edge q) (Presence.old m) ∧
      ∀ s t, pair (Presence.extend edge q) (Presence.old s) (Presence.old t) = pair edge s t := by
  dsimp only
  refine ⟨?_, ?_, ?_⟩
  · rintro ⟨a,h⟩
    cases a
    · exact Bool.noConfusion (h false)
    · exact Bool.noConfusion (h true)
  · apply (Presence.exactPresence edge _ _).mpr
    exact Or.inr ⟨(),fun _ => rfl⟩
  · intro s t
    rw [Presence.readings, Presence.undo, Presence.undo]

theorem join_from_positive_edge {D : A → A → Bool} (h : Positive D) :
    ∃ a b, ∀ x y, Occurrence.joinReading D a b x y = (x || y) := by
  obtain ⟨a,b,edge⟩ := h
  exact ⟨a,b,Occurrence.join_reading_eq edge⟩

/-- Terms for the four local parity profiles. -/
def plane (a b : A) : Bool → Bool → Term A
  | false, false => diff (atom a) (atom a)
  | true, false => atom a
  | false, true => atom b
  | true, true => diff (atom a) (atom b)

theorem plane_table {D : A → A → Bool} {a b : A}
    (aa : D a a = false) (ab : D a b = true) (ba : D b a = true)
    (bb : D b b = false) (x y u v : Bool) :
    pair D (plane a b x y) (plane a b u v) = xor (x && v) (y && u) := by
  cases x <;> cases y <;> cases u <;> cases v <;>
    simp [plane, left, right, base, aa, ab, ba, bb]

theorem plane_reads {D : A → A → Bool} {a b : A}
    (sym : Sym D) (diag : Diag D) (positive : D a b = true) (x y : Bool) :
    (pair D (plane a b x y) (atom b), pair D (plane a b x y) (atom a)) = (x,y) := by
  have back : D b a = true := (sym b a).trans positive
  change (pair D (plane a b x y) (plane a b false true),
          pair D (plane a b x y) (plane a b true false)) = (x,y)
  rw [plane_table (diag a) positive back (diag b),
      plane_table (diag a) positive back (diag b)]
  cases x <;> cases y <;> rfl

theorem no_one_bit_code : ¬ ∃ code : (Bool × Bool) → Bool,
    ∀ x y, code x = code y → x = y := by
  rintro ⟨c,h⟩
  have xy : c (false,false) ≠ c (true,false) := fun e => by
    have k := congrArg Prod.fst (h _ _ e)
    contradiction
  have xz : c (false,false) ≠ c (false,true) := fun e => by
    have k := congrArg Prod.snd (h _ _ e)
    contradiction
  have yz : c (true,false) ≠ c (false,true) := fun e => by
    have k := congrArg Prod.fst (h _ _ e)
    contradiction
  revert xy xz yz
  cases c (false,false) <;> cases c (true,false) <;> cases c (false,true) <;> decide

abbrev Recovers {X Y Z : Type} (r : X → Y) (t : X → Z) : Prop :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x,x,rfl⟩ = t x

theorem deletion_iff {X Y Z : Type} (r : X → Y) (t : X → Z) :
    ¬ Recovers r t ↔ ∃ a b, r a = r b ∧ t a ≠ t b := by
  classical
  unfold Recovers
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro missing
    apply Classical.byContradiction
    intro noCollision
    apply missing
    intro a b same
    apply Classical.byContradiction
    intro different
    exact noCollision ⟨a,b,same,different⟩
  · rintro ⟨a,b,same,different⟩ recover
    exact different (recover a b same)

theorem deleted_reading_differs {X Y W Z : Type} (r : X → Y) (q : X → W)
    (t : X → Z) (enough : Recovers (fun x => (r x,q x)) t)
    (missing : ¬ Recovers r t) :
    ∃ a b, r a = r b ∧ q a ≠ q b ∧ t a ≠ t b := by
  obtain ⟨a,b,same,different⟩ := (deletion_iff r t).mp missing
  have recover := (Obelisk.recovery_iff_constant_on_fibres _ _).mp enough
  refine ⟨a,b,same,?_,different⟩
  intro eq
  exact different (recover a b (Prod.ext same eq))

#print axioms exact_extension
#print axioms inequality_interpretation
#print axioms drop_reciprocity
#print axioms drop_silence
#print axioms unsplit_loud_pair
#print axioms drop_positivity
#print axioms all_silent
#print axioms drop_lift
#print axioms drop_static_reciprocity
#print axioms original_representation_is_free
#print axioms join_from_positive_edge
#print axioms plane_reads
#print axioms no_one_bit_code
#print axioms deletion_iff
#print axioms deleted_reading_differs
end MinimumBasis
