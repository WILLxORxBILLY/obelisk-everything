import Std

namespace Contact35

/- S contains every local register, including any inverse stack and sign.
   A is an offered action. N parametrizes a coupled external outcome per
   step. O is the complete exposed response, including accepted/refused.
   A refusal may update the register. No fairness or probability law. -/
abbrev Machine (S A N O : Type) := S → A → N → O × S

variable {S T A N O V : Type}

inductive Plan (A O V : Type) where
  | stop (answer : V)
  | offer (action : A) (next : O → Plan A O V)

-- This interpreter is a mathematical transcription of arbitrary finite
-- decision trees. It does not add recursion or scheduling to .obl.
def observe (f : Machine S A N O) (n : Nat → N) (s : S) :
    Plan A O V → List (A × O) × V
  | .stop v => ([], v)
  | .offer a k =>
    let step := f s a (n 0)
    let tail := observe f (fun i => n (i+1)) step.2 (k step.1)
    ((a,step.1) :: tail.1, tail.2)

def Coupled (f : Machine S A N O) (g : Machine T A N O)
    (R : S → T → Prop) : Prop :=
  ∀ s t, R s t → ∀ a n,
    (f s a n).1 = (g t a n).1 ∧ R (f s a n).2 (g t a n).2

-- A coupler is a sufficient certificate for every adaptive observation.
theorem adaptive {f : Machine S A N O} {g : Machine T A N O}
    {R : S → T → Prop} (h : Coupled f g R)
    (p : Plan A O V) (n : Nat → N) (s : S) (t : T) (r : R s t) :
    observe f n s p = observe g n t p := by
  induction p generalizing n s t with
  | stop v => rfl
  | offer a k ih =>
    obtain ⟨o,r'⟩ := h s t r a (n 0)
    simp only [observe, o, ih _ (fun i => n (i+1)) _ _ r']

-- Resolve both the commands and the coupling inputs on an open-loop path.
def replies (f : Machine S A N O) (s : S) : List (A × N) → List O
  | [] => []
  | (a,n)::w => (f s a n).1 :: replies f (f s a n).2 w

def Same (f : Machine S A N O) (g : Machine T A N O) (s : S) (t : T) : Prop :=
  ∀ w, replies f s w = replies g t w

theorem futures {f : Machine S A N O} {g : Machine T A N O}
    {R : S → T → Prop} (h : Coupled f g R)
    (s : S) (t : T) (r : R s t) : Same f g s t := by
  intro w
  induction w generalizing s t with
  | nil => rfl
  | cons z w ih =>
    obtain ⟨a,n⟩ := z
    obtain ⟨o,r'⟩ := h s t r a n
    simp only [replies, o, ih _ _ r']

theorem closed (f : Machine S A N O) (g : Machine T A N O) :
    Coupled f g (Same f g) := by
  intro s t h a n
  constructor
  · exact (List.cons.inj (h [(a,n)])).1
  · intro w
    exact (List.cons.inj (h ((a,n)::w))).2

theorem exact (f : Machine S A N O) (g : Machine T A N O) (s : S) (t : T) :
    Same f g s t ↔ ∃ R, Coupled f g R ∧ R s t := by
  constructor
  · exact fun h => ⟨Same f g, closed f g, h⟩
  · rintro ⟨_,h,r⟩
    exact futures h _ _ r

-- One resident contacted, two readers.
def shared (f : Machine S A N O) : Machine S A N (O × O) :=
  fun s a n =>
    let u := f s a n
    ((u.1,u.1),u.2)

-- Two independently updated residents. Same exposed command and
-- realizable coupled outcomes at both contacts. Each returns its own reply.
def copied (f : Machine S A N O) : Machine (S × S) A N (O × O) :=
  fun st a n =>
    let u := f st.1 a n
    let v := f st.2 a n
    ((u.1,v.1),(u.2,v.2))

def Diagonal (s : S) (st : S × S) := st = (s,s)

theorem sync (f : Machine S A N O) :
    Coupled (shared f) (copied f) Diagonal := by
  intro s t r a n
  cases r
  exact ⟨rfl, rfl⟩

theorem noDetector (f : Machine S A N O) (s : S) (n : Nat → N)
    (p : Plan A (O × O) V) (test : List (A × O × O) × V → Bool) :
    ¬ (test (observe (shared f) n s p) = true ∧
       test (observe (copied f) n (s,s) p) = false) := by
  rw [adaptive (sync f) p n s (s,s) rfl]
  simp

-- Even a reversible local action has a reversible two-copy lift.
theorem inverse (f : Machine S A N O) (a back : A) (n m : N)
    (h : ∀ s, (f (f s a n).2 back m).2 = s) (st : S × S) :
    (copied f (copied f st a n).2 back m).2 = st := by
  simp [copied, h]

#print axioms adaptive
#print axioms futures
#print axioms closed
#print axioms exact
#print axioms sync
#print axioms noDetector
#print axioms inverse

/- F18 geometric identity in characteristic two. Only right additivity,
   symmetry and self-silence of comparison B are needed for the cut.
   "turn" and "view" below are abbreviations, not new operations. -/
structure Comparison (S : Type) where
  add : S → S → S
  B : S → S → Bool
  silent : ∀ x, B x x = false
  symm : ∀ x y, B x y = B y x
  linear : ∀ p x y, B p (add x y) = (B p x ^^ B p y)

namespace Comparison
variable (c : Comparison S)

def turn (a x : S) := if c.B a x then c.add x a else x
def view (a x : S) (b : Bool) := if b then c.turn a x else x

theorem cross (a x : S) : c.B x (c.turn a x) = c.B a x := by
  cases h : c.B a x <;> simp [turn,h,c.linear,c.silent,c.symm x a]

theorem twoViews (a x : S) (i j : Bool) :
    c.B (c.view a x i) (c.view a x j) = (c.B a x && (i ^^ j)) := by
  cases i <;> cases j <;>
    simp [view,c.silent,c.cross,c.symm (c.turn a x) x]

theorem cut (a x : S) (hit : c.B a x = true) (i j : Bool) :
    c.B (c.view a x i) (c.view a x j) = true ↔ i ≠ j := by
  rw [c.twoViews,hit]
  cases i <;> cases j <;> decide

theorem restore (twice : ∀ x a, c.add (c.add x a) a = x) (a x : S) :
    c.turn a (c.turn a x) = x := by
  cases h : c.B a x <;> simp [turn,h,c.linear,c.silent,twice]

end Comparison

/- Arbitrary graph of cross-comparisons between equal starting grades.
   Reach grants flow of equality in either direction along observed edges. -/
variable {I : Type}
inductive Reach (E : I → I → Prop) : I → I → Prop
  | stay (x) : Reach E x x
  | step {x y z} : Reach E x y → (E y z ∨ E z y) → Reach E x z

def uniform (b : I → Bool) := ∀ i j, b i = b j

theorem propagate {E : I → I → Prop} {i j : I} (h : Reach E i j)
    {b : I → Bool} (eq : ∀ u v, E u v → b u = b v) : b i = b j := by
  induction h with
  | stay => rfl
  | step _ he ih =>
    rcases he with f|g
    · exact ih.trans (eq _ _ f)
    · exact ih.trans (eq _ _ g).symm

theorem connected (E : I → I → Prop) :
    (∀ i j, Reach E i j) ↔
    (∀ b : I → Bool, (∀ u v, E u v → b u = b v) → uniform b) := by
  constructor
  · exact fun h _ eq i j => propagate (h i j) eq
  · classical
    intro h i j
    let b := fun t => decide (Reach E i t)
    have eq : ∀ u v, E u v → b u = b v := by
      intro u v e
      have iff : Reach E i u ↔ Reach E i v :=
        ⟨fun r => .step r (.inl e), fun r => .step r (.inr e)⟩
      simp [b, iff]
    have eh := h b eq i j
    exact of_decide_eq_true (eh.symm.trans (decide_eq_true (Reach.stay i)))

-- Effective contact is assumed. All cuts silent iff advancement is uniform,
-- exactly when the tested graph connects the exposed residents.
theorem exactGraph (c : Comparison S) (a x : S) (hit : c.B a x = true)
    (E : I → I → Prop) :
    (∀ i j, Reach E i j) ↔
    (∀ b : I → Bool, (∀ u v, E u v →
      c.B (c.view a x (b u)) (c.view a x (b v)) = false) → uniform b) := by
  have eq (i j : Bool) :
      (c.B (c.view a x i) (c.view a x j) = false) ↔ (i = j) := by
    rw [c.twoViews,hit]
    cases i <;> cases j <;> decide
  simp only [eq, connected E]

#print axioms Comparison.cross
#print axioms Comparison.twoViews
#print axioms Comparison.cut
#print axioms Comparison.restore
#print axioms propagate
#print axioms connected
#print axioms exactGraph
end Contact35

namespace Contact35
variable {I : Type}

-- Collapsing each test edge can destroy at most one independent label.
theorem labels (es : List (I × I)) :
    ∃ (f : I → I) (lost : List I), lost.length = es.length ∧
      (∀ i, i ∉ lost → f i = i) ∧ ∀ i j, (i,j) ∈ es → f i = f j := by
  classical
  induction es with
  | nil => exact ⟨id,[], rfl, fun _ _ => rfl, by simp⟩
  | cons e es ih =>
    obtain ⟨u,v⟩ := e
    obtain ⟨f,l,h,fixed,eq⟩ := ih
    let q := fun i => if i = f u then f v else i
    refine ⟨fun i => q (f i), f u :: l, by simp [h], ?_, ?_⟩
    · intro i hi
      simp only [List.mem_cons, not_or] at hi
      simp [fixed i hi.2,q,hi.1]
    · intro i j he
      rcases List.mem_cons.mp he with p|t
      · cases p
        simp [q]
      · exact congrArg q (eq _ _ t)

theorem lower (sites : List I) (distinct : sites.Nodup) (es : List (I × I))
    (cert : ∀ b : I → Bool, (∀ i j, (i,j) ∈ es → b i = b j) → uniform b) :
    sites.length ≤ es.length + 1 := by
  classical
  obtain ⟨f,l,len,fixed,eq⟩ := labels es
  cases sites with
  | nil => simp
  | cons s sites =>
    have sub : s::sites ⊆ f s :: l := by
      intro i _
      by_cases hi : i ∈ l
      · exact List.mem_cons.mpr (.inr hi)
      · let b := fun j => decide (f j = f s)
        have ok : ∀ i j, (i,j) ∈ es → b i = b j :=
          fun i j e => by simp [b,eq i j e]
        have key : f i = f s := of_decide_eq_true ((cert b ok i s).trans (by simp [b]))
        exact List.mem_cons.mpr (.inl ((fixed i hi).symm.trans key))
    simpa only [List.length_cons,len] using distinct.length_le_of_subset sub

-- An adaptive tester has a determinate all-silent path.
abbrev Test (I : Type) := Plan (I × I) Bool Bool
def silent : Test I → List (I × I)
  | .stop _ => []
  | .offer e k => e :: silent (k false)

def inspect (b : I → Bool) : Test I → Bool
  | .stop r => r
  | .offer (u,v) k => inspect b (k (b u ^^ b v))

theorem samePath (p : Test I) (b : I → Bool)
    (h : ∀ i j, (i,j) ∈ silent p → b i = b j) :
    inspect b p = inspect (fun _ => false) p := by
  induction p with
  | stop => rfl
  | offer e k ih =>
    obtain ⟨u,v⟩ := e
    simp only [silent] at h
    have h' := h u v List.mem_cons_self
    simp only [inspect, h', Bool.xor_self]
    exact ih false (fun i j e => h i j (List.mem_cons_of_mem _ e))

theorem adaptiveLower (sites : List I) (distinct : sites.Nodup) (p : Test I)
    (correct : ∀ b, inspect b p = true ↔ uniform b) :
    sites.length ≤ (silent p).length + 1 := by
  apply lower sites distinct
  intro b h
  apply (correct b).mp
  rw [samePath p b h]
  exact (correct _).mpr (fun _ _ => rfl)

def star (s : I) : List I → Test I
  | [] => .stop true
  | i :: xs => .offer (s,i) (fun v => if v then .stop false else star s xs)

theorem starCheck (s : I) (b : I → Bool) (xs : List I) :
    inspect b (star s xs) = true ↔ ∀ i ∈ xs, b s = b i := by
  induction xs with
  | nil => simp [star,inspect]
  | cons x xs ih =>
    by_cases h : b s = b x
    · simp [star,inspect,h,ih]
    · have ne : (b s ^^ b x) = true := by
        cases hs : b s <;> cases hx : b x <;> simp_all
      simp [star,inspect,ne,h]

theorem starCorrect (s : I) (xs : List I) (all : ∀ i, i ∈ s::xs) (b : I → Bool) :
    inspect b (star s xs) = true ↔ uniform b := by
  rw [starCheck]
  constructor
  · intro h
    have each (i : I) : b s = b i := by
      rcases List.mem_cons.mp (all i) with e|e
      · rw [e]
      · exact h i e
    exact fun i j => (each i).symm.trans (each j)
  · exact fun h i _ => h s i

theorem starLength (s : I) (xs : List I) :
    (silent (star s xs)).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [star,silent,ih]

#print axioms labels
#print axioms lower
#print axioms samePath
#print axioms adaptiveLower
#print axioms starCheck
#print axioms starCorrect
#print axioms starLength
end Contact35
