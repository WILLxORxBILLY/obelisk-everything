import Mathlib.Order.WellFounded
import Mathlib.Logic.Equiv.Basic

/-! A rule at j chooses a permutation of the j-th value, using the old
values of its allowed predecessors. Cut the outgoing dependencies of the
saved registers. A well-founded remaining relation admits a decoder. -/
namespace Obelisk.Reversibility
open Function Classical
noncomputable section

variable {I P : Type} {G : I → I → Prop} {B : Set I}

abbrev Rule (I P : Type) := I → (I → P) → Equiv.Perm P

def Local (G : I → I → Prop) (L : Rule I P) : Prop :=
  ∀ j v w, (∀ k, G k j → v k = w k) → L j v = L j w

def parallel (L : Rule I P) (v : I → P) (j : I) : P := L j v (v j)

def cut (G : I → I → Prop) (B : Set I) (k j : I) := G k j ∧ k ∉ B

def saved (B : Set I) (v : I → P) (k : B) : P := v k.val

def record (L : Rule I P) (B : Set I) (v : I → P) := (parallel L v,saved B v)

def readOld (b : B → P) (v : I → P) (k : I) : P :=
  if hk : k ∈ B then b ⟨k,hk⟩ else v k

def supplied (L : Rule I P) (b : B → P) : Rule I P :=
  fun j v => L j (readOld b v)

theorem read_saved (B : Set I) (v : I → P) : readOld (saved B v) v = v := by
  funext k
  by_cases hk : k ∈ B <;> simp [readOld,hk,saved]

theorem supplied_local {L : Rule I P} (ok : Local G L) (b : B → P) :
    Local (cut G B) (supplied L b) := by
  intro j v w eq
  apply ok
  intro k g
  by_cases hk : k ∈ B
  · simp [readOld,hk]
  · simp [readOld,hk,eq k ⟨g,hk⟩]

theorem supplied_record (L : Rule I P) (B : Set I) (v : I → P) :
    parallel (supplied L (saved B v)) v = parallel L v := by
  funext j
  simp only [parallel,supplied,read_saved]

/-- If outputs agree but old values differ at j, an allowed control
must have changed too. This uses only injectivity with controls fixed. -/
theorem difference {L : Rule I P} (ok : Local G L) {v w : I → P}
    (out : parallel L v = parallel L w) {j : I} (ne : v j ≠ w j) :
    ∃ k, G k j ∧ v k ≠ w k := by
  by_contra no
  have same : L j v = L j w := ok j v w (fun k g => by_contra fun d => no ⟨k,g,d⟩)
  have t := congrFun out j
  simp only [parallel,same] at t
  exact ne ((L j w).injective t)

/-- With no ungrounded dependence the inverse is determined one value at
a time. At every non-predecessor use an irrelevant placeholder. -/
def decode (wf : WellFounded G) (L : Rule I P) (y : I → P) : I → P :=
  wf.fix (C := fun _ => P) fun j prev =>
    (L j (fun k => if h : G k j then prev k h else y k)).symm (y j)

theorem bijective {L : Rule I P} (ok : Local G L) (wf : WellFounded G) :
    Bijective (parallel L) := by
  constructor
  · intro v w eq
    funext j
    apply wf.induction (C := fun k => v k = w k) j
    intro m earlier
    by_contra diff
    obtain ⟨k,edge,d⟩ := difference ok eq diff
    exact d (earlier k edge)
  · intro y
    refine ⟨decode wf L y,?_⟩
    funext j
    have rec_eq : decode wf L y j =
        (L j (fun k => if G k j then decode wf L y k else y k)).symm (y j) := by
      unfold decode
      rw [WellFounded.fix_eq]
      simp only [dite_eq_ite]
    have same : L j (fun k => if G k j then decode wf L y k else y k) =
        L j (decode wf L y) := ok j _ _ (fun k edge => by simp [edge])
    rw [same] at rec_eq
    change L j (decode wf L y) (decode wf L y j) = y j
    rw [rec_eq,Equiv.apply_symm_apply]

theorem recover {L : Rule I P} (ok : Local G L) (wf : WellFounded (cut G B)) :
    Injective (record L B) := by
  intro v w eq
  have a : parallel L v = parallel L w := congrArg Prod.fst eq
  have b : saved B v = saved B w := congrArg Prod.snd eq
  apply (bijective (supplied_local ok (saved B v)) wf).injective
  rw [supplied_record,a,b,supplied_record]

/-- A characterization convenient for both finite and infinite wiring. -/
theorem cut_iff :
    WellFounded (cut G B) ↔
      ∀ C : Set I, C.Nonempty → (∀ k ∈ C, k ∉ B) →
        ∃ j ∈ C, ∀ k ∈ C, ¬G k j := by
  constructor
  · intro h C ne outside
    obtain ⟨j,hj,base⟩ := h.has_min C ne
    exact ⟨j,hj,fun k hk edge => base k hk ⟨edge,outside k hk⟩⟩
  · intro ok
    apply WellFounded.wellFounded_iff_has_min.mpr
    intro T ne
    by_cases has : (T \ B).Nonempty
    · obtain ⟨j,hj,base⟩ := ok _ has (fun _ h => h.2)
      exact ⟨j,hj.1,fun k hk edge => base k ⟨hk,edge.2⟩ edge.1⟩
    obtain ⟨j,hj⟩ := ne
    exact ⟨j,hj,fun k hk edge => has ⟨k,hk,edge.2⟩⟩

end
end Obelisk.Reversibility
#print axioms Obelisk.Reversibility.difference
#print axioms Obelisk.Reversibility.bijective
#print axioms Obelisk.Reversibility.recover
#print axioms Obelisk.Reversibility.cut_iff
