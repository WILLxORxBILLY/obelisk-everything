import Compiler
import Mathlib.Tactic.DeriveFintype

/-! Give the compiled terms a concrete finite register layout.
The same exchange table supports two different operational choices. -/
namespace Obelisk.Execution
open Obelisk.One Obelisk.Duplication.Machine Function

inductive Wire (X : Type) (n : ℕ) where
  | arg (x : X)
  | tmp (j : Fin n)
  | c | b | d | dst
  deriving DecidableEq, Fintype

variable {P X : Type} [DecidableEq X] {n : ℕ}
variable {H : Op P} {A : P → Prop} {i o e : P}

namespace Wire
def layout (X : Type) (n : ℕ) : Layout (Wire X n) X :=
  ⟨arg,c,b,d,by simp,by simp,by simp,fun _ => by simp⟩

def pool (X : Type) [DecidableEq X] (n : ℕ) : Finset (Wire X n) :=
  Finset.univ.image tmp

theorem size (X : Type) [DecidableEq X] (n : ℕ) : (pool X n).card = n := by
  have inj : Injective (tmp : Fin n → Wire X n) := fun _ _ eq => tmp.inj eq
  unfold pool
  rw [Finset.card_image_of_injective _ inj,Finset.card_univ,Fintype.card_fin]

def start (i o e : P) (v : X → P) : Wire X n → P
  | .arg x => v x
  | .c => i
  | .d => e
  | _ => o

theorem ready (i o e : P) (v : X → P) :
    (layout X n).Ready i o e (pool X n) (start i o e v) := by
  refine ⟨rfl,rfl,rfl,?_⟩
  intro y hy
  obtain ⟨j,_,rfl⟩ := Finset.mem_image.mp hy
  rfl
end Wire

/-- A blank target becomes the answer, all other wires agree exactly. -/
def Clean (H : Op P) (A : P → Prop) (i o e : P) (F : (X → P) → P) : Prop :=
  ∃ n, ∃ f : (Wire X n → P) → (Wire X n → P), Built H A f ∧
    ∀ v, f (Wire.start i o e v) = update (Wire.start i o e v) Wire.dst (F v)

theorem expressed {F : (X → P) → P} (ok : Clean H A i o e F) :
    ∃ t : Term P X, eval H t = F := by
  obtain ⟨n,f,hf,run⟩ := ok
  let args := Wire.start (n:=n) (.fixed i : Term P X) (.fixed o) (.fixed e) Term.var
  have eq (v : X → P) : (fun k => eval H (args k) v) = Wire.start i o e v := by
    funext k
    cases k <;> rfl
  obtain ⟨out,hit⟩ := reify hf args
  exact ⟨out .dst,by funext v; rw [hit,eq,run,update_self]⟩

variable (h : Axiom H) (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
include h io ie oe

theorem with_space (yes : ∃ a, A a) (t : Term P X) (bound : slots t ≤ n) :
    ∃ f : (Wire X n → P) → (Wire X n → P), Built H A f ∧
      ∀ v, f (Wire.start i o e v) =
        update (Wire.start i o e v) .dst (eval H t v) := by
  have spare : ∀ w ∈ Wire.pool X n, (Wire.layout X n).Spare w := by
    intro w hw
    obtain ⟨j,_,rfl⟩ := Finset.mem_image.mp hw
    simp [Layout.Spare,Wire.layout]
  obtain ⟨f,hf,run⟩ := Layout.compile h io ie oe yes (Wire.layout X n) t .dst (Wire.pool X n)
    (by simp [Layout.Spare,Wire.layout]) (by simp [Wire.pool]) spare (by rwa [Wire.size])
  exact ⟨f,hf,fun v => run _ (Wire.ready i o e v) rfl⟩

theorem complete (yes : ∃ a, A a) (F : (X → P) → P) :
    Clean H A i o e F ↔ ∃ t : Term P X, eval H t = F := by
  refine ⟨expressed,?_⟩
  rintro ⟨t,rfl⟩
  exact ⟨slots t,with_space h io ie oe yes t le_rfl⟩

/- Without live control, obtaining a second output while keeping even a
single input intact is possible only if the second output is constant. -/
omit h ie oe in
theorem only_constant (no : ¬∃ a, A a) {F : (Unit → P) → P} (ok : Clean H A i o e F) :
    ∀ v w, F v = F w := by
  obtain ⟨n,f,hf,run⟩ := ok
  obtain ⟨d,paths⟩ := Obelisk.Duplication.Machine.trace hf no
  have same (j : Wire Unit n) (diff : d j ≠ .arg ()) (v w : Unit → P) :
      f (Wire.start i o e v) j = f (Wire.start i o e w) j := by
    obtain ⟨p,hp⟩ := paths j
    have start : Wire.start i o e v (d j) = Wire.start i o e w (d j) := by
      generalize d j = k at diff ⊢
      cases k with
      | arg x => cases x; contradiction
      | _ => rfl
    rw [hp,hp,start]
  have uses : d (.arg ()) = .arg () := by
    by_contra ne
    have clash := same _ ne (fun _ => i) (fun _ => o)
    simp [run,Wire.start,io] at clash
  have free : d .dst ≠ .arg () := fun eq => by cases d.injective (eq.trans uses.symm)
  intro v w
  simpa only [run,update_self] using same _ free v w

/-- The exact criterion in the prior catalog. -/
theorem universal_iff :
    (∀ t : Term P Unit, Clean H A i o e (eval H t)) ↔ ∃ a, A a := by
  constructor
  · intro all
    by_contra no
    exact io (only_constant io no (all (.var ())) (fun _ => i) (fun _ => o))
  · exact fun yes t => (complete h io ie oe yes _).mpr ⟨t,rfl⟩

theorem copy_iff_all_terms :
    Copies H A i o e ↔ ∀ t : Term P Unit, Clean H A i o e (eval H t) :=
  (threshold h io ie oe).trans (universal_iff h io ie oe).symm

theorem same_table :
    (∀ t : Term P Unit, Clean H (fun a => a = o) i o e (eval H t)) ∧
    ¬(∀ t : Term P Unit, Clean H (fun _ => False) i o e (eval H t)) := by
  simp only [universal_iff h io ie oe]
  simp

end Obelisk.Execution
#print axioms Obelisk.Execution.expressed
#print axioms Obelisk.Execution.with_space
#print axioms Obelisk.Execution.complete
#print axioms Obelisk.Execution.only_constant
#print axioms Obelisk.Execution.universal_iff
#print axioms Obelisk.Execution.copy_iff_all_terms
#print axioms Obelisk.Execution.same_table
