import RefRank

/-! Each of the four levels on an arm of a rectangular chart has the same ambiguity in displacement. The two levels at a fixed displacement use both possible signs. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {m : Return.Machine} {x : Point} {c e : Kit} {k : Bool} {A : Dec}
variable {P : Chart} {i : Fin 4} {j l : Key} {b : Bool} {u v w r : Path} {f : Depth}
variable {L R : Path → Path}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}
def Leg (P : Chart) (f : Depth) (T : Path → Path) :=
  (f = left P ∨ f = right P) ∧ ∀ w, Diagonal P (T w) ∧ f (T w) = f w

theorem legs (h : FeetAt P L R) : Leg P (left P) L ∧ Leg P (right P) R :=
  ⟨⟨.inl rfl,fun w => ⟨(depths h w).1,(depths h w).2.1⟩⟩,
   ⟨.inr rfl,fun w => (depths h w).2.2⟩⟩

theorem leg_iff (D : Data P k) (a : Leg P f L) (u v : Path) :
    f u = f v ↔ home (L u) = home (L v) := by
  obtain ⟨d,y⟩ := a.2 u
  obtain ⟨e,z⟩ := a.2 v
  have atFoot : f (L u) = f (L v) ↔ P (L u) = P (L v) := by
    rw [ext]
    rcases a.1 with rfl|rfl
    · exact ⟨fun h => ⟨h,(Eq.symm d).trans (h.trans e)⟩,And.left⟩
    · exact ⟨fun h => ⟨(Eq.trans d h).trans (Eq.symm e),h⟩,And.right⟩
  rw [y,z] at atFoot
  exact atFoot.trans (D.point _ _)

def vec (x : Fin 4) : G := ⟨x.val,by omega⟩
theorem at_vec (x : Fin 4) : visibleAt (spell (vec x)) = x := by
  rw [visibleAt,reach]; revert x; decide

variable {o : Bool}

theorem twin_sign (D : Data P k) (a : Leg P f L) (B : Band P j b) {s : Fin 4}
    (fold : ∀ u, visibleAt (L u) = foldTo j s (visibleAt u))
    (h : Reads o f) (u : Path) (x : Fin 4) (eq : foldTo j s (visibleAt u) = foldTo j s x) :
    ∃ v, visibleAt v = x ∧ f v = f u := by
  let v := spell (vec x)
  let w := spell (gmul z (vec x))
  have p : visibleAt v = x := at_vec _
  have t : visibleAt w = x := by
    unfold visibleAt w; rw [reach]; exact (by decide : ∀ x, Context.visible (gmul z (vec x)) = x) _
  have ne : home (L v) ≠ home (L w) := by
    intro n
    have bad := h.sign _ _ (p.trans t.symm) ((leg_iff D a _ _).mpr n)
    unfold output v w at bad; rw [reach,reach] at bad
    exact (by decide : ∀ k x, project k (vec x) ≠ project k (gmul z (vec x))) _ _ bad
  have two : ∀ j b g t, band j b g → band j b t → Context.visible g = Context.visible t →
      t = g ∨ t = gmul z g := by unfold band; decide +kernel
  have opt (r) (m : visibleAt (L r) = foldTo j s x) :
      home (L r) = home (L v) ∨ home (L r) = gmul z (home (L v)) :=
    two _ _ _ _ ((B _).mp (a.2 v).1) ((B _).mp (a.2 r).1)
      ((fold v).trans ((congrArg (foldTo j s) p).trans m.symm))
  have e := (opt w ((fold w).trans (congrArg (foldTo j s) t))).resolve_left ne.symm
  rcases opt u ((fold u).trans eq) with d|d
  · exact ⟨v,p,(leg_iff D a _ _).mpr d.symm⟩
  · exact ⟨w,t,(leg_iff D a _ _).mpr (e.trans d.symm)⟩

#print axioms legs
#print axioms leg_iff
#print axioms at_vec
#print axioms twin_sign
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference
