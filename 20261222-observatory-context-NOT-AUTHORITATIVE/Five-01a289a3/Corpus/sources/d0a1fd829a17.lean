import LiveFive
import FutureOnly

/-! The bulk hypotheses and legal order reading retain exactly their
earlier scope. The experiment concerns prediction from an observed
write alone, with both handoffs allowed at every step. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096
open Privilege
variable {m : Return.Machine} {x y : Point} {s i j k : Label} {b d : Bool}

open Circuit.Routes

theorem from_one (r : Reuse m x) (s : Label) (b d : Bool) (y : Point) (i : Label) :
    (∀ h k : Hist s, edge (moves m) x h = (y,i) →
      observe (moves m) x h = observe (moves m) x k →
      reply (follow d) b h = reply (follow d) b k) ↔ m.Regular :=
  (one_edge (abc r) (split_record r) s b d y i).trans (fixed_iff r)

theorem key_results (r : Reuse m x) (s : Label) (b d : Bool) :
    (Solves (moves m) x s b (follow d) ↔ m.Regular) ∧
    (Recovers (observe (moves m) x (s := s)) (live b) ↔ m.Regular) ∧
    (Descends (moves m) x s b d ↔ m.Regular) ∧
    (Continues (moves m) x s b ↔ m.Regular) ∧
    (Recovers (hidden (moves m) x (s := s)) roles ↔ m.Regular) := by
  have p := abc r
  have t := split_record r
  have dec : Solves (moves m) x s b (follow d) ↔ m.Regular := by
    rw [policy_iff p t,or_iff_left (follows d).2,fixed_iff r]
  refine ⟨dec,?_,(descent p t s b d).trans (fixed_iff r),
    (continues_iff p t s b).trans (fixed_iff r),(relative_iff p t s).trans (fixed_iff r)⟩
  constructor
  · intro h
    apply dec.mp
    apply criterion.mpr
    intro u v e
    obtain ⟨a,l⟩ := (unique _ _ _ _).mp (criterion.mp h u v e)
    unfold reply; rw [a,l]
  · intro a
    apply criterion.mpr
    intro u v e
    have k := predictable p ((fixed_iff r).mpr a) b u v e
    exact (unique _ _ _ _).mpr ⟨congrArg Prod.snd (congrArg Prod.fst k),congrArg Prod.snd k⟩

theorem one_turn (r : Reuse m x) (s : Label) (b : Bool)
    (q : Policy) (v : Valid q) (c : Compatible i q) :
    Solves (moves m) x s b q ↔ m.Regular := by
  rw [policy_iff (abc r) (split_record r),or_iff_left (breaks q v c),fixed_iff r]

def SomeDevice (g : Moves) (x : Point) (s : Label) (b : Bool) :=
  ∃ u v, Productive u v ∧ DeviceRead g x s b u v

theorem device_selection (r : Reuse m x) (s : Label) (b : Bool) :
    SomeDevice (moves m) x s b ↔ m.Regular := by
  have k (u v) (h : Productive u v) : DeviceRead (moves m) x s b u v ↔ m.Regular := by
    obtain ⟨i,c,_,e⟩ := h
    exact (device_iff (abc r) (split_record r) s b u v ⟨i,c,e⟩).trans (fixed_iff r)
  constructor
  · rintro ⟨u,v,p,h⟩; exact (k u v p).mp h
  · intro a
    have e := (held _ exists_device.2.1).2.1
    exact ⟨_,_,e,(k _ _ e).mpr a⟩

theorem to_contact (r : Reuse m x) (s : Label) (b : Bool) :
    SomeDevice (moves m) x s b ↔ UsesContact m :=
  (device_selection r s b).trans (necessary r).symm

theorem to_C76 {f : Bulk} {g : G} {a : Fin 4} {l : I} {A : Dec}
    (hf : Blind f) (hg : Central g) (o : aa g = 1) (ha : Decorates f g a l A)
    (r : Reuse m x) (s : Label) (b : Bool) :
    (SomeDevice (moves m) x s b ∧ ∃ kit, Reading m x A kit) ↔
      m.Regular ∧ Matches f twist := by
  rw [to_contact r]
  exact to_bulk f hf g hg o a l ha r

theorem relative_C76 {f : Bulk} {g : G} {a : Fin 4} {l : I} {A : Dec}
    (hf : Blind f) (hg : Central g) (o : aa g = 1) (ha : Decorates f g a l A)
    {rules : Raw.Rules} (r : Raw.Tests rules x) (orders : Raw.OtherOrders rules) (s : Label) :
    let m := Raw.machine r orders
    (Recovers (hidden (moves m) x (s := s)) roles ∧ ∃ kit, Reading m x A kit) ↔
      m.Regular ∧ Matches f twist := by
  have a := Raw.composed r orders
  dsimp only
  rw [((key_results a s false false).2.2.2.2).trans (necessary a).symm]
  exact to_bulk f hf g hg o _ _ ha a

#print axioms from_one
#print axioms key_results
#print axioms one_turn
#print axioms device_selection
#print axioms to_contact
#print axioms to_C76
#print axioms relative_C76
end TwistStudy.Memory.React.Formation.Handoff
