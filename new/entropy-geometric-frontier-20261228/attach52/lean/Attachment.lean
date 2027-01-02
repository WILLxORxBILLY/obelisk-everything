import Mathlib.Tactic

/-!
Report 52. The hidden event table is a hypothesis about actual transitions.
A public view may include any supplied receipt or remembered context. No
existence of such a view, physical actuation, or progress is assumed proved.
-/
namespace Attachment52
variable {E R V : Type*} {n : ℕ}

/-- A controller exists exactly when the desired increment is a function
    of the presented data. The extension to unused views is arbitrary. -/
theorem descent (view : E → R) (d : E → ZMod n) :
    (∃ c : R → ZMod n, ∀ (s : ZMod n) (e : E), s + c (view e) = s + d e) ↔
      ∀ e f, view e = view f → d e = d f := by
  classical
  constructor
  · rintro ⟨c, h⟩ e f eq
    exact (add_left_cancel (h 0 e)).symm.trans
      ((congrArg c eq).trans (add_left_cancel (h 0 f)))
  · intro h
    let c (r : R) := if hr : ∃ e, view e = r then d hr.choose else 0
    refine ⟨c, fun s e => ?_⟩
    have he : ∃ f, view f = view e := ⟨e, rfl⟩
    dsimp [c]
    rw [dite_eq_left he, h _ e he.choose_spec]

/-- An invisible unit commit versus no commit also defeats an arbitrary
    state-aware deterministic function when pre-state and view agree. -/
theorem invisible (hn : 2 ≤ n) (s : ZMod n) (view : E → R) (e f : E)
    (same : view e = view f) (update : ZMod n → R → ZMod n) :
    ¬ (update s (view e) = s + 1 ∧ update s (view f) = s) := by
  rintro ⟨h, h'⟩
  have bad : (1 : ZMod n) = (0 : ZMod n) := by
    apply add_left_cancel (a := s)
    rw [← h, same, h', add_zero]
  have : NeZero n := ⟨by omega⟩
  have bad' := congrArg ZMod.val bad
  rw [ZMod.val_one_eq_one_mod, ZMod.val_zero, Nat.mod_eq_of_lt (by omega)] at bad'
  omega

/-- Physical reachability in the given directed multigraph. Source and
    target can encode private state, pipeline phase, or the full history. -/
inductive At (src dst : E → V) (start : V) : V → Prop
  | init : At src dst start start
  | step (e : E) : At src dst start (src e) → At src dst start (dst e)

/-- Weighted reachability. Every derivation is a finite execution prefix. -/
inductive Arrives (src dst : E → V) (start : V) (z : ZMod n)
    (δ : E → ZMod n) : V → ZMod n → Prop
  | init : Arrives src dst start z δ start z
  | step (e : E) {s : ZMod n} : Arrives src dst start z δ (src e) s →
      Arrives src dst start z δ (dst e) (s + δ e)

variable (src dst : E → V) (start : V) (z : ZMod n) (Φ : V → ZMod n)

theorem reachable (δ : E → ZMod n) (v : V) :
    At src dst start v ↔ ∃ s, Arrives src dst start z δ v s := by
  constructor
  · intro h
    induction h with
    | init => exact ⟨z, .init⟩
    | step e _ ih =>
      obtain ⟨s, hs⟩ := ih
      exact ⟨_, .step e hs⟩
  · rintro ⟨s, h⟩
    induction h with
    | init => exact .init
    | step e _ ih => exact .step e ih

/-- Prefix correctness requires a local gradient on every reachable edge.
    It is stronger than matching a final value or balancing whole cycles. -/
theorem gradient (δ : E → ZMod n) :
    (∀ v s, Arrives src dst start z δ v s → s = Φ v) ↔
      z = Φ start ∧ ∀ e, At src dst start (src e) → δ e = Φ (dst e) - Φ (src e) := by
  constructor
  · intro correct
    refine ⟨correct _ _ .init, fun e he => ?_⟩
    obtain ⟨s, hs⟩ := (reachable src dst start z δ _).mp he
    rw [← correct _ _ (.step e hs), ← correct _ _ hs]
    abel
  · rintro ⟨initial, localEq⟩ v s h
    induction h with
    | init => exact initial
    | step e prev ih =>
      rw [ih, localEq e ((reachable src dst start z δ _).mpr ⟨_, prev⟩)]
      abel

/-- Joint criterion. Reachability is tested on the supplied physical graph
    independent of the observer's register. All actual edge effects at one
    view must agree. This is an existence theorem for the controller alone. -/
theorem attachment (view : E → R) :
    (∃ c : R → ZMod n, ∀ v s, Arrives src dst start z (c ∘ view) v s → s = Φ v) ↔
      z = Φ start ∧ ∀ e f, At src dst start (src e) → At src dst start (src f) →
        view e = view f → Φ (dst e) - Φ (src e) = Φ (dst f) - Φ (src f) := by
  let L := {e : E // At src dst start (src e)}
  let read (e : L) := view e.val
  let d (e : L) := Φ (dst e.val) - Φ (src e.val)
  constructor
  · rintro ⟨c, hc⟩
    obtain ⟨initial, h⟩ := (gradient src dst start z Φ _).mp hc
    refine ⟨initial, fun e f he hf eq => ?_⟩
    rw [← h e he, ← h f hf, Function.comp_apply, Function.comp_apply, eq]
  · rintro ⟨initial, h⟩
    obtain ⟨c, hc⟩ := (descent read d).mpr
      (fun e f eq => h e.val f.val e.property f.property eq)
    refine ⟨c, (gradient src dst start z Φ _).mpr ⟨initial, ?_⟩⟩
    intro e he
    exact add_left_cancel (hc 0 ⟨e, he⟩)

/-- Compare actual and delivered counts at one cut, in units of +1. -/
theorem modulo (s : ZMod n) (actual delivered : ℕ) :
    s + (delivered : ZMod n) = s + (actual : ZMod n) ↔ delivered ≡ actual [MOD n] := by
  rw [add_right_inj, ZMod.natCast_eq_natCast_iff]

theorem extra (s : ZMod n) (a k : ℕ) :
    s + ((a + k*n : ℕ) : ZMod n) = s + (a : ZMod n) := by
  simp

theorem bounded (s : ZMod n) (actual delivered : ℕ) (ha : actual < n) (hd : delivered < n) :
    s + (delivered : ZMod n) = s + (actual : ZMod n) ↔ delivered = actual := by
  rw [add_right_inj, ZMod.natCast_eq_natCast_iff', Nat.mod_eq_of_lt hd, Nat.mod_eq_of_lt ha]

/-- General finite reversible table extension. Repeated hidden rows may
    coincide. Precisely the same pairs of rows must coincide before and
    after the update within each fixed public view. -/
theorem reversible {S : Type*} [Finite S] (view : E → R) (pre post : E → S) :
    (∃ c : R → Equiv.Perm S, ∀ e, c (view e) (pre e) = post e) ↔
      ∀ e f, view e = view f → (pre e = pre f ↔ post e = post f) := by
  classical
  constructor
  · rintro ⟨c, hc⟩ e f eq
    rw [← hc e, ← hc f, eq, (c (view f)).injective.eq_iff]
  · intro same
    have each (r : R) : ∃ u : Equiv.Perm S, ∀ e, view e = r → u (pre e) = post e := by
      let I := {s : S // ∃ e, view e = r ∧ pre e = s}
      let rep (i : I) := i.property.choose
      have hr (i : I) : view (rep i) = r ∧ pre (rep i) = i.val := i.property.choose_spec
      have hinj : Function.Injective (fun i : I => post (rep i)) := by
        intro i j eq
        have b := (same _ _ ((hr i).1.trans (hr j).1.symm)).mpr eq
        exact Subtype.ext ((hr i).2.symm.trans (b.trans (hr j).2))
      obtain ⟨u, hu⟩ := Equiv.Perm.exists_extending_pair (fun i : I => i.val)
        (fun i : I => post (rep i)) Subtype.val_injective hinj
      refine ⟨u, fun e he => ?_⟩
      let i : I := ⟨pre e, e, he, rfl⟩
      exact (hu i).trans ((same _ _ ((hr i).1.trans he.symm)).mp (hr i).2)
    choose c hc using each
    exact ⟨c, fun e => hc (view e) e rfl⟩

end Attachment52
#print axioms Attachment52.descent
#print axioms Attachment52.invisible
#print axioms Attachment52.reachable
#print axioms Attachment52.gradient
#print axioms Attachment52.attachment
#print axioms Attachment52.modulo
#print axioms Attachment52.extra
#print axioms Attachment52.bounded
#print axioms Attachment52.reversible
