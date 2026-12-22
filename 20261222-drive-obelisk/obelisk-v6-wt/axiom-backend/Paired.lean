import Matching
import Flags
import Lifts

/-!
# Recover the eight signed words as symmetries of the original pairing

There is no comparison on the names. In this action X exchanges the two
pairs and Z exchanges the members of one pair. Lifts.lean gives a different
action, retaining the two original exchanges under projection.
-/
namespace AxiomBackend.Paired
open ObeliskV6.Bridges.DistinctionGroup (Name onIs onBoth)
open ObeliskV6.Forms.HarmonicQuadruple (Word wX wZ wXZ)
open Matching (mate)

def Partners (f : Name → Name) := ∀ x, f (f x) = x ∧ f x ≠ x

def cyclic : Name → Name
  | .is => .neither
  | .neither => .isNot
  | .isNot => .both
  | .both => .is

theorem independent : Partners mate ∧
    ((∀ x, cyclic x ≠ x) ∧ cyclic (cyclic .is) ≠ .is) ∧
    ((∀ x : Name, id (id x) = x) ∧ id Name.is = Name.is) :=
  ⟨fun x => ⟨(Matching.pairing x).1,(Matching.pairing x).2.1⟩,
    ⟨by intro x; cases x <;> decide,by decide⟩,⟨fun _ => rfl,rfl⟩⟩

/-- Choosing the two named edges fixes which matching is intended. -/
theorem named (f : Name → Name) (h : Partners f) :
    (f .is = .isNot ∧ f .neither = .both) ↔ ∀ n, f n = mate n := by
  constructor
  · rintro ⟨a,b⟩ n
    have u := (h .is).1
    have v := (h .neither).1
    rw [a] at u
    rw [b] at v
    cases n
    · exact a
    · exact u
    · exact v
    · exact b
  · exact fun e => ⟨e _,e _⟩

def flag : Name → Flags.Edge
  | .is => (false,false)
  | .isNot => (false,true)
  | .neither => (true,false)
  | .both => (true,true)

def name : Flags.Edge → Name
  | (false,false) => .is
  | (false,true) => .isNot
  | (true,false) => .neither
  | (true,true) => .both

theorem nf (n : Name) : name (flag n) = n := by cases n <;> rfl
theorem fn (p : Flags.Edge) : flag (name p) = p := by obtain ⟨_|_,_|_⟩ := p <;> rfl
theorem mf (n : Name) : flag (mate n) = Flags.flip (flag n) := by cases n <;> rfl
theorem mn (p : Flags.Edge) : name (Flags.flip p) = mate (name p) := by
  obtain ⟨_|_,_|_⟩ := p <;> rfl

def perm (w : Word) (n : Name) := name (Flags.act w (flag n))
theorem product (u v : Word) (n : Name) :
    perm (u.mul v) n = perm u (perm v n) := by
  unfold perm
  rw [fn,Flags.product]

/-- The central operation is precisely the partner operation. The
    original exchanges appear as Z and its conjugate under pair exchange. -/
theorem identifies (n : Name) :
    perm (wXZ.mul wXZ) n = mate n ∧ perm wZ n = onIs n ∧
    perm ((wX.mul wZ).mul wX) n = onBoth n := by
  cases n <;> exact ⟨rfl,rfl,rfl⟩

def Symmetry (f : Name → Name) :=
  Function.Injective f ∧ ∀ n, f (mate n) = mate (f n)

theorem acts (w : Word) : Symmetry (perm w) := by
  obtain ⟨inj,mark⟩ := Flags.acts w
  constructor
  · intro a b e
    have k := congrArg flag e
    unfold perm at k
    rw [fn,fn] at k
    exact (nf _).symm.trans ((congrArg name (inj _ _ k)).trans (nf _))
  · intro n
    unfold perm
    rw [mf,mark,mn]

/-- Exact, label-independent description of the action. No permutations
    have been excluded other than those breaking the matching. -/
theorem all_symmetries (f : Name → Name) :
    Symmetry f ↔ ∃ w : Word, (∀ n, f n = perm w n) ∧
      ∀ v, (∀ n, f n = perm v n) → v = w := by
  constructor
  · rintro ⟨inj,h⟩
    let g := fun t => flag (f (name t))
    have ok : Flags.Admissible g := by
      constructor
      · intro a b e
        have k := congrArg name e
        unfold g at k
        rw [nf,nf] at k
        exact (fn _).symm.trans ((congrArg flag (inj k)).trans (fn _))
      · intro t
        unfold g
        rw [mn,h,mf]
    obtain ⟨w,e,un⟩ := (Flags.all_eight g).mp ok
    refine ⟨w,fun n => ?_,fun v ev => un v (fun t => ?_)⟩
    · unfold perm
      rw [← e]
      unfold g
      rw [nf,nf]
    · unfold g
      rw [ev]
      unfold perm
      rw [fn,fn]
  · rintro ⟨w,e,_⟩
    exact ⟨fun {_ _} eq => (acts w).1 ((e _).symm.trans (eq.trans (e _))),
      fun n => (e _).trans (((acts w).2 n).trans (congrArg mate (e n).symm))⟩

/-- A record can be stored as one of the existing names, the visible
    name or its mate. The pair is retained, not silently discarded. -/
def record (q : Lifts.State) : Name × Name := (q.1, if q.2 then mate q.1 else q.1)
theorem record_exact (q r : Lifts.State) :
    (record q = record r ↔ q = r) ∧ (record q).1 = q.1 ∧
    (record (Lifts.N q)).2 = mate (record q).2 := by
  obtain ⟨_|_|_|_,_|_⟩ := q <;> obtain ⟨_|_|_|_,_|_⟩ := r <;> decide

#print axioms independent
#print axioms named
#print axioms product
#print axioms identifies
#print axioms all_symmetries
#print axioms record_exact
end AxiomBackend.Paired
