import Choices
import Order

namespace PortChoice
open Obelisk.One PortPairs Classical
noncomputable section
variable {P : Type} {H : Op P} {a b c : P}

abbrev Input (H : Op P) := {z : Act H × Act H // z.1 ≠ z.2}
def raw (x : Input H) := decide (Contact x.val.1 x.val.2)
def path (x : Input H) := decide (Via x.val.1 x.val.2)
def answer (x : Input H) := B x.val.1 x.val.2

theorem readout (h : Axiom H) (m : Room P) (x : Input H) :
    answer x = (raw x && !path x) := by
  rw [Bool.eq_iff_iff]
  simp only [answer,raw,path,Bool.and_eq_true,Bool.not_eq_true',decide_eq_true_eq,
    decide_eq_false_iff_not]
  exact (elimination h m _ _).symm

theorem subset (h : Axiom H) (m : Room P) (x : Input H) (u : path x = true) :
    raw x = true := by
  obtain ⟨p,k,_⟩ := (via_iff h m _ _).mp (of_decide_eq_true u)
  exact decide_eq_true ⟨x.property,p,k⟩

theorem realized (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    (∃ x : Input H, raw x = false ∧ path x = false) ∧
    (∃ x : Input H, raw x = true ∧ path x = false) ∧
    (∃ x : Input H, raw x = true ∧ path x = true) := by
  obtain ⟨f,g,n,k,t⟩ := no_contact h ab ac bc
  obtain ⟨i,j,y,z,_⟩ := split_contact h ab ac bc
  have m := of_triple ab ac bc
  obtain ⟨hit,missing⟩ := (elimination h m _ _).mpr (corner h m ab ac bc)
  exact ⟨⟨⟨(f,g),n⟩,decide_eq_false k,decide_eq_false t⟩,
    ⟨⟨(_, _),hit.1⟩,decide_eq_true hit,decide_eq_false missing⟩,
    ⟨⟨(i,j),y.1⟩,decide_eq_true y,decide_eq_true z⟩⟩

def Decodes (H : Op P) {R : Type} (read : Input H → R) :=
  ∃ dec : {y // ∃ x,read x = y} → Bool, ∀ x, dec ⟨read x,x,rfl⟩ = answer x

theorem exact_refinement (h : Axiom H) (m : Room P) {R : Type} (tag : Input H → R) :
    Decodes H (fun x => (raw x,tag x)) ↔
    ∀ x y, raw x = true → raw y = true → tag x = tag y → path x = path y := by
  rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro k x y hx hy e
    have z := k x y (Prod.ext (hx.trans hy.symm) e)
    simpa only [readout h m,hx,hy,Bool.true_and,Bool.not_not] using congrArg Bool.not z
  · intro k x y e
    have u : raw x = raw y := congrArg Prod.fst e
    have v : tag x = tag y := congrArg Prod.snd e
    rw [readout h m,readout h m,u]
    cases hy : raw y with
    | false => rfl
    | true => rw [k x y (u.trans hy) hy v]

theorem minimum (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    ¬ Decodes H raw ∧ ¬ Decodes H path ∧ Decodes H (fun x => (raw x,path x)) := by
  obtain ⟨⟨u,hu,pu⟩,⟨v,hv,pv⟩,⟨w,hw,pw⟩⟩ := realized h ab ac bc
  have m := of_triple ab ac bc
  refine ⟨?_,?_,(exact_refinement h m path).mpr (fun _ _ _ _ e => e)⟩
  · rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
    intro k
    have z := k v w (hv.trans hw.symm)
    rw [readout h m,readout h m,hv,hw,pv,pw] at z
    contradiction
  · rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
    intro k
    have z := k u v (pu.trans pv.symm)
    rw [readout h m,readout h m,hu,hv,pu,pv] at z
    contradiction

/-- Synthesis. No observer or restoration assumption appears here. -/
theorem three_ports (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    (∀ f g : Act H, (Residual f g ↔ Single f g) ∧ (Atom f g ↔ Single f g)) ∧
    (Passes (Single (H := H)) ∧ Passes (Contact (H := H)) ∧
       Single (H := H) ≠ Contact (H := H)) ∧
    (∀ M : Model P, unpack (orders M) = s M.val) := by
  have m := of_triple ab ac bc
  exact ⟨fun f g => ⟨elimination h m f g,atomic h m f g⟩,two_readings h ab ac bc,decodes m⟩

end
end PortChoice
#print axioms Obelisk.recovery_iff_constant_on_fibres
-- PRINT
#print axioms PortChoice.readout
#print axioms PortChoice.subset
#print axioms PortChoice.realized
#print axioms PortChoice.exact_refinement
#print axioms PortChoice.minimum
#print axioms PortChoice.three_ports
