import Cap
import Protected

/- Count possible panels, with arbitrary reuse, directly from Can. -/
namespace Passage.Count
open ForkBeal Fintype
open scoped Classical
set_option autoImplicit false

variable {X I : Type} [Fintype X] [Fintype I] {A : Bank X} {n s : Nat}

abbrev Form (A : Bank X) := {u : Wire X // Free A u}
abbrev Outputs (A : Bank X) (s : Nat) (I : Type) := {O : I → Wire X // Can A s O}

omit [Fintype X] in
theorem split {u p : Wire X} (h : Free (adjoin A p) u) :
    ∃ a : Form A, ∃ b : Bool, u = (fun x => a.val x ^^ (b && p x)) := by
  induction h with
  | raw m =>
    rcases m with r|rfl
    · exact ⟨⟨_,.raw r⟩,false,by simp⟩
    · exact ⟨⟨_,.bit false⟩,true,by simp⟩
  | bit b => exact ⟨⟨_,.bit b⟩,false,by simp⟩
  | other _ _ ih jh =>
    obtain ⟨a,b,rfl⟩ := ih
    obtain ⟨c,d,rfl⟩ := jh
    refine ⟨⟨_,a.property.other c.property⟩,b ^^ d,?_⟩
    funext x
    have eq (i j k l t : Bool) :
        ((i ^^ (j && t)) ^^ (k ^^ (l && t))) = ((i ^^ k) ^^ ((j ^^ l) && t)) := by
      decide +kernel +revert
    exact eq ..

theorem append_bound [DecidableEq X] (p : Wire X) :
    card (Form (adjoin A p)) ≤ card (Form A) * 2 := by
  let enc : Form (adjoin A p) → Form A × Bool := fun u =>
    ((split u.property).choose,(split u.property).choose_spec.choose)
  have spec (u : Form (adjoin A p)) :
      u.val = (fun x => (enc u).1.val x ^^ ((enc u).2 && p x)) :=
    (split u.property).choose_spec.choose_spec
  have inj : Function.Injective enc := by
    intro u v h
    apply Subtype.ext
    rw [spec u,h,← spec v]
  simpa only [card_prod,card_bool] using card_le_of_injective _ inj

def inputs (V : List (Wire X)) : Bank X := fun u => u ∈ V

theorem start [DecidableEq X] (V : List (Wire X)) : card (Form (inputs V)) ≤ 2^(V.length+1) := by
  induction V with
  | nil =>
    have c {u : Wire X} (h : Free (inputs []) u) : ∃ b, u = fun _ => b := by
      induction h with
      | raw r => simp [inputs] at r
      | bit b => exact ⟨b,rfl⟩
      | other _ _ i j =>
        obtain ⟨a,rfl⟩ := i
        obtain ⟨b,rfl⟩ := j
        exact ⟨a ^^ b,rfl⟩
    let emb : Form (inputs ([] : List (Wire X))) → Bool := fun u => (c u.property).choose
    have eq (u : Form (inputs ([] : List (Wire X)))) : u.val = fun _ => emb u :=
      (c u.property).choose_spec
    have inj : Function.Injective emb := by
      intro u v e
      exact Subtype.ext ((eq u).trans ((congrArg (fun b _ => b) e).trans (eq v).symm))
    simpa using card_le_of_injective _ inj
  | cons p V ih =>
    have e : inputs (p :: V) = adjoin (inputs V) p := by
      funext u
      simp [inputs,adjoin,or_comm]
    rw [e,List.length_cons,pow_succ]
    exact (append_bound p).trans (Nat.mul_le_mul_right _ ih)

/-- n counts the constant wire as well. -/
def budget : Nat → Nat → Nat → Nat
  | n,0,w => n*w
  | n,s+1,w => n+n+budget (n+1) s w

theorem panels [DecidableEq X] [DecidableEq I] (h : card (Form A) ≤ 2^n) :
    card (Outputs A s I) ≤ 2^budget n s (card I) := by
  induction s generalizing A n with
  | zero =>
    have forward (O : Outputs A 0 I) : ∀ i, Free A (O.val i) := by
      cases O with
      | mk _ p => cases p with | done q => exact q
    let enc : Outputs A 0 I → I → Form A := fun O i => ⟨_,forward O i⟩
    have inj : Function.Injective enc := fun _ _ e =>
      Subtype.ext (funext fun i => congrArg Subtype.val (congrFun e i))
    apply (card_le_of_injective _ inj).trans
    rw [card_fun,budget,pow_mul]
    exact Nat.pow_le_pow_left h _
  | succ s ih =>
    let D (p : Form A × Form A) := Outputs (adjoin A (change p.1.val p.2.val)) s I
    let out : (Σ p, D p) → Outputs A (s+1) I := fun ⟨p,O⟩ =>
      ⟨O.val,.pay p.1.property p.2.property O.property⟩
    have surj : Function.Surjective out := by
      rintro ⟨O,g⟩
      cases g with
      | pay a b t => exact ⟨⟨(⟨_,a⟩,⟨_,b⟩),⟨_,t⟩⟩,rfl⟩
    apply (card_le_of_surjective _ surj).trans
    rw [card_sigma,budget,pow_add]
    have e (p : Form A × Form A) : card (D p) ≤ 2^budget (n+1) s (card I) := by
      apply ih
      rw [pow_succ]
      exact (append_bound _).trans (Nat.mul_le_mul_right _ h)
    apply (Finset.sum_le_card_nsmul _ _ _ (fun p _ => e p)).trans
    rw [smul_eq_mul,Finset.card_univ,card_prod,pow_add]
    exact Nat.mul_le_mul_right _ (Nat.mul_le_mul h h)

#print axioms split
#print axioms append_bound
#print axioms start
#print axioms panels
end Passage.Count
