import Origin

/-!
No active profile fixed by every symmetry of the original list implies
that the sum of all entries is silent. With two colors and separating
original probes, the two color sums must vanish separately.
-/
set_option autoImplicit false
namespace Response.Algebra
variable {W : Type} (B : Algebra W)

/-- Repeated entries contribute with multiplicity. The empty list uses
the silent element w+w, independent of the choice of w. -/
def total (w : W) : List W → W
  | [] => B.join w w
  | x :: xs => B.join x (total w xs)

def NoFixedActive (s : List W) : Prop :=
  ∀ x, B.Active x → ∃ f, B.IsAuto f ∧ (s.map f).Perm s ∧ f x ≠ x

theorem total_perm (w : W) {s t : List W} (p : s.Perm t) :
    B.total w s = B.total w t := by
  induction p with
  | nil => rfl
  | cons a h ih => rw [total,total,ih]
  | swap x y l =>
    apply B.sep
    intro u
    simp only [total,B.law]
    cases B.test x u <;> cases B.test y u <;> cases B.test (B.total w l) u <;> rfl
  | trans h k ih ik => exact ih.trans ik

theorem total_map (w : W) {f : W → W} (hf : B.IsAuto f) (s : List W) :
    f (B.total w s) = B.total w (s.map f) := by
  induction s with
  | nil =>
    rw [List.map_nil,total,B.respects hf]
    apply B.sep
    intro u
    rw [B.law,B.law]
    cases B.test w u <;> cases B.test (f w) u <;> rfl
  | cons x xs ih => rw [List.map_cons,total,total,B.respects hf,ih]

/-- The total is fixed by every multiplicity-preserving symmetry. -/
theorem total_silent (w : W) {s : List W} (h : B.NoFixedActive s) (u : W) :
    B.test (B.total w s) u = false := by
  apply Bool.eq_false_iff.mpr
  intro e
  obtain ⟨f,hf,p,ne⟩ := h _ ⟨u,e⟩
  exact ne ((B.total_map w hf s).trans (B.total_perm w p))

private theorem total_off (w : W) (s : List W) (u : W)
    (off : ∀ x ∈ s, B.test x u = false) :
    B.test (B.total w s) u = false := by
  induction s with
  | nil => rw [total,B.law]; cases B.test w u <;> rfl
  | cons x xs ih =>
    rw [total,B.law,off x (.head _),ih (fun y m => off y (.tail _ m))]
    rfl

def classList (s : List W) (color : W → Bool) (c : Bool) :=
  s.filter (fun x => color x == c)

private theorem total_filter (w : W) (s : List W) (p : W → Bool) (u : W)
    (off : ∀ x ∈ s, p x = false → B.test x u = false) :
    B.test (B.total w (s.filter p)) u = B.test (B.total w s) u := by
  induction s with
  | nil => rfl
  | cons x xs ih =>
    have tail := ih (fun y m => off y (.tail _ m))
    cases e : p x with
    | false =>
      rw [List.filter_cons_of_neg (by simp [e]),tail,total,B.law,off x (.head _) e]
      simp
    | true =>
      rw [List.filter_cons_of_pos e,total,total,B.law,B.law,tail]

/-- Every same-color probe sees only zeros. An opposite-color probe
sees all positive contributions from this class, so their parity is zero
as well. Separation extends this silence to arbitrary probes. -/
theorem color_totals_silent (w : W) {s : List W} (h : B.NoFixedActive s)
    (sep : ∀ x y, (∀ t ∈ s, B.test x t = B.test y t) → x = y)
    (color : W → Bool) (proper : ∀ x ∈ s, ∀ y ∈ s, color x = color y → B.test x y = false)
    (c : Bool) (u : W) :
    B.test (B.total w (classList s color c)) u = false := by
  have local_off (t : W) (m : t ∈ s) (d : Bool) (e : color t = d) :
      B.test (B.total w (classList s color d)) t = false := by
    apply B.total_off
    intro x hx
    obtain ⟨mx,ex⟩ := List.mem_filter.mp hx
    exact proper x mx t m ((eq_of_beq ex).trans e.symm)
  have eq : B.total w (classList s color c) = B.total w s := by
    apply sep
    intro t m
    by_cases e : color t = c
    · rw [local_off t m c e,B.total_silent w h]
    · apply B.total_filter
      intro x hx off
      apply proper x hx t m
      revert off e
      cases color x <;> cases color t <;> cases c <;> decide
  rw [eq]
  exact B.total_silent w h u

end Response.Algebra
#print axioms Response.Algebra.total_perm
#print axioms Response.Algebra.total_map
#print axioms Response.Algebra.total_silent
#print axioms Response.Algebra.color_totals_silent
