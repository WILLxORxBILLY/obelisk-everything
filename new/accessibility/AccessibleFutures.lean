import Compression
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
namespace Availability
open Five Activity
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {M : P n → Prop} {r z : P n}
variable {w v : List (P n)} {x y a b : P n}
local notation "B" => pairD D
local notation "T" => turnProfile D
local infixl:65 " +ₒ " => otherProfile
def FutureEq (M : P n → Prop) (r x y : P n) :=
  ∀ w, Uses M w → B r (run D x w) = B r (run D y w)

theorem linearRun (x y : P n) (w : List (P n)) :
    run D (x +ₒ y) w = run D x w +ₒ run D y w := by
  induction w generalizing x y with
  | nil => rfl
  | cons a w ih =>
    have e : T a (x +ₒ y) = T a x +ₒ T a y := by
      funext i
      cases h : B a x <;> cases g : B a y <;>
        simp [turnProfile,Routing.addR,h,g,otherProfile] <;>
        cases x i <;> cases y i <;> cases a i <;> rfl
    rw [run,e,ih];rfl

theorem together (r x y : P n) : B r (x +ₒ y) = false ↔ B r x = B r y := by
  rw [Routing.addR]
  cases B r x <;> cases B r y <;> decide

theorem see : FutureEq D M r x y ↔
    B r x = B r y ∧ ¬ ∃ w, Uses M w ∧ Flip D (x +ₒ y) r w := by
  constructor
  · intro e
    have h : B r x = B r y := e [] (by simp [Uses])
    refine ⟨h,?_⟩
    rintro ⟨w,u,f⟩
    apply f
    rw [linearRun,(together D _ _ _).mpr (e w u),(together D _ _ _).mpr h]
  · rintro ⟨h,k⟩ w u
    apply (together D _ _ _).mp
    rw [← linearRun,← (together D r x y).mpr h]
    exact Classical.byContradiction (fun f => k ⟨w,u,f⟩)

include sym
theorem access_view : FutureEq D M r x y ↔
    B r x = B r y ∧ ¬ ∃ z, Built D M z ∧ B z (x +ₒ y) = true ∧ B r z = true := by
  rw [see,bridge D sym]

-- The word implementing a produced actor is uniform over all targets.
include diag
theorem flatten (u : Uses (Built D M) w) :
    ∃ v, Uses M v ∧ ∀ x, run D x w = run D x v := by
  induction w with
  | nil => exact ⟨[],by simp [Uses],fun _ => rfl⟩
  | cons a w ih =>
    obtain ⟨s,g,p⟩ := uniform D sym diag (u a List.mem_cons_self)
    obtain ⟨t,h,q⟩ := ih (fun i m => u i (List.mem_cons_of_mem _ m))
    refine ⟨s ++ t,appendUses g h,fun x => ?_⟩
    rw [run,Activity.append,p,q]

theorem stable : FutureEq D (Built D M) r x y ↔ FutureEq D M r x y := by
  constructor
  · intro h w u
    exact h w (fun i m => initial D (u i m))
  · intro h w u
    obtain ⟨v,g,f⟩ := flatten D sym diag u
    rw [f,f,h v g]

end Availability
#print axioms Availability.linearRun
#print axioms Availability.together
#print axioms Availability.see
#print axioms Availability.access_view
#print axioms Availability.flatten
#print axioms Availability.stable
