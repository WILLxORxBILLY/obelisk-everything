import Return
namespace Address
open Obelisk ReturnTest
set_option autoImplicit false
variable {X R I Y : Type}
-- Pure processing of accessible answers cannot separate a pair the answers merge.
theorem processing (s : X → R) (f : R → Y) :
    Recovers s (fun x => f (s x)) := by
  rw [Recovers, recovery_iff_constant_on_fibres]
  exact fun _ _ h => congrArg f h

-- A target can answer on whole classes when its row factors through their signatures.
def uniform (D : X → X → Bool) (s : X → R) (x : X) := Recovers s (D x)

theorem interchangeable (D : X → X → Bool) (s : X → R) {x : X}
    (h : uniform D s x) {p q : X} (eq : s p = s q) : D x p = D x q :=
  (recovery_iff_constant_on_fibres s (D x)).mp h p q eq

-- Pick any one representative of each attained signature, without any condition
-- on which member is returned. One family of responses recovers the full row.
theorem class_read (D : X → X → Bool) (s : X → R)
    (pick : {r // ∃ p, s p = r} → X) (valid : ∀ r, s (pick r) = r.val) :
    Recovers (fun x : {z // uniform D s z} => fun r => D x.val (pick r))
      (fun x => D x.val) := by
  rw [Recovers,recovery_iff_constant_on_fibres]
  intro x y e
  funext p
  let r : {r // ∃ p, s p = r} := ⟨s p,p,rfl⟩
  exact (interchangeable D s x.property (valid r)).symm.trans
    ((congrFun e r).trans (interchangeable D s y.property (valid r)))

-- Uniform questions cannot increase the distinguishing power on incoming probes.
theorem closed (D : X → X → Bool) (s : X → R) :
    Recovers s (fun p => fun x : {z // uniform D s z} => D x.val p) := by
  rw [Recovers,recovery_iff_constant_on_fibres]
  intro p q eq
  exact funext fun x => interchangeable D s x.property eq

def e0 : V := (true,false,false,false)
def e1 : V := (false,true,false,false)
def e2 : V := (false,false,true,false)
def e3 : V := (false,false,false,true)
def four (p : V → Bool) : V := (p e0,p e1,p e2,p e3)
theorem basis (v : V) : four (fun r => dot r v) = v := by
  simp [four,e0,e1,e2,e3,dot]
def signature (p : State) : Bool × V :=
  (B origin p, four fun w => B (backAt w) p ^^ B origin p)

theorem dz (v : V) : dot zero v = false := by simp [zero,dot]
theorem zd (v : V) : dot v zero = false := by rw [sym,dz]
theorem strip (v : V) (p : State) :
    (B (backAt v) p ^^ B origin p) = dot p.2.1 v := by
  simp only [returned,origin,B,dz,zd]
  generalize p.1 = b, dot p.2.1 v = d
  cases b <;> cases d <;> rfl

theorem calibrated (p : State) : signature p = q p := by
  unfold signature
  simp only [strip]
  have w : (fun v => dot p.2.1 v) = (fun v => dot v p.2.1) := funext fun v => sym _ _
  rw [w,basis]
  simp [q,origin,B,dz,zd]

theorem factors (x : State) :
    uniform B signature x ↔ x.2.1 = zero := by
  rw [uniform,Recovers,recovery_iff_constant_on_fibres]
  constructor
  · intro h
    have z (w : V) := h (false,zero,w) origin (by rw [calibrated,calibrated];rfl)
    have a : ∀ w, dot w x.2.1 = false := by
      intro w
      rw [sym]
      have g := z w
      simp only [B,origin,dz,zd] at g
      generalize x.1 = b, dot x.2.1 w = d at g ⊢
      cases b <;> cases d <;> first | rfl | contradiction
    rw [← basis x.2.1]
    simp [four,a,zero]
  · intro hx p r eq
    rw [calibrated,calibrated] at eq
    obtain ⟨u,v⟩ := Prod.mk.inj eq
    simp [B,hx,u,v,zero,dot]

-- One comparison with any member of a positive class, decoded by XOR.
def response (v : V) (p : State) := B (backAt v) p ^^ B origin p
theorem any_member (v r : V) (p : State) (hp : signature p = (true,r)) :
    response v p = dot r v := by
  rw [calibrated] at hp
  have h : p.2.1 = r := (Prod.mk.inj hp).2
  unfold response
  rw [strip,h]

def menu (pick : V → State) := ∀ r, signature (pick r) = (true,r)
theorem available (r : V) : ∃ p, signature p = (true,r) :=
  ⟨(true,r,zero), by rw [calibrated];rfl⟩

theorem four_readings (pick : V → State) (h : menu pick) (v : V) :
    four (fun r => response v (pick r)) = v := by
  have a : (fun r => response v (pick r)) = (fun r => dot r v) :=
    funext fun r => any_member v r (pick r) (h r)
  rw [a,basis]

-- Even when the delivery of representatives varies from trial to trial.
def Trial := V × {pick // menu pick}
def record (t : Trial) := four (fun r => response t.1 (t.2.val r))
theorem recovered : Recovers record (fun t => t.1) := by
  rw [Recovers,recovery_iff_constant_on_fibres]
  intro x y e
  unfold record at e
  rwa [four_readings _ x.2.property,four_readings _ y.2.property] at e

theorem supplement (m : V → Y) :
    Recovers (fun v => (signature (backAt v),m v)) id ↔
      ∀ v w, m v = m w → v = w := by
  rw [Recovers,recovery_iff_constant_on_fibres]
  constructor
  · intro h v w e
    exact h v w (by simp [calibrated,returned,q,e])
  · intro inj v w eq
    exact inj v w (Prod.mk.inj eq).2

end Address
#print axioms Address.processing
#print axioms Address.class_read
#print axioms Address.closed
#print axioms Address.factors
#print axioms Address.any_member
#print axioms Address.recovered
#print axioms Address.supplement
