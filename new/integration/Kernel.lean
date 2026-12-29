import Orbit

/-! Equality of total profile actions and the possible simultaneous
differences of parity records, using the unmodified report-parity source. -/
namespace Integration
open Orbit
set_option autoImplicit false
variable {A V : Type} [Add V] [Zero V] {f : Form V} {s : A → V}

def Linear (d : V → V) := ∀ x y, d (x+y) = d x + d y

def Realized (f : Form V) (s : A → V) (d : V → V) :=
  ∃ w : List A, ∀ x, run f s w x = x + d x

def Hidden (f : Form V) (s : A → V) (d : V → V) :=
  Linear d ∧ (∀ x, R f x → d x = 0) ∧ (∀ x, H f s (d x))

theorem linear_run (w : List A) : Linear (run f s w) := by
  intro x y
  induction w generalizing x y with
  | nil => rfl
  | cons i w ih => rw [run, additive, ih, run, run]

include f in
theorem interchange (x y a b : V) : x + y + (a + b) = x + a + (y + b) := by
  rw [f.assoc, ← f.assoc y, f.comm y a, f.assoc, f.assoc]

theorem necessary (c : Connected f s) (span : Spans s) {d : V → V}
    (act : Realized f s d) (silent : ∀ x, R f (d x)) : Hidden f s d := by
  obtain ⟨w, hw⟩ := act
  have lin : Linear d := by
    intro x y
    have e := linear_run (f := f) (s := s) w x y
    rw [hw,hw,hw,interchange (f := f) x (d x)] at e
    simpa only [remove f] using congrArg ((x+y) + ·) e
  have zero : ∀ x, R f x → d x = 0 := by
    intro x h
    have e := hw x
    rw [fixed h] at e
    simpa only [remove f,f.twice] using (congrArg (x + ·) e).symm
  refine ⟨lin,zero,?_⟩
  intro x
  obtain ⟨l,rfl⟩ := span x
  induction l with
  | nil => rw [total,zero _ (empty f)]; exact (subspace f s).1
  | cons i l ih =>
    rw [total,lin]
    refine (subspace f s).2 _ _ ?_ ih
    apply (stabilizer c (.start i) _).mpr
    exact ⟨silent _, hw (s i) ▸ stable w (S.start i)⟩

def pulse (f : Form V) (a h x : V) : V := if f.B x a then h else 0

theorem paired (i : A) {h : V} (hh : H f s h) :
    Realized f s (pulse f (s i) h) := by
  obtain ⟨v,hv⟩ := generated ((hh.2 (s i)).mpr (.start i))
  refine ⟨i :: v, ?_⟩
  intro x
  rw [run,hv]
  have z (t : V) : f.B t h = false := (f.sym t h).trans (hh.1 t)
  unfold turn pulse
  cases e : f.B x (s i) <;>
    simp [e,right f,z,f.linear,f.diag,← f.assoc,cancel f,f.zero]

theorem combine {d e : V → V} (a : Realized f s d) (b : Realized f s e)
    (rad : ∀ x, R f (d x)) : Realized f s (fun x => d x + e x) := by
  obtain ⟨u,hu⟩ := a
  obtain ⟨v,hv⟩ := b
  refine ⟨u ++ v,fun x => ?_⟩
  rw [Orbit.append,hu,translation (rad x),hv,f.assoc,f.comm (e x)]

theorem pulse_linear (a h : V) : Linear (pulse f a h) := by
  intro x y
  unfold pulse
  rw [f.linear]
  cases f.B x a <;> cases f.B y a <;> simp [f.twice,f.zero,show 0+h=h by rw [f.comm,f.zero]]

/-- Eliminate a finite separating family without requiring an independent
seed list, nondegeneracy, or a chosen complement to the radical. -/
theorem eliminate (l : List A) (d : V → V) (lin : Linear d)
    (ok : ∀ x, H f s (d x))
    (detect : ∀ x, (∀ i ∈ l, f.B x (s i) = false) → d x = 0) :
    Realized f s d := by
  induction l generalizing d with
  | nil =>
    exact ⟨[],fun x => by rw [detect x (by simp), f.zero]; rfl⟩
  | cons i l ih =>
    by_cases test : ∀ x, (∀ j ∈ l, f.B x (s j) = false) → d x = 0
    · exact ih d lin ok test
    obtain ⟨y,hy⟩ := Classical.not_forall.mp test
    have yl := Classical.byContradiction fun h => hy fun p => False.elim (h p)
    have yi : f.B y (s i) = true := by
      cases e : f.B y (s i)
      · exact False.elim (hy fun p => detect y (by simp [e]; exact p))
      · rfl
    let p := pulse f (s i) (d y)
    have hp (x : V) : H f s (p x) := by
      unfold p pulse
      split
      · exact ok _
      · exact (subspace f s).1
    have next : Realized f s (fun x => d x + p x) := by
      apply ih
      · intro a b
        dsimp only
        rw [lin,show p (a+b) = p a + p b from pulse_linear _ _ a b, interchange (f := f)]
      · exact fun x => (subspace f s).2 _ _ (ok x) (hp x)
      · intro x hx
        unfold p pulse
        cases e : f.B x (s i)
        · simp [f.zero,detect x (by simp [e]; exact hx)]
        · change d x + d y = 0
          rw [← lin]
          apply detect
          intro j hj
          rw [f.linear]
          rcases List.mem_cons.mp hj with rfl | h
          · rw [e,yi]; rfl
          · rw [hx j h,yl j h]; rfl
    have done := combine next (paired i (ok y))
      (fun x => ((subspace f s).2 _ _ (ok x) (hp x)).1)
    simpa only [p,cancel f] using done

theorem kernel_iff (c : Connected f s) (span : Spans s)
    (l : List A) (all : ∀ i, i ∈ l) (d : V → V) :
    (Realized f s d ∧ ∀ x, R f (d x)) ↔ Hidden f s d := by
  refine ⟨fun a => necessary c span a.1 a.2, fun h => ⟨?_,fun x => (h.2.2 x).1⟩⟩
  apply eliminate l d h.1 h.2.2
  intro x hx
  apply h.2.1
  intro y
  obtain ⟨w,rfl⟩ := span y
  induction w with
  | nil => rw [total,f.sym,empty]
  | cons i w ih => rw [total,right,hx i (all i),ih]; rfl

#print axioms necessary
#print axioms paired
#print axioms eliminate
#print axioms kernel_iff
end Integration
