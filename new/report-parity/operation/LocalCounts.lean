import Support
namespace History
open OnlyThoseTwo OnlyThoseTwo.Thing Realize
set_option autoImplicit false
variable {V : Type} [Add V] [Zero V] {f g : Orbit.Form V} {r t : Rec V}

noncomputable section
open Classical

def first (a : Thing V) : Thing V → Bool
  | start _ _ => false
  | made u _ => decide (u = a)

/-- Each possible second operand adds one comparison bit, and each spent
ordered pair removes one bit at its first operand. -/
def out (f : Orbit.Form V) (a : Thing V) : Rec V → Bool
  | [] => false
  | x::z => (out f a z ^^ f.B (val f a) (val f x)) ^^ first a x

def Agree (f g : Orbit.Form V) (r t : Rec V) :=
  ∀ a ∈ r, out f a t = out g a t

def Column (f g : Orbit.Form V) (r : Rec V) (x : Thing V) :=
  ∀ a ∈ r, f.B (val f a) (val f x) = g.B (val g a) (val g x)

theorem delta (h : Agree f g r t) (x : Thing V) :
    Agree f g r (x::t) ↔ Column f g r x := by
  constructor
  · intro k a m
    have q := k a m
    rw [out,out,h a m] at q
    exact Bool.xor_right_inj.mp (Bool.xor_left_inj.mp q)
  · intro k a m
    rw [out,out,h a m,k a m]

/-- Agreement is tested at each stage of the given history. -/
inductive Trace (f g : Orbit.Form V) (r : Rec V) : Rec V → Prop where
  | init : Agree f g r r → Trace f g r r
  | step {s : Rec V} {u v : Thing V} : Trace f g r s →
      Agree f g r (made u v :: s) → Trace f g r (made u v :: s)

theorem now (h : Trace f g r t) : Agree f g r t := by
  cases h with
  | init k => exact k
  | step _ k => exact k

theorem columns (clean : ∀ u v, made u v ∉ r) (h : Trace f g r t) :
    ∀ u v, made u v ∈ t → Column f g r (made u v) := by
  induction h with
  | init => exact fun u v m => False.elim (clean u v m)
  | step k a ih =>
    intro u v m
    rcases List.mem_cons.mp m with eq|m
    · cases eq
      exact (delta (now k) _).mp a
    · exact ih u v m

theorem split_column {u v : Thing V} (h : Column f g r (made u v)) :
    Column f g r u ↔ Column f g r v := by
  have e (a) (m : a ∈ r) :
      (f.B (val f a) (val f u) ^^ f.B (val f a) (val f v)) =
      (g.B (val g a) (val g u) ^^ g.B (val g a) (val g v)) := by
    have eq := h a m
    change f.B _ (val f u + val f v) = g.B _ (val g u + val g v) at eq
    rwa [Orbit.right,Orbit.right] at eq
  constructor
  · intro k a m
    have w := e a m
    rw [k a m] at w
    exact Bool.xor_right_inj.mp w
  · intro k a m
    have w := e a m
    rw [k a m] at w
    exact Bool.xor_left_inj.mp w

/-- An original has either met a nonleaf or is connected by original
contacts to one that has. -/
inductive Anchored (t : Rec V) : Thing V → Prop where
  | product (a b) : made a b ∈ t → Anchored t (made a b)
  | left {a b} : made a b ∈ t → Anchored t b → Anchored t a
  | right {a b} : made a b ∈ t → Anchored t a → Anchored t b

theorem determined (clean : ∀ u v, made u v ∉ r) (h : Trace f g r t) {x : Thing V}
    (a : Anchored t x) : Column f g r x := by
  induction a with
  | product u v m => exact columns clean h u v m
  | left m _ ih => exact (split_column (columns clean h _ _ m)).mpr ih
  | right m _ ih => exact (split_column (columns clean h _ _ m)).mp ih

theorem full (clean : ∀ u v, made u v ∉ r) (h : Trace f g r t)
    (all : ∀ x ∈ r, Anchored t x) :
    ∀ x ∈ r, ∀ y ∈ r, f.B (val f x) (val f y) = g.B (val g x) (val g y) :=
  fun _ m y n => determined clean h (all y n) _ m

end
#print axioms delta
#print axioms now
#print axioms columns
#print axioms split_column
#print axioms determined
#print axioms full
end History
