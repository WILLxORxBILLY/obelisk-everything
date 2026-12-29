import ForceDictionary
open ObeliskFundamental
namespace Continuations
variable {S A V : Type} (m : Machine S A) (v : S → V)

-- Partial continuation query with the native permission bit. none marks a
-- word outside the admitted domain, never an extra response or operation.
def future (s : S) : List A → Option V
  | [] => some (v s)
  | a::w => if m.enabled s a then future (m.apply s a) w else none

def Legal (s : S) : List A → Prop
  | [] => True
  | a::w => m.enabled s a = true ∧ Legal (m.apply s a) w

def Terminal (s : S) : Prop := ∀ a, m.enabled s a = false

theorem domain (s : S) (w : List A) : (future m v s w).isSome = true ↔ Legal m s w := by
  induction w generalizing s with
  | nil => simp [future,Legal]
  | cons a w ih => cases h : m.enabled s a <;> simp [future,Legal,h,ih]

-- The empty suffix is a probe and contributes the present view.
theorem current {s t : S} (e : future m v s = future m v t) : v s = v t :=
  Option.some.inj (congrFun e [])

theorem permissions {s t : S} (e : future m v s = future m v t) (a : A) :
    m.enabled s a = m.enabled t a := by
  have h := congrFun e [a]
  cases i : m.enabled s a <;> cases j : m.enabled t a <;> simp_all [future]

theorem right {s t : S} (e : future m v s = future m v t) (a : A) :
    future m v (m.apply s a) = future m v (m.apply t a) := by
  have k := permissions m v e a
  cases i : m.enabled t a with
  | false => simpa [Machine.apply,k,i] using e
  | true =>
    funext w
    have h := congrFun e (a::w)
    simpa only [future,k,i,↓reduceIte] using h

theorem reusable_future : Reusable m (future m v) id := by
  intro s t a b e h
  change a = b at h
  subst b
  exact ⟨permissions m v e a,right m v e a⟩

theorem minimal {R L : Type} (r : S → R) (labels : A → L)
    (ok : Reusable m r labels) (observes : ∀ s t, r s = r t → v s = v t)
    {s t : S} (e : r s = r t) : future m v s = future m v t := by
  funext w
  induction w generalizing s t with
  | nil => exact congrArg some (observes s t e)
  | cons a w ih =>
    obtain ⟨k,g⟩ := ok s t a a e rfl
    simp only [future,k,ih g]

theorem terminal_iff {s t : S} (h : Terminal m t) :
    future m v s = future m v t ↔ Terminal m s ∧ v s = v t := by
  constructor
  · intro e
    exact ⟨fun a => (permissions m v e a).trans (h a),current m v e⟩
  · rintro ⟨hs,eq⟩
    funext w
    cases w with
    | nil => exact congrArg some eq
    | cons a w => simp [future,hs a,h a]

theorem prefix_query {s : S} {w : List A} (h : Legal m s w) (t : List A) :
    future m v s (w ++ t) = future m v (m.run s w) t := by
  induction w generalizing s with
  | nil => rfl
  | cons a w ih =>
    rw [Legal] at h
    rw [List.cons_append,future,h.1,ite_eq_left rfl]
    exact ih h.2

theorem loop_iff {s : S} {w : List A} (h : Legal m s w) :
    future m v (m.run s w) = future m v s ↔ ∀ t, future m v s (w ++ t) = future m v s t := by
  simp only [prefix_query m v h,funext_iff]

theorem run_append (s : S) (w t : List A) : m.run s (w ++ t) = m.run (m.run s w) t :=
  List.foldl_append

theorem legal_append (s : S) (w t : List A) :
    Legal m s (w ++ t) ↔ Legal m s w ∧ Legal m (m.run s w) t := by
  induction w generalizing s with
  | nil => simp [Legal,Machine.run]
  | cons a w ih => simp [Legal,ih,Machine.run,and_assoc]

def copies (w : List A) : Nat → List A
  | 0 => []
  | n+1 => w ++ copies w n

theorem repeatable {s : S} {w : List A} (h : Legal m s w)
    (e : future m v (m.run s w) = future m v s) (n : Nat) :
    Legal m s (copies w n) ∧ future m v (m.run s (copies w n)) = future m v s := by
  have eq (n : Nat) (t : List A) : future m v s (copies w n ++ t) = future m v s t := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [copies,List.append_assoc,(loop_iff m v h).mp e,ih]
  have g : Legal m s (copies w n) := by
    apply (domain m v _ _).mp
    have q := eq n []
    rw [List.append_nil] at q
    rw [q];rfl
  exact ⟨g,(loop_iff m v g).mpr (eq n)⟩

-- Identity throughout a path is stronger than return at its endpoint.
def holds (s : S) : List A → Prop
  | [] => True
  | a::w => m.enabled s a = true ∧ future m v (m.apply s a) = future m v s ∧
            holds (m.apply s a) w

theorem holds_iff (s : S) (w : List A) :
    holds m v s w ↔ ∀ a ∈ w, m.enabled s a = true ∧ future m v (m.apply s a) = future m v s := by
  induction w generalizing s with
  | nil => simp [holds]
  | cons a w ih =>
    rw [holds,ih,List.forall_mem_cons]
    by_cases e : future m v (m.apply s a) = future m v s
    · simp only [permissions m v e,right m v e,e,and_assoc]
    · simp [e]

-- Test an arbitrary deterministic decision that depends only upon the
-- F22 state. none means the trace ends here, and consumes no action.
variable (choice : (List A → Option V) → Option A)
def finishes (s : S) : List A → Prop
  | [] => choice (future m v s) = none
  | a::w => choice (future m v s) = some a ∧ m.enabled s a = true ∧
            finishes (m.apply s a) w

theorem unique_end {s t : S} (e : future m v s = future m v t) {u w : List A}
    (l : finishes m v choice s u) (r : finishes m v choice t w) : u = w := by
  induction u generalizing s t w with
  | nil =>
    cases w with
    | nil => rfl
    | cons a w => simp [finishes,e] at l r; simp [l] at r
  | cons a u ih =>
    cases w with
    | nil => simp [finishes,e] at l r; simp [r] at l
    | cons b w =>
      rw [finishes,e] at l
      rw [finishes] at r
      have k := Option.some.inj (l.1.symm.trans r.1)
      subst b
      exact congrArg (List.cons a) (ih (right m v e a) l.2.2 r.2.2)

theorem suffix {s : S} (u w : List A) (h : finishes m v choice s (u ++ w)) :
    finishes m v choice (m.run s u) w := by
  induction u generalizing s with
  | nil => exact h
  | cons a u ih =>
    rw [List.cons_append,finishes] at h
    exact ih h.2.2

-- No finite completed run can have repeated F22 states anywhere.
theorem no_return_then_stop (s : S) (u w z : List A)
    (done : finishes m v choice s (u ++ (w ++ z))) (nonempty : w ≠ []) :
    future m v (m.run s u) ≠ future m v (m.run s (u ++ w)) := by
  intro e
  rw [run_append] at e
  have l := suffix m v choice u (w ++ z) done
  have r := suffix m v choice w z l
  have len := congrArg List.length (unique_end m v choice e l r)
  rw [List.length_append] at len
  exact nonempty (List.length_eq_zero_iff.mp (by omega))

#print axioms domain
#print axioms current
#print axioms permissions
#print axioms right
#print axioms reusable_future
#print axioms minimal
#print axioms terminal_iff
#print axioms prefix_query
#print axioms loop_iff
#print axioms run_append
#print axioms legal_append
#print axioms repeatable
#print axioms holds_iff
#print axioms unique_end
#print axioms suffix
#print axioms no_return_then_stop
end Continuations
