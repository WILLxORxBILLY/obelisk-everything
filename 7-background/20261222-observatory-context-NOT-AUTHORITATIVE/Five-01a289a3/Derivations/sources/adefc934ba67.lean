import Joint.Probe
namespace Directions
set_option maxHeartbeats 3000000
variable {V I : Type} [DecidableEq I] (s : Space V)

def shear (a b x : V) := tau s a (tau s b (tau s (s.add a b) x))

theorem shear_Q (a b x : V) (ha : s.Q a = false) (hb : s.Q b = false)
    (hc : s.B a b = false) : s.Q (shear s a b x) = s.Q x := by
  cases h : s.B x a <;> cases k : s.B x b <;>
    simp [shear,tau,bilR,s.bil,s.pol,s.alt,s.sym b a,h,k,ha,hb,hc]

def jointMove (a b x : V) :=
  if s.Q a then tau s a x else if s.Q b then tau s b x else
    if s.B a b then tau s (s.add a b) x else shear s a b x

theorem joint_Q (a b x : V) : s.Q (jointMove s a b x) = s.Q x := by
  unfold jointMove
  split
  · exact tau_Q s ‹_› _
  split
  · exact tau_Q s ‹_› _
  split
  · apply tau_Q
    rw [s.pol]
    simp_all
  · apply shear_Q <;> simp_all

theorem joint_B (a b x y : V) :
    s.B (jointMove s a b x) (jointMove s a b y) = s.B x y := by
  unfold jointMove
  cases s.Q a <;> cases s.Q b <;> cases s.B a b <;> simp [shear,tau_B]

theorem joint_add (a b x y : V) :
    jointMove s a b (s.add x y) = s.add (jointMove s a b x) (jointMove s a b y) := by
  unfold jointMove
  cases s.Q a <;> cases s.Q b <;> cases s.B a b <;> simp [shear,tau_add]

theorem joint_onto (a b : V) : Function.Surjective (jointMove s a b) := by
  intro x
  unfold jointMove
  split
  · exact ⟨_,tau_sq s _ x⟩
  split
  · exact ⟨_,tau_sq s _ x⟩
  split
  · exact ⟨_,tau_sq s _ x⟩
  · exact ⟨tau s (s.add a b) (tau s b (tau s a x)),by simp [shear,tau_sq]⟩

variable {s} (f : Frame s I)

def Matches (i j : I) (v : I → V) :=
  (∀ k, s.Q (v k) = true) ∧ (∀ k l, s.B (v k) (v l) = A f k l) ∧
  (∀ k, k ≠ i → k ≠ j → v k = f.e k) ∧ Full s v
def alternative (i j k : I) := jointMove s (f.d i) (f.d j) (f.e k)
theorem matches_joint (i j : I) : Matches f i j (alternative f i j) := by
  refine ⟨fun k => (joint_Q s _ _ _).trans (f.unit k),fun _ _ => joint_B s _ _ _ _,?_,?_⟩
  · intro k u v
    have m : s.B (f.e k) (f.d i) = false := by rw [s.sym,f.dual];simp [delta,u.symm]
    have n : s.B (f.e k) (f.d j) = false := by rw [s.sym,f.dual];simp [delta,v.symm]
    simp [alternative,jointMove,shear,tau,bilR,m,n]
  · let a := f.d i
    let b := f.d j
    intro S closed mem x hx
    obtain ⟨y,rfl⟩ := joint_onto s a b x
    apply f.full (fun t => S (jointMove s a b t)) _ mem y ((joint_Q s a b y).symm.trans hx)
    intro u v hu hv h
    rw [joint_add]
    exact closed _ _ hu hv ((joint_B s _ _ _ _).trans h)

theorem joint_diff (i j : I) (ne : i ≠ j) : alternative f i j ≠ f.e := by
  intro bad
  have x := congrFun bad i
  have y := congrFun bad j
  have m : ∀ k l, s.B (f.e k) (f.d l) = delta l k := fun k l =>
    (s.sym _ _).trans (f.dual l k)
  cases a : s.Q (f.d i)
  · cases b : s.Q (f.d j)
    · have t := congrArg (fun z => s.B z (f.e j)) x
      cases c : s.B (f.d i) (f.d j) <;>
        simp [alternative,jointMove,a,b,c,shear,tau,bilR,s.bil,s.alt,
          s.sym (f.d j) (f.d i),m,f.dual,delta,ne,ne.symm] at t
    · apply mate_ne f j
      simpa [alternative,jointMove,a,b,tau,m,delta,mate] using y
  · apply mate_ne f i
    simpa [alternative,jointMove,a,tau,m,delta,mate] using x

abbrev Two (i j : I) := {v // Matches f i j v}
def retained (i j : I) (v : Two f i j) :=
  ((fun k l => s.B (v.val k) (v.val l)),fun k => if k = i ∨ k = j then none else some (v.val k))

theorem two_collision (i j : I) (ne : i ≠ j) :
    ¬ Recover (retained f i j) Subtype.val := by
  unfold Recover
  rw [Obelisk.recovery_iff_constant_on_fibres] 
  intro h
  apply joint_diff f i j ne
  apply h ⟨_,matches_joint f i j⟩ ⟨f.e,f.unit,fun _ _ => rfl,fun _ _ _ => rfl,f.full⟩
  apply Prod.ext
  · exact funext fun k => funext fun l => (matches_joint f i j).2.1 k l
  · funext k
    by_cases t : k = i ∨ k = j
    · simp [retained,t]
    · simp [retained,t,(matches_joint f i j).2.2.1 k (fun e => t (.inl e)) (fun e => t (.inr e))]


def put (i j : I) (x : V) (p q : Bool) :=
  switchAt s (f.d j) (switchAt s (f.d i) x p) q

theorem put_B (i j k : I) (x : V) (p q : Bool) :
    s.B (put f i j x p q) (f.e k) =
    (s.B x (f.e k) ^^ (p && delta i k) ^^ (q && delta j k)) := by
  cases p <;> cases q <;> simp [put,switchAt,s.bil,f.dual]

def bitAt (x y : V) (l : I) := s.B x (f.e l) ^^ s.B y (f.e l)
theorem representation (i j : I) (ne : i ≠ j) (x y : V)
    (h : ∀ l, l ≠ i → l ≠ j → s.B x (f.e l) = s.B y (f.e l)) :
    x = put f i j y (bitAt f x y i) (bitAt f x y j) := by
  apply f.sep
  intro l
  rw [put_B]
  by_cases t : l = i
  · subst l; simp [bitAt,delta,ne.symm,Bool.xor_left_comm]
  by_cases u : l = j
  · subst l; simp [bitAt,delta,ne,Bool.xor_left_comm]
  simp [delta,Ne.symm t,Ne.symm u,h l t u]

def constraints (c p q u v : Bool) :=
  (p ^^ (p && q && c)) = false ∧ (v ^^ (u && v && c)) = false ∧
  (q ^^ u ^^ (((p && v) ^^ (q && u)) && c)) = false

theorem shape (c p q u v : Bool) :
    constraints c p q u v ↔ (p = (c && q) ∧ u = q ∧ v = (c && q)) := by
  unfold constraints
  revert c p q u v
  decide

theorem equations (i j : I) (ne : i ≠ j) (a : safe f i) (b : safe f j)
    (p q u v : Bool) (x y : V)
    (eqx : x = put f i j (f.e i) p q) (eqy : y = put f i j (f.e j) u v)
    (hx : s.Q x = true) (hy : s.Q y = true) (xy : s.B x y = A f i j) :
    constraints (D f i j) p q u v := by
  subst x y
  unfold safe at a b
  have m : ∀ k l, s.B (f.e k) (f.d l) = delta l k := fun k l =>
    (s.sym _ _).trans (f.dual l k)
  unfold constraints D
  unfold A at xy
  cases p <;> cases q <;> cases u <;> cases v <;>
    simp [put,switchAt,s.pol,s.bil,bilR,s.alt,s.sym (f.d j) (f.d i),
      f.dual,f.unit,a,b,m,delta,ne,ne.symm] at hx hy xy ⊢ <;>
    cases h : s.B (f.d i) (f.d j) <;> cases z : s.B (f.e i) (f.e j) <;>
    simp_all

theorem canonical_pair (i j : I) (ne : i ≠ j) (a : safe f i) (b : safe f j)
    (w : Two f i j) :
    let q := bitAt f (w.val i) (f.e i) j
    w.val i = put f i j (f.e i) (D f i j && q) q ∧
    w.val j = put f i j (f.e j) q (D f i j && q) := by
  have t (k : I) := representation f i j ne (w.val k) (f.e k) (by
    intro l e d
    have z := w.property.2.1 k l
    rwa [w.property.2.2.1 l e d] at z)
  obtain ⟨l,m,n⟩ := (shape _ _ _ _ _).mp (equations f i j ne a b _ _ _ _ _ _
    (t i) (t j) (w.property.1 i) (w.property.1 j) (w.property.2.1 i j))
  exact ⟨by simpa only [l] using t i,by simpa only [m,n] using t j⟩

theorem minimum_safe_pair (i j : I) (ne : i ≠ j) (a : safe f i) (b : safe f j) :
    ¬ Recover (retained f i j) Subtype.val ∧
    Recover (fun w : Two f i j => s.B (w.val i) (f.e j)) Subtype.val := by
  refine ⟨two_collision f i j ne,?_⟩
  rw [fibre]
  intro w z h
  have e := canonical_pair f i j ne a b w
  have d := canonical_pair f i j ne a b z
  dsimp [bitAt] at e d
  rw [h] at e
  funext l
  by_cases u : l = i
  · subst l; exact e.1.trans d.1.symm
  by_cases v : l = j
  · subst l; exact e.2.trans d.2.symm
  exact (w.property.2.2.1 l u v).trans (z.property.2.2.1 l u v).symm

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms shear_Q
#print axioms joint_Q
#print axioms joint_B
#print axioms joint_add
#print axioms joint_onto
#print axioms matches_joint
#print axioms joint_diff
#print axioms two_collision
#print axioms put_B
#print axioms representation
#print axioms shape
#print axioms equations
#print axioms canonical_pair
#print axioms minimum_safe_pair
end Directions
