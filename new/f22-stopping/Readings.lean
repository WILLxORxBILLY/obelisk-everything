import Still
import Hold
import Continuations
open ObeliskFundamental ObeliskDictionary Continuations

namespace SilentView
open Cert_Still

theorem acts : ∀ s, mach_cm_3.enabled s 0 = true ∧ mach_cm_3.apply s 0 ≠ s ∧
    mach_cm_3.apply s 0 = mach_cm_4.apply s 0 := by decide
theorem same (s t : Fin 2) :
    future mach_cm_3 cview_3 s = future mach_cm_3 cview_3 t := by
  apply minimal mach_cm_3 cview_3 ccls_3 lab_cm_3 j_3_compile_checked.2.2
    j_3_compile_checked.2.1
  exact (by decide : ∀ i j, ccls_3 i = ccls_3 j) s t
theorem other_view (s : Fin 2) :
    future mach_cm_4 cview_4 (mach_cm_4.apply s 0) ≠ future mach_cm_4 cview_4 s := by
  intro e
  exact (by decide : ∀ i, cview_4 (mach_cm_4.apply i 0) ≠ cview_4 i) s (current _ _ e)
theorem positive_loop (s : Fin 2) (n : Nat) :
    Legal mach_cm_3 s (copies [0] n) ∧
    future mach_cm_3 cview_3 (mach_cm_3.run s (copies [0] n)) = future mach_cm_3 cview_3 s :=
  repeatable mach_cm_3 cview_3 (by simp only [Legal];exact ⟨(acts _).1,trivial⟩) (same _ _) n
theorem menu :
    future mach_cm_8 cview_8 1 = future mach_cm_8 cview_8 2 ∧
    future mach_cm_9 cview_9 1 ≠ future mach_cm_9 cview_9 2 := by
  constructor
  · exact minimal _ _ ccls_8 lab_cm_8 j_8_compile_checked.2.2 j_8_compile_checked.2.1 (by decide)
  · intro e
    exact (by decide : future mach_cm_9 cview_9 1 [1] ≠ future mach_cm_9 cview_9 2 [1])
      (congrFun e [1])
end SilentView

namespace Ordered
open Cert_Hold
abbrev I := Fin 6
abbrev Label := Fin 3
-- Index the two existing target turns L and R and the crossing C. Labels
-- are for comparing possible continuations. This never selects an action.
def slots (i : I) := case_pairs.getD i.val []
def x (i : I) := (slots i).getD 0 (fun _ => false)
def y (i : I) := (slots i).getD 1 (fun _ => false)
def result (i : I) (a : Label) :=
  if a = 0 then [turnProfile modelD (y i) (x i),y i] else
  if a = 1 then [x i,turnProfile modelD (x i) (y i)] else
  braidWord modelD (slots i) [0]
def lookup (i : I) (a : Label) := findTupleIdx modelD case_pairs (result i a)
def test : Machine I Label where
  enabled _ _ := true
  step i a := ⟨lookup i a % 6, Nat.mod_lt _ (by decide)⟩
def u (i : I) := pairD modelD (atomProfile 0) (x i)
def v (i : I) := pairD modelD (atomProfile 0) (y i)

theorem closure :
    (∀ i, pairD modelD (x i) (y i) = true ∧ (u i = true ∨ v i = true) ∧
      cview_0 i = (u i).toNat ∧ test.apply i 2 = mach_cm_0.apply i 0) ∧
    (∀ i a, lookup i a < 6 ∧ eqTupleProfile modelD (slots (test.apply i a)) (result i a) = true
       ∧ test.apply i a ≠ i) := by decide

-- Exact connection between F22 and the generated native class labels.
theorem separates (s t : I) :
    cview_0 s = cview_0 t → cview_0 (mach_cm_0.apply s 0) = cview_0 (mach_cm_0.apply t 0) →
    ccls_0 s = ccls_0 t := by
  exact (by decide : ∀ i j, cview_0 i = cview_0 j →
    cview_0 (mach_cm_0.apply i 0) = cview_0 (mach_cm_0.apply j 0) →
    ccls_0 i = ccls_0 j) s t

theorem native_exact (s t : I) :
    future mach_cm_0 cview_0 s = future mach_cm_0 cview_0 t ↔ ccls_0 s = ccls_0 t := by
  constructor
  · intro e
    exact separates s t (current _ _ e) (current _ _ (right _ _ e 0))
  · exact minimal _ _ _ _ j_0_compile_checked.2.2 j_0_compile_checked.2.1

theorem enlarged (s t : I) :
    future test cview_0 s = future test cview_0 t ↔ ccls_0 s = ccls_0 t := by
  constructor
  · intro e
    apply separates s t (current _ _ e)
    rw [← (closure.1 s).2.2.2,← (closure.1 t).2.2.2]
    exact current _ _ (right _ _ e 2)
  · have h : Reusable test ccls_0 id := by
      have k : ∀ i j a, ccls_0 i = ccls_0 j → ccls_0 (test.apply i a) = ccls_0 (test.apply j a) :=
        by decide
      intro i j a b e r
      change a=b at r
      subst b
      exact ⟨rfl,k _ _ _ e⟩
    exact minimal _ _ _ _ h j_0_compile_checked.2.1

theorem which (s : I) (a : Label) :
    future test cview_0 (test.apply s a) = future test cview_0 s ↔
      (a = 0 ∧ v s = false) ∨ (a = 1 ∧ u s = false) := by
  rw [enlarged]
  exact (by decide : ∀ i k, ccls_0 (test.apply i k) = ccls_0 i ↔
    (k = 0 ∧ v i = false) ∨ (k = 1 ∧ u i = false)) s a

theorem crossing (s : I) :
    future mach_cm_0 cview_0 (mach_cm_0.apply s 0) ≠ future mach_cm_0 cview_0 s ∧
    mach_cm_0.run s [0,0,0] = s := by
  exact ⟨fun e => (by decide : ∀ i, ccls_0 (mach_cm_0.apply i 0) ≠ ccls_0 i) s
    ((native_exact _ _).mp e),(by decide : ∀ i, mach_cm_0.run i [0,0,0] = i) s⟩

-- All slots in each returned word can be checked one by one. The same
-- class can only be held via one target at 01 or 10. At 11 only [] works.
theorem all_words (s : I) (w : List Label) :
    holds test cview_0 s w ↔ ∀ a ∈ w, (a = 0 ∧ v s = false) ∨ (a = 1 ∧ u s = false) := by
  rw [holds_iff]
  simp only [which,show ∀ i j, test.enabled i j = true from fun _ _ => rfl,true_and]
end Ordered

#print axioms SilentView.acts
#print axioms SilentView.same
#print axioms SilentView.other_view
#print axioms SilentView.positive_loop
#print axioms SilentView.menu
#print axioms Ordered.closure
#print axioms Ordered.separates
#print axioms Ordered.native_exact
#print axioms Ordered.enlarged
#print axioms Ordered.which
#print axioms Ordered.crossing
#print axioms Ordered.all_words
