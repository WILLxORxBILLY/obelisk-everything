import CrossingWindow
import BulkSelection
import JunctionTransport

/-! Chosen join. The exterior, the strict interior and the two feet
receive four different graph indices, and each retains its own label.
Only the four incidences have to be full. -/
namespace Cross
open Junction
open ObeliskV6.Bridges.CosetLoops (Graph Full overlap full_iff)

structure Box (t : Fin 2) where
  side : Bool → Graph
  base : Bool → Graph
  a : Bool → Fin 8
  b : Bool → Fin 8
  sides : ∀ s, side s ≠ side (!s)
  feet : ∀ r, base r ≠ base (!r)
  distinct : ∀ s r, side s ≠ base r
  leg : ∀ s r, Full (overlap (side s) (base r) t (b r-a s))

def exampleBox (t : Fin 2) : Box t where
  side s := if s then 2 else 0
  base r := if r then 3 else 1
  a _ := 0
  b _ := if t = 0 then 0 else 2
  sides := by decide
  feet := by decide
  distinct := by decide
  leg := by
    intro s r
    apply (full_iff _ _ (by cases s <;> cases r <;> decide) _ _).mpr
    exact (by decide : ∀ t : Fin 2, ((if t = 0 then 0 else 2 : Fin 8)-0).val%4=2*t.val) t

variable {t : Fin 2} (B : Box t) (s r : Bool)

theorem back : Full (overlap (B.base r) (B.side s) t (B.a s-B.b r)) := by
  have h := (full_iff _ _ (B.distinct s r) t _).mp (B.leg s r)
  apply (full_iff _ _ (B.distinct s r).symm t _).mpr
  exact (by decide : ∀ a b : Fin 8, ∀ t : Fin 2, (b-a).val%4=2*t.val →
    (a-b).val%4=2*t.val) _ _ _ h

def patch : Contact.Patch :=
  ⟨B.side s,B.base r,B.side (!s),B.distinct s r,(B.distinct (!s) r).symm,
    B.sides s,B.a s,B.b r,B.a (!s)⟩

theorem covers : Contact.Covers (patch B s r) t := ⟨B.leg s r,back B (!s) r⟩

def direct := Full (overlap (B.side s) (B.side (!s)) t (B.a (!s)-B.a s))
def acrossFeet := Full (overlap (B.base r) (B.base (!r)) t (B.b (!r)-B.b r))

theorem diagonals : (direct B s ↔ t = 0) ∧ (acrossFeet B r ↔ t = 0) := by
  let p : Contact.Patch :=
    ⟨B.base r,B.side s,B.base (!r),(B.distinct s r).symm,B.distinct s (!r),
      B.feet r,B.b r,B.a s,B.b (!r)⟩
  exact ⟨Contact.shortcut (patch B s r) t (covers B s r),
    Contact.shortcut p t ⟨back B s r,B.leg s (!r)⟩⟩

def route := pairFace (B.side s) (B.base r) (B.side (!s)) t (B.a s) (B.b r) (B.a (!s))

theorem fixedHalf : invariant (route B s r) halfTurn :=
  halfInvariant (B.distinct s r) (B.distinct (!s) r).symm (B.sides s) t _ _ _

theorem square :
    (∃ p, Exchanges (route B s r) p) ∧
    ∀ p, Exchanges (route B s r) p → readSquare p = 8 * (t.val : Int) :=
  productExchange (B.distinct s r) (B.distinct (!s) r).symm (B.sides s)
    (B.leg s r) (back B (!s) r)

/-- Any two crossings in sequence. Both choices of starting side and
both contacts are free, including immediate retracing through one foot. -/
def Round {X : Type} (u : Bool) (A C D E L : Col X) :=
  let x := leaf (B.side s) (B.base r) t (B.a s) (B.b r) A C
  let y := leaf (B.base r) (B.side (!s)) t (B.b r) (B.a (!s)) C D
  let z := leaf (B.side (!s)) (B.base u) t (B.a (!s)) (B.b u) D E
  let v := leaf (B.base u) (B.side s) t (B.b u) (B.a s) E L
  let ok := ModuleLaw (bulk t) A L (decor (B.side s) t (B.a s)) (decor (B.side s) t (B.a s))
  ok (leftTree (bulk t) A C D E L x y z v) ∧ ok (rightTree (bulk t) A C D E L x y z v) ∧
    Diagram (bulk t) A C D E L x y z v

theorem recross {X : Type} (u : Bool) (A C D E L : Col X)
    (a : Fixed (B.side s) A) (c : Fixed (B.base r) C) (d : Fixed (B.side (!s)) D)
    (e : Fixed (B.base u) E) (l : Fixed (B.side s) L) : Round B s r u A C D E L :=
  loop (B.distinct s r) (B.distinct (!s) r).symm (B.distinct (!s) u)
    (B.distinct s u) (B.leg s r) (back B (!s) r) (B.leg (!s) u) a c d e l

theorem nonemptyRows (u : Bool) : ∃ A C D E L : Col Bool,
    Fixed (B.side s) A ∧ Fixed (B.base r) C ∧ Fixed (B.side (!s)) D ∧
    Fixed (B.base u) E ∧ Fixed (B.side s) L ∧ Round B s r u A C D E L :=
  ⟨fun _ => 0,fun _ => 0,fun _ => 0,fun _ => 0,fun _ => 0,fun _ _ => rfl,
    fun _ _ => rfl,fun _ _ => rfl,fun _ _ => rfl,fun _ _ => rfl,
    recross B s r u _ _ _ _ _ (fun _ _ => rfl) (fun _ _ => rfl) (fun _ _ => rfl)
      (fun _ _ => rfl) (fun _ _ => rfl)⟩

/-- The previously checked nonconstant rows now trace the exterior,
low foot, interior, high foot and exterior. -/
theorem moving (t : Fin 2) :
    Round (exampleBox t) false false true (col 3) (col 2) (col 5) (col 3) lastCol := by
  obtain ⟨a,b,c,d,e,_⟩ := Junction.witness
  exact recross _ _ _ _ _ _ _ _ _ a b c d e

end Cross
#print axioms Cross.back
#print axioms Cross.covers
#print axioms Cross.diagonals
#print axioms Cross.fixedHalf
#print axioms Cross.square
#print axioms Cross.recross
#print axioms Cross.nonemptyRows
#print axioms Cross.moving
