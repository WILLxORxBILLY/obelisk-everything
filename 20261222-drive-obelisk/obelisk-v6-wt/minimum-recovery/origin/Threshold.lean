import Parity
import Span

/-! A deletion test for a binary coloring. If each endpoint can be
reconstructed on its own, every two-coloring lets us delete both endpoints
of an edge at once. No symmetry of the coloring is assumed. -/
set_option autoImplicit false
namespace Response.Algebra
variable {W : Type} (B : Algebra W) {s : List W}

def Redundant (s : List W) : Prop :=
  ∀ x ∈ s, ∀ u, (∀ a ∈ s, a ≠ x → B.test a u = false) → B.test x u = false

/-- Orthogonality criterion for reconstruction after one deletion. -/
theorem redundant_iff [DecidableEq W] :
    B.Redundant s ↔ ∀ x ∈ s, B.InSpan (s.filter (fun a => decide (a ≠ x))) x := by
  simp only [Redundant,← B.double_perp,Silent,List.mem_filter,decide_eq_true_eq,
    and_imp]

private theorem isolated_test [DecidableEq W] (w : W) {x u : W} (d : s.Nodup)
    (off : ∀ a ∈ s, a ≠ x → B.test a u = false) :
    B.test (B.total w s) u = (if x ∈ s then B.test x u else false) := by
  induction s with
  | nil => simp [total,B.law]
  | cons a s ih =>
    obtain ⟨fresh,tail⟩ := List.nodup_cons.mp d
    rw [total,B.law,ih tail (fun b m => off b (.tail _ m))]
    by_cases e : a = x
    · subst a; simp [fresh]
    · simp [off a (.head _) e,Ne.symm e]

theorem unfixed_redundant (h : B.NoFixedActive s) (d : s.Nodup) : B.Redundant s := by
  classical
  intro x m u off
  have e := B.isolated_test x d off
  rw [B.total_silent x h,ite_eq_left m] at e
  exact e.symm

def Proper (s : List W) (c : W → Bool) : Prop :=
  ∀ x ∈ s, ∀ y ∈ s, c x = c y → B.test x y = false

/-- In a two-colored presentation, every probe can be restricted to
the originals of a specified color. This is a deduction from generation. -/
theorem restrict_color (span : ∀ t, B.InSpan s t) {c : W → Bool}
    (ok : B.Proper s c) (k : Bool) (u : W) :
    ∃ v, ∀ a ∈ s, B.test a v = if c a = k then B.test a u else false := by
  apply span u (fun t => ∃ v, ∀ a ∈ s, B.test a v =
    if c a = k then B.test a t else false)
  · intro t silent
    exact ⟨t,fun a _ => by simp [B.sym a t,silent]⟩
  · intro t mt
    by_cases e : c t = k
    · refine ⟨B.join t t,?_⟩
      intro a ma
      rw [B.second]
      by_cases r : c a = k
      · simp [r,ok a ma t mt (r.trans e.symm)]
      · simp [r]
    · refine ⟨t,?_⟩
      intro a ma
      by_cases r : c a = k
      · simp [r]
      · have eq : c a = c t := by
          revert r e
          cases c a <;> cases c t <;> cases k <;> decide
        simp [ok a ma t mt eq]
  · rintro p q ⟨v,hv⟩ ⟨w,hw⟩
    refine ⟨B.join v w,?_⟩
    intro a ma
    rw [B.second,B.second,hv a ma,hw a ma]
    by_cases r : c a = k <;> simp [r]

/-- Delete both ends of any edge and the rest still span.
The theorem uses only individual redundancy, not no-preference. -/
theorem delete_edge [DecidableEq W] (span : ∀ t, B.InSpan s t)
    (red : B.Redundant s) {c : W → Bool} (ok : B.Proper s c)
    {x y : W} (mx : x ∈ s) (my : y ∈ s) (edge : B.test x y = true) (t : W) :
    B.InSpan (s.filter (fun a => decide (a ≠ x ∧ a ≠ y))) t := by
  have neq : c x ≠ c y := by
    intro eq
    rw [ok x mx y my eq] at edge
    contradiction
  apply (B.double_perp _ _).mp
  intro u hu
  have off (a : W) (ma : a ∈ s) (ax : a ≠ x) (ay : a ≠ y) : B.test a u = false :=
    hu a (List.mem_filter.mpr ⟨ma,decide_eq_true ⟨ax,ay⟩⟩)
  obtain ⟨v,hv⟩ := B.restrict_color span ok (c x) u
  have xx : B.test x v = false := by
    apply red x mx v
    intro a ma ax
    rw [hv a ma]
    by_cases ay : a = y
    · simp [ay,Ne.symm neq]
    · simp [off a ma ax ay]
  rw [hv x mx,ite_eq_left rfl] at xx
  have yy : B.test y u = false := by
    apply red y my u
    intro a ma ay
    by_cases ax : a = x
    · exact ax.symm ▸ xx
    · exact off a ma ax ay
  apply (B.double_perp s t).mpr (span t) u
  intro a ma
  by_cases ax : a = x
  · exact ax.symm ▸ xx
  by_cases ay : a = y
  · exact ay.symm ▸ yy
  exact off a ma ax ay

end Response.Algebra
#print axioms Response.Algebra.redundant_iff
#print axioms Response.Algebra.unfixed_redundant
#print axioms Response.Algebra.restrict_color
#print axioms Response.Algebra.delete_edge
