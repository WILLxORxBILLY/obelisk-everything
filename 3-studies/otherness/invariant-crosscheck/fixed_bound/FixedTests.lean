import Obelisk
import Four

namespace FixedTests
open Blind Second Classical
variable {V : Type} {G : Graph V} {x y : V} {u : Equiv.Perm V}

def signal (G : Graph V) (w y : V) :=
  ∃ p, G w p ∧ G y p

def profile (G : Graph V) (x y : V) : V → Prop :=
  fun w => G x w ∧ signal G w y

theorem preserved (k : IsMirror G x u) (y : V) : profile G x (u y) = profile G x y := by
  funext w
  apply propext
  apply and_congr_right
  intro e
  have f := (k.2.2 w).mpr (.inr e)
  constructor
  · rintro ⟨p,a,b⟩
    obtain ⟨q,rfl⟩ := u.surjective p
    exact ⟨q,(k.1 _ _).mp (by rwa [f]),(k.1 _ _).mp b⟩
  rintro ⟨p,a,b⟩
  exact ⟨u p,by simpa only [f] using (k.1 w p).mpr a,(k.1 _ _).mpr b⟩

def crowded (G : Graph V) (x y : V) :=
  ∃ a b c, y ≠ a ∧ y ≠ b ∧ y ≠ c ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c ∧
    profile G x a = profile G x y ∧ profile G x b = profile G x y ∧
    profile G x c = profile G x y

theorem four_equal {v : Equiv.Perm V} (k : IsMirror G x u) (l : IsMirror G x v)
    (d : u y ≠ v y) : crowded G x y := by
  have n : ¬ cell G x y := fun h => d (((k.2.2 y).mpr h).trans ((l.2.2 y).mpr h).symm)
  have e : y ≠ v y := fun h => n ((l.2.2 _).mp h.symm)
  have nv : v y ≠ u (v y) := by
    intro h
    exact e ((l.2.1 y).symm.trans ((l.2.2 _).mpr ((k.2.2 _).mp h.symm)))
  exact ⟨v y,u y,u (v y),e,fun h => n ((k.2.2 _).mp h.symm),
    fun h => d ((congrArg u h).trans (k.2.1 _)),Ne.symm d,nv,u.injective.ne e,
    preserved l _,preserved k _,(preserved k _).trans (preserved l _)⟩

theorem infinite_obstruction (r : View G) (x : V) (bad : ¬ Exact G) :
    {y | r.val x y ∧ crowded G x y}.Infinite := by
  obtain ⟨v,k,a,_⟩ := narrow_failure r x bad
  intro f
  apply a
  apply f.subset
  rintro y ⟨hit,d⟩
  exact ⟨hit,four_equal k (mirror r x) d⟩

theorem recovery (r : View G) (x : V) (f : {y | r.val x y ∧ crowded G x y}.Finite) :
    ∃ d : {g // ∃ w, rec G w = g} → Graph V, ∀ w, d ⟨rec G w,w,rfl⟩ = goal G w := by
  rw [Obelisk.recovery_iff_constant_on_fibres (rec G) (goal G)]
  have e : Exact G := not_not.mp (fun h => infinite_obstruction r x h f)
  exact fun a b _ => (all_cases (forget r.property)).mpr ((criterion r.property).mp e)
    _ _ a.property b.property

theorem unique (r : View G) (x : V) (pairing : ∀ y, r.val x y → ∀ z,
    profile G x z = profile G x y → z = y ∨ z = spin r x y) :
    ∃! v, IsMirror G x v := by
  apply (touch_test r x).mpr
  intro v hv y hit
  rcases pairing y hit _ (preserved hv y) with same|yes
  · exact same.trans (((mirror r x).2.2 y).mpr ((hv.2.2 y).mp same)).symm
  exact yes
end FixedTests
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms FixedTests.preserved
#print axioms FixedTests.four_equal
#print axioms FixedTests.infinite_obstruction
#print axioms FixedTests.recovery
#print axioms FixedTests.unique
