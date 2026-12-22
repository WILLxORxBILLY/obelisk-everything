import OrbitProgram
import Conjugate
import Channels
import Words

/-! A finite program over literal exchanges. The only mutable data are
two ports. Program composition follows the usual right-to-left convention.
The semantics is faithful on the states reachable from the two base ports. -/
namespace Obelisk.Transfer.Program
open Obelisk.One Obelisk.Grouping Shears
noncomputable section

inductive Code
  | U | V | uBack | vBack | join (left right : Code)

def denote : Code → Form
  | .U => u
  | .V => v
  | .uBack => u⁻¹
  | .vBack => v⁻¹
  | .join a b => denote a * denote b

def undo : Code → Code
  | .U => .uBack
  | .V => .vBack
  | .uBack => .U
  | .vBack => .V
  | .join a b => .join (undo b) (undo a)

theorem denote_undo (w : Code) : denote (undo w) = (denote w)⁻¹ := by
  induction w <;> simp_all only [undo,denote,inv_inv,mul_inv_rev]

def loop (x y : Code) := Code.join (.join x y) (.join (undo x) (undo y))

theorem denote_loop (x y : Code) : denote (loop x y) = Shears.K (denote x) (denote y) := by
  simp only [loop,denote,denote_undo,Shears.K,mul_assoc]

theorem complete : Function.Surjective denote := by
  intro x
  apply Shears.closure (fun y => ∃ w, denote w = y) ⟨.U,rfl⟩ ⟨.V,rfl⟩ _ _ x
  · rintro _ _ ⟨a,rfl⟩ ⟨b,rfl⟩
    exact ⟨.join a b,rfl⟩
  · rintro _ ⟨a,rfl⟩
    exact ⟨undo a,denote_undo a⟩

variable {P : Type} {H : Op P} (h : Axiom H) {i o e : P}

def run (H : Op P) (i o e : P) : Code → (P × P) → P × P
  | .U => control H i o
  | .V => advance H i o e
  | .uBack => undoControl H i o
  | .vBack => undoAdvance H i o e
  | .join a b => run H i o e a ∘ run H i o e b

variable (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
include h io ie oe

theorem execute (w : Code) (z : ℤ × ℤ) :
    run H i o e w (encode h i o e z) = encode h i o e (act (denote w) z) := by
  induction w generalizing z with
  | U => rw [run,denote,act_u]; exact (forward h io ie oe z).2
  | V => rw [run,denote,act_v]; exact (forward h io ie oe z).1
  | uBack => rw [run,denote,act_u_inv]; exact (backward h io ie oe z).2
  | vBack => rw [run,denote,act_v_inv]; exact (backward h io ie oe z).1
  | join a b ha hb => rw [run,Function.comp_apply,hb,ha,denote,act_mul]; rfl

theorem orbit (p : P × P) :
    (∃ w, run H i o e w (o,o) = p) ↔ ∃ z, encode h i o e z = p := by
  have base : (o,o) = encode h i o e (0,0) := by simp [encode,atStep]
  constructor
  · rintro ⟨w,rfl⟩
    exact ⟨act (denote w) (0,0),by rw [← execute h io ie oe,← base]⟩
  · rintro ⟨⟨n,t⟩,rfl⟩
    obtain ⟨w,hw⟩ := complete ⟨0,n,t⟩
    refine ⟨w,?_⟩
    rw [base,execute h io ie oe,hw]
    simp [act,S]

theorem exact (x y : Code) :
    (∀ w, run H i o e x (run H i o e w (o,o)) = run H i o e y (run H i o e w (o,o))) ↔
      denote x = denote y := by
  constructor
  · intro eq
    apply faithful
    funext z
    obtain ⟨w,hw⟩ := (orbit h io ie oe _).mpr ⟨z,rfl⟩
    apply injective h io ie oe
    rw [← execute h io ie oe,← execute h io ie oe,← hw,eq w]
  · intro eq w
    obtain ⟨z,hz⟩ := (orbit h io ie oe _).mp ⟨w,rfl⟩
    rw [← hz,execute h io ie oe,execute h io ie oe,eq]

theorem shift (x y : Code) (z : ℤ × ℤ) :
    run H i o e (loop x y) (encode h i o e z) = encode h i o e
      (z.1,z.2 + ((denote x).a * (denote y).b - (denote y).a * (denote x).b)) := by
  rw [execute h io ie oe,denote_loop,Shears.commutator,translates]

/-- The two command channels are run in succession on the same two ports. -/
theorem record_program (w v : Words.Word) :
    ∃ x y a b : Code, denote x = (Words.run w).1 ∧ denote y = (Words.run v).1 ∧
      denote a = (Words.run w).2 ∧ denote b = (Words.run v).2 ∧
      ∀ z, run H i o e (.join (loop x y) (loop a b)) (encode h i o e z) =
        encode h i o e (z.1,z.2 + Bags.B (Words.bag w) (Words.bag v)) := by
  obtain ⟨x,hx⟩ := complete (Words.run w).1
  obtain ⟨y,hy⟩ := complete (Words.run v).1
  obtain ⟨a,ha⟩ := complete (Words.run w).2
  obtain ⟨b,hb⟩ := complete (Words.run v).2
  refine ⟨x,y,a,b,hx,hy,ha,hb,fun z => ?_⟩
  rw [execute h io ie oe,denote,denote_loop,denote_loop,hx,hy,ha,hb]
  change encode h i o e (act (Words.compareWords w v) z) = _
  rw [Words.comparison,translates]

open CountFromContrast (response flipPair count)
theorem count_program (p v : Bags.Bag) :
    ∃ x y : Code, denote x = Channels.column (response (flipPair p) v) 0 ∧
      denote y = Channels.column (response (flipPair p) (Orbit.H v)) 0 ∧
      ∀ z, run H i o e (loop x y) (encode h i o e z) =
        encode h i o e (z.1,z.2 + count p v) := by
  obtain ⟨x,hx⟩ := complete (Channels.column (response (flipPair p) v) 0)
  obtain ⟨y,hy⟩ := complete (Channels.column (response (flipPair p) (Orbit.H v)) 0)
  refine ⟨x,y,hx,hy,fun z => ?_⟩
  rw [execute h io ie oe,denote_loop,hx,hy,Channels.quadratic_zero,translates]

end
end Obelisk.Transfer.Program
#print axioms Obelisk.Transfer.Program.complete
#print axioms Obelisk.Transfer.Program.execute
#print axioms Obelisk.Transfer.Program.orbit
#print axioms Obelisk.Transfer.Program.exact
#print axioms Obelisk.Transfer.Program.shift
#print axioms Obelisk.Transfer.Program.record_program
#print axioms Obelisk.Transfer.Program.count_program
