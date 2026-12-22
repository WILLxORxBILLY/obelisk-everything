import FaceSubstitution

/-! Two routes to the same selection. A finite lower bound on actual
values works even with lossy setpoint readouts. Alternatively, use
projection onto the shared interface and substitution on the arm
that detects one change of order. No counts are inputs to that route. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian
open Privilege Joint Circuit.Routes
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {m : Return.Machine} {x : Point} {c e : Kit} {t : Bool} {s : Send}
variable {A : Dec} {u v w : Path}
variable {P : Chart} {f h : Depth}

variable {s' : Send}

theorem states (J : Join m x A P c e) :
    ReadsState m x (left P) ∧ ReadsState m x (right P) :=
  ⟨fun u v a => ((ext _ _ _).mp (J.state u v a)).1,
   fun u v a => ((ext _ _ _).mp (J.state u v a)).2⟩

theorem alternatives (r : Reuse m x) (J : Join m x A P c e) (tab : Table A (prod t))
    (a : Wide (left P) 5) (b : Wide (right P) 5) (diff : ¬Agree c e) : Options m x A := by
  obtain ⟨_,p⟩ := (realizations tab).1 c J.first
  obtain ⟨_,q⟩ := (realizations tab).1 e J.second
  have h := five_read r p J.radial (states J).1 a
  have k := five_read r q J.vertical (states J).2 b
  apply Classical.byContradiction
  intro none
  exact diff (fun u v =>
    ⟨fun l => Classical.byContradiction fun n => none ⟨c,e,J.first,J.second,h,k,u,v,l,n⟩,
     fun l => Classical.byContradiction fun n => none ⟨e,c,J.second,J.first,k,h,u,v,l,n⟩⟩)

theorem nine (r : Reuse m x) (J : Join m x A P c e) (tab : Table A (prod t))
    (a : Wide (left P) 5) (b : Wide (right P) 5) (z : Wide P 9) : Options m x A := by
  apply alternatives r J tab a b
  intro eq
  obtain ⟨s,p⟩ := (realizations tab).1 c J.first
  apply (by decide : ¬9 ≤ 8)
  exact width z (away t s) fun u v l => (ext _ _ _).mpr
    ⟨J.radial _ _ ((p _ _).mpr l),J.vertical _ _ ((eq _ _).mp ((p _ _).mpr l))⟩

theorem projected {n : Nat} (a : Wide f n)
    (b : ∀ u, ∃ v, f v = f u ∧ h v = f u) : Wide h n := by
  obtain ⟨r,e⟩ := a
  let F i := Classical.choose (b (r i))
  have l i : h (F i) = f (r i) := (Classical.choose_spec (b (r i))).2
  exact ⟨F,fun i j k => e _ _ ((l i).symm.trans (k.trans (l j)))⟩

theorem one (p : Models c t s) (q : FromKit c f) (g : Substitute f)
    (z : FromKit e h) (o : OrderTest f) (off : ∃ u, f u ≠ h u)
    (feet : ∀ u, ∃ v, f v = f u ∧ h v = f u) :
    Wide f 5 ∧ Wide h 5 ∧ ¬Agree c e := by
  have a := separates p q g o
  have b := fewer (full_arm p a o) (by decide : 5 ≤ 8)
  refine ⟨b,projected b feet,fun eq => ?_⟩
  obtain ⟨u,n⟩ := off
  obtain ⟨v,l,k⟩ := feet u
  exact n (k.symm.trans (z _ _ ((eq v u).mp ((a v u).mp l))))

def Gluable (P : Chart) :=
  (Substitute (left P) ∧ OrderTest (left P)) ∨
  (Substitute (right P) ∧ OrderTest (right P))

theorem detects_arm (o : OrderTest P) (l : Substitute (left P)) (k : Substitute (right P)) :
    Gluable P := by
  obtain ⟨u,v,h⟩ := o
  by_cases a : left P (u++v) = left P (v++u)
  · exact .inr ⟨k,u,v,fun b => h ((ext _ _ _).mpr ⟨a,b⟩)⟩
  · exact .inl ⟨l,u,v,a⟩

theorem selected (r : Reuse m x) (J : Join m x A P c e) (tab : Table A (prod t))
    (d : Feet P) (n : OpenPair P) (sub : Gluable P) :
    Wide (left P) 5 ∧ Wide (right P) 5 ∧ ¬Agree c e ∧ Options m x A := by
  have k := (feet_iff _).mp d
  have init : Wide (left P) 5 ∧ Wide (right P) 5 ∧ ¬Agree c e := by
    rcases sub with ⟨g,o⟩|⟨g,o⟩
    · obtain ⟨_,p⟩ := (realizations tab).1 c J.first
      exact one p J.radial g J.vertical o n (fun u => (k u).1)
    · obtain ⟨_,p⟩ := (realizations tab).1 e J.second
      obtain ⟨w,h⟩ := n
      have aux (u) : ∃ v, right P v = right P u ∧ left P v = right P u := by
        obtain ⟨v,l,a⟩ := (k u).2
        exact ⟨v,a,l⟩
      obtain ⟨a,b,z⟩ := one p J.vertical g J.radial o ⟨w,Ne.symm h⟩ aux
      exact ⟨b,a,fun t => z (fun u v => (t u v).symm)⟩
  exact ⟨init.1,init.2.1,init.2.2,alternatives r J tab init.1 init.2.1 init.2.2⟩

theorem test_of_faithful (p : FaithfulPoint m x P) : OrderTest P :=
  ⟨[0],[1],fun z => order m (i := 0) (j := 1) (k := 2) (by unfold perm; decide)
    x ((p _ _).mp z)⟩

open Return in
theorem wide_faithful (r : Reuse m x) (p : FaithfulPoint m x P) : Wide P 16 := by
  let F (i : G) := Classical.choose (onto r x (state i))
  have l (i) : Joint.actual m x (F i) = state i := Classical.choose_spec (onto r x (state i))
  refine ⟨F,fun i j a => ?_⟩
  have b := (l i).symm.trans (((p _ _).mp a).trans (l j))
  exact (by decide +kernel : ∀ i j, state i = state j → i = j) _ _ b

#print axioms states
#print axioms alternatives
#print axioms nine
#print axioms projected
#print axioms one
#print axioms detects_arm
#print axioms selected
#print axioms test_of_faithful
#print axioms wide_faithful
end TwistStudy.Memory.React.Formation.Handoff.Meridian
