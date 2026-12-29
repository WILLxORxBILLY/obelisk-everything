import Collision
namespace Local
open Orbit Envelope Symmetry
set_option autoImplicit false
variable {I O V A : Type} [Add V] [Zero V] {f : Form V}
variable {s t : I → V}

/-- Both experiments have the same initial internal comparisons. -/
def Match (f : Form V) (s t : I → V) :=
  ∀ i j, f.B (s i) (s j) = f.B (t i) (t j)

/-- The closure of matched pairs of operands, allowing arbitrary reuse. -/
inductive Linked (s t : I → V) : V → V → Prop
  | initial (i : I) : Linked s t (s i) (t i)
  | zero : Linked s t 0 0
  | sum {p q r u} : Linked s t p q → Linked s t r u → Linked s t (p+r) (q+u)

theorem compare (h : Match f s t) {p q r u : V}
    (l : Linked s t p q) (k : Linked s t r u) : f.B p r = f.B q u := by
  induction l with
  | initial i =>
    induction k with
    | initial j => exact h i j
    | zero => rw [f.sym,f.sym (t i),empty f,empty f]
    | sum _ _ a b => rw [right f,right f,a,b]
  | zero => rw [empty f,empty f]
  | sum _ _ a b => rw [f.linear,f.linear,a,b]

inductive Term (I : Type) where
  | item : I → Term I
  | zero : Term I
  | other : Term I → Term I → Term I
  | move : Term I → Term I → Term I
  | produce : Term I → Term I → Term I

def value (f : Form V) (s : I → V) : Term I → V
  | .item i => s i
  | .zero => 0
  | .other a b => value f s a + value f s b
  | .move a b => turn f (value f s a) (value f s b)
  | .produce a b =>
      if f.B (value f s a) (value f s b) then value f s a + value f s b else 0

theorem link (h : Match f s t) (z : Term I) : Linked s t (value f s z) (value f t z) := by
  induction z with
  | item i => exact .initial i
  | zero => exact .zero
  | other _ _ a b => exact .sum a b
  | move _ _ a b =>
    rw [value,value,turn,turn,compare h b a]
    split
    · exact .sum b a
    · exact b
  | produce _ _ a b =>
    rw [value,value,compare h a b]
    split
    · exact .sum a b
    · exact .zero

/-- An unrestricted finite decision tree. The next operands may depend on
every reply so far. The output type may include the entire history. -/
inductive Test (I O : Type) where
  | done : O → Test I O
  | ask : Term I → Term I → (Bool → Test I O) → Test I O

def runTest (f : Form V) (s : I → V) : Test I O → O
  | .done o => o
  | .ask p q k => runTest f s (k (f.B (value f s p) (value f s q)))

theorem identical (h : Match f s t) (r : Test I O) : runTest f s r = runTest f t r := by
  induction r with
  | done => rfl
  | ask p q k ih =>
    rw [runTest,runTest,compare h (link h p) (link h q)]
    exact ih _

theorem exact_information (f : Form V) (s t : I → V) :
    (∀ r : Test I Bool, runTest f s r = runTest f t r) ↔ Match f s t := by
  constructor
  · intro all i j
    exact all (.ask (.item i) (.item j) .done)
  · exact identical

def triple (a b x : V) : Option Bool → V
  | none => x
  | some false => a
  | some true => b

theorem triangle {a b x : V} (ab : f.B a b = true)
    (xa : f.B x a = true) (xb : f.B x b = true) :
    Match f (triple a b x) (triple a b (a+b)) := by
  intro i j
  cases i with
  | some i =>
    cases j with
    | some j => cases i <;> cases j <;> rfl
    | none =>
      rw [f.sym,f.sym (triple a b (a+b) (some i))]
      cases i <;> simp [triple,xa,xb,f.linear,f.diag,ab,f.sym b a]
  | none =>
    cases j with
    | none => rw [f.diag,f.diag]
    | some j => cases j <;> simp [triple,xa,xb,f.linear,f.diag,ab,f.sym b a]

theorem blind {e : A → V} {l : V → Bool} {a b : V} (c : Connected f e)
    (span : Spans e) (ha : S f e a) (hb : S f e b) (ab : f.B a b = true)
    (mark : Extra f e l) :
    ∃ x, S f e x ∧ f.B x a = true ∧ f.B x b = true ∧
         l x ≠ l (a+b) ∧ ∀ r : Test (Option Bool) Bool,
           runTest f (triple a b x) r = runTest f (triple a b (a+b)) r := by
  obtain ⟨x,hx,u,v,k⟩ := Collision.opposite c span ha hb ab mark
  exact ⟨x,hx,u,v,k,identical (triangle ab u v)⟩

#print axioms compare
#print axioms link
#print axioms identical
#print axioms exact_information
#print axioms triangle
#print axioms blind
end Local
