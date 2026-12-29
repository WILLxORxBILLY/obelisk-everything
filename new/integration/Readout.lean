import Kernel

namespace Integration
open Orbit
set_option autoImplicit false
variable {A V : Type} [Add V] [Zero V] {f : Form V} {s : A → V}

def hits (f : Form V) (s : A → V) (L : V → Bool) : List A → V → Bool
  | [], _ => false
  | i :: w, x =>
    ((f.B x (s i) && L (s i)) ^^ hits f s L w (turn f (s i) x))

def AddBit (L : V → Bool) := ∀ x y, L (x+y) = (L x ^^ L y)

theorem accounting {L : V → Bool} (lin : AddBit L) (w : List A) (x : V) :
    hits f s L w x = (L x ^^ L (run f s w x)) := by
  induction w generalizing x with
  | nil => simp [hits,run]
  | cons i w ih =>
    rw [hits,ih,run]
    cases e : f.B x (s i)
    · simp [e,turn]
    · simp only [turn,e,ite_true,lin x (s i),Bool.true_and]
      generalize L (run f s w (x + s i)) = b
      cases b <;> cases L x <;> cases L (s i) <;> rfl

def ReadsAction (f : Form V) (s : A → V) (L : V → Bool) :=
  ∀ u v, (∀ x, profile f s (run f s u x) = profile f s (run f s v x)) →
    ∀ x, hits f s L u x = hits f s L v x

theorem readout_iff (c : Connected f s) (span : Spans s)
    (edge : ∃ i j, f.B (s i) (s j) = true)
    {L : V → Bool} (lin : AddBit L) :
    ReadsAction f s L ↔ ∀ h, H f s h → L h = false := by
  constructor
  · intro can h hh
    obtain ⟨i,j,e⟩ := edge
    obtain ⟨w,hw⟩ := paired j hh
    have same : ∀ x, profile f s (run f s w x) = profile f s (run f s [] x) := by
      intro x
      rw [hw,run,profile_iff f span,f.comm (x + _),remove f]
      unfold pulse
      split
      · exact hh.1
      · exact empty f
    have a := can w [] same (s i)
    rw [accounting lin,hw,pulse,e,ite_eq_left rfl,lin,hits] at a
    cases b : L h <;> cases z : L (s i) <;> simp [b,z] at a ⊢
  · intro vanish u v same x
    have diff (t : V) : H f s (run f s u t + run f s v t) := by
      obtain ⟨l,rfl⟩ := span t
      induction l with
      | nil =>
        rw [total,fixed (empty f),fixed (empty f),f.twice]
        exact (subspace f s).1
      | cons i l ih =>
        rw [total,linear_run u,linear_run v,interchange (f := f)]
        refine (subspace f s).2 _ _ ?_ ih
        exact (profile_fibre c span (stable u (S.start i)) _).mp
          ⟨stable v (S.start i),same _⟩
    have a := vanish _ (diff x)
    rw [lin] at a
    have b : L (run f s u x) = L (run f s v x) := by simpa using a
    rw [accounting lin,accounting lin,b]

/-- All targets in a positive crossing. r tests the first chronological
actor, s the second, z weights their positive sum. -/
theorem crossing_iff (x y z : Bool) :
    (∀ r s : Bool, ((r && x) ^^ ((s ^^ r) && y)) =
       ((s && y) ^^ (r && z))) ↔ z = (x ^^ y) := by
  cases x <;> cases y <;> cases z <;> decide

#print axioms accounting
#print axioms readout_iff
#print axioms crossing_iff
end Integration
