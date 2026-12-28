import Incidence
import Centres

/-!
Six-point character sums in the B-dual coordinates. These are counts.
The last averages additionally assume uniform independent draws from the six
indices. The two reported gaps then share their first draw.
-/
namespace Six.Phase
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000
local instance {α β : Type} {p : α × β → Prop}
    [Decidable (∀ a b, p (a,b))] : Decidable (∀ x, p x) :=
  decidable_of_iff (∀ a b, p (a,b)) ⟨fun h ⟨a,b⟩ => h a b, fun h a b => h (a,b)⟩

def sgn (b : Bool) : Int := if b then -1 else 1
def sixSum (f : Idx → Int) : Int := ((List.finRange 6).map f).sum
def entry (o g : V) (i : Idx) := sgn (B g (add (pt i) o))
def S (o g : V) := sixSum (entry o g)

theorem spectrum : ∀ o g : V,
    S o g = if g = zero then 6 else -2 * sgn (atOrigin o g) := by decide +kernel

-- At nonzero g the sign of the coefficient has a fixed extra minus.
-- The reading at zero is normalized separately to false.
def recovered (o g : V) : Bool := if g = zero then false else decide (0 < S o g)
theorem recovery : ∀ o g : V, recovered o g = atOrigin o g := by decide +kernel

theorem identifies_origin (o p : V) :
    (∀ g, g ≠ zero → recovered o g = recovered p g) ↔ o = p := by
  constructor
  · intro h
    apply different
    intro g
    rw [← recovery,← recovery]
    by_cases hz : g = zero
    · simp [recovered,hz]
    · exact h g hz
  · rintro rfl g _
    rfl

theorem recovered_polar (o g h : V) :
    recovered o (add g h) = (recovered o g ^^ recovered o h ^^ B g h) := by
  simp only [recovery, origins]
  exact SixLift.polar _ _ _

theorem normalized_product (o g h : V) :
    sgn (recovered o g) * sgn (recovered o h) * sgn (recovered o (add g h)) = sgn (B g h) := by
  rw [recovered_polar]
  exact (show ∀ a b c, sgn a * sgn b * sgn (a ^^ b ^^ c) = sgn c by decide) _ _ _

theorem raw_product (o g h : V) (hg : g ≠ zero) (hh : h ≠ zero) (ne : g ≠ h) :
    S o g * S o h * S o (add g h) = -8 * sgn (B g h) := by
  have nz := (show ∀ x y, x ≠ y → add x y ≠ zero by decide) g h ne
  rw [spectrum,spectrum,spectrum,ite_eq_right hg,ite_eq_right hh,ite_eq_right nz,
      ← recovery,← recovery,← recovery,recovered_polar]
  exact (show ∀ a b c, -2 * sgn a * (-2 * sgn b) * (-2 * sgn (a ^^ b ^^ c)) =
    -8 * sgn c by decide) _ _ _

theorem origin_independent (o p g h : V) (hg : g ≠ zero) (hh : h ≠ zero) (ne : g ≠ h) :
    S o g * S o h * S o (add g h) = S p g * S p h * S p (add g h) :=
  (raw_product o g h hg hh ne).trans (raw_product p g h hg hh ne).symm

private theorem right_linear : ∀ u v w, B u (add v w) = (B u v ^^ B u w) := by decide +kernel
private theorem left_linear (u v w : V) : B (add u v) w = (B u w ^^ B v w) := by
  have sym : ∀ x y, B x y = B y x := by decide
  rw [sym, right_linear, sym w u, sym w v]
private theorem same_gap : ∀ x y o, add x y = add (add x o) (add y o) := by decide +kernel

-- A joint character of two gaps from one source factors into three
-- single-point characters, with the sum label on the shared index.
def sharedEntry (g h : V) (i j k : Idx) :=
  sgn (B g (edge i j) ^^ B h (edge i k))
theorem factor (o g h : V) (i j k : Idx) :
    sharedEntry g h i j k = entry o (add g h) i * (entry o g j * entry o h k) := by
  unfold sharedEntry edge entry
  rw [same_gap (pt i) (pt j) o, same_gap (pt i) (pt k) o, right_linear g, right_linear h,
      left_linear]
  exact (show ∀ a b c d, sgn ((a ^^ b) ^^ (c ^^ d)) = sgn (a ^^ c) * (sgn b * sgn d)
    by decide) _ _ _ _

private theorem pull_left (c : Int) (f : Idx → Int) :
    sixSum (fun i => c * f i) = c * sixSum f := by
  unfold sixSum
  generalize List.finRange 6 = l
  induction l with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons,List.sum_cons,ih,Int.mul_add]

private theorem pull_right (f : Idx → Int) (c : Int) :
    sixSum (fun i => f i * c) = sixSum f * c := by
  simp only [Int.mul_comm _ c,pull_left]

def sharedSum (g h : V) :=
  sixSum fun i => sixSum fun j => sixSum fun k => sharedEntry g h i j k

theorem shared_product (o g h : V) :
    sharedSum g h = S o g * S o h * S o (add g h) := by
  unfold sharedSum S
  simp only [factor o,pull_left,pull_right]
  exact Int.mul_comm _ _

theorem shared_raw (g h : V) (hg : g ≠ zero) (hh : h ≠ zero) (ne : g ≠ h) :
    sharedSum g h = -8 * sgn (B g h) :=
  (shared_product zero g h).trans (raw_product zero g h hg hh ne)

/-- Uniform average on all ordered triples, with repeats allowed. -/
def bias (g h : V) : Rat := (sharedSum g h : Rat) / (6 * 6 * 6)
theorem bias_product (o g h : V) :
    bias g h = ((S o g * S o h * S o (add g h) : Int) : Rat) / 216 := by
  unfold bias
  rw [shared_product o]
  rw [show (6 * 6 * 6 : Rat) = 216 by decide +kernel]

theorem shared_bias (g h : V) (hg : g ≠ zero) (hh : h ≠ zero) (ne : g ≠ h) :
    bias g h = if B g h then 1 / 27 else -1 / 27 := by
  unfold bias
  rw [shared_raw g h hg hh ne]
  cases B g h <;> decide +kernel

end Six.Phase
#print axioms Six.Phase.spectrum
#print axioms Six.Phase.recovery
#print axioms Six.Phase.identifies_origin
#print axioms Six.Phase.recovered_polar
#print axioms Six.Phase.normalized_product
#print axioms Six.Phase.raw_product
#print axioms Six.Phase.origin_independent
#print axioms Six.Phase.factor
#print axioms Six.Phase.shared_product
#print axioms Six.Phase.shared_raw
#print axioms Six.Phase.bias_product
#print axioms Six.Phase.shared_bias
