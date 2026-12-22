import Terms

/-!
Classify ALL local Boolean aggregators for unordered expressions,
even if the aggregator is not itself a distinction. No premise
that comparing an expression with itself creates the zero profile.
-/
set_option autoImplicit false
namespace Recursive
open Term
variable {A : Type} {D : A → A → Bool}

def Lifts (D : A → A → Bool) (op : Bool → Bool → Bool)
    (B : Term A → Term A → Bool) : Prop :=
  Sym B ∧ Diag B ∧ (∀ a b, B (atom a) (atom b) = D a b) ∧
    ∀ s t u, B (diff s t) u = op (B s u) (B t u)

private theorem tables (op : Bool → Bool → Bool) (s : Sym op)
    (aa : op (op false false) (op false false) = false)
    (ab : op (op false true) (op true false) = false)
    (inter : op (op false true) (op false true) =
      op (op false false) (op true true)) :
    op = (fun _ _ => false) ∨ op = Bool.and ∨ op = xor := by
  have y := s true false
  rw [y] at ab
  have f (a b c : Bool) :
      (op false false = a) → (op false true = b) → (op true true = c) →
      op = (fun _ _ => false) ∨ op = Bool.and ∨ op = xor := by
    intro ha hb hc
    cases a <;> cases b <;> cases c <;>
      simp [ha,hb,hc,y] at aa ab inter <;>
      simp only [funext_iff, Bool.forall_bool, ha,hb,hc,y] <;> decide
  exact f _ _ _ rfl rfl rfl

/-- The two endpoints already rule out the other five symmetric tables. -/
theorem classify {a b : A} (hit : D a b = true)
    {op : Bool → Bool → Bool} {B : Term A → Term A → Bool}
    (sop : Sym op) (h : Lifts D op B) :
    op = (fun _ _ => false) ∨ op = Bool.and ∨ op = xor := by
  obtain ⟨sb,zb,old,law⟩ := h
  have dual (u v w) : B u (diff v w) = op (B u v) (B u w) := by
    rw [sb,law,sb v,sb w]
  let x := atom a
  let y := atom b
  have e : B x y = true := (old a b).trans hit
  have r : B y x = true := (sb y x).trans e
  apply tables op sop
  · have eq := zb (diff x x)
    rw [law,dual,zb] at eq
    exact eq
  · have eq := zb (diff x y)
    rw [law,dual,dual,zb,zb,e,r] at eq
    exact eq
  · have u : B (diff x x) (diff x y) = op (op false true) (op false true) := by
      rw [law,dual,zb,e]
    have v : B (diff x x) (diff x y) = op (op false false) (op true true) := by
      rw [dual,law,law,zb,e]
    exact u.symm.trans v

def first : Term A → A
  | atom a => a
  | diff s _ => first s

/-- Both remaining choices reflect each positive edge to the first leaves.
Any original bipartition then colors all expressions at arbitrary depth. -/
theorem conservative {B : Term A → Term A → Bool} {op : Bool → Bool → Bool}
    (h : Lifts D op B) (sub : ∀ p q, op p q = true → p = true)
    (s t : Term A) (edge : B s t = true) : D (first s) (first t) = true := by
  obtain ⟨sym,_,old,law⟩ := h
  induction s with
  | atom a =>
    induction t with
    | atom b => exact (old _ _).symm.trans edge
    | diff u v iu iv =>
      rw [sym,law] at edge
      exact iu ((sym _ _).trans (sub _ _ edge))
  | diff u v iu iv =>
    rw [law] at edge
    exact iu (sub _ _ edge)

/-- Genuine difference, or a bipartition pulled straight back from the input. -/
theorem fork {a b : A} (hit : D a b = true)
    {op : Bool → Bool → Bool} {B : Term A → Term A → Bool}
    (sop : Sym op) (h : Lifts D op B) :
    (op = xor ∧ B = pair D) ∨
    (∀ u v, B u v = true → D (first u) (first v) = true) := by
  rcases classify hit sop h with eq|eq|eq
  · right; apply conservative h; rw [eq]; decide
  · right; apply conservative h; rw [eq]; decide
  · obtain ⟨sym,_,old,law⟩ := h
    refine .inl ⟨eq,unique B sym old ?_⟩
    intro u v w
    rw [law,eq,xor_iff]

private def foldOp (op : Bool → Bool → Bool) (f : A → Bool) : Term A → Bool
  | atom a => f a
  | diff x y => op (foldOp op f x) (foldOp op f y)

private theorem other_two (s : Sym D) (z : Diag D)
    (op : Bool → Bool → Bool)
    (inter : ∀ a b c d, op (op a b) (op c d) = op (op a c) (op b d))
    (off : ∀ b, op false b = false) :
    ∃ B, Lifts D op B := by
  let B := fun x y : Term A => foldOp op (fun a => foldOp op (D a) y) x
  have l (x y w) : B (diff x y) w = op (B x w) (B y w) := rfl
  have r (w x y) : B w (diff x y) = op (B w x) (B w y) := by
    induction w with
    | atom a => rfl
    | diff p q ip iq =>
      rw [l,ip,iq,l,l]
      exact inter _ _ _ _
  refine ⟨B,?_,?_,fun _ _ => rfl,l⟩
  · intro x y
    induction x with
    | atom a =>
      induction y with
      | atom b => exact s a b
      | diff u v iu iv => rw [r,l,iu,iv]
    | diff u v iu iv => rw [l,r,iu,iv]
  · intro x
    induction x with
    | atom a => exact z a
    | diff u v iu iv => rw [l,r,iu,off,off]

theorem exact_tables (s : Sym D) (z : Diag D) {a b : A} (hit : D a b = true)
    (op : Bool → Bool → Bool) (sop : Sym op) :
    (∃ B, Lifts D op B) ↔ op = (fun _ _ => false) ∨ op = Bool.and ∨ op = xor := by
  constructor
  · rintro ⟨_,h⟩
    exact classify hit sop h
  · rintro (rfl|rfl|rfl)
    · exact other_two s z _ (by decide) (by decide)
    · exact other_two s z _ (by decide) (by decide)
    · exact ⟨pair D,symmetric s,alternating s z,base,left⟩

end Recursive
#print axioms Recursive.classify
#print axioms Recursive.conservative
#print axioms Recursive.fork
#print axioms Recursive.exact_tables
