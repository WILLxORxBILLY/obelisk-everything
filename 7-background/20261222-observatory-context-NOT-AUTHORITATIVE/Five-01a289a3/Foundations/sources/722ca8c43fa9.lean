import Obelisk
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.compiled_action
namespace Atlas
variable {E R C I : Type}
def Covers (cut : C → E → Prop) (f : R → E → Bool) :=
  ∀ c p, ∃ r, ∀ e, cut c e → f r e = (p : E → Bool) e
def Local (cut : C → E → Prop) (view : I → E → Prop) (L : I → R → E → Bool) :=
  (∀ i c, (∀ e, cut c e → view i e) →
    ∀ p : E → Bool, ∃ r, ∀ e, cut c e → L i r e = p e) ∧
  ∀ i j e, view i e → view j e → ∀ r, L i r e = L j r e

theorem gluing (cut : C → E → Prop) (view : I → E → Prop)
    (owner : E → I) (known : ∀ e, view (owner e) e)
    (atlas : ∀ c, ∃ i, ∀ e, cut c e → view i e) :
    (∃ f : R → E → Bool, Covers cut f) ↔
    ∃ L : I → R → E → Bool, Local cut view L := by
  constructor
  · rintro ⟨f,h⟩
    exact ⟨fun _ => f, fun _ c _ => h c, fun _ _ _ _ _ _ => rfl⟩
  · rintro ⟨L,h,k⟩
    refine ⟨fun r e => L (owner e) r e, ?_⟩
    intro c p
    obtain ⟨i,hi⟩ := atlas c
    obtain ⟨r,hr⟩ := h i c hi p
    exact ⟨r,fun e he => (k _ i e (known e) (hi e he) r).trans (hr e he)⟩

def read (hit : R → Bool) (s : Bool) (r : R) := if hit r then some s else none
theorem collision (hit : R → Bool) (miss : ∀ r, hit r = false) :
    read hit false = read hit true ∧
    ¬(∃ d : {y // ∃ x, read hit x = y} → Bool,
       ∀ x, d ⟨read hit x, x,rfl⟩ = x) := by
  have eq : read hit false = read hit true := by
    funext r
    simp [read,miss]
  refine ⟨eq,?_⟩
  intro h
  exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres (read hit) id).mp h _ _ eq)

theorem oneRepair (hit : R → Bool) :
    ∃ d : {y // ∃ x, read (Option.elim · true hit) x = y} → Bool,
       ∀ x, d ⟨read (Option.elim · true hit) x, x,rfl⟩ = x := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ id).mpr
  intro x y eq
  have e := congrFun eq none
  exact Option.some.inj e

-- Parity test for one four-point fibre after translating a point to zero.
-- Of the three remaining signs, an odd number negative or none implies nonzero sum.
def live (a b c : Bool) := (a ^^ b ^^ c) || (!(a || b || c))
theorem fibre : ∀ a b c : Bool, live a b c = true ↔
    (a.toNat + b.toNat + c.toNat ≠ 2) := by decide +kernel
end Atlas
#print axioms Atlas.gluing
#print axioms Atlas.collision
#print axioms Atlas.oneRepair
#print axioms Atlas.fibre
