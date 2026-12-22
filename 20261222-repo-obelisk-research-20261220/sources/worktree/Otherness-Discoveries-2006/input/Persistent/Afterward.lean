import Precision
import Obelisk.Recovery

/-! Added in the follow-up. Observation times are known. A corrupt symbol
means the entire four-wire tuple at a time can be arbitrarily replaced. -/
set_option autoImplicit false
namespace Otherness.Followup
open ExchangeMemory.Persistent.Precision
open Finset

def Recover {X Y Z : Type} (r : X → Y) (t : X → Z) :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x, x, rfl⟩ = t x

theorem recovery {X Y Z : Type} (r : X → Y) (t : X → Z) :
    Recover r t ↔ ∀ a b, r a = r b → t a = t b :=
  Obelisk.recovery_iff_constant_on_fibres r t

theorem one_time (j : Time) : ¬ Recover (bins j) id := by
  obtain ⟨y, ⟨ne,same⟩, _⟩ := paired j 0
  exact fun h => ne ((recovery _ _).mp h _ _ same).symm

theorem two_times {j k : Time} (diff : j ≠ k) :
    Recover (fun x => (bins j x,bins k x)) id := by
  rw [recovery]
  intro x y eq
  change x = y
  by_contra ne
  obtain ⟨i,_,uniq⟩ := once x y ne
  exact diff ((uniq j (congrArg Prod.fst eq)).trans (uniq k (congrArg Prod.snd eq)).symm)

theorem persistent_iff {A : Type} (label : Start → A) :
    (∀ j, Recover (fun x => (label x,bins j x)) id) ↔ Function.Injective label := by
  constructor
  · intro h x y same
    by_contra ne
    obtain ⟨j,eq,_⟩ := once x y ne
    exact ne ((recovery _ _).mp (h j) x y (Prod.ext same eq))
  · intro h j
    rw [recovery]
    exact fun _ _ eq => h (congrArg Prod.fst eq)

abbrev Trace := Time → Signature
def track (x : Start) : Trace := fun j => bins j x
def delta (u v : Trace) : ℕ := (univ.filter fun i => u i ≠ v i).card

theorem distance (x y : Start) (ne : x ≠ y) :
    delta (track x) (track y) = 6 := by
  obtain ⟨i,eq,uniq⟩ := once x y ne
  have e : (univ.filter fun j => track x j ≠ track y j) = univ.erase i := by
    apply Finset.ext
    intro j
    rw [Finset.mem_filter, Finset.mem_erase, and_iff_right (mem_univ j), and_iff_left (mem_univ j)]
    unfold track
    exact ⟨fun h same => h (by subst j; exact eq),fun h same => h (uniq j same)⟩
  unfold delta
  rw [e,card_erase_of_mem (mem_univ i)]
  rfl

theorem through (a b r : Trace) : delta a b ≤ delta a r + delta b r := by
  unfold delta
  apply le_trans _ (card_union_le _ _)
  apply card_le_card
  intro j h
  simp only [mem_filter,mem_univ,true_and,mem_union] at *
  exact or_iff_not_imp_left.mpr fun eq same => h ((not_not.mp eq).trans same.symm)

def Cases (e : ℕ) := {p : Start × Trace // delta (track p.1) p.2 ≤ e}
def observed {e : ℕ} (p : Cases e) := p.val.2
def original {e : ℕ} (p : Cases e) := p.val.1
def splitTrace : Trace := fun j => if j.val ≤ 3 then bins j 0 else bins j 7
theorem midpoint : delta (track 0) splitTrace = 3 ∧ delta (track 7) splitTrace = 3 := by
  decide +kernel

theorem error_threshold (e : ℕ) :
    Recover (observed (e := e)) original ↔ e ≤ 2 := by
  rw [recovery]
  constructor
  · intro h
    by_contra bad
    have le : 3 ≤ e := by omega
    let u : Cases e := ⟨(0,splitTrace),midpoint.1.le.trans le⟩
    let v : Cases e := ⟨(7,splitTrace),midpoint.2.le.trans le⟩
    exact (by decide : (0 : Start) ≠ 7) (h u v rfl)
  · intro bound u v same
    by_contra ne
    have h := through (track (original u)) (track (original v)) (observed u)
    rw [distance _ _ ne] at h
    have a : delta (track (original u)) (observed u) ≤ e := u.property
    have b : delta (track (original v)) (observed u) ≤ e := by
      rw [same]
      exact v.property
    omega

end Otherness.Followup
#print axioms Otherness.Followup.one_time
#print axioms Otherness.Followup.two_times
#print axioms Otherness.Followup.persistent_iff
#print axioms Otherness.Followup.distance
#print axioms Otherness.Followup.midpoint
#print axioms Otherness.Followup.error_threshold
