import Encounter

/-! Even identity transformations of equal scheduled length can leave
every comparison row. Four scheduled turns are best possible. -/
namespace Encounter.Frame
open Future
set_option autoImplicit false
variable {V : Type} (F : Encounter.Frame V)

def IdWord (w : List V) := ∀ x, run F.T w x = x
def loop (a y : V) := [y,a,F.T a y,a]

theorem closes (a y : V) : F.IdWord (F.loop a y) := by
  intro x
  change F.T a (F.T (F.T a y) (F.T a (F.T y x))) = x
  rw [F.cross x y a,F.inv,F.inv]

theorem loop_log (a y x : V) :
    F.parity x (F.loop a y) = (F.B x y && F.B y a) := by
  have h := F.defect a y x (F.right a y).reverse
  have clear : F.parity x (F.right a y ++ (F.right a y).reverse) = false := by
    unfold parity
    rw [run_append,F.undo]
  rw [clear,Bool.xor_false] at h
  exact h

theorem replays (a y x : V) (w : List V) :
    run F.T (F.loop a y ++ w) x = run F.T w x ∧
    F.parity x (F.loop a y ++ w) = ((F.B x y && F.B y a) ^^ F.parity x w) := by
  rw [run_append,F.append,F.loop_log,F.closes]
  exact ⟨rfl,rfl⟩

theorem all_rows (y : V) : ∃ w : List V, w.length = 4 ∧ F.IdWord w ∧
    ∀ x, F.parity x w = F.B x y := by
  by_cases h : ∃ a, F.B y a = true
  · obtain ⟨a,e⟩ := h
    exact ⟨F.loop a y,rfl,F.closes _ _,fun x => by rw [F.loop_log,e,Bool.and_true]⟩
  · refine ⟨F.loop y y,rfl,F.closes _ _,fun x => ?_⟩
    have e := Bool.eq_false_iff.mpr (fun hx => h ⟨x,hx⟩)
    rw [F.loop_log,F.sym x y,e]
    rfl

theorem motion (x a : V) : F.B (F.T a x) x = F.B x a := by
  rw [F.linear,F.self,F.sym a x]
  simp

/-- The additive coordinates of the bit are themselves comparison profiles.
No nondegeneracy, dimensions, or finite-word bounds are needed. -/
theorem only_rows (zero : V) (hz : ∀ x, F.B x zero = false)
    (add : V → V → V) (ha : ∀ x u v, F.B x (add u v) = (F.B x u ^^ F.B x v))
    (w : List V) : ∃ u, ∀ x, F.parity x w = F.B x u := by
  induction w with
  | nil => exact ⟨zero,fun x => (hz x).symm⟩
  | cons a w ih =>
    obtain ⟨u,e⟩ := ih
    refine ⟨add a (F.T a u),fun x => ?_⟩
    have f : F.B (F.T a x) u = F.B x (F.T a u) := by
      rw [← F.both (F.T a x) u a,F.inv]
    change (run F.logStep w (F.T a x,false ^^ F.B x a)).2 = _
    rw [F.split,e,f,ha]
    simp

theorem product (a b x : V) (eq : F.T b (F.T a x) = x) :
    F.B x a = F.B (F.T a x) b := by
  have q := F.motion (F.T a x) b
  rw [eq,F.sym,F.motion] at q
  exact q

theorem three (a b c : V) (eq : F.IdWord [a,b,c]) (x : V) :
    F.parity x [a,b,c] = false := by
  have ab (z : V) : F.T b (F.T a z) = F.T c z := by
    rw [← F.inv c (F.T b (F.T a z)),show F.T c (F.T b (F.T a z)) = z from eq z]
  have ba (z : V) : F.T a (F.T b z) = F.T c z := by
    rw [← F.inv c (F.T a (F.T b z)),← ab (F.T a (F.T b z)),F.inv,F.inv]
  have quiet : F.B a b = false := by
    have e := (ba a).trans (ab a).symm
    rw [F.fixed a a (F.self a)] at e
    have q := F.motion (F.T b a) a
    rw [e,F.self,F.motion] at q
    exact q.symm
  have q := F.motion x c
  rw [← ab,F.linear,F.motion,F.linear x b a,quiet,F.sym b x] at q
  have fixed : F.B (F.T b (F.T a x)) c = F.B x c := by
    rw [ab,F.linear,F.self]
    simp
  change (false ^^ F.B x a ^^ F.B (F.T a x) b ^^ F.B (F.T b (F.T a x)) c) = false
  rw [fixed,F.linear,quiet,← q]
  cases F.B x a <;> cases F.B x b <;> rfl

theorem shortest (w : List V) (eq : F.IdWord w) (x : V) (h : F.parity x w = true) :
    4 ≤ w.length := by
  have impossible (e : F.parity x w = false) : False := Bool.noConfusion (h.symm.trans e)
  match w with
  | [] => exact (impossible rfl).elim
  | [a] =>
    have q := F.motion x a
    rw [show F.T a x = x from eq x,F.self] at q
    apply False.elim
    apply impossible
    change (false ^^ F.B x a) = false
    rw [← q]; rfl
  | [a,b] =>
    apply False.elim
    apply impossible
    change (false ^^ F.B x a ^^ F.B (F.T a x) b) = false
    rw [F.product a b x (eq x),Bool.false_xor,Bool.xor_self]
  | [a,b,c] => exact (impossible (F.three a b c eq x)).elim
  | _::_::_::_::_ => simp

#print axioms closes
#print axioms loop_log
#print axioms replays
#print axioms all_rows
#print axioms motion
#print axioms only_rows
#print axioms product
#print axioms three
#print axioms shortest
end Encounter.Frame
