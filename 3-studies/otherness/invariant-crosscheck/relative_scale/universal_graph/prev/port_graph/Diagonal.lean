import Fibre
namespace Anonymous
open Obelisk.One PortPairs PortPairs.Line PortChoice Classical
noncomputable section

def raw (b : Bool) : Op Pt := fun x y z => if x = y then (if b then x else z) else table x y z

theorem same_guard (b : Bool) : s (raw b) = s table := by
  funext x y z
  by_cases eq : x = y <;> simp [s,eq,raw]

theorem raw_law (b : Bool) : Axiom (raw b) := by
  unfold Axiom sample pull push
  rw [same_guard]
  exact rational_model

def idNaming (b : Bool) : Act table ≃ Act (raw b) where
  toFun x := ⟨x.val,by rw [same_guard]; exact x.property⟩
  invFun x := ⟨x.val,by obtain ⟨u,v,uv,e⟩ := x.property; exact ⟨u,v,uv,e.trans (congrFun (congrFun (same_guard b) u) v)⟩⟩
  left_inv _ := rfl
  right_inv _ := rfl

def hidden (b : Bool) : World Pt (Act table) :=
  ⟨raw b,raw_law b,space,inferInstance,idNaming b⟩

theorem graph_eq (b : Bool) : read (hidden b) = OrderFree (H := table) := by
  funext x y
  change (idNaming b x ≠ idNaming b y ∧ _) = (x ≠ y ∧ _)
  simp only [ne_eq,(idNaming b).injective.eq_iff]
  rfl

theorem raw_collision :
    read (hidden true) = read (hidden false) ∧
    ¬ ∃ i : Pt ≃ Pt, ∀ x y z, i (raw true x y z) = raw false (i x) (i y) (i z) := by
  refine ⟨(graph_eq true).trans (graph_eq false).symm,?_⟩
  rintro ⟨i,e⟩
  have q := e none none (some 0)
  simp [raw] at q

theorem raw_minimum {T : Type} (tag : Bool → T) :
    (∃ dec : {r // ∃ b, (read (hidden b),tag b) = r} → Bool,
      ∀ b, dec ⟨(read (hidden b),tag b),b,rfl⟩ = b) ↔ tag true ≠ tag false := by
  rw [Obelisk.recovery_iff_constant_on_fibres (fun b => (read (hidden b),tag b)) (fun b => b)]
  constructor
  · intro k e
    exact (show true ≠ false by decide) (k true false (Prod.ext raw_collision.1 e))
  · intro h a b e
    have f := congrArg Prod.snd e
    change tag a = tag b at f
    cases a <;> cases b <;> first | rfl | exact (h f).elim | exact (h f.symm).elim

theorem raw_attained :
    ∃ dec : {r // ∃ b, (read (hidden b),b) = r} → Bool,
      ∀ b, dec ⟨(read (hidden b),b),b,rfl⟩ = b := (raw_minimum id).mpr (show true ≠ false by decide)

end
end Anonymous
#print axioms Obelisk.recovery_iff_constant_on_fibres
-- AUDIT
#print axioms Anonymous.same_guard
#print axioms Anonymous.raw_law
#print axioms Anonymous.graph_eq
#print axioms Anonymous.raw_collision
#print axioms Anonymous.raw_minimum
#print axioms Anonymous.raw_attained
