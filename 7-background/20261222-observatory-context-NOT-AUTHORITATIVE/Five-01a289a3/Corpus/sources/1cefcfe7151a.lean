import FaceRotations

/-! A separate threshold for the class alone. On D, keeping each
repeat and one order distinction leaves at most two distinct points
on a composition-closed lateral interface. -/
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

def Narrow (f h : Depth) := ∃ a b : Rat, ∀ w, f w = h w → f w = a ∨ f w = b
def Keeps (P : Chart) := ∀ i : Key, P [i,i] ≠ P []

theorem thin (r : Reuse m x) (p : Models c false s) (q : Models e false s')
    (z : ReadsState m x f) (k : ReadsState m x h) (d : FromKit c f) (b : FromKit e h)
    (rep : Repeats f h) (o : OrderTest f)
    (cl : ∀ u v, f u = h u → f v = h v → f (u++v) = h (u++v)) : Narrow f h := by
  obtain ⟨u,v,n⟩ := o
  have a := shared r p d z ⟨[],u,v,n⟩
  obtain ⟨sync,dist⟩ := synchronized r p q a k d b rep
  obtain ⟨_,j,_,_,_,y,_,_⟩ := pivot r p a
  have j2 := (flipSquare q b j (rep j (d _ _ (Classical.byContradiction y)))).1
  refine ⟨h [],h [j,j],fun w eq => ?_⟩
  rw [eq]
  have two := cl w w eq eq
  have four := cl _ _ two two
  have zero (s : Send) : away false s ((w++w)++(w++w)) = away false s [] := by
    rw [(Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2]
    exact (by decide : ∀ i, D (D i i) (D i i) = 0) _
  have idle := (d _ _ ((p _ _).mpr (zero s))).symm.trans
    (four.trans (b _ _ ((q _ _).mpr (zero s'))))
  rcases (by unfold Sync; decide : ∀ i j, Sync i j →
    j = 0 ∨ j = 2 ∨ (D i i = 0 ∧ D j j = 2)) _ _ (sync w) with l|l|⟨l,g⟩
  · exact .inl (b _ _ ((q _ _).mpr l))
  · right; apply b; rw [q,l]; simp only [away,(unitE _ _).2.1,j2]
  · have bad := dist (w++w) (((Joint.append _ _ _ _).2).trans g)
    exact False.elim (bad (two.symm.trans
      ((d _ _ ((p _ _).mpr (((Joint.append _ _ _ _).2).trans l))).trans idle)))

theorem narrow (r : Reuse m x) (J : Join m x A P c e) (tab : Table A D)
    (cl : FlatProduct P) (o : OrderTest P) (rep : Keeps P) : Narrow (left P) (right P) := by
  obtain ⟨_,p⟩ := (realizations (t := false) tab).1 c J.first
  obtain ⟨_,q⟩ := (realizations (t := false) tab).1 e J.second
  obtain ⟨u,v,h⟩ := o
  obtain ⟨z,k⟩ := states J
  by_cases a : left P (u++v) = left P (v++u)
  · have n : OrderTest (right P) := ⟨u,v,fun t => h ((ext _ _ _).mpr ⟨a,t⟩)⟩
    obtain ⟨l,g,b⟩ := thin r q p k z J.vertical J.radial
      (fun i t y => rep i ((ext _ _ _).mpr ⟨y,t⟩)) n
      (fun i j l m => Eq.symm (cl _ _ l.symm m.symm))
    exact ⟨l,g,fun w e => e.symm ▸ b w e.symm⟩
  · exact thin r p q z k J.radial J.vertical
      (fun i t y => rep i ((ext _ _ _).mpr ⟨t,y⟩)) ⟨u,v,a⟩ cl

theorem fewer_three (b : Inside P) (l : Narrow (left P) (right P)) : ¬ Levels P 3 := by
  obtain ⟨a,d,m⟩ := l
  rintro ⟨f,g,h⟩
  have y (i) : left P (f i) = right P (f i) := (region b _).2.2.1.mp (g i)
  have s i := m _ (y i)
  have k (i j) (e : left P (f i) = left P (f j)) : i = j :=
    h i j ((ext _ _ _).mpr ⟨e,by rw [← y,← y,e]⟩)
  have z := k 0 1
  have t := k 0 2
  have p := k 1 2
  have := s 0
  have := s 1
  have := s 2
  grind

theorem fewer_sixteen (l : Narrow (left P) (right P)) (d : Feet P) : ¬Wide P 16 := by
  obtain ⟨a,b,h⟩ := l
  have pair u : (left P u = a ∨ left P u = b) ∧ (right P u = a ∨ right P u = b) := by
    obtain ⟨⟨v,e,k⟩,⟨w,s,t⟩⟩ := (feet_iff _).mp d u
    rw [← e,← s]; exact ⟨h v (e.trans k.symm),h w (s.trans t.symm)⟩
  intro n
  apply (by decide : ¬16 ≤ 4)
  apply width n (fun u => if left P u = a then (if right P u = a then 0 else 1)
    else if right P u = a then 2 else 3)
  intro u v eq
  have := pair u
  have := pair v
  rw [ext]; grind

theorem kept (p : FaithfulPoint m x P) : Keeps P :=
  fun i e => square m i x ((p _ _).mp e)

#print axioms thin
#print axioms narrow
#print axioms fewer_three
#print axioms fewer_sixteen
#print axioms kept
end TwistStudy.Memory.React.Formation.Handoff.Meridian
