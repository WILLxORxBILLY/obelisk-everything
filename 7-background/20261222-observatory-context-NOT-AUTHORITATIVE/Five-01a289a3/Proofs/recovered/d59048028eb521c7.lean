import OrbitCount
import Obelisk.Recovery

/-! Use the native recovery theorem twice. Exactly which two entries of a
cyclic comparison table suffice to recover the table? Which pairs can
even distinguish a zero table? This is a question about individual entries. -/
set_option autoImplicit false
noncomputable section
namespace Otherness.Return.Quarter

def Solves {X A Y : Type} (r : X → A) (t : X → Y) : Prop :=
  ∃ d : {a // ∃ x, r x = a} → Y, ∀ x, d ⟨r x,x,rfl⟩ = t x

abbrev Cell := Fin 3 × Fin 3
def axis (a : Cell) := a.1 + a.2
def bitAt (c : F × F) (a : Cell) := response c.1 c.2 (axis a)
def observe (a b : Cell) (c : F × F) := (bitAt c a,bitAt c b)

theorem two_distinct : ∀ i j : Fin 3, i ≠ j → ∀ p q u v : F,
    response p q i = response u v i → response p q j = response u v j →
    p = u ∧ q = v := by decide +kernel

theorem blind : ∀ i : Fin 3, ∃ c : F × F, c ≠ 0 ∧
    response c.1 c.2 i = response 0 0 i := by decide +kernel

variable {X : Type} (f : X → F × F)

theorem full_of_axes {a b : Cell} (h : axis a ≠ axis b) :
    Solves (observe a b ∘ f) (bitAt ∘ f) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y e
  have ef : f x = f y := Prod.ext_iff.mpr
    (two_distinct _ _ h _ _ _ _ (congrArg Prod.fst e) (congrArg Prod.snd e))
  exact congrArg bitAt ef

theorem table_zero (c : F × F) : (∀ a, bitAt c a = 0) ↔ c = 0 := by
  constructor
  · exact fun h => Prod.ext (h (0,0)) (h (0,1))
  · intro h
    rw [h]
    exact (by decide +kernel : ∀ a, bitAt 0 a = 0)

theorem axes_of_zero (onto : Function.Surjective f) {a b : Cell}
    (h : Solves (observe a b ∘ f) (fun x => f x = 0)) : axis a ≠ axis b := by
  intro eq
  obtain ⟨c,hc,h0⟩ := blind (axis a)
  obtain ⟨x,hx⟩ := onto c
  obtain ⟨y,hy⟩ := onto 0
  have e : (observe a b ∘ f) x = (observe a b ∘ f) y := by
    simp only [Function.comp_apply,hx,hy,observe,bitAt,← eq]
    exact Prod.ext h0 h0
  have g := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h x y e
  exact hc (hx.symm.trans (g.mpr hy))

theorem test_criterion (onto : Function.Surjective f) (a b : Cell) :
    (Solves (observe a b ∘ f) (bitAt ∘ f) ↔ axis a ≠ axis b) ∧
    (Solves (observe a b ∘ f) (fun x => f x = 0) ↔ axis a ≠ axis b) := by
  have reduce : Solves (observe a b ∘ f) (bitAt ∘ f) →
      Solves (observe a b ∘ f) (fun x => f x = 0) := by
    intro h
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro x y e
    have eq : bitAt (f x) = bitAt (f y) :=
      (Obelisk.recovery_iff_constant_on_fibres _ _).mp h x y e
    rw [← table_zero,← table_zero,eq]
  exact ⟨⟨fun h => axes_of_zero f onto (reduce h),full_of_axes f⟩,
         ⟨axes_of_zero f onto,fun h => reduce (full_of_axes f h)⟩⟩

variable {V : Type} [AddCommGroup V] [Module F V]
variable {B : LinearMap.BilinForm F V} {J : V →ₗ[F] V}

theorem is_table (cycle : Cycles J) (adj : B.IsSelfAdjoint J)
    (x y : V) (a : Cell) :
    bitAt (comparePair B J x y) a = B (visit J x a.1) (visit J y a.2) :=
  (orbit_table cycle adj x y a.1 a.2).symm

theorem cannot_repeat (nd : B.Nondegenerate) (cycle : Cycles J)
    {x : V} (hx : x ≠ 0) (a : Cell) :
    ¬Solves (observe a a ∘ comparePair B J x)
      (fun y => comparePair B J x y = 0) :=
  fun h => ((test_criterion _ (onto_pair nd cycle hx) a a).2.mp h) rfl

end Otherness.Return.Quarter
#print axioms Otherness.Return.Quarter.test_criterion
#print axioms Otherness.Return.Quarter.cannot_repeat
