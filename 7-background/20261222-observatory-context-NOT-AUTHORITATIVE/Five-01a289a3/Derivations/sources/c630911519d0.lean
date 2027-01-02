import LiveSelection

/-! For a modeled order-sensitive reading, over each fixed observed
write the extra field answer identifies precisely the changed transport
class. Both field answers are generated using the existing product. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096
open Privilege
variable {m : Return.Machine} {x y : Point} {s i j k : Label} {b d : Bool}

open Circuit.Routes

theorem at_write (r : Reuse m x) (b d : Bool) (u v : Hist s)
    (e : observe (moves m) x u = observe (moves m) x v) :
    reply (follow d) b u = reply (follow d) b v ↔
      trace m x u.path = trace m x v.path := by
  have k := (observed (abc r) u v).mp e
  have q : u.last = v.last := congrArg Prod.snd k
  have z : eval (moves m) x u.path = eval (moves m) x v.path := congrArg Prod.fst k
  rw [eval_same,eval_same] at z
  unfold reply follow color
  rw [q,unique_color,same_odd z,parity_home,parity_home]
  exact (by decide : ∀ b c d : Bool, (b ^^ !c) = (b ^^ !d) ↔ c = d) _ _ _

theorem field_transport {c : Joint.Kit} {t : Bool} {send : Joint.Send} {w : Word}
    (r : Reuse m x) (h : Swap m i j w) (p : Joint.Models c t send) (a : Joint.CommonBit m x c)
    (b d : Bool) (u v : Hist s) (e : observe (moves m) x u = observe (moves m) x v) :
    reply (follow d) b u = reply (follow d) b v ↔
      Joint.Equivalent (after c w) u.path v.path := by
  have k := (observed (abc r) _ _).mp e
  have z : eval (moves m) x u.path = eval (moves m) x v.path := congrArg Prod.fst k
  rw [eval_same,eval_same] at z
  rw [at_write r b d u v e]
  have l := transport_eq r h p a u.path v.path
  simp only [logPair,Prod.mk.injEq,act,z,true_and] at l
  exact l

theorem boundary_action {f : Bulk} {g : G} {a : Fin 4} {l : I} {A : Dec} {c : Joint.Kit} {w : Word}
    (hf : Blind f) (hg : Central g) (o : aa g = 1) (ha : Decorates f g a l A)
    (r : Reuse m x) (h : Swap m i j w) (read : Reading m x A c)
    (next : Descends (moves m) x s b d) :
    Reading m x A (after c w) ∧ Table A H ∧ Matches f twist ∧ Changes f g a := by
  have reg := (key_results r s b d).2.2.1.mp next
  obtain ⟨_,_,second,_,_,_,_,rest⟩ := bulk f hf g hg o a l ha r h read ((works_iff r h).mpr reg)
  exact ⟨second,rest⟩

#print axioms at_write
#print axioms field_transport
#print axioms boundary_action
end TwistStudy.Memory.React.Formation.Handoff
