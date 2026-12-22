import FeedResult

/-! Tight one-bit repairs force their own descent to both transports. An explicit implementation maintains the two copies locally, establishing the limit on physical transmission claims. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry.Feed
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 16000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {k : Bool} {u v w : Path} {f : Depth} {Y : Type}
variable {g : Depth} {o : Bool} {i j l d : Key} {x y : E}
variable {a b : Bool} {r s t p q : Key} {P : Chart}

variable {z : Path → Bool} {c e : Kit}

def implements (f : Depth) (z : Path → Bool) (l : Key) :=
  Recovers (addBit f z) (fun w => f (l::w))

theorem enough {Q : Path → Fin 4} (need : needs f Q l)
    (supply : forecasts (fun w => (f w,Q w)) f) (act : implements f z l) :
    forecasts (addBit f z) f := by
  intro t
  refine criterion.mpr fun u v eq => ?_
  have d : f u = f v := congrArg Prod.fst eq
  have same := (need.1 u v d).mp (criterion.mp act _ _ eq)
  exact criterion.mp (supply t) _ _ (Prod.ext d same)

/-- Tightness forces the bit to descend to this transport. A bit that
varied inside one transport class would have used up both of its values,
leaving none for the other response at this same depth. -/
theorem descends {Q : Path → Fin 4} (need : needs f Q l) (h : Reads o f)
    (act : implements f z l) :
    Recovers (output o) z := by
  apply criterion.mpr
  intro u v eq
  obtain ⟨w,d,n⟩ := need.2.1 u
  have p : z u ≠ z w := fun same => n (criterion.mp act _ _ (Prod.ext d same))
  have t : f (l::u) = f (l::v) :=
    h.via _ _ (by rw [apply_letter,apply_letter,eq])
  have q : z v ≠ z w := fun same => n (t.trans (criterion.mp act _ _
    (Prod.ext ((h.via _ _ eq).symm.trans d) same)))
  exact (by decide : ∀ a b c : Bool, a ≠ c → b ≠ c → a = b) _ _ _ p q

theorem update (j l : Key) (u : Path) :
    sideBit j (l::u) = (sideBit j u ^^ marker j l) := by
  exact (by decide +kernel : ∀ j l x, Two.chi (Context.visible (gmul (mark l) x)) (axis j) =
    (Two.chi (Context.visible x) (axis j) ^^ marker j l)) j l (home u)

theorem no_wire (h : Reads o f)
    (rest : ∀ u v, addBit f (sideBit j) u = addBit f (sideBit j) v ↔
      output o u = output o v) :
    runs (wire (addBit f (sideBit j))) ∧ ∀ l, implements f (sideBit j) l := by
  have step (l : Key) : implements f (sideBit j) l :=
    criterion.mpr fun u v e => h.via _ _ (by rw [apply_letter,apply_letter,(rest _ _).mp e])
  refine ⟨executable.mpr fun l => criterion.mpr fun u v d => ?_,step⟩
  have same : sideBit j u = sideBit j v := congrArg Prod.snd d
  exact Prod.ext (criterion.mp (step l) u v d) (by
    change sideBit j (l::u) = sideBit j (l::v)
    rw [update,update,same])

theorem rename (act : implements f z l) : implements f (fun u => !(z u)) l := by
  apply criterion.mpr
  intro u v eq
  have b : (!z u) = (!z v) := congrArg Prod.snd eq
  have same : f u = f v := congrArg Prod.fst eq
  exact criterion.mp act u v (Prod.ext same
    ((by decide : ∀ a b : Bool, (!a) = (!b) → a = b) _ _ b))

/-- A single fixed write suffices to pin down every common Boolean repair,
including history-dependent ones. Both arms can then maintain their own copy
with only the shared command. -/
theorem single_bit (D : Data P k) (q : Quotients c e k) (feet : Feet P)
    (B : Band P j b) (rect : Rectangle P) :
    (runs (wire (addBit (left P) (sideBit j))) ∧ runs (wire (addBit (right P) (sideBit j)))) ∧
    ∃ l, ∀ z : Path → Bool,
      (implements (left P) z l ∧ implements (right P) z l ↔
        z = sideBit j ∨ z = fun w => !(sideBit j w)) := by
  obtain ⟨L,R,h⟩ := selections feet
  obtain ⟨s,_,n,_,_,fold⟩ := grid_rank D h B rect
  obtain ⟨r,fit⟩ := (recognize_band q B (legs h).1 n (fun w => (fold w).1)).1.1
  obtain ⟨_,_,_,leftEq,rightEq,all⟩ := fix_both D q B rect h fit
  have first := no_wire D.first (j := j) (fun u v => (leftEq u v).trans (q.1 u v))
  have second := no_wire D.second (j := j) (fun u v => (rightEq u v).trans (q.2 u v))
  obtain ⟨i,t,_,x,y,m,u,_⟩ := reciprocal D h B rect
  obtain ⟨a1,b1,Lf⟩ := compress D.first x (off_axis x)
  obtain ⟨a2,b2,Rf⟩ := compress D.second y (off_axis y)
  obtain ⟨l,n1,n2⟩ := free_key (hidden i a1 b1) (hidden t a2 b2)
  have g := required D.first Lf x y m n1
  have d := required D.second Rf y x u n2
  refine ⟨⟨first.1,second.1⟩,l,fun z => ⟨fun ⟨a,b⟩ => ?_,?_⟩⟩
  · have com : Common c e z :=
      ⟨fun u v p => criterion.mp (descends g D.first a) _ _ ((q.1 _ _).mp p),
       fun u v p => criterion.mp (descends d D.second b) _ _ ((q.2 _ _).mp p)⟩
    have one := (future_iff D.first (z := z)).mpr
      (enough g ((m _ _ y.2.1).mpr (criterion.mpr fun _ _ e => e)) a)
    have two := (future_iff D.second (z := z)).mpr
      (enough d ((u _ _ x.2.1).mpr (criterion.mpr fun _ _ e => e)) b)
    exact unique_bit ((all z com).1.mp ((patch_iff_ready D q B rect h fit com).mpr ⟨one,two⟩))
  · rintro (rfl|rfl)
    · exact ⟨first.2 l,second.2 l⟩
    · exact ⟨rename (first.2 l),rename (second.2 l)⟩

theorem copies (D : Data P k) (j : Key) (u v : Path) :
    (addBit (left P) (sideBit j) u,addBit (right P) (sideBit j) u) =
    (addBit (left P) (sideBit j) v,addBit (right P) (sideBit j) v) ↔ P u = P v := by
  constructor
  · intro h
    exact (ext P u v).mpr ⟨congrArg (fun a => a.1.1) h,congrArg (fun a => a.2.1) h⟩
  · intro h
    have t : sideBit j u = sideBit j v := by
      unfold sideBit visibleAt; rw [(D.point u v).mp h]
    obtain ⟨m,n⟩ := (ext P u v).mp h
    unfold addBit; rw [m,n,t]

open Return in
theorem realized_grids (pt : Point) :
    Reuse example16 pt ∧ ∃ A c e, Decorates twist tt 0 0 A ∧ Table A H ∧
      Quotients c e false ∧ ∀ j b, let P := exampleBand false j b
        Candidate example16 pt A c e P ∧ Data P false ∧ Rectangle P ∧ gridResult P false j ∧
        runs (wire (addBit (left P) (sideBit j))) ∧ runs (wire (addBit (right P) (sideBit j))) ∧
        ∃ l, ∀ z : Path → Bool,
          (implements (left P) z l ∧ implements (right P) z l ↔
            z = sideBit j ∨ z = fun w => !(sideBit j w)) := by
  obtain ⟨reuse,_,A,c,e,d,T,q,_,y⟩ := same_machine pt
  refine ⟨reuse,A,c,e,d,T,q,fun j b => ?_⟩
  have C := (y j b).1
  have reg := example16.regular_iff.mp realized
  obtain ⟨_,_,feet,rect⟩ := band_join reg pt q C.1.first C.1.second j b
  have D := observed reg C.1 q C.2.1
  have B := band_model false j b
  obtain ⟨⟨leftRun,rightRun⟩,sharp⟩ := single_bit D q feet B rect
  exact ⟨C,D,rect,grid D feet B rect,leftRun,rightRun,sharp⟩

#print axioms enough
#print axioms descends
#print axioms update
#print axioms no_wire
#print axioms rename
#print axioms single_bit
#print axioms copies
#print axioms realized_grids
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry.Feed
