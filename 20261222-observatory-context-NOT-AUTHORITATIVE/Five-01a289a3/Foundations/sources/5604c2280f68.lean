import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Pi
namespace EncounterNovelty
variable {X A : Type} (f : X → X) (r : X → A)
def same (k : ℕ) (x y : X) := ∀ j < k, r (f^[j] x) = r (f^[j] y)
def fork (k : ℕ) (x : X) := ∃ y, same f r k x y ∧ r (f^[k] x) ≠ r (f^[k] y)

theorem shift {k : ℕ} {x y : X} (e : same f r k x y) (p : ¬ fork f r k x) :
    same f r k (f x) (f y) := by
  intro j hj
  change r (f^[j+1] x) = r (f^[j+1] y)
  by_cases h : j+1 < k
  · exact e _ h
  · rw [show j+1=k by omega]
    by_contra d
    exact p ⟨y,e,d⟩

theorem forced {k : ℕ} {x y : X} (e : same f r k x y)
    (diff : ∃ n, r (f^[n] x) ≠ r (f^[n] y)) (pos : 0 < k) :
    ∃ n, fork f r k (f^[n] x) := by
  by_contra! no
  have s (n : ℕ) : same f r k (f^[n] x) (f^[n] y) := by
    induction n with
    | zero => exact e
    | succ n ih =>
      rw [Function.iterate_succ_apply',Function.iterate_succ_apply']
      exact shift f r ih (no n)
  obtain ⟨n,d⟩ := diff
  exact d (s n 0 pos)

theorem forkSoon {k : ℕ} {x : X} {m n : ℕ} (lt : m < n)
    (repeatObs : same f r k (f^[m] x) (f^[n] x))
    (aperiodic : ∃ j, r (f^[m+j] x) ≠ r (f^[n+j] x)) (pos : 0 < k) :
    ∃ i < n, fork f r k (f^[i] x) := by
  by_contra! no
  have cycle (j : ℕ) : ∃ i < n, same f r k (f^[m+j] x) (f^[i] x) := by
    induction j with
    | zero => exact ⟨m,lt,fun _ _ => rfl⟩
    | succ j ih =>
      obtain ⟨i,hi,e⟩ := ih
      have back : same f r k (f^[i] x) (f^[m+j] x) := fun l hl => (e l hl).symm
      have nxt := shift f r back (no i hi)
      rw [← Function.iterate_succ_apply' f i x,← Function.iterate_succ_apply' f (m+j) x] at nxt
      rw [← Nat.add_assoc]
      by_cases z : i+1 < n
      · exact ⟨i+1,z,fun l hl => (nxt l hl).symm⟩
      · rw [show i.succ=n by omega] at nxt
        exact ⟨m,lt,fun l hl => (nxt l hl).symm.trans (repeatObs l hl).symm⟩
  have equal (j : ℕ) : same f r k (f^[m+j] x) (f^[n+j] x) := by
    induction j with
    | zero => exact repeatObs
    | succ j ih =>
      obtain ⟨i,hi,e⟩ := cycle j
      have p : ¬fork f r k (f^[m+j] x) := by
        rintro ⟨y,a,b⟩
        have h : r (f^[k] (f^[i] x)) = r (f^[k] (f^[m+j] x)) := by
          by_contra d
          exact no i hi ⟨_,fun l hl => (e l hl).symm,d⟩
        exact no i hi ⟨y,fun l hl => (e l hl).symm.trans (a l hl), by rw [h]; exact b⟩
      rw [← Nat.add_assoc,← Nat.add_assoc,Function.iterate_succ_apply',Function.iterate_succ_apply']
      exact shift f r ih p
  obtain ⟨j,d⟩ := aperiodic
  exact d (equal j 0 pos)
#print axioms forced
#print axioms forkSoon
end EncounterNovelty

namespace EncounterNovelty
theorem bounded {X A W : Type} [Fintype W] (f : X → X) (r : X → A)
    (k : ℕ) (pos : 0 < k) (code : X → W)
    (keeps : ∀ x y, code x = code y → same f r k x y)
    (x : X) (aperiodic : ∀ m n : ℕ, m < n → ∃ j, r (f^[m+j] x) ≠ r (f^[n+j] x)) :
    ∃ i < Fintype.card W, fork f r k (f^[i] x) := by
  let g : Fin (Fintype.card W + 1) → W := fun i => code (f^[i.val] x)
  have bad : ¬Function.Injective g := by
    intro h
    have e := Fintype.card_le_of_injective g h
    rw [Fintype.card_fin] at e
    omega
  unfold Function.Injective at bad
  push Not at bad
  obtain ⟨a,b,e,d⟩ := bad
  rcases lt_or_gt_of_ne d with h|h
  · obtain ⟨i,hi,nov⟩ := forkSoon f r (m:=a.val) (n:=b.val) (x:=x) h
      (keeps _ _ e) (aperiodic _ _ h) pos
    exact ⟨i,by omega,nov⟩
  · obtain ⟨i,hi,nov⟩ := forkSoon f r (m:=b.val) (n:=a.val) (x:=x) h
      (keeps _ _ e.symm) (aperiodic _ _ h) pos
    exact ⟨i,by omega,nov⟩
#print axioms bounded
end EncounterNovelty

namespace EncounterNovelty
theorem encounter {X A H : Type} [Fintype A] (f : X → X) (r : X → A)
    (h : X → H) (update : A → H → A)
    (closed : ∀ x, r (f x) = update (r x) (h x))
    (x : X)
    (long : ∀ m n : ℕ, m < n → n ≤ Fintype.card A →
       ∃ j, r (f^[m+j] x) ≠ r (f^[n+j] x)) :
    ∃ i < Fintype.card A, ∃ y, r (f^[i] x) = r y ∧ h (f^[i] x) ≠ h y := by
  let g : Fin (Fintype.card A + 1) → A := fun i => r (f^[i.val] x)
  have bad : ¬Function.Injective g := by
    intro inj
    have e := Fintype.card_le_of_injective g inj
    rw [Fintype.card_fin] at e
    omega
  unfold Function.Injective at bad
  push Not at bad
  obtain ⟨a,b,e,d⟩ := bad
  have step (m n : ℕ) (lt : m < n) (le : n ≤ Fintype.card A)
      (eq : r (f^[m] x) = r (f^[n] x)) :
      ∃ i < Fintype.card A, ∃ y, r (f^[i] x) = r y ∧ h (f^[i] x) ≠ h y := by
    have s : same f r 1 (f^[m] x) (f^[n] x) := by
      intro j hj
      rw [show j=0 by omega]
      exact eq
    obtain ⟨i,hi,y,sameR,diff⟩ := forkSoon f r lt s (long m n lt le) (by decide)
    have u : r (f^[i] x) = r y := sameR 0 (by decide)
    refine ⟨i,by omega,y,u,?_⟩
    change r (f (f^[i] x)) ≠ r (f y) at diff
    intro E
    exact diff (by rw [closed,closed,u,E])
  rcases lt_or_gt_of_ne d with lt|lt
  · exact step a.val b.val lt (by omega) e
  · exact step b.val a.val lt (by omega) e.symm
#print axioms encounter
end EncounterNovelty
