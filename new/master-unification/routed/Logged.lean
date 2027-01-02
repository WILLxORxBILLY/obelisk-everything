import Std
set_option autoImplicit false
namespace Logged
variable {X R : Type} [DecidableEq R]

/-- One linear comparison of each resident, on a case bank where every slot
has an input-independent record. 'none' names a fixed actor. -/
structure Slot (R : Type) where
  toRole : R
  source : Option R
  fixed : Bool
  hit : Bool
  different : source ≠ some toRole

def slot (s : Slot R) (v : R → X → Bool) (r : R) (x : X) : Bool :=
  if r = s.toRole then
    v r x ^^ (s.hit && (match s.source with | none => s.fixed | some i => v i x))
  else v r x

def run (w : List (Slot R)) (v : R → X → Bool) :=
  w.foldl (fun u s => slot s u) v

theorem reversible (s : Slot R) (v : R → X → Bool) : slot s (slot s v) = v := by
  funext r x
  by_cases h : r = s.toRole
  · subst r
    have hn := s.different
    cases e : s.source with
    | none => simp [slot,e]
    | some i =>
      have hi : i ≠ s.toRole := by
        intro eq
        rw [e,eq] at hn
        exact hn rfl
      simp [slot,e,hi]
  · simp [slot,h]

/-- For every common linear projection, no new columns modulo affine span.
The set P can be any XOR-closed space of functions containing constants. -/
theorem in_span (P : (X → Bool) → Prop)
    (unit : ∀ b, P (fun _ => b))
    (sum : ∀ f g, P f → P g → P (fun x => f x ^^ g x))
    (w : List (Slot R)) (v : R → X → Bool) (h : ∀ i, P (v i)) :
    ∀ i, P (run w v i) := by
  induction w generalizing v with
  | nil => exact h
  | cons s w ih =>
    apply ih (slot s v)
    intro i
    unfold slot
    by_cases he : i = s.toRole
    · subst i
      cases ee : s.hit with
      | false => simpa [ee] using h s.toRole
      | true =>
        cases e : s.source with
        | none => simpa [e,ee] using sum _ _ (h s.toRole) (unit s.fixed)
        | some j => simpa [e,ee] using sum _ _ (h s.toRole) (h j)
    · simpa [he] using h i

theorem separated (w : List (Slot R)) (v : R → X → Bool) (x y : X)
    (same : ∀ r, v r x = v r y) : ∀ r, run w v r x = run w v r y := by
  exact in_span (fun f => f x = f y) (fun _ => rfl)
    (fun _ _ a b => by simp only [a,b]) w v same

/-- The pointwise update on monomials containing the target. -/
theorem update (otherFactor control target : Bool) :
    (otherFactor && (target ^^ control)) =
    ((otherFactor && target) ^^ (otherFactor && control)) := by
  cases otherFactor <;> rfl

structure Rails where
  h : Bool
  i : Bool
  j : Bool
  e : Bool
  deriving DecidableEq
def a (z : Rails) : Rails := ⟨z.h,z.i ^^ (!z.h),z.j,z.e ^^ z.j⟩
def c (z : Rails) : Rails := ⟨z.h,z.i,z.j ^^ z.h,z.e ^^ z.i⟩
def flip (z : Rails) : Rails := {z with e := !z.e}
theorem orders (r : Rails) : a (a r) = r ∧ c (c r) = r ∧
    a (c r) = flip (c (a r)) := by
  rcases r with ⟨h,i,j,e⟩
  cases h <;> cases i <;> cases j <;> cases e <;> decide

#print axioms reversible
#print axioms in_span
#print axioms separated
#print axioms update
#print axioms orders
end Logged

namespace Logged
/-- Load the optimal code. r detects A only, f detects both. -/
def prepare (ha hc f r t e : Bool) : Rails :=
  ⟨hc, t ^^ ((!hc) && f), f ^^ (ha && r), e⟩

theorem load_steps (ha hc f r t e : Bool) :
    let z := prepare ha hc f r t e
    a z = prepare ha hc (f ^^ ha) (r ^^ ha) (t ^^ (!(ha || hc))) (e ^^ z.j)
    ∧ c z = prepare ha hc (f ^^ hc) r t (e ^^ z.i) := by
  cases ha <;> cases hc <;> cases f <;> cases r <;> cases t <;> cases e <;> decide

/-- If the sum of the two phase increments were affine, its derivatives
along A and C would each have to be 1, contradicting their sum on 11.
The first two equalities are forced on the singly active slices. -/
theorem no_common_derivatives (dA dC p q pA qA pC qC : Bool)
    (left : dA = true) (right : dC = true)
    (squareA : pA = p) (squareC : qC = q)
    (linA : ((pA ^^ qA) ^^ (p ^^ q)) = dA)
    (linC : ((pC ^^ qC) ^^ (p ^^ q)) = dC)
    (sign : ((qA ^^ q) ^^ (pC ^^ p)) = true) : False := by
  subst pA
  subst qC
  subst dA
  subst dC
  cases p <;> cases q <;> cases qA <;> cases pC <;> simp_all

#print axioms load_steps
#print axioms no_common_derivatives
end Logged
