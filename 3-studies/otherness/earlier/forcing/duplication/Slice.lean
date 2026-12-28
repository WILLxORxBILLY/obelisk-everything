import Axiom
import Mathlib.Data.Fintype.Card

/-!
An extra operational hypothesis is explicit here. A register map intertwines
the coordinatewise exchange on every tuple, including off the prepared
inputs. The diagonal embedding by itself does respect that exchange.
-/
namespace Obelisk.Duplication.Slice
open Obelisk.One Function
open Classical
noncomputable section

variable {P I : Type} {H : Op P} {a b c : P}

def tuple (H : Op P) (X Y Z : I → P) : I → P :=
  fun i => s H (X i) (Y i) (Z i)

def Hom (H : Op P) (f : (I → P) → P) : Prop :=
  ∀ X Y Z, f (tuple H X Y Z) = s H (f X) (f Y) (f Z)

def Preserves (H : Op P) (F : (I → P) → (I → P)) : Prop :=
  ∀ X Y Z, F (tuple H X Y Z) = tuple H (F X) (F Y) (F Z)

def put (X : I → P) (i : I) (x : P) : I → P :=
  fun j => if j = i then x else X j

@[simp] theorem at_put (X : I → P) (i : I) (x : P) : put X i x i = x := by simp [put]

variable (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
include h ab ac bc

private theorem fixed (x y : P) : s H x y x = x := by
  by_cases ne : x = y
  · simp [ne]
  exact ((axiom_iff H).mp h).anchor (of_triple ab ac bc) x y ne

/-- A unary homomorphism identifying two different ports is constant. -/
theorem collision {g : P → P} (hg : ∀ x y z, g (s H x y z) = s H (g x) (g y) (g z))
    {x y : P} (ne : x ≠ y) (eq : g x = g y) (z : P) : g z = g y := by
  by_cases zx : z = x
  · exact zx ▸ eq
  by_cases zy : z = y
  · rw [zy]
  let L := ((axiom_iff H).mp h).exchange (of_triple ab ac bc)
  let d := s H z y x
  have xd : x ≠ d := fun e => ((L.fixed z y zy x).mp e.symm).elim (Ne.symm zx) ne
  have rev : s H x d z = y := L.reciprocal zy xd rfl
  have gd : g d = g x := by
    unfold d
    rw [hg,eq,((axiom_iff H).mp h).sym,fixed h ab ac bc]
  have q := congrArg g rev
  rw [hg,gd,diag,id_eq] at q
  exact q

/-- If one slice varies, its value determines this output everywhere. -/
theorem slice {f : (I → P) → P} (hf : Hom H f)
    (X : I → P) (i : I) {u v : P} (diff : f (put X i u) ≠ f (put X i v)) :
    Injective (fun t => f (put X i t)) ∧ ∀ Z, f Z = f (put X i (Z i)) := by
  let g := fun t => f (put X i t)
  have morph (x y z : P) : g (s H x y z) = s H (g x) (g y) (g z) := by
    unfold g
    rw [← hf]
    congr 1
    funext j
    by_cases ji : j = i <;> simp [tuple,put,ji]
  have inj : Injective g := by
    intro x y eq
    by_contra ne
    have k := collision h ab ac bc morph ne eq
    exact diff ((k u).trans (k v).symm)
  refine ⟨inj,?_⟩
  intro Z
  let x := Z i
  have fix (y : P) : tuple H (put X i x) (put X i y) Z = Z := by
    funext j
    by_cases ji : j = i
    · subst j
      simpa only [tuple,at_put] using fixed h ab ac bc (Z i) y
    · simp [tuple,put,ji]
  have decide (y : P) (ny : x ≠ y) : f Z = g x ∨ f Z = g y := by
    apply (((axiom_iff H).mp h).fixed (of_triple ab ac bc) (g x) (g y)
      (fun eq => ny (inj eq)) (f Z)).mp
    unfold g
    rw [← hf,fix]
  obtain ⟨y,xy⟩ : ∃ y, x ≠ y := by
    by_cases e : x = a
    · exact ⟨b,by rwa [e]⟩
    exact ⟨a,e⟩
  obtain ⟨z,xz,yz⟩ := of_triple ab ac bc x y xy
  by_contra bad
  exact yz (inj (((decide y xy).resolve_left bad).symm.trans ((decide z xz).resolve_left bad)))

/-- Every input is carried to one output through an injective unary map.
Finite register count and injectivity imply that these outputs exhaust the register. -/
theorem classify [Finite I] {F : (I → P) → (I → P)} (hf : Preserves H F)
    (inj : Injective F) :
    ∃ d : I → I, Bijective d ∧ ∀ i, ∃ g : P → P, Injective g ∧ ∀ X, F X (d i) = g (X i) := by
  let X : I → P := fun _ => a
  have varies (i : I) : ∃ j, F (put X i a) j ≠ F (put X i b) j := by
    by_contra no
    have eq : F (put X i a) = F (put X i b) := funext fun j => by
      by_contra e
      exact no ⟨j,e⟩
    exact ab (by simpa using congrFun (inj eq) i)
  choose d diff using varies
  have output (i : I) : ∃ g : P → P, Injective g ∧ ∀ Z, F Z (d i) = g (Z i) := by
    have m : Hom H (fun Z => F Z (d i)) := fun U V W => congrFun (hf U V W) (d i)
    exact ⟨_,slice h ab ac bc m X i (diff i)⟩
  refine ⟨d,Finite.injective_iff_bijective.mp ?_,output⟩
  intro i j eq
  by_contra ne
  obtain ⟨g,_,eg⟩ := output j
  apply diff i
  rw [eq,eg,eg]
  simp [put,Ne.symm ne]

/-- Even with arbitrary garbage, changing one input cannot change two outputs. -/
theorem no_fanout [Finite I] {F : (I → P) → (I → P)} (hf : Preserves H F)
    (inj : Injective F) {X Y : I → P} (i : I) (same : ∀ l, l ≠ i → X l = Y l)
    {j k : I} (hj : F X j ≠ F Y j) (hk : F X k ≠ F Y k) : j = k := by
  obtain ⟨d,bij,out⟩ := classify h ab ac bc hf inj
  have unique (w : I) (diff : F X w ≠ F Y w) : w = d i := by
    obtain ⟨l,rfl⟩ := bij.2 w
    obtain ⟨g,_,eg⟩ := out l
    by_cases e : l = i
    · rw [e]
    exact (diff (by rw [eg,eg,same l e])).elim
  exact (unique j hj).trans (unique k hk).symm

end
end Obelisk.Duplication.Slice
#print axioms Obelisk.Duplication.Slice.collision
#print axioms Obelisk.Duplication.Slice.slice
#print axioms Obelisk.Duplication.Slice.classify
#print axioms Obelisk.Duplication.Slice.no_fanout
