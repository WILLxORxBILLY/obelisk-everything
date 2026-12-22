import Obelisk
import Ladder
import LineProof
namespace AnonymousScale
open Obelisk.One PortPairs PortChoice Second Blind FixedTests Classical PortGap
noncomputable section
variable {V : Type} {G : Graph V}

-- A formula in the graph. Only vertex permutations preserving the graph
-- and fixing a closed neighborhood pointwise are quantified here.
def moving (G : Graph V) (a : V) (f : Equiv.Perm V) :=
  pinned G a f ∧ f ≠ Equiv.refl V

def compareGraph (G : Graph V) (x a b c d : V) :=
  ∀ f g u v, moving G a f → moving G b g → moving G c u → moving G d v →
    ∀ t, G x t → g (f t) = v (u t)

theorem compare_iff (r : View G) (e : Exact G) (x a b c d : V) :
    compareGraph G x a b c d ↔ sameChange r x a b c d := by
  have M (y : V) : moving G y (spin r y) := ⟨(cert r y).1,(cert r y).2.1⟩
  have U (y : V) (f) (h : moving G y f) : f = spin r y :=
    (one_cell r.property y).mp e _ _ h.1 (M y).1 h.2 (M y).2
  refine ⟨fun k => k _ _ _ _ (M a) (M b) (M c) (M d),?_⟩
  intro k f g u v i j l n
  rw [U a f i,U b g j,U c u l,U d v n]
  exact k

-- Verify a model. Nothing below enters the definition of compareGraph.
open PortPairs.Line
abbrev Vertex := Act table
abbrev Lines : Graph Vertex := OrderFree
def pole : Vertex := pair table (show (none : Pt) ≠ some 0 by decide)
def actual : View Lines := base rational_model Anonymous.space
  (show (none : Pt) ≠ some 0 by decide)

theorem real_spin : spin actual = Anonymous.turn rational_model :=
  base_spin _ _ _

theorem line_exact : Exact Lines := by
  rw [criterion actual.property,pinned_test actual.property]
  intro x u pin
  funext a b
  change Anonymous.agrees table (u a) (u b) = Anonymous.agrees table a b
  rw [← Anonymous.anonymous_line.1]
  exact propext (Anonymous.invariant u pin.1 a b)

variable {i j k l t : ℚ}

def spoke (i : ℚ) (hi : 0 < i) : Vertex :=
  pair table (show (some i : Pt) ≠ some (-i) from fun e =>
    (ne_of_gt hi) (by linarith [Option.some.inj e]))

theorem incidence (hi : 0 < i) : Lines pole (spoke i hi) := by
  apply (switch rational_model Anonymous.space _ _).mpr
  change s table none (some 0) (some i) = some (-i)
  rw [reflect_zero]
  rfl

theorem all_spokes {y : Vertex} (g : Lines pole y) : ∃ i : ℚ, ∃ h : 0 < i, y = spoke i h := by
  obtain ⟨p,q,pq,f⟩ := y.property
  have e : y = pair table pq := Subtype.ext f
  rw [e] at g
  have a := (switch rational_model Anonymous.space _ pq).mp g
  change s table none (some 0) p = q at a
  rw [reflect_zero] at a
  cases p with
  | none => exact (pq a).elim
  | some i =>
    change some (-i) = q at a
    subst q
    rcases lt_trichotomy 0 i with h|h|h
    · exact ⟨i,h,e⟩
    · subst i; exact (pq (by rw [neg_zero])).elim
    refine ⟨-i,by linarith,?_⟩
    rw [e]
    apply Subtype.ext
    change s table (some i) (some (-i)) = s table (some (-i)) (some (- -i))
    rw [neg_neg,PortPairs.Line.swap]

theorem inject_spoke (hi : 0 < i) (hj : 0 < j) (e : spoke i hi = spoke j hj) : i = j := by
  have p : (spoke i hi).val (some i) = some i :=
    (fixed rational_model Anonymous.space _ _).mpr (.inl rfl)
  rw [e] at p
  rcases (fixed rational_model Anonymous.space _ _).mp p with h|h
  · exact Option.some.inj h
  have d : i = -j := Option.some.inj h
  linarith

theorem spoke_move (hi : 0 < i) (ht : 0 < t) :
    spin actual (spoke i hi) (spoke t ht) = spoke (i^2/t) (by positivity) := by
  have useIt (z : ℚ) (nz : z ≠ 0) :
      (spoke i hi).val (some z) = some (i^2/z) := by
    apply (spec (show (some i : Pt) ≠ some (-i) by
      intro e; linarith [Option.some.inj e]) _ _).mpr
    simp only [Harm,PortPairs.Line.d]
    field_simp
    ring
  rw [real_spin]
  unfold spoke
  rw [Anonymous.turn_pair]
  apply Subtype.ext
  change s table ((spoke i hi).val (some t)) ((spoke i hi).val (some (-t))) =
      s table (some (i^2/t)) (some (-(i^2/t)))
  rw [useIt _ ht.ne',useIt _ (neg_ne_zero.mpr ht.ne'),div_neg]

theorem two_moves (hi : 0 < i) (hj : 0 < j) (ht : 0 < t) :
    changeBy actual (spoke i hi) (spoke j hj) (spoke t ht) =
      spoke ((j/i)^2*t) (by positivity) := by
  rw [changeBy,spoke_move,spoke_move]
  have f : j^2/(i^2/t) = (j/i)^2*t := by field_simp
  exact (show ∀ a b : ℚ, ∀ ha : 0 < a, ∀ hb : 0 < b, a = b → spoke a ha = spoke b hb
    from by rintro _ _ _ _ rfl; rfl) _ _ _ _ f

theorem rational_ratio (hi : 0 < i) (hj : 0 < j) (hk : 0 < k) (hl : 0 < l) :
    compareGraph Lines pole (spoke i hi) (spoke j hj) (spoke k hk) (spoke l hl) ↔
      j/i = l/k := by
  rw [compare_iff actual line_exact]
  constructor
  · intro e
    have z := e _ (incidence (by decide : (0 : ℚ) < 1))
    rw [two_moves,two_moves] at z
    have u := inject_spoke _ _ z
    rw [mul_one,mul_one] at u
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp u with g|g
    · exact g
    have u1 : 0 < j/i := by positivity
    have u2 : 0 < l/k := by positivity
    linarith
  intro e v p
  obtain ⟨t,ht,rfl⟩ := all_spokes p
  rw [two_moves,two_moves]
  have eq := congrArg (fun z : ℚ => z^2*t) e
  exact (show ∀ a b : ℚ, ∀ ha : 0 < a, ∀ hb : 0 < b, a = b → spoke a ha = spoke b hb
    from by rintro _ _ _ _ rfl; rfl) _ _ _ _ eq
end
end AnonymousScale
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms AnonymousScale.compare_iff
#print axioms AnonymousScale.real_spin
#print axioms AnonymousScale.line_exact
#print axioms AnonymousScale.incidence
#print axioms AnonymousScale.all_spokes
#print axioms AnonymousScale.inject_spoke
#print axioms AnonymousScale.spoke_move
#print axioms AnonymousScale.two_moves
#print axioms AnonymousScale.rational_ratio
