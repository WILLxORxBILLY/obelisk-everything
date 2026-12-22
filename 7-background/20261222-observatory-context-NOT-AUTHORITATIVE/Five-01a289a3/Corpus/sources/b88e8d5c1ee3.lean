import OneQuestion

/-! The extra sensor can be the idle test of the second field. It need
not detect parity or time. Reading that test and branching on a calibrated
transport are explicit permissions. We also give an active-otherness
version if a chosen active comparison input can be supplied. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React
open Joint Return Privilege Auxiliary Circuit
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option maxHeartbeats 6000000
open Circuit.Routes
variable {c : Kit} {t : Bool} {s : Send} {A : Dec}
set_option synthInstance.maxSize 4096

variable {view : X → E} {mode : Bool}

def idle (y : X) : Bool := y.2 == 0

theorem blank_pair (r : Reuse m x)
    (cal : ∀ w, view (act m w x) = project mode (home w)) :
    ∃ b : V, b ≠ 0 ∧ view (0,0) = view (0,b) := by
  obtain ⟨w,e⟩ := onto r x (0,0)
  have pick : ∃ a b c, perm a b c ∧ ∀ g,
      project mode g = project mode (gmul (home [a,b,c]) g) := by
    cases mode
    · exact ⟨1,0,2,by unfold perm; decide,by decide +kernel⟩
    · exact ⟨0,1,2,by unfold perm; decide,by decide +kernel⟩
  obtain ⟨a,b,c,tr,proj⟩ := pick
  let y := act m [a,b,c] (0,0)
  have l : y.1 = 0 := closedTri m tr (0,0)
  have n : y ≠ (0,0) := triangle m tr (0,0)
  have v : view (0,0) = view y := by
    have j := proj (home w)
    rw [← (Joint.append false (wired false) [a,b,c] w).1,← cal,← cal,e] at j
    unfold act at j e; rw [at_append,e] at j
    exact j
  exact ⟨y.2,fun q => n (Prod.ext l q),v.trans (congrArg view (Prod.ext l rfl))⟩

theorem questions (r : Reuse m x)
    (cal : ∀ w, view (act m w x) = project mode (home w)) :
    Splits view idle ∧ ∃ a : V, a ≠ 0 ∧ Splits view (fun y => Two.chi y.2 a) := by
  obtain ⟨b,n,e⟩ := blank_pair r cal
  obtain ⟨a,h,k⟩ := (by decide +kernel : ∀ b : V, b ≠ 0 →
    ∃ a : V, a ≠ 0 ∧ Two.chi 0 a ≠ Two.chi b a) b n
  exact ⟨⟨_,_,e,(by decide : ∀ b : V, b ≠ 0 → idle (0,0) ≠ idle (0,b)) b n⟩,a,h,_,_,e,k⟩

def Operational (m : Machine) (x : X) (d : Path) (A : Dec) :=
  ∃ kit view probe undo yes, Reading m x A kit ∧ Labelled m x kit view ∧
    (∀ e y, act m (undo e) (act m (probe e) y) = y) ∧
    Implements m x d (execute m view idle (single d probe undo yes))

theorem operational_iff (f : Bulk) (hf : Blind f) (g : G) (hg : Central g) (odd : aa g = 1)
    (a : Fin 4) (l : I) (ha : Decorates f g a l A) (r : Reuse m x) (h : Swap m i j d) :
    Operational m x d A ↔ m.Regular ∧ Matches f twist := by
  have boundary := bulk_iff f hf g hg odd a l ha r h
  constructor
  · rintro ⟨kit,view,probe,undo,yes,read,_,_,impl⟩
    have reg := (switch_iff r h).mp ⟨_,impl⟩
    exact boundary.mp ⟨(works_iff r h).mpr reg,_,read⟩
  · intro both
    obtain ⟨_,kit,read⟩ := boundary.mpr both
    obtain ⟨t,tab⟩ := available f hf g hg odd a l ha
    obtain ⟨s,p⟩ := (realizations tab).1 kit read.1
    obtain ⟨v,lab,k,cal⟩ := calibrated r p read.2 both.1
    obtain ⟨probe,undo,yes,clean,impl⟩ := once r h both.1 cal (questions r cal).1
    exact ⟨kit,v,probe,undo,yes,read,lab,clean,impl⟩

theorem no_access (r : Reuse m x) (h : Swap m i j d) (p : Models c t s)
    (b : CommonBit m x c) (lab : Labelled m x c view) (pl : Plan) :
    ¬Implements m x d (execute m view (fun _ => false) pl) := by
  intro yes
  obtain ⟨_,_,_,no⟩ := need_sensor r h p b lab yes
  exact no rfl

#print axioms blank_pair
#print axioms questions
#print axioms operational_iff
#print axioms no_access
end TwistStudy.Memory.React
