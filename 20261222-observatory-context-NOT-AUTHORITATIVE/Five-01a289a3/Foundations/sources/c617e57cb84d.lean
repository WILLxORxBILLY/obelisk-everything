import TransportCost

/-! Derive both readings by composition in a single decorated kit.
Only the original kit is required to share an order question. The
scope of the bulk and crossing is exactly that of EndTable.end_iff. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React
open Joint Return Privilege Auxiliary Circuit
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option maxHeartbeats 6000000
open Circuit.Routes
variable {c : Kit} {t : Bool} {s : Send} {A : Dec}
set_option synthInstance.maxSize 4096

theorem share_after (r : Reuse m x) (h : Swap m i j d) (p : Models c t s)
    (b : CommonBit m x c) :
    CommonBit m x (after c d) ↔ Works m x d := by
  have q := changed_model p (sign r h p b)
  have sens := detects (different r h p b).2.1
  constructor
  · intro new
    by_cases reg : m.Regular
    · exact (works_iff r h).mpr reg
    have desc := ((shares_iff r q).mp new).2
    have lowerBound := (extra_bit r reg h p b).2 16
    have cap : Capacity m x (after c d) 16 := by
      refine ⟨fun w => name (act m w x),fun u v e => ?_⟩
      have eq : act m u x = act m v x :=
        (pack_state _).symm.trans ((congrArg state e).trans (pack_state _))
      exact ⟨eq,desc _ _ eq⟩
    exact False.elim ((by decide : ¬32 ≤ 16) (lowerBound cap))
  · intro good
    exact (shares_iff r q).mpr ⟨sens,fun u v eq => (equiv_after _ _ _ _).mpr
      (((shares_iff r p).mp b).2 _ _ ((fibres _ _).mp good u v eq))⟩

theorem bulk (f : Bulk) (hf : Blind f) (g : G) (hg : Central g) (odd : aa g = 1)
    (a : Fin 4) (l : I) (ha : Decorates f g a l A)
    (r : Reuse m x) (h : Swap m i j d) (read : Reading m x A c) (good : Works m x d) :
    m.Regular ∧ Exact m x d 1 ∧
    Reading m x A (after c d) ∧ (DirectAB (after c d) ↔ ¬DirectAB c) ∧
    EveryRepeat c ∧ EveryRepeat (after c d) ∧
    (∀ y u v, act m u y = act m v y ↔ Equivalent c u v ∧
      Equivalent c (change d u) (change d v)) ∧
    Table A H ∧ Matches f twist ∧ Changes f g a := by
  obtain ⟨t,tab⟩ := available f hf g hg odd a l ha
  obtain ⟨s,p⟩ := (realizations tab).1 c read.1
  have new := (share_after r h p read.2).mpr good
  have ok := legal_after tab read.1 d
  have diff := different r h p read.2
  obtain ⟨reg,_,_,_,u,v,_,_,both,out⟩ :=
    forces f hf g hg odd a l ha r read.1 ok read.2 new diff.1
  refine ⟨reg,small r good,⟨ok,new⟩,diff.2.2,u,v,fun y w z => ?_,out⟩
  rw [← equiv_after]; exact both _ _ _

theorem bulk_iff (f : Bulk) (hf : Blind f) (g : G) (hg : Central g) (odd : aa g = 1)
    (a : Fin 4) (l : I) (ha : Decorates f g a l A) (r : Reuse m x) (h : Swap m i j d) :
    (Works m x d ∧ ∃ kit, Reading m x A kit) ↔ m.Regular ∧ Matches f twist := by
  have p := Privilege.possible f hf g hg odd a l ha r
  rw [works_iff r h]
  rw [(rank r).2] at p
  exact p

#print axioms share_after
#print axioms bulk
#print axioms bulk_iff
end TwistStudy.Memory.React
