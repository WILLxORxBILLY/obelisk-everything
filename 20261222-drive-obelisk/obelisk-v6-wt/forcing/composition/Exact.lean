import Fiber
import Local

/-!
A pooled choice records only which single inequality tests can succeed.
The bound counts anchor uses on the path of one occurrence of the input.
-/
namespace Obelisk.Composition
open Obelisk.One
variable {P : Type} {H : Op P}

def Match (H : Op P) (budget : ℕ) (a b : Finset P) : Prop :=
  ∀ {k : ℕ} {f : P → P}, Cost H k f → k ≤ budget → ∀ p,
    (∃ x ∈ a, f x ≠ p) ↔ ∃ x ∈ b, f x ≠ p

variable (h : Axiom H) {i o e : P} (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
include h io ie oe

/-- Add a new element to the one exceptional fiber. Each new anchor
is a precomputed constant. Everything outside that fiber stays separated. -/
theorem assemble (p : P) (s' : Finset P) (free : p ∉ s') :
    ∃ f : P → P, Cost H s'.card f ∧
      (∀ x, f x = p ↔ x = p ∨ x ∈ s') ∧
      ∀ x y, x ≠ p → x ∉ s' → y ≠ p → y ∉ s' → f x = f y → x = y := by
  classical
  induction s' using Finset.induction_on with
  | empty => exact ⟨id,.id,by simp,fun _ _ _ _ _ _ eq => eq⟩
  | @insert a s' ha ih =>
    rw [Finset.mem_insert,not_or] at free
    obtain ⟨f,word,atp,off⟩ := ih free.2
    have ap : f a ≠ p := mt (atp a).mp (not_or.mpr ⟨(Ne.symm free.1),ha⟩)
    have clear (x : P) (hx : x ≠ p) (nx : x ∉ insert a s') : f a ≠ f x := by
      rw [Finset.mem_insert,not_or] at nx
      exact fun eq => nx.1 (off x a hx nx.2 (Ne.symm free.1) ha eq.symm)
    rw [Finset.card_insert_of_notMem ha]
    refine ⟨_,.anchor (f a) p word,?_,?_⟩
    · intro x
      have miss : s H (f a) (f x) p ≠ p ↔ f x ≠ f a ∧ f x ≠ p :=
        Local.exclude_two h (of_triple io ie oe) ap (f x)
      rw [Finset.mem_insert]
      constructor
      · intro eq
        by_contra bad
        obtain ⟨xp,xa,xs⟩ := (show x ≠ p ∧ x ≠ a ∧ x ∉ s' by simpa only [not_or] using bad)
        exact (miss.mpr ⟨(clear x xp (by simp [xa,xs])).symm,
          mt (atp x).mp (not_or.mpr ⟨xp,xs⟩)⟩) eq
      · intro good
        by_contra ne
        obtain ⟨x1,x2⟩ := miss.mp ne
        rcases good with t|t|t
        · exact x2 ((atp x).mpr (.inl t))
        · exact x1 (congrArg f t)
        · exact x2 ((atp x).mpr (.inr t))
    · intro x y xp nx yp ny eq
      exact off x y xp (fun t => nx (Finset.mem_insert_of_mem t))
        yp (fun t => ny (Finset.mem_insert_of_mem t))
        (anchor_unique h ap (clear x xp nx) (clear y yp ny) eq)

/-- Recognize the complement of a chosen nonempty finite support. -/
theorem exclude_set {a : Finset P} (ha : a.Nonempty) :
    ∃ f : P → P, Cost H (a.card-1) f ∧ ∃ p, ∀ x, f x = p ↔ x ∈ a := by
  classical
  obtain ⟨p,hp⟩ := ha
  obtain ⟨f,hf,spec,_⟩ := assemble h io ie oe p (a.erase p) (Finset.notMem_erase _ _)
  rw [Finset.card_erase_of_mem hp] at hf
  refine ⟨f,hf,p,fun x => ?_⟩
  rw [spec,Finset.mem_erase]
  by_cases eq : x = p
  · simp [eq,hp]
  · simp [eq]

theorem exact_budget (budget : ℕ) (a b : Finset P) :
    Match H budget a b ↔ a = b ∨ (budget+2 ≤ a.card ∧ budget+2 ≤ b.card) := by
  have small {u v : Finset P} (m : Match H budget u v) (ne : u ≠ v)
      (le : u.card ≤ v.card) : budget+2 ≤ u.card := by
    by_contra low
    obtain ⟨x,hx,out⟩ := Finset.not_subset.mp (show ¬ v ⊆ u from
      fun sub => ne (Finset.eq_of_subset_of_card_le sub le).symm)
    by_cases hu : u.Nonempty
    · obtain ⟨f,hf,p,hit⟩ := exclude_set h io ie oe hu
      obtain ⟨y,hy,no⟩ := (m hf (by omega) p).mpr ⟨x,hx,mt (hit x).mp out⟩
      exact no ((hit y).mpr hy)
    · obtain ⟨p,diff⟩ : ∃ p, x ≠ p := by
        by_cases eq : x = i
        · exact ⟨o,eq ▸ io⟩
        · exact ⟨i,eq⟩
      obtain ⟨y,hy,_⟩ := (m .id (Nat.zero_le _) p).mpr ⟨x,hx,diff⟩
      exact hu ⟨y,hy⟩
  constructor
  · intro m
    by_cases eq : a = b
    · exact .inl eq
    right
    rcases le_total a.card b.card with le|le
    · have s := small m eq le
      exact ⟨s,s.trans le⟩
    · have rev : Match H budget b a := fun t cost p => (m t cost p).symm
      have s := small rev (Ne.symm eq) le
      exact ⟨s.trans le,s⟩
  · rintro (rfl|⟨ha,hb⟩) k f t cost p
    · exact Iff.rfl
    · exact large_iff h io ie oe t p (by omega) (by omega)

theorem all_depths (a b : Finset P) : (∀ k, Match H k a b) ↔ a = b := by
  constructor
  · intro all
    exact ((exact_budget h io ie oe a.card a b).mp (all _)).resolve_right (by omega)
  · exact fun eq k => (exact_budget h io ie oe k a b).mpr (.inl eq)

/-- With two occurrences we can recognize any singleton directly. -/
theorem two_uses (a b : Set P) :
    (∀ u v w : P, (∃ x ∈ a, Local.selector H u v w x) ↔
      ∃ x ∈ b, Local.selector H u v w x) ↔ a = b := by
  constructor
  · intro all
    ext x
    obtain ⟨y,xy⟩ : ∃ y, x ≠ y := by
      by_cases eq : x = i
      · exact ⟨o,eq ▸ io⟩
      · exact ⟨i,eq⟩
    obtain ⟨z,xz,yz⟩ := of_triple io ie oe x y xy
    simpa [Local.singleton h xy xz yz] using all x y z
  · rintro rfl u v w
    exact Iff.rfl
end Obelisk.Composition
#print axioms Obelisk.Composition.assemble
#print axioms Obelisk.Composition.exclude_set
#print axioms Obelisk.Composition.exact_budget
#print axioms Obelisk.Composition.all_depths
#print axioms Obelisk.Composition.two_uses
