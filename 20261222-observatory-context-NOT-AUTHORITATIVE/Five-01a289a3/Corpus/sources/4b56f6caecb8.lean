import Terms
import Lean
import Init.Grind.Ordered.Field

/-! A measurement on directed edges of the unmarked comparison table.
No finiteness, amplitude, graph connectivity or choice of the primitive
generators is part of the orbit argument. -/
set_option autoImplicit false
namespace UniformClosure
open Recursive Recursive.Term
variable {A L : Type} {D : A → A → Bool}

-- A change of names on complete profiles. We only need involutions.
structure Reflection (D : A → A → Bool) (f : Term A → Term A) : Prop where
  preserves : ∀ s t, pair D (f s) (f t) = pair D s t
  twice : ∀ s, Same D (f (f s)) s

-- A reading can inspect the entire table and the two ordered arguments.
-- It sees neither spelling nor an extra mark on the primitive rows.
def Intrinsic (D : A → A → Bool) (k : Term A → Term A → L) :=
  ∀ f, Reflection D f → ∀ s t u v, Same D (f s) u → Same D (f t) v →
    k s t = k u v

def turn (D : A → A → Bool) (c t : Term A) : Term A :=
  if pair D t c then diff t c else t

theorem reading (c s t : Term A) :
    pair D (turn D c s) t =
    xor (pair D s t) (pair D s c && pair D c t) := by
  unfold turn
  cases h : pair D s c <;> simp [left]

theorem isReflection (sym : Sym D) (diag : Diag D) (c : Term A) :
    Reflection D (turn D c) := by
  have z := alternating sym diag c
  constructor
  · intro s t
    rw [reading,symmetric sym s (turn D c t),reading,
        symmetric sym c (turn D c t),reading,z,symmetric sym t s,
        symmetric sym c s]
    cases pair D s c <;> cases pair D t c <;> cases pair D s t <;> rfl
  · intro s a
    rw [reading,reading,reading,z]
    cases pair D s c <;> cases pair D s (atom a) <;>
      cases pair D c (atom a) <;> rfl

theorem maps_to (sym : Sym D) (diag : Diag D) {s t : Term A}
    (h : pair D s t = true) : Same D (turn D (diff s t) s) t := by
  intro a
  rw [reading,right,alternating sym diag,h,left]
  cases pair D s (atom a) <;> cases pair D t (atom a) <;> rfl

theorem swap (sym : Sym D) (diag : Diag D) {k : Term A → Term A → L}
    (ok : Intrinsic D k) {s t : Term A} (h : pair D s t = true) :
    k s t = k t s := by
  refine ok _ (isReflection sym diag (diff s t)) _ _ _ _ (maps_to sym diag h) ?_
  intro a
  rw [reading,right,alternating sym diag,symmetric sym t s,h,left]
  cases pair D s (atom a) <;> cases pair D t (atom a) <;> rfl

theorem pivot (sym : Sym D) (diag : Diag D) {k : Term A → Term A → L}
    (ok : Intrinsic D k) {s t u : Term A} (h : pair D s t = true)
    (g : pair D s u = true) (p : pair D t u = true) : k s t = k s u := by
  refine ok _ (isReflection sym diag (diff t u)) _ _ _ _ ?_ (maps_to sym diag p)
  unfold turn
  rw [right,h,g]
  exact fun _ => rfl

theorem fan (sym : Sym D) (diag : Diag D) {k : Term A → Term A → L}
    (ok : Intrinsic D k) {s t u : Term A} (h : pair D s t = true)
    (g : pair D s u = true) : k s t = k s u := by
  cases p : pair D t u with
  | true => exact pivot sym diag ok h g p
  | false =>
    have hs : pair D s (diff s t) = true := by rw [right,alternating sym diag,h]; rfl
    have ht := (triangle sym diag h).1
    have hu : pair D (diff s t) u = true := by rw [left,g,p]; rfl
    exact (pivot sym diag ok h hs ht).trans (pivot sym diag ok hs g hu)

/-- Any two active questions share a positive neighbor, including
    coincident questions. -/
theorem bridge {s t u v : Term A} (h : pair D s t = true)
    (g : pair D u v = true) : ∃ w, pair D s w = true ∧ pair D u w = true := by
  cases p : pair D u t with
  | true => exact ⟨t,h,p⟩
  | false =>
    cases q : pair D s v with
    | true => exact ⟨v,q,g⟩
    | false =>
      refine ⟨diff t v,?_,?_⟩ <;> rw [right]
      · rw [h,q]; rfl
      · rw [p,g]; rfl

/-- A possibly directional label with values in any type, computed only
    from the unmarked open comparison table, is uniform on positive edges. -/
theorem one_orbit (sym : Sym D) (diag : Diag D) {k : Term A → Term A → L}
    (ok : Intrinsic D k) {s t u v : Term A}
    (h : pair D s t = true) (g : pair D u v = true) : k s t = k u v := by
  obtain ⟨w,sw,uw⟩ := bridge h g
  calc
    _ = k s w := fan sym diag ok h sw
    _ = k w s := swap sym diag ok sw
    _ = k w u := fan sym diag ok ((symmetric sym w s).trans sw) ((symmetric sym w u).trans uw)
    _ = k u w := (swap sym diag ok uw).symm
    _ = k u v := fan sym diag ok uw g

/-- The other test splits each fibre into two. Translation by s is
    its own inverse on profiles. -/
theorem toggle (sym : Sym D) (diag : Diag D) {s t : Term A}
    (h : pair D s t = true) (r : Term A) :
    pair D s (diff r s) = pair D s r ∧
    pair D t (diff r s) = !(pair D t r) ∧ Same D (diff (diff r s) s) r := by
  refine ⟨?_,?_,?_⟩
  · rw [right,alternating sym diag]; cases pair D s r <;> rfl
  · rw [right,symmetric sym t s,h]; cases pair D t r <;> rfl
  · intro a
    rw [left,left]
    cases pair D r (atom a) <;> cases pair D s (atom a) <;> rfl

#print axioms one_orbit
#print axioms toggle
end UniformClosure

namespace UniformClosure
open Recursive Recursive.Term Lean.Grind
variable {A K : Type} {D : A → A → Bool}

/-- Even if the two directed loop scales can depend on the neighboring
    question, intrinsicity forces their product to be their common square. -/
theorem intrinsic_square [CommRing K] (sym : Sym D) (diag : Diag D)
    {k : Term A → Term A → K} (ok : Intrinsic D k)
    {s t : Term A} (h : pair D s t = true) (zig : k s t * k t s = 2) :
    k s t ^ 2 = 2 := by
  rw [← swap sym diag ok h] at zig
  grind

section
variable [Field K]

/-- The extension criterion holds for any nonzero return denominator.
    c may be a new variable. No symmetry of a,b,c is supposed. -/
theorem one_third (a b r : K) (nz : r ≠ 0) (ab : a*b=r) :
    (∃ c, b*c=r ∧ c*a=r) ↔ a=b ∧ a^2=r := by
  constructor
  · rintro ⟨c,bc,ca⟩
    have nc : c ≠ 0 := by intro e; grind
    have inv : c*c⁻¹ = 1 := Field.mul_inv_cancel nc
    grind
  · rintro ⟨eq,_⟩
    exact ⟨a,by grind,by grind⟩

/-- Two copies of the third with identical comparison rows but different
    scales always work. The common third is the exact obstruction. -/
theorem split_value (a b c d r : K) (nz : r ≠ 0)
    (ab : a*b=r) (bc : b*c=r) (da : d*a=r) : c = a ∧ d = b := by
  have na : a ≠ 0 := by intro e; grind
  have nb : b ≠ 0 := by intro e; grind
  have ia : a*a⁻¹ = 1 := Field.mul_inv_cancel na
  have ib : b*b⁻¹ = 1 := Field.mul_inv_cancel nb
  grind

/-- If all positive comparisons straighten with the same denominator,
    even arbitrary spelling-dependent scales agree on all active terms.
    No invariance of the scale function is used in this route. -/
theorem universal_return (sym : Sym D) (diag : Diag D)
    (d : Term A → K) (r : K) (nz : r ≠ 0)
    (zig : ∀ s t, pair D s t = true → d s * d t = r)
    {s t u v : Term A} (h : pair D s t = true) (g : pair D u v = true) :
    d s = d u ∧ d s ^ 2 = r := by
  have edge {a b : Term A} (e : pair D a b = true) : d a = d b ∧ d a ^ 2 = r := by
    obtain ⟨bc,ca,_⟩ := triangle sym diag e
    exact (one_third _ _ _ nz (zig _ _ e)).mp ⟨d (diff a b),zig _ _ bc,zig _ _ ca⟩
  obtain ⟨w,sw,uw⟩ := bridge h g
  exact ⟨(edge sw).1.trans (edge uw).1.symm,(edge h).2⟩

theorem propagates (a b c r : K) (nz : r ≠ 0) (ab : a*b=r)
    (bc : b*c=r) : a=c := (split_value a b c b r nz ab bc (by grind)).1.symm

end

-- Context records which end of the ordered path was used. Both
-- directions pass the edge product test for every positive comparison.
def shaded (side : Bool) : Nat := if side then 2 else 1
theorem two_values (side : Bool) :
    shaded side * shaded (!side) = 2 ∧ shaded side ≠ shaded (!side) := by
  cases side <;> decide

#print axioms intrinsic_square
#print axioms one_third
#print axioms split_value
#print axioms universal_return
#print axioms propagates
#print axioms two_values
end UniformClosure

namespace UniformClosure
open Recursive Recursive.Term Lean.Grind
variable {A S K : Type} [Field K] {D : A → A → Bool}
-- 'step' can be nondeterministic. The projection remembers the question.
-- Every positive comparison must be available at each state above its source.
def Lifts (D : A → A → Bool) (label : S → Term A) (step : S → S → Prop) :=
  ∀ s u, pair D (label s) u = true → ∃ t, step s t ∧ label t = u

inductive Walk (step : S → S → Prop) (s : S) : S → Prop where
  | start : Walk step s s
  | next {u v : S} : Walk step s u → step u v → Walk step s v

/-- Once the first comparison is fixed, at most two weights are
    reachable by any finite history. -/
theorem only_two {step : S → S → Prop} (d : S → K) (r : K) (nz : r ≠ 0)
    (zig : ∀ s t, step s t → d s * d t = r)
    {s t u : S} (h : step s t) (w : Walk step s u) :
    d u = d s ∨ d u = d t := by
  induction w with
  | start => exact Or.inl rfl
  | @next a b _ e ih =>
    have st := zig s t h
    have ab := zig a b e
    rcases ih with ha|ha
    · rw [ha] at ab
      exact Or.inr (propagates (d t) (d s) (d b) r nz (by grind) ab).symm
    · rw [ha] at ab
      exact Or.inl (propagates _ _ _ r nz st ab).symm

/-- An unbalanced state necessarily has a distinguishable second state
    over the identical question, reached in just three steps. -/
theorem extra_bit (sym : Sym D) (diag : Diag D)
    (label : S → Term A) (step : S → S → Prop) (lift : Lifts D label step)
    (d : S → K) (r : K) (nz : r ≠ 0) (zig : ∀ s t, step s t → d s * d t = r)
    (s : S) (t : Term A) (edge : pair D (label s) t = true) (off : d s ^ 2 ≠ r) :
    ∃ a b c, step s a ∧ step a b ∧ step b c ∧ label c = label s ∧
      d c = d a ∧ d c ≠ d s ∧ c ≠ s := by
  obtain ⟨p,q,_⟩ := triangle sym diag edge
  obtain ⟨a,sa,la⟩ := lift s t edge
  obtain ⟨b,ab,lb⟩ := lift a (diff (label s) t) (by rw [la]; exact p)
  obtain ⟨c,bc,lc⟩ := lift b (label s) (by rw [lb]; exact q)
  have eq := (propagates _ _ _ r nz (zig _ _ ab) (zig _ _ bc)).symm
  have ne : d c ≠ d s := by
    intro same
    have e := zig _ _ sa
    rw [← eq,same] at e
    exact off (by grind)
  exact ⟨a,b,c,sa,ab,bc,lc,eq,ne,fun h => ne (congrArg d h)⟩

def coverStep (D : A → A → Bool) (s t : Term A × Bool) :=
  pair D s.1 t.1 = true ∧ t.2 = !s.2

theorem cover_lifts (D : A → A → Bool) : Lifts D Prod.fst (coverStep D) := by
  intro s u h
  exact ⟨(u,!s.2),⟨h,rfl⟩,rfl⟩

def weight (a b : K) (s : Term A × Bool) := if s.2 then b else a
theorem cover_works {a b r : K} (ab : a*b=r) {s t : Term A × Bool}
    (h : coverStep D s t) : weight a b s * weight a b t = r := by
  unfold weight
  rw [h.2]
  cases s.2 <;> simp <;> grind

#print axioms only_two
#print axioms extra_bit
#print axioms cover_lifts
#print axioms cover_works
end UniformClosure
