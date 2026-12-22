import Moves
namespace Directions
variable {V I : Type} [DecidableEq I] {s : Space V} (f : Frame s I)

/- Omitting the old comparison row always creates a collision. -/
abbrev Bare (i : I) := {x : V // s.Q x = true ∧ Full s (repl f i x)}
def remaining (i : I) (x : Bare f i) : I → Option V :=
  fun j => if j = i then none else some (repl f i x.val j)

theorem neighbor (i : I) : ∃ j, A f i j = true := by
  apply Classical.byContradiction
  intro n
  have eq : f.e i = s.add (f.e i) (f.e i) := by
    apply f.sep
    intro j
    rw [s.bil,Bool.xor_self]
    cases e : s.B (f.e i) (f.e j)
    · rfl
    · exact (n ⟨j,e⟩).elim
  have w := congrArg s.Q eq
  rw [s.pol,s.alt,f.unit] at w
  contradiction

theorem raw_collision (i : I) :
    ∃ x y : Bare f i, remaining f i x = remaining f i y ∧ x.val ≠ y.val := by
  obtain ⟨j,a⟩ := neighbor f i
  let x : Bare f i := ⟨f.e i,f.unit _,(old_fit f i).2.2⟩
  let y : Bare f i := ⟨s.add (f.e i) (f.e j),by rw [s.pol,f.unit,f.unit,show s.B (f.e i) (f.e j) = true from a]; rfl,
    shifted f a⟩
  refine ⟨x,y,?_,?_⟩
  · funext k
    by_cases e : k = i <;> simp [remaining,repl,e]
  · intro h
    have q := congrArg (fun v => s.B (f.e i) v) h
    change s.B (f.e i) (f.e i) = s.B (f.e i) (s.add (f.e i) (f.e j)) at q
    change s.B (f.e i) (f.e j) = true at a
    rw [bilR,s.alt,a] at q
    contradiction

theorem no_raw (i : I) {Y : Type} (proc : (I → Option V) → Y) :
    ¬ Recover (fun x : Bare f i => proc (remaining f i x)) Subtype.val := by
  rw [fibre]
  obtain ⟨x,y,p,q⟩ := raw_collision f i
  exact fun h => q (h x y (congrArg proc p))

theorem symmetry_witness (i : I) (h : s.Q (f.d i) = true) :
    ∃ g : V → V, (∀ x, g (g x) = x) ∧
      (∀ x y, s.B (g x) (g y) = s.B x y) ∧
      (∀ x y, g (s.add x y) = s.add (g x) (g y)) ∧
      (∀ x, s.Q (g x) = s.Q x) ∧
      (∀ j, j ≠ i → g (f.e j) = f.e j) ∧ g (f.e i) ≠ f.e i := by
  refine ⟨tau s (f.d i),tau_sq s _,tau_B s _,tau_add s _,tau_Q s h,?_,?_⟩
  · intro j n
    unfold tau
    rw [s.sym,f.dual]
    simp [delta,n.symm]
  · unfold tau
    rw [s.sym,f.dual]
    simpa [delta,mate] using mate_ne f i

theorem invisible_to_retained (i j : I) (k : i ≠ j) :
    Recover (fun x : World f i => (read f i x,s.B x.val (f.e j))) Subtype.val ↔
    Recover (read f i) Subtype.val := by
  rw [compare_iff,recover_iff,f.dual]
  simp [delta,k]

theorem criterion_invariant (i : I) (g : V → V) (p : I → I)
    (onto : Function.Surjective p)
    (iso : ∀ x y, s.B (g x) (g y) = s.B x y)
    (q : ∀ x, s.Q (g x) = s.Q x) (m : ∀ j, g (f.e j) = f.e (p j))
    (inj : Function.Injective p) : safe f (p i) ↔ safe f i := by
  have d : g (f.d i) = f.d (p i) := by
    apply f.sep
    intro j
    obtain ⟨k,rfl⟩ := onto j
    rw [f.dual,← m,iso,f.dual]
    simp [delta,inj.eq_iff]
  unfold safe
  rw [← d,q]

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms neighbor
#print axioms raw_collision
#print axioms no_raw
#print axioms symmetry_witness
#print axioms invisible_to_retained
#print axioms criterion_invariant
end Directions
