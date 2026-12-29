import Std
namespace Boundary
set_option autoImplicit false
variable {X : Type} {R : X → X → Prop} {I : X → Prop}

def Edge (R : X → X → Prop) (I : X → Prop) (a : X) :=
  ¬ I a ∧ ∀ z, ¬ I z → R z a → R a z

theorem chooseMin (re : ∀ x, R x x) (tr : ∀ x y z, R x y → R y z → R x z)
    (P : X → Prop) (l : List X) (inh : ∃ x ∈ l, P x) :
    ∃ a ∈ l, P a ∧ ∀ z ∈ l, P z → R z a → R a z := by
  classical
  induction l with
  | nil => simp at inh
  | cons x l ih =>
    by_cases t : ∃ z ∈ l, P z
    · obtain ⟨a,ha,pa,ma⟩ := ih t
      by_cases d : P x ∧ R x a ∧ ¬ R a x
      · refine ⟨x,by simp,d.1,?_⟩
        intro z hz pz rz
        rcases List.mem_cons.mp hz with rfl | h
        · exact re _
        · exact False.elim (d.2.2 (tr _ _ _ (ma z h pz (tr _ _ _ rz d.2.1)) rz))
      · refine ⟨a,by simp [ha],pa,?_⟩
        intro z hz pz rz
        rcases List.mem_cons.mp hz with rfl | h
        · exact Classical.byContradiction fun n => d ⟨pz,rz,n⟩
        · exact ma _ h pz rz
    · obtain ⟨a,ha,pa⟩ := inh
      refine ⟨a,ha,pa,?_⟩
      intro z hz pz _
      have eq (w : X) (hw : w ∈ x::l) (pw : P w) : w=x :=
        (List.mem_cons.mp hw).resolve_right (fun m => t ⟨w,m,pw⟩)
      rw [eq a ha pa,eq z hz pz]
      exact re _

theorem boundary (re : ∀ x, R x x) (tr : ∀ x y z, R x y → R y z → R x z)
    (l : List X) (all : ∀ x, x ∈ l) (x : X) (hx : ¬ I x) :
    ∃ a, Edge R I a ∧ R a x := by
  obtain ⟨a,_,⟨na,ra⟩,m⟩ :=
    chooseMin re tr (fun z => ¬ I z ∧ R z x) l ⟨x,all x,hx,re x⟩
  exact ⟨a,⟨na,fun z nz rz => m _ (all _) ⟨nz,tr _ _ _ rz ra⟩ rz⟩,ra⟩

def Detect (I : X → Prop) (F : (X → Prop) → Prop) :=
  ∀ x, ¬ I x ↔ ∃ b, F b ∧ b x

theorem edgeTest (F : (X → Prop) → Prop)
    (up : ∀ b, F b → ∀ a x, R a x → b a → b x)
    (sound : ∀ b, F b → ∀ x, I x → ¬ b x)
    (basis : ∀ x, ¬ I x → ∃ a, Edge R I a ∧ R a x) :
    Detect I F ↔ ∀ a, Edge R I a → ∃ b, F b ∧ b a := by
  constructor
  · exact fun h a ha => (h a).mp ha.1
  · intro h x
    constructor
    · intro hx
      obtain ⟨a,ha,r⟩ := basis x hx
      obtain ⟨b,hb,p⟩ := h a ha
      exact ⟨b,hb,up b hb a x r p⟩
    · rintro ⟨b,hb,p⟩ hx
      exact sound b hb x hx p

structure Laws (X : Type) [Mul X] where
  one : X
  left : ∀ x, one*x=x
  right : ∀ x, x*one=x
  assoc : ∀ x y z : X, x*y*z=x*(y*z)

variable [Mul X]
def J (a x : X) := ∃ p q : X, a=p*x*q
def Mult (b : X → Prop) := ∀ x z, b (x*z) ↔ b x ∧ b z

theorem upJ {b : X → Prop} (m : Mult b) {a x : X} (h : J a x) (p : b a) : b x := by
  obtain ⟨i,j,rfl⟩ := h
  exact ((m _ _).mp ((m _ _).mp p).1).2

theorem forced (s : Laws X) {a : X} (ha : Edge J I a)
    {b : X → Prop} (m : Mult b) (safe : ∀ x, I x → ¬ b x) (pa : b a) :
    b = J a := by
  funext x
  apply propext
  constructor
  · intro px
    have h : ¬ I (a*x) := fun bad => safe _ bad ((m _ _).mpr ⟨pa,px⟩)
    obtain ⟨p,q,r⟩ := ha.2 (a*x) h ⟨s.one,x,by rw [s.left]⟩
    exact ⟨p*a,q,by rw [s.assoc p a x]; exact r⟩
  · exact fun p => upJ m p pa

def Ideal (y x : X) := ∃ t, x=y*t
def Closed (y : X) := ∀ a x, J a x → Ideal y x → Ideal y a
def Enough (F : (X → Prop) → Prop) (y : X) :=
  Detect (Ideal y) (fun b => F b ∧ ¬ b y)

theorem mandatory (s : Laws X) (l : List X) (all : ∀ x, x ∈ l)
    (F : (X → Prop) → Prop) (mul : ∀ b, F b → Mult b) (y : X) :
    Enough F y ↔ Closed y ∧ ∀ a, Edge J (Ideal y) a → F (J a) := by
  have safe (b : X → Prop) (h : F b ∧ ¬ b y) (x : X) (ix : Ideal y x) : ¬ b x := by
    obtain ⟨t,rfl⟩ := ix
    exact fun p => h.2 (((mul b h.1) _ _).mp p).1
  constructor
  · intro h
    constructor
    · intro a x d i
      apply Classical.byContradiction
      intro bad
      obtain ⟨b,hb,p⟩ := (h a).mp bad
      exact safe b hb x i (upJ (mul b hb.1) d p)
    · intro a ha
      obtain ⟨b,hb,p⟩ := (h a).mp ha.1
      rw [← forced s ha (mul b hb.1) (safe b hb) p]
      exact hb.1
  · rintro ⟨c,k⟩
    have re (x : X) : J x x := ⟨s.one,s.one,by rw [s.left,s.right]⟩
    have tr (a x z : X) (ax : J a x) (xz : J x z) : J a z := by
      obtain ⟨p,q,rfl⟩ := ax
      obtain ⟨i,j,rfl⟩ := xz
      exact ⟨p*i,j*q,by simp only [s.assoc]⟩
    apply (edgeTest (R:=J) _ (fun b hb _ _ => upJ (mul b hb.1)) safe
            (boundary re tr l all)).mpr
    intro a ha
    exact ⟨J a,⟨k a ha,fun r => ha.1 (c _ _ r ⟨s.one,(s.right y).symm⟩)⟩,re a⟩

-- An arbitrary decoder exists iff membership is constant on equal records.
def Decodable (F : (X → Prop) → Prop) (y : X) :=
  ∀ x z, (∀ b, F b → (b x ↔ b z)) → (Ideal y x ↔ Ideal y z)

theorem arbitraryDecoder (F : (X → Prop) → Prop)
    (mul : ∀ b, F b → Mult b) (y : X) :
    Decodable F y ↔ Enough F y := by
  constructor
  · intro dec x
    constructor
    · intro bad
      apply Classical.byContradiction
      intro none
      have matchPair (b : X → Prop) (hb : F b) : b x ↔ b (y*x) := by
        rw [mul b hb y x]
        exact ⟨fun px => ⟨Classical.byContradiction fun ny => none ⟨b,⟨hb,ny⟩,px⟩,px⟩,
          fun p => p.2⟩
      exact bad ((dec x (y*x) matchPair).mpr ⟨x,rfl⟩)
    · rintro ⟨b,⟨hb,ny⟩,p⟩ ⟨u,rfl⟩
      exact ny (((mul b hb) _ _).mp p).1
  · intro h x z same
    have forward (v w : X) (m : ∀ b, F b → (b v ↔ b w)) (iv : Ideal y v) :
        Ideal y w := by
      apply Classical.byContradiction
      intro nw
      obtain ⟨b,hb,p⟩ := (h w).mp nw
      exact (h v).mpr ⟨b,hb,(m b hb.1).mpr p⟩ iv
    exact ⟨forward x z same,forward z x fun b hb => (same b hb).symm⟩

#print axioms arbitraryDecoder
#print axioms boundary
#print axioms edgeTest
#print axioms forced
#print axioms mandatory
end Boundary
