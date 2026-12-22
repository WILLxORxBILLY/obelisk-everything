import FaceModels

/-! What can the untwisted table do with two arbitrary depth sensors?
A change of order on one arm and all three repeats in the joint point
leave the other arm at most a cyclic rotation reading. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian
open Privilege Joint Circuit.Routes
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {m : Return.Machine} {x : Point} {c e : Kit} {t : Bool} {s : Send}
variable {A : Dec} {u v w : Path}
variable {P : Chart} {f h : Depth}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}
open Auxiliary
variable {s' : Send}

def Repeats (f h : Depth) := ∀ i : Key, f [i,i] = f [] → h [i,i] ≠ h []
def Sync (a b : E) := b.val < 4 ∧ a.val/4 = b.val%2

theorem second_quiet (r : Reuse m x) (p : Models c false s) (q : Models e false s')
    (a : CommonBit m x c) (z : ReadsState m x h) (k : FromKit e h)
    (i : Key) (l : Equivalent c [i,i] []) (n : h [i,i] ≠ h []) :
    ¬ Active false s' := by
  intro act
  have ne : away false s' [i,i] ≠ 0 := fun x => n (k _ _ ((q _ _).mpr x))
  have sign : away false s' [i,i] = 2 := by
    simp only [away,(unitE _ _).2.1] at ne ⊢
    exact (by decide : ∀ b, D b b ≠ 0 → D b b = 2) _ ne
  have common : CommonBit m x e := by
    apply shared r q k z
    obtain ⟨u,v,d⟩ := (show Active false s' from act)
    have diff : prod false (Joint.inv false (away false s' (v++u))) (away false s' (u++v)) = 2 := by
      rw [(Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2] at d ⊢
      exact (by decide +kernel : ∀ a b, D a b ≠ D b a →
        D (Joint.inv false (D b a)) (D a b) = 2) _ _ d
    obtain ⟨w,t⟩ := onto8 act (Joint.inv false (away false s' (v++u)))
    have v₁ : Equivalent e (w++(u++v)) [i,i] := by
      rw [q,(Joint.append _ _ _ _).2,t,sign,diff]
    have v₂ : Equivalent e (w++(v++u)) [] := by
      rw [q,(Joint.append _ _ _ _).2,t,((unitE _ _).2.2.2.2 _).mpr rfl,away]
    exact ⟨w,u,v,fun e => n ((k _ _ v₁).symm.trans (e.trans (k _ _ v₂)))⟩
  exact zero_cannot r p q a common ⟨_,_,l,fun t => n (k _ _ t)⟩

theorem repeated_letter (p : Models c false s) (i : Key) :
    persists c i ↔ D (s i) (s i) ≠ 0 := by
  unfold persists; rw [p]; simp only [away,(unitE _ _).2.1]

theorem pivot (r : Reuse m x) (p : Models c false s) (a : CommonBit m x c) :
    ∃ i j k, perm i j k ∧ persists c i ∧ ¬persists c j ∧ ¬persists c k ∧ ¬Pass m x j i k := by
  have o := orders r p a
  have y := (dichotomy p o).2.1.mpr (fun w => Bool.false_ne_true ((Privilege.branch p o).mp w))
  obtain ⟨_,b⟩ := locked r p o ((shares_iff r p).mp a).2 y
  rcases y with ⟨l,h,k⟩|⟨l,h,k⟩|⟨l,h,k⟩
  · exact ⟨0,1,2,by unfold perm; decide,l,h,k,mt b.2.1.mp h⟩
  · exact ⟨1,0,2,by unfold perm; decide,h,l,k,mt b.1.mp l⟩
  · have e : ¬ Pass m x 0 2 1 := by
      rw [Pass,decode,Origin] at ⊢
      intro n; exact l (b.1.mp ((decode _ _ _ _).mpr n.symm))
    exact ⟨2,0,1,by unfold perm; decide,k,l,h,e⟩

theorem flipSquare (q : Models e false s') (k : FromKit e h) (i : Key) (n : h [i,i] ≠ h []) :
    D (s' i) (s' i) = 2 ∧ (s' i = 1 ∨ s' i = 3) := by
  have l := (repeated_letter q i).mp (fun t => n (k _ _ t))
  exact (by decide : ∀ a, D a a ≠ 0 → D a a = 2 ∧ (a = 1 ∨ a = 3)) _ l

theorem noncentral (p : Models c false s) (o : allOrders c) (i : Key) : s i ≠ 0 ∧ s i ≠ 2 := by
  have d (i j) (t : splitOrder c i j) : s i ≠ 0 ∧ s i ≠ 2 := by
    unfold splitOrder at t
    rw [p] at t
    simp only [away,(unitE _ _).2.1] at t
    exact (by decide : ∀ a b, D a b ≠ D b a → a ≠ 0 ∧ a ≠ 2) _ _ t
  rcases (by decide : ∀ i : Key, i = 0 ∨ i = 1 ∨ i = 2) i with rfl|rfl|rfl
  · exact d _ _ o.1
  · exact d _ _ o.2.1
  · exact d _ _ o.2.2

#print axioms second_quiet
#print axioms repeated_letter
#print axioms pivot
#print axioms flipSquare
#print axioms noncentral
end TwistStudy.Memory.React.Formation.Handoff.Meridian
