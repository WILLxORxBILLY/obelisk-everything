import Probe

/-! A proposed probe can be derived exactly if it respects the old equations.
Proof by removing one probe at a time, without a vector space library. -/
set_option autoImplicit false
namespace Dual
open Recursive Recursive.Term
variable {A : Type} (D : A → A → Bool)

def SilentOn (L : List A) (s : Term A) := ∀ t ∈ L, pair D s (atom t) = false

def Respects (L : List A) (u : A → Bool) :=
  ∀ s, SilentOn D L s → Recursive.read u s = false

theorem synthesize (seed : A) (L : List A) (u : A → Bool)
    (h : Respects D L u) : ∃ x, ∀ a, pair D (atom a) x = u a := by
  classical
  induction L generalizing u with
  | nil =>
    refine ⟨diff (atom seed) (atom seed),fun a => ?_⟩
    have z : u a = false := h (atom a) (by simp [SilentOn])
    rw [right,z]; cases pair D (atom a) (atom seed) <;> rfl
  | cons b L ih =>
    by_cases enough : Respects D L u
    · exact ih u enough
    unfold Respects at enough
    obtain ⟨w,hw⟩ := Classical.not_forall.mp enough
    have h0 : SilentOn D L w := Classical.byContradiction fun e => hw (fun h' => (e h').elim)
    have hu : Recursive.read u w = true := by
      cases e : Recursive.read u w
      · exact (hw (fun _ => e)).elim
      · rfl
    have step (s : Term A) (hs : SilentOn D L s) (off : pair D s (atom b) = false) :
        Recursive.read u s = false := by
      apply h
      intro t ht
      rcases List.mem_cons.mp ht with rfl|m
      · exact off
      · exact hs t m
    have wb : pair D w (atom b) = true := by
      cases e : pair D w (atom b)
      · exact (hw (fun _ => step w h0 e)).elim
      · rfl
    let v := fun a => xor (u a) (D a b)
    have good : Respects D L v := by
      intro s hs
      change Recursive.read (fun a => xor (u a) (D a b)) s = false
      rw [Probe.translate]
      change xor (Recursive.read u s) (pair D s (atom b)) = false
      cases e : pair D s (atom b) with
      | false => rw [step s hs e]; rfl
      | true =>
        have same : SilentOn D L (diff s w) := by
          intro t m
          rw [left,hs t m,h0 t m]; rfl
        have ans := step (diff s w) same (by rw [left,e,wb]; rfl)
        rw [Recursive.read,hu] at ans
        exact ans
    obtain ⟨x,hx⟩ := ih v good
    refine ⟨diff x (atom b),fun a => ?_⟩
    rw [right,hx,base]
    unfold v; cases u a <;> cases D a b <;> rfl

/-- No assumption of an original object with the proposed answers. -/
theorem classify (seed : A) (L : List A) (cover : ∀ a, a ∈ L) (u : A → Bool) :
    (∀ s t, Same D s t → Same (Probe.add D u) (Presence.old s) (Presence.old t)) ↔
    ∃ x, ∀ a, pair D (atom a) x = u a := by
  constructor
  · intro safe
    apply synthesize D seed L u
    intro s hs
    let z := diff (atom seed) (atom seed)
    have eq : Same D s z := by
      intro t
      unfold z
      rw [hs t (cover t),left]
      cases pair D (atom seed) (atom t) <;> rfl
    have h := safe s z eq (.inr ())
    rw [Probe.fresh,Probe.fresh] at h
    unfold z at h
    rw [Recursive.read] at h
    rw [h]
    cases Recursive.read u (atom seed) <;> rfl
  · rintro ⟨x,hx⟩ s t h
    rintro (a|⟨⟩)
    · rw [Probe.prior,Probe.prior,h a]
    · rw [Probe.fresh,Probe.fresh,← funext hx]
      exact (complete s t).mp h x

end Dual
#print axioms Dual.synthesize
#print axioms Dual.classify
