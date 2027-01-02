import Expose

/-! Conditional product theorem. On support, compatible replay makes
the sign observables involutions multiplicative on orthogonal joins.
Only associativity and left cancellation are needed here. -/
namespace Response.Algebra
set_option autoImplicit false
variable {V M : Type} (B : Algebra V)

theorem parallelogram (x y u v : V) :
    B.join (B.join x u) (B.join y v) = B.join (B.join x v) (B.join y u) := by
  apply B.sep
  intro z
  simp only [B.law]
  cases B.test x z <;> cases B.test y z <;> cases B.test u z <;>
    cases B.test v z <;> decide

def HasPartner := ∀ u v, B.test u v = true → ∃ x y, B.test x y = true ∧
    B.test x u = false ∧ B.test x v = false ∧ B.test y u = false ∧ B.test y v = false

variable [Mul M] (A : V → M)
def Compatible := ∀ x y, B.test x y = false → A (B.join x y) = A x * A y

theorem compatible_comm (rep : B.Compatible A) (u v : V) (h : B.test u v = false) :
    A u * A v = A v * A u := by
  have swap : B.join u v = B.join v u := by
    apply B.sep
    intro t
    rw [B.law,B.law]
    cases B.test u t <;> cases B.test v t <;> rfl
  rw [← rep u v h,swap,rep v u ((B.sym v u).trans h)]

theorem all_commute (partner : B.HasPartner) (rep : B.Compatible A)
    (assoc : ∀ a b c : M, (a*b)*c = a*(b*c))
    (cancelLeft : ∀ a b c : M, a*b = a*c → b = c) (u v : V) :
    A u * A v = A v * A u := by
  cases h : B.test u v with
  | false => exact B.compatible_comm A rep u v h
  | true =>
    obtain ⟨x,y,xy,xu,xv,yu,yv⟩ := partner u v h
    have one : B.test (B.join x u) (B.join y v) = false := by
      rw [B.law,B.second,B.second,xy,xv,B.sym u y,yu,h]; rfl
    have two : B.test (B.join x v) (B.join y u) = false := by
      rw [B.law,B.second,B.second,xy,xu,B.sym v y,yv,B.sym v u,h]; rfl
    have e := congrArg A (B.parallelogram x y u v)
    simp only [rep _ _ one, rep _ _ two, rep _ _ xu, rep _ _ yv, rep _ _ xv, rep _ _ yu] at e
    rw [assoc,assoc (A x) (A v),← assoc (A u),← assoc (A v),
        ← B.compatible_comm A rep y u yu, ← B.compatible_comm A rep y v yv,
        assoc (A y),assoc (A y)] at e
    exact cancelLeft (A y) _ _ (cancelLeft (A x) _ _ e)
end Response.Algebra

namespace PairMemory
open ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable
abbrev Two := G × G
local instance (P : G → Prop) [DecidablePred P] : Decidable (∀ x, P x) :=
  decidable_of_iff (∀ a b : Bool, P (a,b)) ⟨fun h ⟨a,b⟩ => h a b,fun h a b => h (a,b)⟩
local instance (P : G → Prop) [DecidablePred P] : Decidable (∃ x, P x) :=
  decidable_of_iff (∃ a b : Bool, P (a,b)) ⟨fun ⟨a,b,h⟩ => ⟨(a,b),h⟩,fun ⟨⟨a,b⟩,h⟩ => ⟨a,b,h⟩⟩
def pairTest (x y : Two) := xor (chiB x.1 y.1) (chiB x.2 y.2)
def pairJoin (x y : Two) := (add x.1 y.1, add x.2 y.2)
def nativeTwo : Response.Algebra Two where
  test := pairTest
  join := pairJoin
  sym := by rintro ⟨a,b⟩ ⟨c,d⟩; revert a b c d; decide +kernel
  diag := by rintro ⟨a,b⟩; revert a b; decide +kernel
  sep := by
    rintro ⟨a,b⟩ ⟨c,d⟩ k
    have l := native.sep (x:=a) (y:=c) (fun t => by
      have h := k (t,zero)
      simpa [pairTest,chiB,zero,native] using h)
    have r := native.sep (x:=b) (y:=d) (fun t => by
      have h := k (zero,t)
      simpa [pairTest,chiB,zero,native] using h)
    rw [l,r]
  law := by
    rintro ⟨a,b⟩ ⟨c,d⟩ ⟨e,f⟩
    change xor (native.test (native.join a c) e) (native.test (native.join b d) f) =
      xor (xor (native.test a e) (native.test b f)) (xor (native.test c e) (native.test d f))
    rw [native.law,native.law]
    cases native.test a e <;> cases native.test b f <;> cases native.test c e <;>
      cases native.test d f <;> decide

set_option maxHeartbeats 4000000 in
theorem two_cells : nativeTwo.HasPartner := by
  rintro ⟨a,b⟩ ⟨c,d⟩
  simp only [Prod.exists]
  revert a b c d
  decide +kernel
end PairMemory
#print axioms Response.Algebra.all_commute
#print axioms PairMemory.two_cells
