import BaseChoice
import PriorLoss

namespace PortChoice
open Obelisk.One PortPairs Classical
noncomputable section
variable {P : Type} {H : Op P} {a b c d : P}

abbrev Table (P : Type) := Anchors P → Anchors P → Prop
def orders (M : Model P) : Table P := fun u v =>
  OrderFree (pair M.val u.property) (pair M.val v.property)

def event (M : Model P) (a b c d : P) := s M.val a b c = d

theorem entry (m : Room P) (M : Model P) (ab : a ≠ b) (cd : c ≠ d) :
    orders M ⟨(a,b),ab⟩ ⟨(c,d),cd⟩ ↔ event M a b c d :=
  switch M.property m (pair M.val ab) cd

/-- Decode with no supplied choice of a fourth port. On a row through c use
    its unique marked partner if present. An empty row through c means c. -/
def marked (T : Table P) (ab : a ≠ b) (c d : P) : Prop :=
  ∃ cd : c ≠ d, T ⟨(a,b),ab⟩ ⟨(c,d),cd⟩

def unpack (T : Table P) (a b c : P) : P :=
  if ab : a ≠ b then
    if ex : ∃ d, marked T ab c d then choose ex else c
  else c

theorem marked_iff (m : Room P) (M : Model P) (ab : a ≠ b) (c d : P) :
    marked (orders M) ab c d ↔ c ≠ d ∧ s M.val a b c = d :=
  ⟨fun ⟨cd,e⟩ => ⟨cd,(entry m M ab cd).mp e⟩,
   fun ⟨cd,e⟩ => ⟨cd,(entry m M ab cd).mpr e⟩⟩

theorem decodes (m : Room P) (M : Model P) : unpack (orders M) = s M.val := by
  funext a b c
  unfold unpack
  split
  next ab =>
    split
    next ex => exact ((marked_iff m M ab c _).mp (choose_spec ex)).2.symm
    next no =>
      by_contra move
      exact no ⟨_,(marked_iff m M ab c _).mpr ⟨move,rfl⟩⟩
  next same =>
    have : a = b := not_not.mp same
    simp [this]

theorem order_recovery (m : Room P) :
    ∃ decode : {r // ∃ M : Model P, orders M = r} → Op P,
      ∀ M, decode ⟨orders M,M,rfl⟩ = s M.val := by
  rw [Obelisk.recovery_iff_constant_on_fibres orders (fun M : Model P => s M.val)]
  intro M N e
  exact (decodes m M).symm.trans ((congrArg unpack e).trans (decodes m N))

/-- One comparison tests one proposed fourth answer. The preceding
    comparison matrix indexed by the same labels never settles that bit. -/
theorem bit_collision (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) (r : Rest a b c) :
    ∃ M N : Model P, matrix M = matrix N ∧ event M a b c r.val ∧ ¬event N a b c r.val := by
  have := many_answers ab ac bc h
  obtain ⟨q,qr⟩ := exists_ne r
  obtain ⟨M,u,x⟩ := full_range ab ac bc h r
  obtain ⟨N,v,y⟩ := full_range ab ac bc h q
  refine ⟨M,N,u.trans v.symm,congrArg Subtype.val x,?_⟩
  intro same
  exact qr (y.symm.trans (Subtype.ext same))

theorem exact_tag (m : Room P) (ab : a ≠ b) (cd : c ≠ d) {R : Type}
    (tag : Model P → R) :
    (∃ dec : {z // ∃ M, (matrix M,tag M) = z} → Prop,
       ∀ M, dec ⟨(matrix M,tag M),M,rfl⟩ = event M a b c d) ↔
    ∀ M N, tag M = tag N →
      (orders M ⟨(a,b),ab⟩ ⟨(c,d),cd⟩ ↔ orders N ⟨(a,b),ab⟩ ⟨(c,d),cd⟩) := by
  rw [Obelisk.recovery_iff_constant_on_fibres (fun M => (matrix M,tag M))
      (fun M => event M a b c d)]
  simp only [entry m _ ab cd]
  exact ⟨fun k M N same => Iff.of_eq (k M N (Prod.ext (same_matrix m M N) same)),
    fun k M N e => propext (k M N (congrArg Prod.snd e))⟩

theorem one_bit (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    (r : Rest a b c) (cr : c ≠ r.val) :
    (¬ ∃ dec : {z // ∃ M : Model P, matrix M = z} → Prop,
       ∀ M, dec ⟨matrix M,M,rfl⟩ = event M a b c r.val) ∧
    (let tag := fun M : Model P => decide (orders M ⟨(a,b),ab⟩ ⟨(c,r.val),cr⟩)
     ∃ dec : {z // ∃ M, (matrix M,tag M) = z} → Prop,
       ∀ M, dec ⟨(matrix M,tag M),M,rfl⟩ = event M a b c r.val) := by
  constructor
  · rw [Obelisk.recovery_iff_constant_on_fibres matrix (fun M => event M a b c r.val)]
    obtain ⟨M,N,same,yes,no⟩ := bit_collision h ab ac bc r
    exact fun k => no ((k M N same).mp yes)
  · apply (exact_tag (of_triple ab ac bc) ab cr _).mpr
    intro M N e
    exact ⟨fun x => of_decide_eq_true (e.symm.trans (decide_eq_true x)),
      fun x => of_decide_eq_true (e.trans (decide_eq_true x))⟩

end
end PortChoice
#print axioms Obelisk.recovery_iff_constant_on_fibres
-- PRINT
#print axioms PortChoice.entry
#print axioms PortChoice.marked_iff
#print axioms PortChoice.decodes
#print axioms PortChoice.order_recovery
#print axioms PortChoice.bit_collision
#print axioms PortChoice.exact_tag
#print axioms PortChoice.one_bit
