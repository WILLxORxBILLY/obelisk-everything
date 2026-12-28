import Unbounded
open Obelisk.One Forcing.Progression

namespace FixedMenu
noncomputable section
variable {P : Type} {H : Op P} {i o e : P}

def A (H : Op P) (i o : P) := s H i o
def B (H : Op P) (i o e : P) := s H e (s H i o e)
def C (H : Op P) (i e : P) := s H i e

def signature (i o x : P) : Prop × Prop := (x = o, x = i)
def run (H : Op P) (i o e : P) : List Bool → P → P
  | [], x => x
  | b :: bs, x => run H i o e bs (if b then B H i o e x else A H i o x)

variable (h : Axiom H) (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
include h io ie oe

omit io ie oe in
private theorem back (a b x y : P) : s H a b x = y ↔ x = s H a b y := by
  have l := (axiom_iff H).mp h
  exact ⟨fun eq => by rw [← eq,l.twice],fun eq => by rw [eq,l.twice]⟩

theorem three_classes (x y : P) :
    (∀ seq, run H i o e seq x = o ↔ run H i o e seq y = o) ↔
    signature i o x = signature i o y := by
  have l := (axiom_iff H).mp h
  have fi := l.anchor (of_triple io ie oe) i o io
  have fo := (l.fixed (of_triple io ie oe) i o io o).mpr (.inr rfl)
  obtain ⟨_,_,_,_,bi,bo,_⟩ := h.fourth i o e io ie oe
  have rev := back h
  constructor
  · intro eq
    refine Prod.ext (propext (eq [])) (propext ?_)
    change x = i ↔ y = i
    simpa only [run,ite_true,B,rev e (s H i o e) x o,rev e (s H i o e) y o,bo] using eq [true]
  · intro eq seq
    induction seq generalizing x y with
    | nil => exact Iff.of_eq (congrArg Prod.fst eq)
    | cons b bs ih =>
      rw [run,run]
      apply ih
      have xo : (x = o) = (y = o) := congrArg Prod.fst eq
      have xi : (x = i) = (y = i) := congrArg Prod.snd eq
      cases b
      · simp only [Bool.false_eq_true,ite_false,A,signature,
          rev i o x o,rev i o x i,rev i o y o,rev i o y i,fi,fo,xo,xi]
      · simp only [ite_true,B,signature,rev e (s H i o e) x o,rev e (s H i o e) x i,
          rev e (s H i o e) y o,rev e (s H i o e) y i,bo,bi,xo,xi]

/-- A then C takes one step along a nonrepeating orbit starting at o. -/
theorem forward :
    ∃ f : ℕ → P, Function.Injective f ∧ f 0 = o ∧
      ∀ n, f (n+1) = C H i e (A H i o (f n)) := by
  let X := {x : P // x ≠ i}
  let _ : Zero X := ⟨⟨o,io.symm⟩⟩
  let u : X := ⟨e,ie.symm⟩
  have nz : u ≠ 0 := fun t => oe (congrArg Subtype.val t.symm)
  let k := transfer_law (name i) ((axiom_iff H).mp h)
  let L := k.exchange (room nz)
  let d := L.R u 0
  have dn : d ≠ 0 := fun t => nz ((L.reflect_fixed u 0).mp t).symm
  have mid : L.mid d = u := L.mid_eq rfl
  have inj := index_injective L.generated d (k.free d dn)
  refine ⟨fun n => (N L.T n d).val,fun _ _ t => inj (Subtype.ext t),rfl,?_⟩
  intro n
  let z := N L.T n d
  have step := L.up d z
  unfold Universal.Exchange.U at step
  rw [Function.comp_apply,mid] at step
  have eq := congrArg (name i) step.symm
  change name i (some (L.T d z)) =
    name i (s (transfer (name i) H) none (some u)
      (s (transfer (name i) H) none (some 0) (some z))) at eq
  rw [transfer_s,transfer_s] at eq
  change ((L.T d)^[n+1] (0 : X)).val = C H i e (A H i o z.val)
  rw [Function.iterate_succ_apply']
  exact eq

/-- Even a record answering only the repeated C-then-A experiments
    needs infinitely many values. -/
theorem no_finite {R : Type} [Finite R] (q : P → R)
    (sound : ∀ x y, q x = q y → ∀ n : ℕ,
        ((A H i o ∘ C H i e)^[n]) x = o ↔ ((A H i o ∘ C H i e)^[n]) y = o) : False := by
  obtain ⟨f,inj,start,step⟩ := forward h io ie oe
  have eq (n : ℕ) (x : P) : ((A H i o ∘ C H i e)^[n]) x = o ↔ x = f n := by
    induction n generalizing x with
    | zero => simp [start]
    | succ n ih =>
      rw [Function.iterate_succ_apply,ih,Function.comp_apply,step]
      unfold A C
      rw [back h i o,back h i e]
  have qi : Function.Injective (q ∘ f) := by
    intro m n same
    exact inj (((eq n _).mp ((sound _ _ same n).mpr ((eq n _).mpr rfl))))
  have : Finite ℕ := Finite.of_injective _ qi
  exact not_finite ℕ
#print axioms three_classes
#print axioms forward
#print axioms no_finite
end
end FixedMenu
