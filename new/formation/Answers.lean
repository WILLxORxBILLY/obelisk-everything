import Endpoints
import Operands
import Fibres
import Selecting
import Compound
open ObeliskUnified ObeliskBridge ObeliskDictionary Preservation
namespace Answers

-- Appending the pure F4 construction to a fixed, known list of old items.
-- none is just the extra index for the new row and column.
def extend {I : Type} (d : I → I → Bool) (a b : I) : Option I → Option I → Bool
  | some i, some j => d i j
  | none, some j => xor (d a j) (d b j)
  | some i, none => xor (d i a) (d i b)
  | none, none => false

theorem equivalent {I : Type} (a b : I) (d e : I → I → Bool) :
    extend d a b = extend e a b ↔ d = e := by
  constructor
  · intro h; funext i j
    exact congrFun (congrFun h (some i)) (some j)
  · exact fun h => h ▸ rfl

variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
local infixl:65 " +ₒ " => otherProfile
local notation "B" => pairD D
local notation "T" => turnProfile D
local notation "F" => produceProfile D

include sym diag
theorem complete {I : Type} (x : I → P n) (a b : I) (i j : Option I) :
    let y : Option I → P n := fun k => k.elim (x a +ₒ x b) x
    B (y i) (y j) = extend (fun s t => B (x s) (x t)) a b i j := by
  cases i <;> cases j
  · exact pairD_self D sym diag _
  · exact Routing.add D _ _ _
  · exact Routing.addR D _ _ _
  · rfl

theorem endpoints (u v : P n) :
    B (u +ₒ v) u = B u v ∧ B (u +ₒ v) v = B u v := by
  rw [Routing.add,Routing.add,pairD_self D sym diag,pairD_self D sym diag,
    pairD_symm D sym v u]; simp

theorem gate (u v : P n) :
    B (F u v) u = B u v ∧ B (F u v) v = B u v := by
  cases e : B u v with
  | true => rw [produceProfile,ite_eq_left e,← e]; exact endpoints D sym diag _ _
  | false =>
    simp only [produceProfile,e,Bool.false_eq_true,↓reduceIte]
    rw [pairD_symm D sym _ u,pairD_symm D sym _ v,zero_read,zero_read]
    exact ⟨rfl,rfl⟩

-- Both productive calls return old profiles. The return value
-- identifies the chosen parent if the first role can be observed.
theorem returns {u v : P n} (h : B u v = true) :
    let p := u +ₒ v
    F p u = v ∧ F p v = u ∧ B u (F p u) ≠ B u (F p v) := by
  obtain ⟨a,b⟩ := endpoints D sym diag u v
  have l : F (u +ₒ v) u = v := by
    rw [produceProfile,ite_eq_left (a.trans h),Activity.comm _ u,Activity.cancel]
  have r : F (u +ₒ v) v = u := by
    rw [produceProfile,ite_eq_left (b.trans h),Activity.comm _ v,Activity.comm u v,Activity.cancel]
  exact ⟨l,r,by rw [l,r,h,pairD_self D sym diag]; decide⟩

-- The actor separates the two original arguments exactly if it
-- compares positively with their composite.
omit sym diag in
theorem tell (u v r : P n) :
    let p := u +ₒ v
    xor (B p (T r u)) (B p (T r v)) =
      xor (xor (B p u) (B p v)) (B r p && B p r) := by
  simp only [shift,Routing.addR]
  generalize B (u +ₒ v) u = a
  generalize B (u +ₒ v) v = b
  generalize B r u = c
  generalize B r v = d
  generalize B (u +ₒ v) r = e
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> rfl

theorem one (u v r : P n) :
    xor (B (u +ₒ v) (T r u)) (B (u +ₒ v) (T r v)) = B r (u +ₒ v) := by
  obtain ⟨a,b⟩ := endpoints D sym diag u v
  rw [tell,a,b,pairD_symm D sym (u +ₒ v) r]
  cases B u v <;> cases B r (u +ₒ v) <;> rfl

-- Any pair of runs with the same hit/miss at each common call preserves
-- the old difference, in particular when each call is positive on both.
omit sym diag in
theorem same_hits (x y : P n) (w : List (P n))
    (e : ∀ s a t, w = s ++ a::t → B a (run D x s) = B a (run D y s)) :
    run D x w +ₒ run D y w = x +ₒ y := by
  induction w generalizing x y with
  | nil => rfl
  | cons a w ih =>
    have h : B a x = B a y := e [] a w rfl
    have eq := ih (T a x) (T a y) (fun s b t q => e (a::s) b t (by rw [q];rfl))
    rw [run,run,eq,turnProfile,turnProfile,h]
    cases B a y <;> simp
    funext j
    unfold otherProfile
    cases x j <;> cases y j <;> cases a j <;> rfl

theorem menu (x y : P n) (offered : P n → Prop) :
    (∀ w, (∀ a ∈ w, offered a) →
      B (x +ₒ y) (run D x w) = B (x +ₒ y) (run D y w)) ↔
      ∀ a, offered a → B a (x +ₒ y) = false := by
  constructor
  · intro m a e
    have g : B (x +ₒ y) (T a x) = B (x +ₒ y) (T a y) := m [a] (by simpa)
    rw [← one D sym diag x y a,g];simp
  · intro quiet w l
    have q := Activity.unchanged_if_quiet D (x +ₒ y) w.reverse
        (fun a e => quiet a (l a (List.mem_reverse.mp e)))
    rw [pull_read D sym,pull_read D sym,Activity.backwards,q]
    exact (endpoints D sym diag x y).1.trans (endpoints D sym diag x y).2.symm

theorem required (x y : P n) (w : List (P n))
    (ne : B (x +ₒ y) (run D x w) ≠ B (x +ₒ y) (run D y w)) :
    ∃ s a t, w = s ++ a::t ∧ B a (run D x s) ≠ B a (run D y s) := by
  apply Classical.byContradiction
  intro no
  have e := same_hits D x y w (by
    intro s a t q
    exact Classical.byContradiction (fun d => no ⟨s,a,t,q,d⟩))
  have k := pairD_self D sym diag (x +ₒ y)
  have val := Routing.addR D (run D x w) (run D y w) (x +ₒ y)
  rw [e,k] at val
  cases u : B (x +ₒ y) (run D x w) <;> cases v : B (x +ₒ y) (run D y w) <;>
    simp [u,v] at ne val

end Answers
#print axioms Answers.equivalent
#print axioms Answers.complete
#print axioms Answers.endpoints
#print axioms Answers.gate
#print axioms Answers.returns
#print axioms Answers.tell
#print axioms Answers.one
#print axioms Answers.same_hits
#print axioms Answers.menu
#print axioms Answers.required
