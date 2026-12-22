import Feedback
import Copy

/-! Keep the exact chosen controllers in a memory register array.
The extension is a permutation on the whole enlarged state space,
including when the memory does not start blank. -/
namespace Obelisk.Reversibility
open Obelisk.One Obelisk.Duplication Function
noncomputable section
variable {I P : Type} {G : I → I → Prop} {B : Set I}
variable {H : Op P} {i o e : P}

/-- An expression in S, with no external branch. This is the old
copier evaluated on its initialized three temporary ports. -/
def write (H : Op P) (i o e x z : P) : P :=
  (circuit H i o e (x,z,i,o,e)).2.1

theorem blank (h : Axiom H) (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e) (x : P) :
    write H i o e x o = x := by rw [write,copy h io ie oe]

theorem write_twice (h : Axiom H) (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e) (x : P) :
    Involutive (write H i o e x) := by
  classical
  intro z
  unfold write
  have k := (axiom_iff H).mp h
  simp only [on_clean h io ie oe]
  split <;> simp only [k.twice]

abbrev Joint (I P : Type) (B : Set I) := (I → P) × (B → P)

def cache (H : Op P) (i o e : P) (z : Joint I P B) : Joint I P B :=
  (z.1,fun j => write H i o e (z.1 j.val) (z.2 j))

def useCache (L : Rule I P) (z : Joint I P B) : Joint I P B :=
  (parallel (supplied L z.2) z.1,z.2)

def lift (H : Op P) (i o e : P) (L : Rule I P) : Joint I P B → Joint I P B :=
  useCache L ∘ cache H i o e

theorem use_bijective {L : Rule I P} (ok : Local G L) (wf : WellFounded (cut G B)) :
    Bijective (useCache (B:=B) L) := by
  constructor
  · rintro ⟨v,b⟩ ⟨w,c⟩ eq
    have same : b = c := congrArg Prod.snd eq
    subst c
    exact Prod.ext ((bijective (supplied_local ok b) wf).injective (congrArg Prod.fst eq)) rfl
  · rintro ⟨y,b⟩
    obtain ⟨v,hv⟩ := (bijective (supplied_local ok b) wf).surjective y
    exact ⟨(v,b),Prod.ext hv rfl⟩

variable (h : Axiom H) (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
include h io ie oe

theorem cache_twice : Involutive (cache (B:=B) H i o e) := by
  intro z
  exact Prod.ext rfl (funext fun j => write_twice h io ie oe (z.1 j.val) (z.2 j))

theorem on_blank (L : Rule I P) (v : I → P) :
    lift (B:=B) H i o e L (v,fun _ => o) = record L B v := by
  have step : cache (B:=B) H i o e (v,fun _ => o) = (v,saved B v) :=
    Prod.ext rfl (funext fun j => blank h io ie oe (v j.val))
  rw [lift,comp_apply,step]
  exact Prod.ext (supplied_record L B v) rfl

theorem reversible {L : Rule I P} (ok : Local G L) (wf : WellFounded (cut G B)) :
    Bijective (lift (B:=B) H i o e L) :=
  (use_bijective ok wf).comp (cache_twice h io ie oe).bijective

/-- Exact equivalence for this form of memory. Even allowing an arbitrary
permutation of the enlarged state cannot repair a missed dependency. -/
theorem extension_iff :
    (∀ L : Rule I P, Local G L →
      ∃ T : Joint I P B → Joint I P B, Bijective T ∧
        ∀ v, T (v,fun _ => o) = record L B v) ↔ WellFounded (cut G B) := by
  constructor
  · intro ext
    apply (criterion h io ie oe).mp
    intro L ok v w eq
    obtain ⟨T,rev,run⟩ := ext L ok
    exact congrArg Prod.fst (rev.injective ((run v).trans (eq.trans (run w).symm)))
  · intro wf L ok
    exact ⟨_,reversible h io ie oe ok wf,on_blank h io ie oe L⟩

end
end Obelisk.Reversibility
#print axioms Obelisk.Reversibility.write_twice
#print axioms Obelisk.Reversibility.on_blank
#print axioms Obelisk.Reversibility.reversible
#print axioms Obelisk.Reversibility.extension_iff
