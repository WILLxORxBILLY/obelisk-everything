import RefOrder

/-! Choose words for the two actual geometric setpoints. Only their images enter the argument. Their visible displacements are independent of the word representatives. -/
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
def FeetAt (P : Chart) (L R : Path → Path) :=
  ∀ w, P (L w) = Obelisk.radialSetpoint (P w) ∧ P (R w) = Obelisk.verticalSetpoint (P w)

theorem selections (d : Feet P) : ∃ L R, FeetAt P L R :=
  ⟨fun w => Classical.choose (d w).1,fun w => Classical.choose (d w).2,
    fun w => ⟨Classical.choose_spec (d w).1,Classical.choose_spec (d w).2⟩⟩

theorem depths (h : FeetAt P L R) (w : Path) :
    Diagonal P (L w) ∧ left P (L w) = left P w ∧
      Diagonal P (R w) ∧ right P (R w) = right P w := by
  unfold Diagonal left right
  rw [(h w).1,(h w).2]
  simp only [Obelisk.radialSetpoint,Obelisk.verticalSetpoint,Obelisk.pairX,Obelisk.pairY]
  grind

structure Data (P : Chart) (k : Bool) : Prop where
  point : ∀ u v, P u = P v ↔ home u = home v
  first : Reads k (left P)
  second : Reads (!k) (right P)

theorem observed (reg : m.Regular) (J : Join m x A P c e) (q : Quotients c e k)
    (p : FaithfulPoint m x P) : Data P k :=
  ⟨fun u v => (p u v).trans (Joint.same m (m.regular_iff.mpr reg) x u v),
    (reads reg J q p).1,(reads reg J q p).2⟩

theorem same_foot (D : Data P k) (h : FeetAt P L R) (u v : Path) :
    (left P u = left P v → home (L u) = home (L v)) ∧
    (right P u = right P v → home (R u) = home (R v)) := by
  obtain ⟨a,b,c,d⟩ := depths h u
  obtain ⟨e,f,g,t⟩ := depths h v
  constructor
  · intro z
    have y := b.trans (z.trans f.symm)
    exact (D.point _ _).mp ((ext _ _ _).mpr ⟨y,(Eq.symm a).trans (y.trans e)⟩)
  · intro z
    have y := d.trans (z.trans t.symm)
    exact (D.point _ _).mp ((ext _ _ _).mpr ⟨(Eq.trans c y).trans (Eq.symm g),y⟩)

theorem at_point (D : Data P k) (h : FeetAt P L R) (a : Diagonal P w) :
    home (L w) = home w ∧ home (R w) = home w := by
  obtain ⟨e,b,g,d⟩ := depths h w
  exact ⟨(D.point _ _).mp ((ext _ _ _).mpr ⟨b,(Eq.symm e).trans (b.trans a)⟩),
    (D.point _ _).mp ((ext _ _ _).mpr ⟨(Eq.trans g d).trans (Eq.symm a),d⟩)⟩

theorem mix_at (D : Data P k) (a : visibleAt u = visibleAt v) :
    ∃ w, visibleAt w = visibleAt u ∧ left P w = left P u ∧ right P w = right P v := by
  obtain ⟨g,l,t⟩ := (same_block k (home u) (home v)).mpr a
  have y : output k (spell g) = output k u := by unfold output; rwa [reach]
  exact ⟨_,vis_of_output y,D.first.via _ _ y,
    D.second.via _ _ (by unfold output; rwa [reach])⟩

theorem cross (D : Data P k) (h : FeetAt P L R) (a : visibleAt u = visibleAt v)
    (z : visibleAt (L u) = visibleAt (R v)) : visibleAt (L u) = visibleAt u := by
  obtain ⟨w,t,f,g⟩ := mix_at D a
  obtain ⟨y,b,l,r⟩ := mix_at D z
  have m := (D.point y w).mp ((ext _ _ _).mpr
    ⟨l.trans ((depths h _).2.1.trans f.symm),r.trans ((depths h _).2.2.2.trans g.symm)⟩)
  exact b.symm.trans ((congrArg Context.visible m).trans t)

theorem fixed_line (D : Data P k) (h : FeetAt P L R) (B : Band P j b)
    (a : onLine j (visibleAt w)) :
    visibleAt (L w) = visibleAt w ∧ visibleAt (R w) = visibleAt w := by
  have hit : ∀ j b k g, onLine j (Context.visible g) →
      ∃ l, band j b l ∧ project k g = project k l := by
    unfold onLine band axis; decide +kernel
  obtain ⟨g,f,t⟩ := hit j b k (home w) a
  obtain ⟨y,m,n⟩ := hit j b (!k) (home w) a
  have one : output k w = output k (spell g) := by unfold output; rwa [reach]
  have two : output (!k) w = output (!k) (spell y) := by unfold output; rwa [reach]
  have d := (at_point D h ((B (spell g)).mpr (by rwa [reach]))).1
  have e := (at_point D h ((B (spell y)).mpr (by rwa [reach]))).2
  constructor
  · exact (congrArg Context.visible (((same_foot D h _ _).1
      (D.first.via _ _ one)).trans d)).trans (vis_of_output one).symm
  · exact (congrArg Context.visible (((same_foot D h _ _).2
      (D.second.via _ _ two)).trans e)).trans (vis_of_output two).symm

#print axioms selections
#print axioms depths
#print axioms observed
#print axioms same_foot
#print axioms at_point
#print axioms mix_at
#print axioms cross
#print axioms fixed_line
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference
