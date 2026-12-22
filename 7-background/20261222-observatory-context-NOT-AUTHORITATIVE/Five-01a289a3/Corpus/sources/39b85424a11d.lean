import RawBridge

/-! The contact report is an online reversible extension with composition.
For any shared order reading, its missing information over the endpoint
is precisely the changed transport class. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation
open Return Joint Privilege Circuit React
variable {m : Machine} {x y z : X} {i j k : Key} {u v d : Path}
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096

open Circuit.Routes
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

#print axioms online_pair
#print axioms same_odd
#print axioms pair_compose
#print axioms changed
#print axioms transport_eq
end TwistStudy.Memory.React.Formation
