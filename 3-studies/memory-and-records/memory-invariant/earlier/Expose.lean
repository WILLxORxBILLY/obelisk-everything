import Origin
import ObeliskV6.Bridges.RefinementTable

/-! A hidden translation of a common probe. No cardinality, coordinate
frame or time evolution is assumed in the first three results. -/
namespace Response.Algebra
set_option autoImplicit false
variable {W : Type} (B : Algebra W)

def answer (x y p d : W) := xor (B.test x p) (B.test y (B.join p d))

/-- When x ≠ y, a shift of the common probe couples the XOR readouts
for any two offsets. Translation by t is self-inverse. -/
theorem hide {x y : W} (ne : x ≠ y) (d e : W) :
    ∃ t, (∀ p, B.join (B.join p t) t = p) ∧
      ∀ p, B.answer x y p d = B.answer x y (B.join p t) e := by
  obtain ⟨a,h⟩ : ∃ a, B.test x a ≠ B.test y a := by
    apply Classical.byContradiction
    intro none
    apply ne
    apply B.sep
    intro z
    exact Classical.byContradiction (fun c => none ⟨z,c⟩)
  by_cases eq : B.test y d = B.test y e
  · refine ⟨B.join a a,fun p => B.cancel _ _,?_⟩
    intro p
    simp only [answer, B.second, eq]
    cases B.test x a <;> cases B.test y a <;> cases B.test x p <;> cases B.test y p <;> rfl
  · refine ⟨a,fun p => B.cancel _ _,?_⟩
    intro p
    simp only [answer,B.second]
    revert h eq
    cases B.test x a <;> cases B.test y a <;> cases B.test y d <;>
      cases B.test y e <;> cases B.test x p <;> cases B.test y p <;> decide

/-- Only the right probe is transformed. Both external labels are distinct. -/
def afterFlip (u x y p d : W) :=
  xor (B.test x p) (B.test y (B.flipAt u (B.join p d)))

theorem reveal {u x : W} (moved : B.test x u = true) :
    x ≠ B.flipAt u x ∧
    ∀ p d, B.afterFlip u x (B.flipAt u x) p d = B.test x d := by
  constructor
  · intro fixed
    have h := congrArg (B.test x) fixed
    change B.test x x = B.test x (B.flipAt u x) at h
    simp [flipAt,moved,B.second] at h
  · intro p d
    unfold afterFlip
    rw [(B.flip_auto u).2, B.second]
    cases B.test x p <;> cases B.test x d <;> rfl

theorem distinguish {u : W} (live : B.Active u) {d e : W} (diff : d ≠ e) :
    ∃ x, B.test x u = true ∧ B.test x d ≠ B.test x e := by
  obtain ⟨z,h⟩ : ∃ z, B.test d z ≠ B.test e z := by
    apply Classical.byContradiction
    intro none
    apply diff
    apply B.sep
    intro t
    exact Classical.byContradiction (fun c => none ⟨t,c⟩)
  have hit : B.test (B.join d e) z = true := by
    rw [B.law]
    revert h
    cases B.test d z <;> cases B.test e z <;> decide
  obtain ⟨a,ha⟩ := live
  obtain ⟨x,_,hx,hd⟩ := B.common (P := fun _ => True) (fun _ _ _ _ => trivial)
    (x := u) (y := B.join d e) ⟨a,trivial,ha⟩ ⟨z,trivial,hit⟩
  refine ⟨x,(B.sym x u).trans hx,?_⟩
  rw [B.sym x d,B.sym x e]
  rw [B.law] at hd
  revert hd
  cases B.test d x <;> cases B.test e x <;> decide

/-- Any deterministic boundary record from which every moved question’s
probe-independent answer can be recovered must separate every pair of shifts. -/
theorem memory {u : W} (live : B.Active u) {M : Type} (store : W → M)
    (read : M → W → W → Bool)
    (ok : ∀ d x, B.test x u = true → ∀ p,
       read (store d) x (B.flipAt u x) = B.afterFlip u x (B.flipAt u x) p d) :
    Function.Injective store := by
  intro d e h
  apply Classical.byContradiction
  intro diff
  obtain ⟨x,hx,r⟩ := B.distinguish live diff
  have step (v : W) := (ok v x hx x).trans ((B.reveal hx).2 x v)
  exact r (by rw [← step d, ← step e,h])
end Response.Algebra

namespace PairMemory
open ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable
local instance (P : G → Prop) [DecidablePred P] : Decidable (∀ x, P x) :=
  decidable_of_iff (∀ a b : Bool, P (a,b)) ⟨fun h ⟨a,b⟩ => h a b,fun h a b => h (a,b)⟩
def native : Response.Algebra G where
  test := chiB
  join := add
  sym := by intro a b; revert a b; decide
  diag := by intro a; revert a; decide
  sep := by intro a b; revert a b; decide
  law := by intro a b c; revert a b c; decide

theorem active : native.Active gX := ⟨gZ,rfl⟩
theorem bothBits (d p : G) :
    (native.afterFlip gX gZ gXZ p d,native.afterFlip gX gXZ gZ p d) =
    (d.2, xor d.1 d.2) := by revert d p; decide +kernel
end PairMemory
#print axioms Response.Algebra.hide
#print axioms Response.Algebra.reveal
#print axioms Response.Algebra.distinguish
#print axioms Response.Algebra.memory
#print axioms PairMemory.bothBits
