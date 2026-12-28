import Obelisk
import UnifiedDots
import ObeliskV6.Forms.HarmonicResponse
open ObeliskV6.Forms.Traceless
open ObeliskV6.Forms.Traceless.Traceless
open ObeliskV6.Forms.SharedPort
open ObeliskV6.Forms.HarmonicResponse
open ObeliskV6.Forms.PortCrossRatio
namespace Incidence
def spoke (i : Rat) : Traceless := ⟨1, -2*i, 0⟩
theorem incident (i j : Rat) (h : i ≠ j) :
    SharesOne (spoke i) (spoke j) := by
  apply (shares_one_iff _ _ (by simp [Exterior, spoke, sq]; decide)).mpr
  constructor
  · intro eq
    have e := congrArg Traceless.b eq
    simp only [comm, spoke, Traceless.zero] at e
    grind
  · simp [comm, spoke, sq]
theorem from_triangle (i j : Rat) :
    respond (i,1) (j,1) (1,0) = ((i+j)/2,1) := by
  simp [respond, portElt, app]
theorem flip (i j : Rat) (h : i ≠ j) :
    (spoke ((i+j)/2)).app i 1 = (-j,-1) ∧
    (spoke ((i+j)/2)).fixPoly i 1 ≠ 0 := by
  simp only [spoke, app, fixPoly, Prod.mk.injEq]
  grind
def r (i x : Rat) := 2*i-x
theorem single_tail (i j x : Rat) :
    r i (r ((i+j)/2) (r ((i+j)/2) x)) = r i x ∧
    r ((i+j)/2) (r i (r ((i+j)/2) x)) = r j x := by
  unfold r
  grind
theorem forced_order {Y : Type} (v : (Rat → Rat) → Y) (i j : Rat)
    (sep : v (r i) ≠ v (r j))
    (tail : ∀ f g, v f = v g →
      v (f ∘ r ((i+j)/2)) = v (g ∘ r ((i+j)/2))) :
    v (r i ∘ r ((i+j)/2)) ≠ v (r ((i+j)/2) ∘ r i) := by
  intro e
  have left : (r i ∘ r ((i+j)/2)) ∘ r ((i+j)/2) = r i :=
    funext fun x => (single_tail i j x).1
  have right : (r ((i+j)/2) ∘ r i) ∘ r ((i+j)/2) = r j :=
    funext fun x => (single_tail i j x).2
  apply sep
  have w := tail _ _ e
  rwa [left,right] at w
theorem return_forces {X : Type} [DecidableEq X] (v : X → X → Nat) (l c r : X)
    (lc : v l c = 1) (rc : v r c = 1) (P : X → X)
    (factor : v l c * v r c = (if P l = r then 1 else 0))
    (diff : l ≠ r) : P l ≠ l := by
  grind
end Incidence
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Incidence.incident
#print axioms Incidence.from_triangle
#print axioms Incidence.flip
#print axioms Incidence.single_tail
#print axioms Incidence.forced_order
#print axioms Incidence.return_forces

namespace Crossing
open Obelisk.Readings.PortRecovery (Rec square square_law shear)
structure Interface (V : Type) where
  z : V
  add : V → V → V
  X : V → V
  B : V → V → Bool
  sym : ∀ a b, B a b = B b a
  alt : ∀ a, B a a = false
  plus : ∀ a b c, B a (add b c) = (B a b ^^ B a c)
  bz : ∀ a, B a z = false
  adj : ∀ a b, B a (X b) = B (X a) b
  lin : ∀ a b, X (add a b) = add (X a) (X b)
  xz : X z = z
  right : ∀ a, add a z = a
  cancel : ∀ a b c, add a b = add a c → b = c
  cube : ∀ a, X (X (X a)) = z
variable {V : Type} (s : Interface V)
def n (v : V) := s.X (s.X v)
def p (v : V) := s.add v (n s v)
theorem silent (a : V) : s.B a (n s a) = false := by
  unfold n
  rw [s.adj,s.alt]
theorem flip_pair (a b : V) : s.B a (n s b) = s.B b (n s a) := by
  unfold n
  rw [s.adj,s.adj b,s.sym]
theorem no_alias (a b : V) (h : s.B b (n s a) = true) : p s a ≠ a := by
  intro k
  have t := congrArg (s.B b) k
  rw [p,s.plus,h] at t
  cases e : s.B b a <;> simp [e] at t
def bits (b v : V) : Rec := (s.B b (n s v), s.B b v)
theorem quotient (b v : V) : square 1 (bits s b v) (bits s b (p s v)) := by
  rw [square_law]
  change bits s b (p s v) = shear true (bits s b v)
  simp [bits,p,n,s.lin,s.cube,s.xz,s.plus,s.bz,shear]
def block (a b : V) (i : Rec) := s.add (if i.1 then a else s.z) (if i.2 then b else s.z)
def code (a b : V) (i : Rec × Rec × Rec) :=
  s.add (block s a b i.1) (s.add (s.X (block s a b i.2.1)) (n s (block s a b i.2.2)))
theorem tail (a : V) (t u v : V) :
    s.B a (n s (s.add t (s.add (s.X u) (n s v)))) =
    s.B a (n s t) := by
  simp [n,s.lin,s.cube,s.xz,s.plus,s.bz]
theorem decode_top (a b : V) (h : s.B b (n s a) = true) (i : Rec) :
    (s.B b (n s (block s a b i)), s.B a (n s (block s a b i))) = i := by
  have g := (flip_pair s a b).trans h
  have f := silent s a
  have e := silent s b
  unfold n at *
  rcases i with ⟨i,j⟩
  cases i <;> cases j <;> simp [block,s.lin,s.plus,s.xz,s.bz,h,g,f,e]
theorem six (a b : V) (h : s.B b (n s a) = true) : Function.Injective (code s a b) := by
  rintro ⟨i,j,k⟩ ⟨u,v,w⟩ eq
  have read : ∀ x y z, (s.B b (n s (code s a b (x,y,z))),
      s.B a (n s (code s a b (x,y,z)))) = x := by
    intro x y z
    simp only [code,tail]
    exact decode_top s a b h x
  have hi := read i j k
  rw [eq,read] at hi
  subst u
  have strip : ∀ x y z t r, code s a b (x,y,z) = code s a b (x,t,r) →
      s.add (s.X (block s a b y)) (n s (block s a b z)) =
      s.add (s.X (block s a b t)) (n s (block s a b r)) := by
    intro x y z t r E
    exact s.cancel _ _ _ E
  have e := strip _ _ _ _ _ eq
  have q := congrArg s.X e
  simp only [n,s.lin,s.cube,s.right] at q
  have hj := decode_top s a b h j
  change n s (block s a b j) = n s (block s a b v) at q
  rw [q,decode_top s a b h] at hj
  subst v
  have endEq := s.cancel _ _ _ e
  have hk := decode_top s a b h k
  rw [endEq,decode_top s a b h] at hk
  rw [hk]
end Crossing
#print axioms Crossing.silent
#print axioms Crossing.flip_pair
#print axioms Crossing.no_alias
#print axioms Crossing.quotient
#print axioms Crossing.tail
#print axioms Crossing.decode_top
#print axioms Crossing.six
namespace Crossing
variable {V : Type} (s : Interface V)
theorem criterion (nd : ∀ v, (∀ x, s.B x v = false) → v = s.z) :
    (∃ a b, s.B (s.X b) (s.X a) = true) ↔ ∃ v, p s v ≠ v := by
  constructor
  · rintro ⟨a,b,h⟩
    exact ⟨a,no_alias s a b ((s.adj b (s.X a)).trans h)⟩
  · rintro ⟨a,h⟩
    apply Classical.byContradiction
    intro none
    apply h
    have e : n s a = s.z := by
      apply nd
      intro b
      rw [n,s.adj]
      cases k : s.B (s.X b) (s.X a) with
      | false => rfl
      | true => exact False.elim (none ⟨a,b,k⟩)
    rw [p,e,s.right]
theorem two_queries (a b : V) (h : s.B (s.X b) (s.X a) = true)
    (t : s.B b a = false) (v : V) :
    bits s b (s.add v a) = ((bits s b v).1 ^^ true, (bits s b v).2) ∧
    bits s b (s.add v (n s a)) = ((bits s b v).1, (bits s b v).2 ^^ true) := by
  have e := (s.adj b (s.X a)).trans h
  simp [bits,n,s.lin,s.cube,s.xz,s.plus,s.bz,t,e]
end Crossing
#print axioms Crossing.criterion
#print axioms Crossing.two_queries

namespace Twist
open ObeliskV6.Bridges.FourStates
open Obelisk.Readings.PortRecovery (square Rec)
abbrev Triple := Nat × Nat × Nat
def loop (t : Triple) := B23 (B12 t)
def twist (t : Triple) := loop (loop (loop t))
def out (x y z : Nat) := (x + 2 * ((y + z) % 2)) % 4
def formula (x y z : Nat) : Triple := (out x y z, out y z x, out z x y)
def view (t : Triple) : Rec := ((t.2.1+t.2.2)%2 == 1,t.1/2 == 1)
theorem central_action : ∀ i j k : Fin 4, twist (i.val,j.val,k.val) = formula i j k := by
  decide +kernel
theorem guarded : ∀ i j k : Fin 4,
    square 1 (view (i.val,j.val,k.val)) (view (twist (i.val,j.val,k.val))) := by
  intro i j k
  rw [Obelisk.Readings.PortRecovery.square_law,central_action]
  revert i j k
  decide +kernel
end Twist
#print axioms Twist.central_action
#print axioms Twist.guarded

namespace Twist
open ObeliskV6.Bridges.FourStates
def signature (t : Triple) : Nat × Nat :=
 ((1 + t.1 + t.2.1 + t.2.2) % 2,
 (1 + t.1/2 + t.2.1/2 + t.2.2/2 + t.2.1) % 2)
theorem conserved : ∀ i j k : Fin 4,
    let t : Triple := (i.val,j.val,k.val)
    signature (B12 t) = signature t ∧ signature (B23 t) = signature t := by
  decide +kernel
end Twist

namespace TwoSides
variable {U W : Type}
theorem survives (B : U → U → Bool) (D : W → W → Bool) (X : U → W) (Y : W → U)
    (P : U → U) (nd : ∀ x y, (∀ z, B z x = B z y) → x = y)
    (adj : ∀ x y, D (X x) y = B x (Y y))
    (ret : ∀ x y, B x (Y (X y)) = (B x y ^^ B x (P y))) :
    (∃ x y, D (X x) (X y) = true) ↔ ∃ y, P y ≠ y := by
  constructor
  · rintro ⟨x,y,h⟩
    refine ⟨y,fun eq => ?_⟩
    rw [adj,ret,eq] at h
    simp at h
  · rintro ⟨y,ne⟩
    apply Classical.byContradiction
    intro no
    apply ne
    apply nd
    intro x
    have h : D (X x) (X y) ≠ true := fun eq => no ⟨x,y,eq⟩
    rw [adj,ret] at h
    revert h
    cases B x y <;> cases B x (P y) <;> decide
end TwoSides
#print axioms Twist.conserved
#print axioms TwoSides.survives
