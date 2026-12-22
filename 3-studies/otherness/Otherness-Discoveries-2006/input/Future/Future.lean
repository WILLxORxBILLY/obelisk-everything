import Origin
import Span

/- Static extension and active interaction. Old expressions remain raw terms.
   No equality between physical objects is imposed from equality of readings. -/
set_option autoImplicit false
namespace Future
open Recursive Recursive.Term
variable {A : Type}

/-- Every proposed column has a symmetric hollow extension on one extra point. -/
def add (D : A → A → Bool) (d : A → Bool) : Option A → Option A → Bool
  | some i, some j => D i j
  | some i, none => d i
  | none, some j => d j
  | none, none => false

theorem extension {D : A → A → Bool} (hs : Sym D) (hz : Diag D) (d : A → Bool) :
    Sym (add D d) ∧ Diag (add D d) ∧
    (∀ x y, add D d (some x) (some y) = D x y) ∧
    (∀ x, add D d (some x) none = d x) := by
  refine ⟨?_,?_, fun _ _ => rfl, fun _ => rfl⟩
  · intro x y
    cases x <;> cases y <;> first | rfl | apply hs
  · intro x
    cases x <;> first | rfl | apply hz

def liftTerm : Term A → Term (Option A)
  | atom x => atom (some x)
  | diff s t => diff (liftTerm s) (liftTerm t)

theorem fresh (D : A → A → Bool) (d : A → Bool) (x : Term A) :
    pair (add D d) (liftTerm x) (atom none) = read d x := by
  induction x with
  | atom i => rfl
  | diff a b ha hb => rw [liftTerm,left,ha,hb]; rfl

theorem preserved (D : A → A → Bool) (d : A → Bool) (x y : Term A) :
    pair (add D d) (liftTerm x) (liftTerm y) = pair D x y := by
  induction x with
  | atom i =>
    induction y with
    | atom j => rfl
    | diff a b ha hb => rw [show liftTerm (diff a b) = diff (liftTerm a) (liftTerm b) from rfl, right, ha, hb, right]
  | diff a b ha hb => rw [liftTerm, left, ha, hb, left]

theorem linear (x : Term A) (d e : A → Bool) :
    read (fun i => xor (d i) (e i)) x = xor (read d x) (read e x) := by
  induction x with
  | atom i => rfl
  | diff a b ha hb =>
    simp only [Recursive.read, ha, hb]
    cases read d a <;> cases read e a <;> cases read d b <;> cases read e b <;> rfl

theorem zero (x : Term A) : read (fun _ => false) x = false := by
  induction x with
  | atom a => rfl
  | diff a b ha hb => simp [Recursive.read,ha,hb]

def bit [DecidableEq A] (i j : A) := decide (j = i)

/-- Two raw terms agree under all possible new probes iff every old
letter has the same parity in both terms. -/
theorem parity [DecidableEq A] (all : List A) (covers : ∀ i, i ∈ all) (x y : Term A) :
    (∀ d, read d x = read d y) ↔ (∀ i, read (bit i) x = read (bit i) y) := by
  refine ⟨fun h i => h (bit i), ?_⟩
  intro h
  have gen (s : List A) (d : A → Bool) (on : ∀ i, d i = true → i ∈ s) :
      read d x = read d y := by
    induction s generalizing d with
    | nil =>
      have dz : d = fun _ => false := by
        funext i
        exact Bool.eq_false_iff.mpr (fun e => List.not_mem_nil (on i e))
      rw [dz,zero,zero]
    | cons i s ih =>
      let e := fun j => if j = i then false else d j
      have he : read e x = read e y := by
        apply ih
        intro j hj
        by_cases eq : j = i
        · simp [e,eq] at hj
        · have dj : d j = true := by simpa [e,eq] using hj
          exact (List.mem_cons.mp (on j dj)).resolve_left eq
      cases hi : d i with
      | false =>
        have de : d = e := by
          funext j
          by_cases eq : j = i <;> simp [e,eq,hi]
        rw [de,he]
      | true =>
        have de : d = fun j => xor (bit i j) (e j) := by
          funext j
          by_cases eq : j = i <;> simp [e,bit,eq,hi]
        rw [de,linear,linear,h,he]
  exact fun d => gen all d (fun i _ => covers i)

/-- In particular the number of nested old comparisons is unrestricted. -/
def neq (x y : Fin 3) := decide (x ≠ y)
def c : Term (Fin 3) := atom 2
def ab : Term (Fin 3) := diff (atom 0) (atom 1)
def extra : Fin 3 → Bool := fun _ => true

theorem triangle :
    Sym neq ∧ Diag neq ∧
    (∀ t, pair neq c t = pair neq ab t) ∧
    pair (add neq extra) (liftTerm c) (atom none) = true ∧
    pair (add neq extra) (liftTerm ab) (atom none) = false := by
  refine ⟨?_,?_,(complete _ _).mp ?_,rfl,rfl⟩
  · unfold Sym; decide
  · unfold Diag; decide
  · unfold Same; decide

/-- No Boolean postprocessing, even of the entire old answer function. -/
theorem noDecoder :
    ¬ ∃ f : (Term (Fin 3) → Bool) → Bool,
       ∀ x, f (pair neq x) = pair (add neq extra) (liftTerm x) (atom none) := by
  rintro ⟨f,h⟩
  have e : pair neq c = pair neq ab := funext triangle.2.2.1
  have bad := (h c).symm.trans ((congrArg f e).trans (h ab))
  exact Bool.noConfusion bad

/- The stronger alphabet-free version of the interaction argument. -/
variable {W : Type} (B : Response.Algebra W)

theorem oneExchange {x y k : W} (ne : x ≠ y) (blind : B.test x k = B.test y k)
    (active : B.Active k) :
    ∃ d, B.IsAuto (B.flipAt d) ∧ (∀ u, B.flipAt d (B.flipAt d u) = u) ∧
      B.test (B.flipAt d x) k ≠ B.test (B.flipAt d y) k := by
  have ha : B.Active (B.join x y) := by
    apply Classical.byContradiction
    intro h
    apply ne
    apply B.sep
    intro u
    apply Classical.byContradiction
    intro bad
    exact h ⟨u,by rw [B.law]; exact (xor_iff _ _).mpr bad⟩
  obtain ⟨u,hu⟩ := ha
  obtain ⟨v,hv⟩ := active
  obtain ⟨d,_,hit,dk⟩ := B.common (P := fun _ => True) (fun _ _ _ _ => trivial)
    (x := B.join x y) (y := k) ⟨u,trivial,hu⟩ ⟨v,trivial,hv⟩
  refine ⟨d,B.flip_auto d,B.twice d,?_⟩
  have kd := (B.sym d k).trans dk
  have e : B.test (B.flipAt d (B.join x y)) k = true := by
    simp only [Response.Algebra.flipAt,hit,ite_true,B.law,blind,kd]
    cases B.test y k <;> rfl
  rw [B.respects (B.flip_auto d), B.law] at e
  exact (xor_iff _ _).mp e

theorem completeAfterExchange {k : W} (active : B.Active k) (x y : W) :
    x = y ↔ B.test x k = B.test y k ∧
        ∀ d, B.test (B.flipAt d x) k = B.test (B.flipAt d y) k := by
  constructor
  · rintro rfl
    exact ⟨rfl, fun _ => rfl⟩
  · rintro ⟨h,all⟩
    apply Classical.byContradiction
    intro ne
    obtain ⟨d,_,_,sep⟩ := oneExchange B ne h active
    exact sep (all d)

/-- Only swap labels C and D. In this example none denotes D. -/
abbrev Four := Option (Fin 3)
def table : Four → Four → Bool := add neq extra

def swapCD : Four → Four
  | none => some 2
  | some i => if i = 2 then none else some i

def swap : Term Four → Term Four
  | atom i => atom (swapCD i)
  | diff s t => diff (swap s) (swap t)

theorem fourFacts :
    (∀ i j : Four, table i j = decide (i ≠ j)) ∧
    (∀ i, swapCD (swapCD i) = i) ∧
    (∀ i j, table (swapCD i) (swapCD j) = table i j) := by
  have opt (P : Four → Prop) : (∀ i, P i) ↔ P none ∧ (∀ i : Fin 3, P (some i)) := by
    constructor
    · exact fun h => ⟨h none, fun i => h (some i)⟩
    · rintro ⟨h,g⟩ (_|i)
      · exact h
      · exact g i
  simp only [opt]
  decide

theorem undo (x : Term Four) : swap (swap x) = x := by
  induction x with
  | atom i => rw [swap,swap,fourFacts.2.1]
  | diff a b ha hb => rw [swap,swap,ha,hb]

theorem automorphism (x y : Term Four) :
    pair table (swap x) (swap y) = pair table x y := by
  induction x with
  | atom i =>
    induction y with
    | atom j => exact fourFacts.2.2 i j
    | diff a b ha hb =>
      rw [show swap (diff a b) = diff (swap a) (swap b) from rfl,right,ha,hb,right]
  | diff a b ha hb => rw [swap,left,ha,hb,left]

/-- Same fourth label throughout. The apparatus holds C fixed. -/
theorem fixed :
    (∀ t, pair table (liftTerm c) (liftTerm t) = pair table (liftTerm ab) (liftTerm t)) ∧
    pair table (swap (liftTerm c)) (liftTerm c) = true ∧
    pair table (swap (liftTerm ab)) (liftTerm c) = false := by
  refine ⟨?_,rfl,rfl⟩
  intro t
  unfold table
  rw [preserved,preserved,triangle.2.2.1]

/-- If a raw three-slot input is retained, the same original comparison
on two slots need not factor through the aggregate profile. -/
theorem slots {D : A → A → Bool} (hz : Diag D) {a b : A} (edge : D a b = true) :
    (∀ t, pair D (diff (diff (atom a) (atom a)) (atom a)) t =
          pair D (diff (diff (atom a) (atom b)) (atom b)) t) ∧
    D a a ≠ D a b := by
  constructor
  · intro t
    simp only [left]
    cases pair D (atom a) t <;> cases pair D (atom b) t <;> rfl
  · rw [hz,edge]
    decide


end Future

#print axioms Future.extension
#print axioms Future.fresh
#print axioms Future.preserved
#print axioms Future.linear
#print axioms Future.zero
#print axioms Future.parity
#print axioms Future.triangle
#print axioms Future.noDecoder
#print axioms Future.oneExchange
#print axioms Future.completeAfterExchange

#print axioms Future.fourFacts
#print axioms Future.undo
#print axioms Future.automorphism
#print axioms Future.fixed
#print axioms Future.slots
