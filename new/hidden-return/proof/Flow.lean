import Std
/- Each edge is a last-stop label with two possible pasts. Orient it u → v.
   With fixed column total, its changes at u and v are -w and w.
   Test row conservation against all integer potentials. -/
namespace Echo
structure Arc where
  u : Nat
  v : Nat
  w : Int

def work (p : Nat → Int) (e : Arc) := e.w * (p e.v - p e.u)
def bal (es : List Arc) := ∀ p, (es.map (work p)).sum = 0
def quiet (c : Nat → Nat) (es : List Arc) :=
  ∀ e ∈ es, c e.u ≠ c e.v → e.w = 0

/-- Binary gate measuring one labelled stop. -/
def gate (b : Bool) (x : Int) := if b then x else 0

theorem cut_iff (u v : Bool) (x y w : Int) :
    gate u (x-w) + gate v (y+w) = gate u x + gate v y ↔
    (u ≠ v → w = 0) := by
  cases u <;> cases v <;> simp [gate] <;> omega

/-- A certificate that after discarding separated edges, leaf removal succeeds.
    It only uses endpoints and their colors. -/
inductive Peel (c : Nat → Nat) : List Arc → Prop where
  | nil : Peel c []
  | cut {e es} : c e.u ≠ c e.v → Peel c es → Peel c (e :: es)
  | leaf {e es} (z : Nat) : e.u ≠ e.v → (e.u = z ∨ e.v = z) →
      (∀ f ∈ es, f.u ≠ z ∧ f.v ≠ z) → Peel c es → Peel c (e :: es)
  | perm {es fs} : es.Perm fs → Peel c es → Peel c fs

private theorem strip {c : Nat → Nat} {es : List Arc} {e : Arc}
    (b : bal (e :: es)) (q : quiet c (e :: es)) (h : e.w = 0)
    (ih : bal es → quiet c es → ∀ f ∈ es, f.w = 0) :
    ∀ f ∈ e :: es, f.w = 0 := by
  have bt : bal es := fun p => by simpa [work, h] using b p
  have qt : quiet c es := fun f hf => q f (by simp [hf])
  intro f hf
  rcases List.mem_cons.mp hf with rfl | hf
  · exact h
  · exact ih bt qt f hf

private theorem zeroSum (es : List Arc) :
    (es.map (fun _ => (0:Int))).sum = 0 := by
  induction es <;> simp_all

private theorem permSum {l r : List Int} (h : l.Perm r) : l.sum = r.sum := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp [ih]
  | swap => simp [Int.add_left_comm]
  | trans _ _ ih jh => exact ih.trans jh

theorem forest_unique {c : Nat → Nat} {es : List Arc} (hp : Peel c es) :
    bal es → quiet c es → ∀ f ∈ es, f.w = 0 := by
  induction hp with
  | nil => simp
  | @cut e es diff _ ih =>
    intro b q
    exact strip b q (q e (by simp) diff) ih
  | @leaf e es z ne atZ lone _ ih =>
    intro b q
    let p : Nat → Int := fun i => if i = z then 1 else 0
    have tail : (es.map (work p)).sum = 0 := by
      have eq : es.map (work p) = es.map (fun _ => (0 : Int)) := by
        apply List.map_congr_left
        intro f hf
        simp [work, p, (lone f hf).1, (lone f hf).2]
      rw [eq]
      exact zeroSum es
    have h := b p
    rw [List.map_cons, List.sum_cons, tail, Int.add_zero] at h
    apply strip b q _ ih
    rcases atZ with rfl | rfl
    · simpa [work, p, Ne.symm ne] using h
    · simpa [work, p, ne] using h
  | @perm es fs perm _ ih =>
    intro b q f hf
    have bt : bal es := fun p => (permSum (perm.map (work p))).trans (b p)
    exact ih bt (fun g hg => q g (perm.mem_iff.mp hg)) f (perm.mem_iff.mpr hf)

/-- An oriented walk using monochromatic stops. The list is in traversal order. -/
inductive Walk (c : Nat → Nat) : Nat → Nat → List Arc → Prop where
  | nil (v) : Walk c v v []
  | cons {u v z es} : c u = c v → Walk c v z es → Walk c u z (⟨u,v,1⟩ :: es)

theorem telescope {c u v es} (w : Walk c u v es) :
    (∀ p, (es.map (work p)).sum = p v - p u) ∧ quiet c es ∧
    (∀ e ∈ es, e.w = 1) := by
  induction w with
  | nil => simp [quiet]
  | cons h _ ih =>
    refine ⟨fun p => ?_, ?_, ?_⟩
    · rw [List.map_cons, List.sum_cons, ih.1 p]
      simp only [work, Int.one_mul]
      omega
    · intro e he
      rcases List.mem_cons.mp he with rfl | he
      · exact fun ne => (ne h).elim
      · exact ih.2.1 e he
    · intro e he
      rcases List.mem_cons.mp he with rfl | he
      · rfl
      · exact ih.2.2 e he

theorem cycle_witness {c u e es} (w : Walk c u u (e :: es)) :
    bal (e :: es) ∧ quiet c (e :: es) ∧ e.w ≠ 0 := by
  obtain ⟨h,q,t⟩ := telescope w
  exact ⟨fun p => by rw [h p, Int.sub_self], q, by rw [t e (by simp)]; decide⟩

/-- Stability lifts to any supplied conformal decomposition.
    A pair counts (total length, separated length) of a cycle, with repeats. -/
theorem stability (a b : Nat) (xs : List (Nat × Nat))
    (h : ∀ x ∈ xs, b * x.1 ≤ a * x.2) :
    b * (xs.map Prod.fst).sum ≤ a * (xs.map Prod.snd).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, Nat.mul_add]
    exact Nat.add_le_add (h x (by simp)) (ih (fun y hy => h y (by simp [hy])))

#print axioms cut_iff
#print axioms forest_unique
#print axioms telescope
#print axioms cycle_witness
#print axioms stability
end Echo
