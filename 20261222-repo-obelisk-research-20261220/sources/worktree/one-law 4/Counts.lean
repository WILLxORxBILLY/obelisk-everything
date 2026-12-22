import Other
import Gram
import Scalar
import Words
import Mathlib.Tactic.NormNum
import ObeliskV6.Bridges.HermitianStrata

/-!
Finite strings over B supply every rational amplitude exactly.
A column consists of four strings, two per Gaussian coordinate.
A finite list of columns is read by summing their outer products.
This is an interpretation using finite lists and arithmetic in Lean.
-/
namespace OneLaw.Counts
noncomputable section
open Classical ObeliskGram
open ObeliskV6.Bridges.HermitianBoundary

variable {B : Type} (s : B → B) (o : B)

/-- A head gives a sign. Each letter thereafter increases the numerator
or increases the denominator, which starts at one. -/
def count (a : B) (w : List B) : ℕ := (w.map fun b => if b = a then (1 : ℕ) else 0).sum

def value : List B → ℚ
  | [] => 0
  | a :: w => signAt o a * (count o w : ℚ) / ((count (s o) w : ℚ) + 1)

theorem read_blocks (h : s o ≠ o) (a : B) (m n : ℕ) :
    value s o (a :: (List.replicate m o ++ List.replicate n (s o))) =
      signAt o a * m / ((n : ℚ) + 1) := by
  simp [value, count, List.map_replicate, List.sum_replicate, h, Ne.symm (h)]

theorem complete (h : s o ≠ o) (q : ℚ) : ∃ w, value s o w = q := by
  obtain ⟨n, hn⟩ := Nat.exists_eq_succ_of_ne_zero q.den_ne_zero
  have d : (n : ℚ) + 1 = q.den := by rw [hn, Nat.cast_succ]
  have v := q.num_div_den
  cases e : q.num with
  | ofNat m =>
    refine ⟨o :: (List.replicate m o ++ List.replicate n (s o)), ?_⟩
    rw [read_blocks s o h, d]
    simpa [e, signAt] using v
  | negSucc m =>
    refine ⟨s o :: (List.replicate (m+1) o ++ List.replicate n (s o)), ?_⟩
    rw [read_blocks s o h, d]
    simpa [e, Int.negSucc_eq, signAt, h] using v

abbrev Col (B : Type) := List B × List B × List B × List B
abbrev Entries := ℚ × ℚ × ℚ × ℚ

/-- Store just the four real entries a,b,c,d of [[a,b−ic],[b+ic,d]]. -/
def read : List (Col B) → Entries
  | [] => (0,0,0,0)
  | (U,V,X,Y) :: tail =>
    let (a,b,c,d) := read tail
    let u := value s o U
    let v := value s o V
    let x := value s o X
    let y := value s o Y
    (a+(u^2+v^2), b+(u*x+v*y), c+(u*y-v*x), d+(x^2+y^2))

theorem sound (l : List (Col B)) :
    Gram True (read s o l).1 (read s o l).2.1 (read s o l).2.2.1 (read s o l).2.2.2 := by
  induction l with
  | nil => exact Gram.zero
  | cons head tail ih =>
    obtain ⟨U,V,X,Y⟩ := head
    exact ih.add (value s o U) (value s o V) (value s o X) (value s o Y) (.inl trivial)

theorem image (h : s o ≠ o) (a b c d : ℚ) :
    (∃ l, read s o l = (a,b,c,d)) ↔ Gram True a b c d := by
  constructor
  · rintro ⟨l, hl⟩
    simpa only [hl] using sound s o l
  · intro g
    induction g with
    | zero => exact ⟨[], rfl⟩
    | add g u v x y _ ih =>
      obtain ⟨t, ht⟩ := ih
      obtain ⟨U, hu⟩ := complete s o h u
      obtain ⟨V, hv⟩ := complete s o h v
      obtain ⟨X, hx⟩ := complete s o h x
      obtain ⟨Y, hy⟩ := complete s o h y
      exact ⟨(U,V,X,Y) :: t, by simp only [read, ht, hu, hv, hx, hy]⟩

def realizes (t x y z : ℚ) :=
  ∃ l, read s o l = ((t+z)/2, x/2, y/2, (t-z)/2)

theorem cone (h : s o ≠ o) (t x y z : ℚ) :
    realizes s o t x y z ↔ 0 ≤ t ∧ x^2 + y^2 + z^2 ≤ t^2 := by
  rw [realizes, image s o h, cone_iff]
  simp

theorem state (h : s o ≠ o) (x y z : ℚ) :
    realizes s o 1 x y z ↔ x^2 + y^2 + z^2 ≤ 1 := by
  simpa using cone s o h 1 x y z

theorem removable (h : s o ≠ o) (x y z k r : ℚ)
    (hr : 0 ≤ r) (hr2 : r*r = x*x+y*y+z*z) :
    realizes s o (1-k) x y z ↔ k ≤ 1-r := by
  rw [cone s o h]
  constructor
  · rintro ⟨ht,hv⟩
    nlinarith
  · intro hk
    exact ⟨by linarith, by nlinarith⟩

theorem cells {Θ : Type} (h : s o ≠ o) (p : Obelisk.Pt ℚ Θ) (x y z : ℚ)
    (hr : Reads3 p x y z) :
    Obelisk.IsCell p ↔ Obelisk.IsExteriorSite p ∧ realizes s o 1 x y z := by
  rw [state s o h, Obelisk.IsCell]
  have h0 := hr.1
  have h2 := hr.2
  simp only [Obelisk.IsExteriorSite, Obelisk.TwoSetpointAdmissible, Obelisk.InCone,
    Obelisk.radialSetpoint, Obelisk.verticalSetpoint]
  constructor
  · rintro ⟨h₁,h₂,h₃,h₄⟩
    exact ⟨h₁, by nlinarith⟩
  · rintro ⟨⟨h₁,h₂,h₃⟩,hx⟩
    have h4 : p.r ≤ 1 := by nlinarith
    exact ⟨⟨h₁,h₂,h₃⟩, ⟨h₁,le_of_lt h₂,by linarith,le_rfl⟩,
      ⟨by linarith,by linarith,h0,by linarith⟩⟩

/-- Turn the four entries of a record into the project's matrix type. -/
def matrix (w : List (Col B)) : ObeliskV6.Forms.Hermitian.MC :=
  let (a,b,c,d) := read s o w
  ⟨⟨a,0⟩, ⟨b,-c⟩, ⟨b,c⟩, ⟨d,0⟩⟩

/-- The output is exactly the matrix built using the commuting copy of J. -/
theorem matrix_iff (x y z k : ℚ) :
    (∃ w, matrix s o w = Scalar.remainder x y z k) ↔ realizes s o (1-k) x y z := by
  rw [Scalar.remainder_eq]
  unfold realizes
  apply exists_congr
  intro w
  unfold matrix
  generalize read s o w = m
  obtain ⟨a,b,c,d⟩ := m
  simp only [remainderH, ObeliskV6.Forms.Hermitian.herm, ObeliskV6.Forms.Hermitian.rq,
    ObeliskV6.Forms.HarmonicQuadruple.M2.mk.injEq, ObeliskV6.Forms.Gauss.GQ.mk.injEq,
    Prod.mk.injEq]
  grind

/-- A nonzero record is on the boundary when every further positive
balanced subtraction takes it outside the image of the finite records. -/
def tight (t x y z : ℚ) :=
  0 < t ∧ realizes s o t x y z ∧ ∀ e : ℚ, 0 < e → ¬realizes s o (t-e) x y z

/-- No square root or meridian is needed, including at nonsquare radii. -/
theorem edge (h : s o ≠ o) (t x y z : ℚ) :
    tight s o t x y z ↔ 0 < t ∧ x^2 + y^2 + z^2 = t^2 := by
  simp only [tight, cone s o h]
  constructor
  · rintro ⟨ht,⟨_,hle⟩,stop⟩
    refine ⟨ht, hle.eq_or_lt.resolve_right (fun gap => ?_)⟩
    let e := (t^2 - (x^2+y^2+z^2)) / (2*t)
    have he : 0 < e := div_pos (sub_pos.mpr gap) (by linarith)
    have eq : e * (2*t) = t^2 - (x^2+y^2+z^2) := div_mul_cancel₀ _ (by linarith)
    apply stop e he
    constructor
    · apply nonneg_of_mul_nonneg_left _ ht
      nlinarith [sq_nonneg x, sq_nonneg y, sq_nonneg z]
    · nlinarith [sq_nonneg e]
  · rintro ⟨ht,heq⟩
    refine ⟨ht,⟨ht.le,heq.le⟩,?_⟩
    rintro e he ⟨hpos,hweak⟩
    nlinarith

theorem boundary {Θ : Type} (h : s o ≠ o) (p : Obelisk.Pt ℚ Θ) (x y z : ℚ)
    (hr : Reads3 p x y z) :
    Obelisk.OnLateralInterface p ↔ 0 ≤ p.h ∧ tight s o (1-p.h) x y z := by
  rw [edge s o h, Obelisk.OnLateralInterface]
  have h0 := hr.1
  have h2 := hr.2
  constructor
  · rintro ⟨hp,hl,he⟩
    exact ⟨hp,by linarith,by nlinarith⟩
  · rintro ⟨hp,ht,he⟩
    exact ⟨hp,by linarith,by nlinarith⟩

/-- The example uses all three contrasts and has rational radius 1/2. -/
theorem example_half (h : s o ≠ o) :
    realizes s o 1 (1/3) (1/3) (1/6) ∧ tight s o (1/2) (1/3) (1/3) (1/6) ∧
    ¬realizes s o (1/4) (1/3) (1/3) (1/6) := by
  rw [edge s o h, cone s o h, cone s o h]
  norm_num

/-- A control. The same amplitudes can be encoded using two of four symbols.
The cone survives, yet the loop fails on the other pair. -/
def twoPairs (b : Bool × Bool) := (!b.1,b.2)

theorem control :
    (∀ b, twoPairs (twoPairs b) = b ∧ twoPairs b ≠ b) ∧
    (∀ o t x y z, realizes twoPairs o t x y z ↔ 0 ≤ t ∧ x^2+y^2+z^2 ≤ t^2) ∧
    ¬Law twoPairs := by
  have pairs (b : Bool × Bool) : twoPairs (twoPairs b) = b ∧ twoPairs b ≠ b := by
    obtain ⟨u,v⟩ := b
    cases u <;> cases v <;> decide
  refine ⟨pairs,fun a => cone twoPairs a (pairs a).2,fun bad => ?_⟩
  have e := (bad (false,false) (false,true)).mpr (by decide)
  exact (by decide : twoPairs (false,false) ≠ (false,true)) e

/-- Single-premise characterization. The converse needs only the anticommutation test. -/
theorem characterization :
    Sentence s ↔
    (∃ a : B, s a ≠ a) ∧
    (∀ (a : B) (f : B → ℚ) (b : B), shift s (grade a f) b = -grade a (shift s f) b) ∧
    (∀ a t x y z, realizes s a t x y z ↔ 0 ≤ t ∧ x^2 + y^2 + z^2 ≤ t^2) ∧
    (∀ a t x y z, tight s a t x y z ↔ 0 < t ∧ x^2 + y^2 + z^2 = t^2) := by
  rw [sentence_iff, ← law_iff_anticommute]
  constructor
  · rintro ⟨⟨a⟩,h⟩
    exact ⟨⟨a,moves s h a⟩,h,fun b => cone s b (moves s h b),fun b => edge s b (moves s h b)⟩
  · rintro ⟨⟨a,_⟩,h,_⟩
    exact ⟨⟨a⟩,h⟩

#print axioms complete
#print axioms image
#print axioms matrix_iff
#print axioms removable
#print axioms cells
#print axioms boundary
#print axioms edge
#print axioms example_half
#print axioms control
#print axioms characterization

end
end OneLaw.Counts
