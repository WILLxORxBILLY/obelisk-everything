import Survival
import Principles

/-!
Every rule is quantified over, none is installed. The emitted machine uses
a,b,p = 0,1,2 and actions turn(a),turn(b) = 0,1. No time or row label
is given to a rule. The record produced by the compiler is injective here.
-/
open ObeliskUnified Cert_Survival Preservation
namespace Plane
abbrev X := Fin 3
abbrev A := Fin 2
abbrev Rule := X → A
def u (x : X) := read_u.getD x.val 0 != 0
def d (x : X) := read_d.getD x.val 0 != 0
def action (f : Rule) (x : X) := mach_0.apply x (f x)
def Edge (f : Rule) (x y : X) := y = action f x
def seen (f : Rule) := f 1 = 0
def wire (s : List Nat) (x : X) : A := if s.getD x.val 0 = 0 then 0 else 1

theorem table :
    (∀ x y, rec_0 x = rec_0 y → x = y) ∧
    (∀ x : X, wire read_s000 x = 0 ∧
      wire read_s001 x = (if x = 2 then 1 else 0) ∧
      wire read_s100 x = (if x = 0 then 1 else 0) ∧
      wire read_s101 x = (if x = 1 then 0 else 1)) := by decide

theorem four (f : Rule) (h : seen f) :
    f = wire read_s000 ∨ f = wire read_s001 ∨ f = wire read_s100 ∨ f = wire read_s101 := by
  change f 1 = 0 at h
  have ext3 : ∀ g : Rule, f 0 = g 0 → f 1 = g 1 → f 2 = g 2 → f = g := by
    intro g a b c
    funext i
    rcases (by decide : ∀ i : X, i = 0 ∨ i = 1 ∨ i = 2) i with e|e|e
    · exact e.symm ▸ a
    · exact e.symm ▸ b
    · exact e.symm ▸ c
  have two : ∀ i : A, i = 0 ∨ i = 1 := by decide
  rcases two (f 0) with a|a <;> rcases two (f 2) with c|c
  · exact Or.inl (ext3 _ a h c)
  · exact Or.inr (Or.inl (ext3 _ a h c))
  · exact Or.inr (Or.inr (Or.inl (ext3 _ a h c)))
  · exact Or.inr (Or.inr (Or.inr (ext3 _ a h c)))

/-- Classification for any target, including nonlinear readings and tuples.
Pooling all endpoints does not disclose the empty vs nonempty suffix. -/
theorem survival {Y : Type} (f : Rule) (h : seen f) (q : X → Y) :
    Pool (Edge f) rec_0 q ↔
      q 1 = q 2 ∧ (f = wire read_s000 ∨ q 0 = q 2) := by
  rw [pool_iff]
  have cv : Covers rec_0 q := fun x y e => congrArg q (table.1 x y e)
  have eqs : (∀ x y, Edge f x y → q x = q y) ↔ ∀ x, q x = q (action f x) :=
    ⟨fun k x => k x _ rfl, fun k x y e => (k x).trans (congrArg q (Eq.symm e))⟩
  rw [eqs]
  have step : action f 1 = 2 := by unfold action; rw [show f 1 = 0 from h]; decide
  constructor
  · rintro ⟨_,k⟩
    have e := k 1
    rw [step] at e
    refine ⟨e, ?_⟩
    rcases four f h with eq|eq|eq|eq
    · exact Or.inl eq
    · subst f
      exact Or.inr ((k 2).trans (congrArg q (by decide))).symm
    · subst f
      exact Or.inr ((k 0).trans (congrArg q (by decide)))
    · subst f
      exact Or.inr ((k 0).trans (congrArg q (by decide)))
  · rintro ⟨e,k⟩
    refine ⟨cv,?_⟩
    rcases k with g|g
    · subst f
      intro x
      rcases (by decide : ∀ i : X, i = 0 ∨ i = 1 ∨ i = 2) x with rfl|rfl|rfl
      · exact congrArg q (by decide)
      · exact e.trans (congrArg q (by decide))
      · exact e.symm.trans (congrArg q (by decide))
    · have c : ∀ x, q x = q 2 := by
        intro x
        rcases (by decide : ∀ i : X, i = 0 ∨ i = 1 ∨ i = 2) x with rfl|rfl|rfl
        · exact g
        · exact e
        · rfl
      exact fun x => (c x).trans (c _).symm

theorem any_bit (f : Rule) (h : seen f) :
    (∃ q : X → Bool, (∃ x y, q x ≠ q y) ∧ Pool (Edge f) rec_0 q) ↔
    f = wire read_s000 := by
  constructor
  · rintro ⟨q,⟨x,y,ne⟩,p⟩
    obtain ⟨e,k⟩ := (survival f h q).mp p
    rcases k with hf|g
    · exact hf
    · have c : ∀ x, q x = q 2 := by
        intro i
        rcases (by decide : ∀ i : X, i = 0 ∨ i = 1 ∨ i = 2) i with rfl|rfl|rfl
        · exact g
        · exact e
        · rfl
      exact (ne ((c x).trans (c y).symm)).elim
  · intro eq
    exact ⟨u,⟨0,1,by decide⟩,(survival f h _).mpr ⟨by decide,Or.inl eq⟩⟩

def advance (f : Rule) (x : X) : Nat → X
| 0 => x
| k+1 => action f (advance f x k)

-- Additional zero profile is the zero test case of Transfer.obl. Every
-- turn fixes it. It need not be an active line. No extra selection there.
def single (f : Rule) (k : X → Nat) : Option X → Bool
| none => false
| some x => u (advance f x (k x))
def goal : Option X → Bool
| none => false
| some x => d x

theorem stopped (f : Rule) (k : X → Nat) :
    Covers (single f k) goal ↔ ∀ x, u (advance f x (k x)) = d x := by
  rw [one_bit _ _ ⟨some 0,by decide⟩ ⟨none,rfl,rfl⟩]
  exact ⟨fun h x => h (some x), fun h x => by cases x with
      | none => rfl
      | some y => exact h y⟩

theorem closed (f : Rule) (P : X → Prop)
    (h : ∀ x, P x → P (action f x)) (x : X) (hx : P x) (k : Nat) :
    P (advance f x k) := by
  induction k with
  | zero => exact hx
  | succ k ih => exact h _ ih

/-- Even granting a different finite endpoint for each case, every
successful solution must select the same actor at all three records. -/
theorem through_one (f : Rule) (h : seen f) :
    (∃ k, Covers (single f k) goal) ↔ f = wire read_s101 := by
  constructor
  · rintro ⟨k,ok⟩
    have pass := (stopped f k).mp ok
    rcases four f h with eq|eq|eq|eq
    · subst f
      have e := closed (wire read_s000) (fun x => u x = true) (by decide) 2 (by decide) (k 2)
      exact ((by decide : d 2 ≠ true) ((pass 2).symm.trans e)).elim
    · subst f
      have e := closed (wire read_s001) (fun x => x = 0) (by decide) 0 rfl (k 0)
      exact ((by decide : d 0 ≠ u 0) ((pass 0).symm.trans (congrArg u e))).elim
    · subst f
      have e := closed (wire read_s100) (fun x => u x = true) (by decide) 2 (by decide) (k 2)
      exact ((by decide : d 2 ≠ true) ((pass 2).symm.trans e)).elim
    · exact eq
  · rintro rfl
    exact ⟨fun _ => 1,(stopped _ _).mpr (by decide)⟩

theorem must_move (f : Rule) (k : X → Nat) (ok : Covers (single f k) goal) :
    k 0 ≠ 0 ∧ k 2 ≠ 0 := by
  have p := (stopped f k).mp ok
  constructor
  · intro e
    have v := p 0
    rw [e,advance] at v
    exact (by decide : u 0 ≠ d 0) v
  · intro e
    have v := p 2
    rw [e,advance] at v
    exact (by decide : u 2 ≠ d 2) v

end Plane
#print axioms Plane.table
#print axioms Plane.four
#print axioms Plane.survival
#print axioms Plane.any_bit
#print axioms Plane.stopped
#print axioms Plane.through_one
#print axioms Plane.must_move

namespace Plane
/-- Only the original a and b must be separated. Give the decoder
the full output profile and even allow it to know the common depth.
Two depths already decide the all-depth question. -/
theorem original_pair (f : Rule) (h : seen f) :
    (∀ n, advance f 0 n ≠ advance f 1 n) ↔ f = wire read_s000 := by
  constructor
  · intro k
    rcases four f h with e|e|e|e
    · exact e
    · subst f; exact (k 2 (by decide)).elim
    · subst f; exact (k 1 (by decide)).elim
    · subst f; exact (k 1 (by decide)).elim
  · rintro rfl n eq
    have a := closed (wire read_s000) (fun x => u x = false) (by decide) 0 (by decide) n
    have b := closed (wire read_s000) (fun x => u x = true) (by decide) 1 (by decide) n
    exact Bool.false_ne_true (a.symm.trans ((congrArg u eq).trans b))

theorem no_all_positive (f : Rule) (h : seen f)
    (kept : ∀ n, advance f 0 n ≠ advance f 1 n) :
    action f 0 = 0 ∧ action f 1 = 2 ∧ action f 2 = 1 := by
  rw [(original_pair f h).mp kept]
  decide
end Plane
#print axioms Plane.original_pair
#print axioms Plane.no_all_positive
