import Bridge
import Separate
open ObeliskDictionary ObeliskBridge ObeliskUnified Preservation
open WhatIsCounted Cert_Separate
namespace Separation
def atIndex (i : Fin 7) : P 4 := case_bank.getD i.val alg_o
def seed (i : Nat) : P 4 := atomProfile ⟨i % 4, Nat.mod_lt _ (by decide)⟩
def Inside (x : P 4) := ∃ i : Fin 7, x = atIndex i
def mixed (x : P 4) := pairD modelD (atomProfile 1) x && pairD modelD (atomProfile 3) x

theorem four (i : Nat) : Inside (seed i) := by
  have each : ∀ j : Fin 4, ∃ k : Fin 7, ∀ l, atomProfile j l = atIndex k l := by decide
  obtain ⟨k,e⟩ := each ⟨i % 4,Nat.mod_lt _ (by decide)⟩
  exact ⟨k,funext e⟩

-- Exhaust all 49 ordered pairs of the exact seven compiled elements.
theorem closed {x y} (u : Inside x) (v : Inside y) :
    Inside (produceProfile modelD x y) ∧ Inside (turnProfile modelD x y) := by
  have table : ∀ i j : Fin 7,
      (∃ k : Fin 7, ∀ l, produceProfile modelD (atIndex i) (atIndex j) l = atIndex k l) ∧
      (∃ k : Fin 7, ∀ l, turnProfile modelD (atIndex i) (atIndex j) l = atIndex k l) := by decide
  obtain ⟨i,rfl⟩ := u
  obtain ⟨j,rfl⟩ := v
  obtain ⟨⟨k,h⟩,⟨l,g⟩⟩ := table i j
  exact ⟨⟨k,funext h⟩,⟨l,funext g⟩⟩

theorem outside : mixed alg_x = true ∧ ∀ x, Inside x → mixed x = false := by
  refine ⟨by decide,?_⟩
  rintro _ ⟨i,rfl⟩
  revert i; decide

-- No order, length, or restriction on ok is needed for this obstruction.
theorem never (i : Item) : Inside (Bridge.meaning modelD seed i) := by
  induction i with
  | start j => exact four _
  | made _ _ u v => exact (closed u v).1

theorem not_produced (i : Item) :
    mixed (Bridge.meaning modelD seed i) ≠ mixed alg_x := by
  rw [outside.1,outside.2 _ (never i)]; decide

theorem any_word (w : List (P 4)) (l : ∀ v ∈ w, Inside v) (x : P 4) (e : Inside x) :
    Inside (run modelD x w) := by
  induction w generalizing x with
  | nil => exact e
  | cons a w ih =>
    exact ih (fun v m => l v (List.mem_cons_of_mem _ m)) _ (closed (l a List.mem_cons_self) e).2

-- An independent, unrestricted proof of the two-turn reading in TraceReading.
theorem read_silent {n : Nat} (D : Fin n → Fin n → Bool)
    (hs : ∀ i j, D i j = D j i) (hd : ∀ i, D i i = false)
    (a c : P n) (quiet : pairD D a c = false) (y : P n) :
    pairD D y (run D y [a,c]) = pairD D (otherProfile a c) y := by
  simp only [run,shift,pairD_self D hs hd,Routing.add]
  rw [pairD_symm D hs c a,quiet,pairD_symm D hs y a,pairD_symm D hs y c]
  cases pairD D a y <;> cases pairD D c y <;> rfl

theorem read_everywhere (y : P 4) :
    pairD modelD y (run modelD y [atomProfile 0,atomProfile 2]) = pairD modelD alg_x y :=
  read_silent modelD modelD_valid.1 modelD_valid.2 _ _ (by decide) y

-- Changing which actors are offered changes reachability.
theorem other_interface :
    let a : P 4 := atomProfile 0
    let b : P 4 := atomProfile 1
    let w := [otherProfile a b,otherProfile b alg_x]
    Activity.Positive modelD a w ∧ run modelD a w = alg_x := by
  constructor
  · simp only [Activity.Positive]; decide
  · funext i; revert i; decide
end Separation
#print axioms Separation.four
#print axioms Separation.closed
#print axioms Separation.outside
#print axioms Separation.never
#print axioms Separation.not_produced
#print axioms Separation.any_word
#print axioms Separation.read_silent
#print axioms Separation.read_everywhere
#print axioms Separation.other_interface
