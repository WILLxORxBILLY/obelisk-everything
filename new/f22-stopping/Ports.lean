import Continuations
import Fork
import Triangle
open ObeliskFundamental ObeliskDictionary Continuations
namespace Ports

-- The exact success test and result of compose on a closed case domain.
-- Checked against the native machines below. No assertion about which
-- factors are offered, nor about whether a composition occurs.
variable {S A V : Type} {m : Machine S A} {line : S → LineVal} {edge : A → LineVal}
structure Models (m : Machine S A) (line : S → LineVal) (edge : A → LineVal) : Prop where
  allowed : ∀ s a, m.enabled s a = true ↔
    (line s).q = (edge a).p ∧ (line s).p ≠ (edge a).q
  moved : ∀ s a, m.enabled s a = true →
    (line (m.apply s a)).p = (line s).p ∧ (line (m.apply s a)).q = (edge a).q

variable (spec : Models m line edge)
include spec

theorem disabled {s : S} {a : A} (h : m.enabled s a = true) :
    m.enabled (m.apply s a) a = false := by
  cases k : m.enabled (m.apply s a) a with
  | false => rfl
  | true =>
    have e := ((spec.allowed _ _).mp k).1
    rw [(spec.moved _ _ h).2] at e
    exact False.elim ((edge a).distinct e.symm)

theorem changes (v : S → V) {s : S} {a : A} (h : m.enabled s a = true) :
    future m v (m.apply s a) ≠ future m v s := by
  intro e
  have k := permissions m v e a
  rw [disabled spec h,h] at k
  contradiction

theorem different_tip (v : S → V) (s t : S) (h : (line s).q ≠ (line t).q) :
    future m v s = future m v t ↔ Terminal m s ∧ Terminal m t ∧ v s = v t := by
  constructor
  · intro eq
    have hs : Terminal m s := by
      intro a
      cases k : m.enabled s a with
      | false => rfl
      | true =>
        have ht := (permissions m v eq a).symm.trans k
        exact False.elim (h (((spec.allowed _ _).mp k).1.trans ((spec.allowed _ _).mp ht).1.symm))
    exact ⟨hs,fun a => (permissions m v eq a).symm.trans (hs a),current m v eq⟩
  · rintro ⟨hs,ht,e⟩
    exact (terminal_iff m v ht).mpr ⟨hs,e⟩

-- A directed walk of offered factors, ignoring the left end for the
-- moment. This predicate concerns existence of a finite word only.
inductive Reach (edge : A → LineVal) : PortId → PortId → Prop
| here (p) : Reach edge p p
| via (a : A) {p q} : p = (edge a).p → Reach edge (edge a).q q → Reach edge p q

-- Distinct left ends behind a common tip. A route reaching either one
-- must first pass an edge admitted by one origin and refused by the other.
theorem cannot_hit (v : S → V) {s t : S}
    (tips : (line s).q = (line t).q) (diff : (line s).p ≠ (line t).p)
    (e : future m v s = future m v t) {p q : PortId} (walk : Reach edge p q)
    (start : (line s).q = p) : q ≠ (line s).p ∧ q ≠ (line t).p := by
  induction walk generalizing s t with
  | here p =>
    exact ⟨fun k => (line s).distinct (k.symm.trans start.symm),
           fun k => (line t).distinct (k.symm.trans (start.symm.trans tips))⟩
  | @via a p q matchA rest ih =>
    have left := start.trans matchA
    have rightTip := tips.symm.trans left
    have hs : m.enabled s a = true := by
      by_cases hit : (line s).p = (edge a).q
      · have ht := (spec.allowed t a).mpr ⟨rightTip,fun g => diff (hit.trans g.symm)⟩
        exact (permissions m v e a).trans ht
      · exact (spec.allowed s a).mpr ⟨left,hit⟩
    have ht := (permissions m v e a).symm.trans hs
    obtain ⟨a1,a2⟩ := spec.moved _ _ hs
    obtain ⟨b1,b2⟩ := spec.moved _ _ ht
    have k := ih (s:=m.apply s a) (t:=m.apply t a) (a2.trans b2.symm)
      (by rw [a1,b1];exact diff) (right m v e a) a2
    rwa [a1,b1] at k

-- When the view reads only the right end, this is also sufficient.
theorem same_tip (r : PortId → V) {s t : S}
    (tips : (line s).q = (line t).q) (diff : (line s).p ≠ (line t).p) :
    future m (fun x => r (line x).q) s = future m (fun x => r (line x).q) t ↔
    ∀ q, Reach edge (line s).q q → q ≠ (line s).p ∧ q ≠ (line t).p := by
  constructor
  · intro e q walk
    exact cannot_hit spec _ tips diff e walk rfl
  · intro avoid
    funext w
    induction w generalizing s t with
    | nil => simp [future,tips]
    | cons a w ih =>
      by_cases k : (line s).q = (edge a).p
      · obtain ⟨x,y⟩ := avoid (edge a).q (.via a k (.here _))
        have hs := (spec.allowed s a).mpr ⟨k,Ne.symm x⟩
        have ht := (spec.allowed t a).mpr ⟨tips.symm.trans k,Ne.symm y⟩
        obtain ⟨a1,a2⟩ := spec.moved _ _ hs
        obtain ⟨b1,b2⟩ := spec.moved _ _ ht
        simp only [future,hs,ht,↓reduceIte]
        apply ih (a2.trans b2.symm) (by rw [a1,b1];exact diff)
        rw [a1,b1,a2]
        exact fun q walk => avoid q (.via a k walk)
      · have hs : m.enabled s a ≠ true := fun z => k ((spec.allowed _ _).mp z).1
        have ht : m.enabled t a ≠ true := fun z => k (tips.trans ((spec.allowed _ _).mp z).1)
        simp [future,hs,ht]

end Ports

namespace ForkCase
open Cert_Fork Ports
abbrev S := Fin 9
abbrev A := Fin 5
abbrev M := mach_0
def atQ (s : S) := read_atQ.getD s.val 0
def line (s : S) := case_paths.getD s.val ⟨0,1,by decide⟩
def edge (i : A) : LineVal :=
  [⟨2,3,by decide⟩,⟨2,4,by decide⟩,⟨3,2,by decide⟩,⟨4,5,by decide⟩,
   ⟨5,0,by decide⟩].getD i.val ⟨0,1,by decide⟩
theorem matches_native : Models M line edge := by constructor <;> decide
theorem no_single {s : S} {a : A} (h : M.enabled s a = true) :
    future M atQ (M.apply s a) ≠ future M atQ s := changes matches_native atQ h

-- Test words provide a lower bound on the number of states. The native
-- reuse proof is the upper bound over every possible word.
def probes : List (List A) := [[],[0],[1],[2],[3],[4],[3,4],[1,3,4],[2,1,3,4]]
def signature (s : S) := probes.map (future M atQ s)
theorem minimal_record (s t : S) :
    future M atQ s = future M atQ t ↔ rec_0 s = rec_0 t := by
  have lo : ∀ i j, signature i = signature j → rec_0 i = rec_0 j := by decide
  have hi : ∀ i j, rec_0 i = rec_0 j → atQ i = atQ j := by decide
  exact ⟨fun h => lo _ _ (congrArg (fun f => probes.map f) h),
     fun h => minimal M atQ rec_0 lab_0 j_0_reuse_proved hi h⟩
theorem eight : rec_0_list = [0,1,2,3,4,5,6,7,3] := by decide

theorem terminals (s : S) : Terminal M s ↔ s = 3 ∨ s = 8 := by
  unfold Terminal
  exact (by decide : ∀ i : S, (∀ a, M.enabled i a = false) ↔ i = 3 ∨ i = 8) s
theorem two_endings : future M atQ 3 = future M atQ 8 ∧ line 3 ≠ line 8 := by
  rw [minimal_record]; decide

abbrev around : List A := [0,2]
abbrev exitWord : List A := [1,3,4]
theorem returns : Legal M 0 around ∧ M.run 0 around = 0 ∧
    Legal M 4 around ∧ M.run 4 around = 4 := by
  simp only [around,Legal]; decide

theorem available (n : Nat) :
    Legal M 0 (copies around n) ∧ future M atQ (M.run 0 (copies around n)) = future M atQ 0 :=
  repeatable M atQ returns.1 (by rw [returns.2.1]) n

theorem exits :
    Legal M 0 [1,3] ∧ M.run 0 [1,3] = 3 ∧
    Legal M 4 exitWord ∧ M.run 4 exitWord = 8 ∧
    future M atQ 0 exitWord = none ∧ future M atQ 4 exitWord = some 0 := by
  simp only [exitWord,Legal]; decide

-- A return to Q before an eventual deliberate stop is impossible for
-- any deterministic choice of the present F22 state alone.
theorem cannot_count (choice : (List A → Option Nat) → Option A) (t : List A) :
    ¬ finishes M atQ choice 0 (around ++ t) := by
  intro fin
  have k := no_return_then_stop M atQ choice 0 [] around t fin (by decide)
  apply k
  change future M atQ 0 = future M atQ (M.run 0 around)
  rw [returns.2.1]

-- QC is forced for a run long enough to exclude the finite exit branch.
theorem long_A : ∀ a b c : A, Legal M 0 [a,b,c] → a = 0 ∧ b = 2 := by
  simp only [Legal]; decide
theorem long_B : ∀ a b c d : A, Legal M 4 [a,b,c,d] → a = 0 ∧ b = 2 := by
  simp only [Legal]; decide

-- Exact distinguishing words, described recursively. Repeating the return
-- changes neither origin, and the only possible separation is a refusal.
inductive Test : List A → Prop
| exit : Test [1,3,4]
| again {w : List A} : Test w → Test (0::2::w)

theorem terminal_result (i : S) (h : Terminal M i) (a : A) (w : List A) :
    future M atQ i (a::w) = none := by simp [future,h a]

theorem words {P : List A → Prop} (w : List A)
    (ind : ∀ s, (∀ z : List A, z.length < s.length → P z) → P s) : P w := by
  suffices ∀ n, ∀ s : List A, s.length = n → P s from this w.length w rfl
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro s e
    exact ind s (fun z h => ih _ (by rw [← e];exact h) z rfl)

theorem tests (w : List A) :
    (future M atQ 0 w ≠ future M atQ 4 w) ↔ Test w := by
  constructor
  · intro ne
    induction w using words with
    | ind w ih =>
      cases w with
      | nil => exact False.elim (ne (by decide))
      | cons a w =>
        have first : a = 0 ∨ a = 1 := by
          apply Classical.byContradiction
          intro bad
          have k : ∀ i : A, ¬(i=0 ∨ i=1) → M.enabled 0 i = false ∧ M.enabled 4 i = false := by decide
          obtain ⟨l,r⟩ := k a bad
          exact ne (by simp [future,l,r])
        rcases first with rfl|rfl
        · cases w with
          | nil => exact False.elim (ne (by decide))
          | cons b w =>
            by_cases e : b = 2
            · subst b
              apply Test.again
              apply ih w (by simp; omega)
              rwa [show 0::2::w = around ++ w from rfl,prefix_query M atQ returns.1,
                prefix_query M atQ returns.2.2.1,returns.2.1,returns.2.2.2] at ne
            · have k : ∀ i : A, i ≠ 2 → M.enabled 1 i = false ∧ M.enabled 5 i = false := by decide
              obtain ⟨l,r⟩ := k b e
              apply False.elim; apply ne
              change future M atQ 1 (b::w) = future M atQ 5 (b::w)
              simp [future,l,r]
        · cases w with
          | nil => exact False.elim (ne (by decide))
          | cons b w =>
            by_cases e : b = 3
            · subst b
              cases w with
              | nil => exact False.elim (ne (by decide))
              | cons c w =>
                have only : ∀ i : A, i ≠ 4 → M.enabled 7 i = false := by decide
                change future M atQ 3 (c::w) ≠ future M atQ 7 (c::w) at ne
                rw [terminal_result 3 ((terminals 3).mpr (.inl rfl))] at ne
                by_cases f : c = 4
                · subst c
                  cases w with
                  | nil => exact Test.exit
                  | cons a w =>
                    apply False.elim; apply ne
                    exact (terminal_result 8 ((terminals 8).mpr (.inr rfl)) a w).symm
                · exact False.elim (ne (by simp [future,only c f]))
            · have k : ∀ i : A, i ≠ 3 → M.enabled 2 i = false ∧ M.enabled 6 i = false := by decide
              obtain ⟨l,r⟩ := k b e
              apply False.elim; apply ne
              change future M atQ 2 (b::w) = future M atQ 6 (b::w)
              simp [future,l,r]
  · intro h
    induction h with
    | exit => decide
    | @again w _ ih =>
      rw [show 0::2::w = around ++ w from rfl,prefix_query M atQ returns.1,
        prefix_query M atQ returns.2.2.1,returns.2.1,returns.2.2.2]
      exact ih
end ForkCase

namespace TriangleCase
open Cert_Triangle Ports
def line (s : Fin 2) := case_two.getD s.val ⟨0,1,by decide⟩
def edge (a : Fin 6) : LineVal :=
  [⟨0,1,by decide⟩,⟨1,0,by decide⟩,⟨0,2,by decide⟩,⟨2,0,by decide⟩,
    ⟨1,2,by decide⟩,⟨2,1,by decide⟩].getD a.val ⟨0,1,by decide⟩
theorem matches_native : Models mach_0 line edge := by constructor <;> decide
theorem choices : ∀ s a, mach_0.enabled s a = true ↔
    (s=0 ∧ a=4) ∨ (s=1 ∧ a=5) := by decide
theorem constant_observation : ∀ s t : Fin 2, read_anchor.getD s.val 0 = read_anchor.getD t.val 0 := by decide
theorem different : future mach_0 (fun _ => true) 0 ≠ future mach_0 (fun _ => true) 1 := by
  intro h
  have k := permissions mach_0 _ h 4
  exact (by decide : mach_0.enabled 0 4 ≠ mach_0.enabled 1 4) k
theorem restores : Legal mach_0 0 [4,5] ∧ mach_0.run 0 [4,5] = 0 := by
  simp only [Legal]; decide
end TriangleCase

#print axioms Ports.disabled
#print axioms Ports.changes
#print axioms Ports.different_tip
#print axioms Ports.cannot_hit
#print axioms Ports.same_tip
#print axioms ForkCase.matches_native
#print axioms ForkCase.no_single
#print axioms ForkCase.minimal_record
#print axioms ForkCase.eight
#print axioms ForkCase.terminals
#print axioms ForkCase.two_endings
#print axioms ForkCase.returns
#print axioms ForkCase.available
#print axioms ForkCase.exits
#print axioms ForkCase.cannot_count
#print axioms ForkCase.long_A
#print axioms ForkCase.long_B
#print axioms ForkCase.terminal_result
#print axioms ForkCase.words
#print axioms ForkCase.tests
#print axioms TriangleCase.matches_native
#print axioms TriangleCase.choices
#print axioms TriangleCase.constant_observation
#print axioms TriangleCase.different
#print axioms TriangleCase.restores
