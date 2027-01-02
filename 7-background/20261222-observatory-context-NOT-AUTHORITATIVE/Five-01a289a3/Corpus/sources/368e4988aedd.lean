import ObeliskV6.Bridges.RawBoundary

/-! The choice here is a reversible contact bit and the six-step quiet-substitution test for the supplied order transport. -/

namespace ObeliskV6.Bridges.ExchangeSelectors
open Obelisk.Readings.ClosureMemory
open Obelisk.Readings.PortRecovery (V xor F)
open ObeliskV6.Bridges.QuaternionFourClass
open ObeliskV6.Bridges.GluingRecovery
open ObeliskV6.Bridges.CosetTransport
/-! The contact report is an online reversible extension with composition.
For any shared order reading, its missing information over the endpoint
is precisely the changed transport class. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace React.Formation
open Return Joint Privilege React
variable {m : Machine} {x y z : X} {i j k : Key} {u v d : Path}
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096

variable {c : Kit} {t : Bool} {s : Send}

def update (m : Machine) (i : Key) (p : X × Bool) :=
  (step m i p.1,p.2 ^^ hit m i p.1)
def logPair (m : Machine) (x : X) (w : Path) := (act m w x,trace m x w)

theorem online_pair (m : Machine) (x : X) (i : Key) :
    (∀ w, update m i (logPair m x w) = logPair m x (i::w)) ∧
    (∀ p q, update m i p = update m i q → p = q) ∧
    (∀ p, ∃ q, update m i q = p) := by
  refine ⟨fun _ => rfl,?_,?_⟩
  · rintro ⟨y,b⟩ ⟨z,a⟩ e
    obtain ⟨l,k⟩ := Prod.mk.inj e
    have same : y = z := inj m i _ _ l
    subst z
    exact Prod.ext rfl ((by decide : ∀ a b t : Bool, (a ^^ t) = (b ^^ t) → a = b) b a
      (hit m i y) k)
  · rintro ⟨y,b⟩
    obtain ⟨z,rfl⟩ := letterOn m i y
    exact ⟨(z,b ^^ hit m i z),Prod.ext rfl
      ((by decide : ∀ a b : Bool, (a ^^ b ^^ b) = a) b (hit m i z))⟩

theorem same_odd (e : act m u x = act m v x) :
    trace m x u = trace m x v ↔ odd (home u) = odd (home v) := by
  rw [telescope,telescope,e]
  exact (by decide : ∀ a b c d : Bool, (a ^^ c ^^ d) = (b ^^ c ^^ d) ↔ a = b) _ _ _ _

theorem pair_compose (r : Reuse m x) :
    Reads (fun p : Path × Path => (logPair m x p.1,logPair m x p.2))
      (fun p => logPair m x (p.1 ++ p.2)) := by
  have add (a b : Path) : odd (home (a ++ b)) = (odd (home a) ^^ odd (home b)) := by
    rw [(Joint.append false (wired false) _ _).1]
    exact (by decide +kernel : ∀ a b, odd (gmul a b) = (odd a ^^ odd b)) _ _
  apply (fibres _ _).mpr
  rintro ⟨a,b⟩ ⟨p,q⟩ e
  simp only [logPair,Prod.mk.injEq] at e ⊢
  have eq : act m (a ++ b) x = act m (p ++ q) x :=
    (fibres _ _).mp r (a,b) (p,q) (Prod.ext e.1.1 e.2.1)
  exact ⟨eq,(same_odd eq).mpr (by rw [add,add,(same_odd e.1.1).mp e.1.2,
    (same_odd e.2.1).mp e.2.2])⟩

theorem changed (e : away t s d = 2) (w : Path) :
    away t s (change d w) =
      if odd (home w) then prod t 2 (away t s w) else away t s w := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    have k : odd (home (a::w)) = !odd (home w) :=
      (by decide +kernel : ∀ a : Key, ∀ g : G, odd (gmul (mark a) g) = !odd g) _ _
    rw [change,(Joint.append _ _ _ _).2,e,away,ih,k,away]
    exact (by decide +kernel : ∀ t a b (v : Bool),
      prod t 2 (prod t a (if v then prod t 2 b else b)) =
      (if !v then prod t 2 (prod t a b) else prod t a b)) _ _ _ _

theorem transport_eq (r : Reuse m x) (h : Swap m i j d) (p : Models c t s)
    (b : CommonBit m x c) (u v : Path) :
    logPair m x u = logPair m x v ↔ act m u x = act m v x ∧ Equivalent (after c d) u v := by
  simp only [logPair,Prod.mk.injEq]
  apply and_congr_right
  intro e
  have a := (p _ _).mp (((shares_iff r p).mp b).2 u v e)
  rw [same_odd e,equiv_after,p,changed (sign r h p b),changed (sign r h p b),a]
  exact (by decide +kernel : ∀ (a b : Bool) t k, a = b ↔
    (if a then prod t 2 k else k) = (if b then prod t 2 k else k)) _ _ _ _

end React.Formation

/-! The operational distinction is tested at the write. All comparisons
of endpoints survive on both zero-bulk controls, even though every
individual contact has a quiet substitute. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace React.Formation
open Return Joint Privilege React
variable {m : Machine} {x y z : X} {i j k : Key} {u v d : Path}
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096


def Bypassed (m : Machine) (x : X) :=
  Raw.Tests (step m) x ∧ Raw.Both (step m) x ∧ Full m ∧ ¬UsesContact m ∧
  (∀ n, Fits m x n ↔ 32 ≤ n) ∧
  ∀ a y, hit m a y = true → ∃ w, w.length ≤ 6 ∧ Quiet m y w ∧
    trace m y w ≠ trace m y [a] ∧ ∀ z, act m w z = step m a z

theorem rival_record (r : Reuse m x) (bad : ¬m.Regular) (full : Full m) : Bypassed m x := by
  have h := Raw.from_machine r
  refine ⟨h,fun u v l t y => (Raw.survives h u v l t y).mpr,full,
    mt (necessary r).mp bad,fun n => ?_,fun a y e => ?_⟩
  · rw [minimum r,ite_eq_right bad]
  · obtain ⟨w,b,p,k,q,_⟩ := bypass_hit r bad y a e
    exact ⟨w,b,p,k,q⟩

theorem controls (x : X) :
    ∃ A c, Decorates zero tt 0 0 A ∧ Table A D ∧
    Reading Control.machine x A c ∧ Reading Long.machine x A c ∧
    Bypassed Control.machine x ∧ Bypassed Long.machine x ∧
    Exact Control.machine x [0,0] 2 ∧ Exact Long.machine x [0,0] 4 := by
  obtain ⟨A,c,a,t,k,l,u,v,_,_,h,g⟩ := complete_control x
  exact ⟨A,c,a,t,k,l,rival_record (witnesses x).2.1.1 Control.failure.2 u,
    rival_record (witnesses x).2.2.1 Long.bad v,h,g⟩

theorem selection {rules : Raw.Rules} (r : Raw.Tests rules x) (o : Raw.OtherOrders rules)
    (f : Bulk) (hf : Blind f) (g : G) (hg : Central g) (oddG : aa g = 1)
    (a : Fin 4) (l : I) {A : Dec} (ha : Decorates f g a l A)
    (y : X) (i : Key) (e : hit (Raw.machine r o) i y = true) :
    let m := Raw.machine r o
    ((¬∃ w, w.length ≤ 6 ∧ Quiet m y w ∧ act m w y = step m i y) ∧
      ∃ c, Reading m x A c) ↔ m.Regular ∧ Matches f twist := by
  have h := Raw.composed r o
  dsimp only
  rw [(indispensable h y i e).trans (necessary h).symm]
  exact to_bulk f hf g hg oddG a l ha h

theorem bypass_witness :
    Bypassed Control.machine (0,0) ∧ Bypassed Long.machine (0,0) := by
  obtain ⟨_,_,_,_,_,_,a,b,_⟩ := controls (0,0)
  exact ⟨a,b⟩

end React.Formation
end ObeliskV6.Bridges.ExchangeSelectors
