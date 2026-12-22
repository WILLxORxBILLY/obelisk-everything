import Direct
open Other Classical
namespace Worlds
variable {I W Y : Type} (B : W → I → I → Bool)

-- Now the table itself varies. The target is the entire labeled table.
theorem repair (r : W → Y) :
    Rec (fun w => (distinguish (B w),r w)) B ↔
    ∀ u v, distinguish (B u) = distinguish (B v) → B u ≠ B v → r u ≠ r v := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro g u v d n e; exact n (g u v (Prod.ext d e))
  · intro g u v e
    by_contra n
    exact g u v (congrArg Prod.fst e) n (congrArg Prod.snd e)

theorem full (sep : ∀ w x y, x ≠ y → apart (B w) x y) (u v : W) :
    distinguish (B u) = distinguish (B v) := by
  funext x y
  by_cases d : x = y
  · subst y; simp [distinguish,apart]
  · exact (decide_eq_true (sep u x y d)).trans (decide_eq_true (sep v x y d)).symm

theorem cost (sep : ∀ w x y, x ≠ y → apart (B w) x y)
    (inj : Function.Injective B) (r : W → Y) :
    Rec (fun w => (distinguish (B w),r w)) B ↔ Function.Injective r := by
  rw [repair]
  constructor
  · intro k u v e
    by_contra n
    exact k u v (full B sep u v) (fun g => n (inj g)) e
  · intro k u v _ n e
    exact n (congrArg B (k e))

open Other.Site
def exampleTable (b : Bool) := raw true b b
theorem exampleTable_sep (b : Bool) (x y : Site) (ne : x ≠ y) : apart (exampleTable b) x y := by
  cases b <;> cases x <;> cases y <;> first | contradiction | (use a; decide) | (use b; decide)

theorem collision : ¬ Rec (fun w => distinguish (exampleTable w)) exampleTable := by
  intro g
  have e := (Obelisk.recovery_iff_constant_on_fibres _ _).mp g false true
    (full exampleTable exampleTable_sep _ _)
  have bad := congrFun (congrFun e a) c
  contradiction

theorem one_bit :
    Rec (fun w => (distinguish (exampleTable w),exampleTable w a c)) exampleTable := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro u v e
  have k := congrArg Prod.snd e
  cases u <;> cases v <;> first | contradiction | rfl
end Worlds
#print axioms Worlds.repair
#print axioms Worlds.cost
#print axioms Worlds.collision
#print axioms Worlds.one_bit
