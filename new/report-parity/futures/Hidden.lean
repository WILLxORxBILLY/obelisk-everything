import Cross

/-!
Toggle the sign of active products with one specified output gap.
Order survives. Starting at a table with no crossing error, the set of
labels at which the change can be seen is exactly the neighbourhood of
that gap.
-/
set_option autoImplicit false
namespace Hidden
open Turns Cross

def change (c : Table) (r g h : G) := c g h ^^ decide (T h g = r)

theorem order {c : Table} (o : Order c) (r : G) : Order (change c r) := by
  intro x y active
  unfold change
  rw [(join x y active).2.2.1]
  exact (show ∀ a b s : Bool, (a ^^ b) = true → (a ^^ s ^^ (b ^^ s)) = true by
    decide) _ _ _ (o x y active)

private def gate (b value : Bool) := if b then value else false
private def mark (r g h : G) := decide (T h g = r)

private theorem expand (c : Table) (a x y : G) (xy : B x y = true) :
    error c a x y =
      ((c x y ^^ gate (B (T y x) a) (c (T y x) a)) ^^
      (gate (B x a) (c x a) ^^ (gate (B y a) (c y a) ^^ c (T a x) (T a y)))) := by
  simp only [error,lhs,rhs,R,offset,together,xy,gate,↓reduceIte,Bool.false_xor]

private theorem inactive (c : Table) (a x y : G) (xy : B x y = false) :
    error c a x y = false := by
  simp [error,lhs,rhs,R,offset,together,xy,(move x y).mpr xy]

private theorem gate_xor (b u v : Bool) : gate b (u ^^ v) = (gate b u ^^ gate b v) := by
  cases b <;> rfl

private theorem linear (c : Table) (r a x y : G) (xy : B x y = true) :
    error (change c r) a x y = (error c a x y ^^ error (mark r) a x y) := by
  have shuf : ∀ u v w s : Bool, (u ^^ v ^^ (w ^^ s)) = (u ^^ w ^^ (v ^^ s)) := by decide
  simp only [expand _ a x y xy,change,mark,gate_xor]
  rw [shuf (c x y),shuf (gate (B y a) (c y a)),shuf (gate (B x a) (c x a)),shuf]

/-- When the first product is active, the edit contributes up to three
terms. The other two appearances of the final label cancel. -/
theorem delta {c : Table} (h : ∀ a x y, error c a x y = false)
    (r a x y : G) (xy : B x y = true) :
    error (change c r) a x y =
      ((B (T y x) a && decide (T y x = r)) ^^
        ((B x a && decide (T a x = r)) ^^ (B y a && decide (T a y = r)))) := by
  have gated : ∀ b u : Bool, gate b u = (b && u) := by decide
  rw [linear c r a x y xy,h,Bool.false_xor,expand _ _ _ _ xy]
  unfold mark
  simp only [unsigned,gated]
  cases e : B (T y x) a
  · rw [(move _ _).mpr e]
    exact (show ∀ i j k : Bool, (i ^^ (false && i) ^^ (j ^^ (k ^^ i))) =
      ((false && i) ^^ (j ^^ k)) by decide) _ _ _
  · exact (show ∀ i j k m : Bool, (i ^^ (true && m) ^^ (j ^^ (k ^^ m))) =
      ((true && i) ^^ (j ^^ k)) by decide) _ _ _ _

private theorem adjacent {x y : G} (active : B x y = true) : B (T y x) x = true := by
  rw [Conjugacy.incidence_change x y x active,self,Bool.false_xor,b_sym y x,active]

/-- No new error has a label silent to r. Conversely every neighbour z
has a witness. Choose a incident to r and silent to z. Then x = T a r
and y = x + z make only the middle term of delta true. -/
theorem support {c : Table} (h : ∀ a x y, error c a x y = false) (r z : G) :
    (∃ a x y, label a x y = z ∧ error (change c r) a x y = true) ↔ B z r = true := by
  constructor
  · rintro ⟨a,x,y,rfl,err⟩
    cases xy : B x y with
    | false =>
      rw [inactive _ a x y xy] at err
      contradiction
    | true =>
      rw [delta h r a x y xy] at err
      have hit : ∀ u v w : Bool, (u ^^ (v ^^ w)) = true → u = true ∨ v = true ∨ w = true :=
        by decide
      unfold label
      rcases hit _ _ _ err with p | q | u
      · simp only [Bool.and_eq_true,decide_eq_true_eq] at p
        rw [← p.2]
        exact adjacent p.1
      · simp only [Bool.and_eq_true,decide_eq_true_eq] at q
        rw [← q.2,together]
        exact adjacent xy
      · simp only [Bool.and_eq_true,decide_eq_true_eq] at u
        rw [← u.2,together,peer]
        exact xy
  · intro zr
    have ne : r ≠ z := by
      intro eq
      rw [eq,self] at zr
      contradiction
    obtain ⟨a,ra,za⟩ := separate r z ne
    let x := T a r
    have xa : B x a = true := (peer r a).trans ra
    have back : T a x = r := invol r a
    have fixed_z := (move z a).mpr za
    have xz : B x z = true := by
      have eq := together a r z
      rw [fixed_z] at eq
      exact eq.trans ((b_sym r z).trans zr)
    let y := plus x z
    have xy : B x y = true := (join x z xz).1
    have product : T y x = z := (join x z xz).2.1
    have ya : B y a = true := by
      have eq := Conjugacy.incidence_change x y a xy
      rw [product,za,xa] at eq
      exact (show ∀ b : Bool, false = (true ^^ b) → b = true by decide) _ eq
    have different : T a y ≠ r := by
      intro eq
      have same : y = x := (invol y a).symm.trans (congrArg (T a) eq)
      rw [same,self] at xy
      contradiction
    refine ⟨a,x,y,?_,?_⟩
    · rw [label,product,fixed_z]
    · rw [delta h r a x y xy,product,za,xa,ya,back]
      simp [different]

#print axioms order
#print axioms delta
#print axioms support
end Hidden
