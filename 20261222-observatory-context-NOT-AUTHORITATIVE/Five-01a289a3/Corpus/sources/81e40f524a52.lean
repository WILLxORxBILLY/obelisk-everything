import OrderToBulk

/-! One untwisted legal kit works on both asymmetric machines, even
though they require different amounts of memory to keep a second full
history. The regular history alone also survives a zero bulk. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React
open Joint Return Privilege Auxiliary Circuit
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option maxHeartbeats 6000000
open Circuit.Routes
variable {c : Kit} {t : Bool} {s : Send} {A : Dec}
set_option synthInstance.maxSize 4096

namespace Long
def quotient (x : X) : E := ⟨rot x % 4 + 4*(x.1.val/2),by omega⟩
theorem projected (w : Path) :
    quotient (act machine w (0,0)) = away false (wired false) w := by
  induction w with
  | nil => rfl
  | cons i w ih =>
    rw [away,← ih]
    exact (by decide +kernel : ∀ i : Key, ∀ a b : V,
      quotient (step machine i (a,b)) =
      prod false (wired false i) (quotient (a,b))) i _ _

theorem reading (p : Models c false (wired false)) (x : X) :
    CommonBit machine x c := by
  apply shares p ((sensitive p).mpr (wired_active _ _))
  intro u v e
  have eq := unif (reuse x) u v x e (0,0)
  rw [p,← projected,← projected]
  exact congrArg quotient eq
end Long

def RivalCase (m : Machine) (x : X) (c : Kit) (k : Nat) :=
  Reuse m x ∧ Swap m 0 1 [0,0] ∧ CommonBit m x c ∧
  Exact m x [0,0] k ∧ ¬Works m x [0,0] ∧
  ¬CommonBit m x (after c [0,0]) ∧ Least m x (after c [0,0]) 32

theorem rival (p : Models c false (wired false)) (bad : ¬m.Regular)
    (b : CommonBit m x c) {n : Nat}
    (a : Reuse m x ∧ Swap m 0 1 [0,0] ∧ Exact m x [0,0] n) :
    RivalCase m x c n := by
  obtain ⟨r,h,j⟩ := a
  have no := mt (works_iff r h).mp bad
  exact ⟨r,h,b,j,no,mt (share_after r h p b).mp no,extra_bit r bad h p b⟩

theorem controls_zero :
    ∃ A c, Decorates zero tt 0 0 A ∧ Table A D ∧ Legal A c ∧ Legal A (after c [0,0]) ∧
    DirectAB c ∧ ¬DirectAB (after c [0,0]) ∧
    ∀ x, RivalCase Control.machine x c 2 ∧ RivalCase Long.machine x c 4 ∧
      Works example16 x [0,0] ∧ ¬CommonBit example16 x c := by
  obtain ⟨A,_,c,_,ha,_,tab,_,legal,_,p,_⟩ := wired_kits
  have ca (x) := shares p ((sensitive p).mpr (wired_active _ _)) (Rival.descends p x)
  have direct : DirectAB c := (p _ _).mpr (by decide)
  obtain ⟨r,h,_⟩ := (witnesses (0,0)).2.1
  have no := (different r h p (ca _)).2.2
  refine ⟨A,c,ha,tab,legal,legal_after tab legal _,direct,fun e => (no.mp e) direct,fun x => ?_⟩
  obtain ⟨⟨u,v,_⟩,a,b⟩ := witnesses x
  refine ⟨rival p Control.failure.2 (ca x) a,rival p Long.bad (Long.reading p x) b,
    (works_iff u v).mpr (example16.regular_iff.mp realized),fun yes => ?_⟩
  have law := (Joint.exact p realized x ((sensitive p).mpr (wired_active _ _))).1.mp yes
  exact Bool.false_ne_true ((branch p (wired_orders p).1).mp law)

theorem twisted_rival :
    ∃ A c, Decorates twist tt 0 0 A ∧ Table A H ∧ Legal A c ∧
      ∀ x, Reading Control.machine x A c ∧ ¬Works Control.machine x [0,0] := by
  obtain ⟨_,A,_,c,_,ha,_,tab,_,legal,_,p⟩ := wired_kits
  refine ⟨A,c,ha,tab,legal,fun x => ?_⟩
  obtain ⟨r,h,_⟩ := (witnesses x).2.1
  exact ⟨⟨legal,shares p ((sensitive p).mpr (wired_active _ _)) (Rival.descends p x)⟩,
    mt (works_iff r h).mp Control.failure.2⟩

#print axioms Long.reading
#print axioms controls_zero
#print axioms twisted_rival
#print axioms Long.projected
#print axioms rival
end TwistStudy.Memory.React
