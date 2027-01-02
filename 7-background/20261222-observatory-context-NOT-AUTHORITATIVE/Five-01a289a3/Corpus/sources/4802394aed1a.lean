import Obelisk.Recovery
import Std
namespace Turn
variable {X Y R : Type}
def Rec (r : X → R) (t : X → Y) :=
  ∃ d : {y // ∃ x, r x = y} → Y, ∀ x, d ⟨r x,x,rfl⟩ = t x

theorem fibre (r : X → R) (t : X → Y) :
    Rec r t ↔ ∀ x z, r x = r z → t x = t z :=
  Obelisk.recovery_iff_constant_on_fibres r t

-- An edge is a charge. Two incident edges generate the edge across them.
def prodE (E : X → X → Prop) (a b : X) :=
  a ≠ b ∧ ∃ x, E a x ∧ E b x

def minimal (E : X → X → Prop) :=
  ∀ a b, E a b → ¬ prodE E a b

def admissible (E T : X → X → Prop) :=
  (∀ a b, prodE E a b → T a b) ∧
  (∀ a b, T a b → E a b ∨ prodE E a b) ∧ minimal T

theorem force (E T : X → X → Prop)
    (back : ∀ a b, E a b → prodE (prodE E) a b)
    (h : admissible E T) : T = prodE E := by
  funext a b
  apply propext
  refine ⟨fun e => ?_, h.1 a b⟩
  rcases h.2.1 a b e with old | new
  · obtain ⟨ne,z,p,q⟩ := back a b old
    exact False.elim (h.2.2 a b e ⟨ne,z,h.1 _ _ p,h.1 _ _ q⟩)
  · exact new

def five (E : X → X → Prop) (a b : X) :=
  ∃ x z y, E a x ∧ E z x ∧ E z y ∧ E b y ∧
    a ≠ b ∧ a ≠ x ∧ a ≠ z ∧ a ≠ y ∧ b ≠ x ∧ b ≠ z ∧ b ≠ y ∧
    x ≠ z ∧ x ≠ y ∧ z ≠ y

theorem five_iff (E : X → X → Prop) (sym : ∀ a b, E a b → E b a)
    (irr : ∀ a, ¬ E a a) (m : minimal E)
    (a b : X) (ab : E a b) :
    prodE (prodE E) a b ↔ five E a b := by
  have apart : ∀ u v, E u v → u ≠ v := by
    intro u v e eq
    subst v
    exact irr _ e
  constructor
  · rintro ⟨ne,z,⟨az,x,ax,zx⟩,⟨bz,y,byy,zy⟩⟩
    have bx : b ≠ x := by
      intro e
      subst x
      exact m z b zx ⟨Ne.symm bz,y,zy,byy⟩
    have ay : a ≠ y := by
      intro e
      subst y
      exact m z a zy ⟨Ne.symm az,x,zx,ax⟩
    have xy : x ≠ y := by
      intro e
      subst y
      exact m a b ab ⟨ne,x,ax,byy⟩
    exact ⟨x,z,y,ax,zx,zy,byy,ne,apart _ _ ax,az,ay,bx,bz,
      apart _ _ byy,apart _ _ (sym _ _ zx),xy,apart _ _ zy⟩
  · rintro ⟨x,z,y,ax,zx,zy,byy,ne,_,az,_,_,bz,_⟩
    exact ⟨ne,z,⟨az,x,ax,zx⟩,⟨bz,y,byy,zy⟩⟩

-- No lower or upper bound on the number of marks is assumed.
theorem no_three (E : X → X → Prop) (m : minimal (prodE E))
    (x a b c : X) (ax : E a x) (bx : E b x) (cx : E c x)
    (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) : False :=
  m a b ⟨ab,x,ax,bx⟩ ⟨ab,c,⟨ac,x,ax,cx⟩,⟨bc,x,bx,cx⟩⟩

-- One positive operand pair cannot be written into a minimal population
-- with both operands still active.
theorem single (T : X → X → Prop) (m : minimal T) (a b c : X)
    (new : T a c) (ne : a ≠ c) (left : T a b) : ¬ T c b :=
  fun right => m a c new ⟨ne,b,left,right⟩

#print axioms force
#print axioms five_iff
#print axioms no_three
#print axioms single
end Turn

namespace Turn
variable {X : Type}
theorem symmetricProduct (E : X → X → Prop) (x y : X)
    (h : prodE E x y) : prodE E y x := by
  obtain ⟨n,z,u,v⟩ := h
  exact ⟨Ne.symm n,z,v,u⟩

def insertPair (W : X → X → Prop) (a b x y : X) :=
  W x y ∨ (x = a ∧ y = b) ∨ (x = b ∧ y = a)

theorem addOne (W : X → X → Prop) (sym : ∀ x y, W x y → W y x)
    (irr : ∀ x, ¬ W x x) (m : minimal W) (a b : X) (ne : a ≠ b)
    (free : ¬ prodE W a b) : minimal (insertPair W a b) := by
  have loop : ∀ t, ¬ insertPair W a b t t := by
    intro t h
    rcases h with h | ⟨u,v⟩ | ⟨u,v⟩
    · exact irr t h
    · exact ne (u.symm.trans v)
    · exact ne (v.symm.trans u)
  have avoid : ∀ t, insertPair W a b a t → insertPair W a b b t → False := by
    intro t at' bt
    have ta : t ≠ a := by intro h; subst t; exact loop a at'
    have tb : t ≠ b := by intro h; subst t; exact loop b bt
    apply free
    exact ⟨ne,t,by simpa [insertPair,ta,tb] using at',by simpa [insertPair,ta,tb] using bt⟩
  have rev : ∀ x y, insertPair W a b x y → insertPair W a b y x := by
    intro x y h
    rcases h with h | ⟨u,v⟩ | ⟨u,v⟩
    · exact .inl (sym _ _ h)
    · exact .inr (.inr ⟨v,u⟩)
    · exact .inr (.inl ⟨v,u⟩)
  have old : ∀ x y z, insertPair W a b x y → insertPair W a b x z →
      insertPair W a b y z → W x y := by
    intro x y z h hx hy
    rcases h with h | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
    · exact h
    · exact False.elim (avoid _ hx hy)
    · exact False.elim (avoid _ hy hx)
  intro x y xy h
  obtain ⟨n,z,xz,yz⟩ := h
  exact m _ _ (old x y z xy xz yz) ⟨n,z,old x z y xz xy (rev _ _ yz),
    old y z x yz (rev _ _ xy) (rev _ _ xz)⟩

theorem exactCriterion (E : X → X → Prop) (sym : ∀ x y, E x y → E y x)
    (irr : ∀ x, ¬ E x x) (m : minimal E) (viable : minimal (prodE E)) :
    (∀ T, admissible E T → T = prodE E) ↔
      ∀ a b, E a b → five E a b := by
  constructor
  · intro unique a b e
    apply (five_iff E sym irr m a b e).mp
    apply Classical.byContradiction
    intro h
    have ne : a ≠ b := by intro eq; subst b; exact irr a e
    have fresh := addOne _ (symmetricProduct E) (fun x p => p.1 rfl) viable a b ne h
    have eq := unique (insertPair (prodE E) a b)
      ⟨fun _ _ v => .inl v,by
        intro x y k
        rcases k with k | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
        · exact .inr k
        · exact .inl e
        · exact .inl (sym _ _ e),fresh⟩
    have inc : insertPair (prodE E) a b a b := .inr (.inl ⟨rfl,rfl⟩)
    rw [eq] at inc
    exact m a b e inc
  · intro all T h
    exact force E T (fun a b e => (five_iff E sym irr m a b e).mpr (all a b e)) h

#print axioms addOne
#print axioms exactCriterion
end Turn

namespace Turn
variable {X R : Type}
-- If direct and composed are two presentations of the same answer,
-- identifying the answers does not identify how the answer was written.
theorem presentation (answer : Bool → X) (extra : Bool → R)
    (same : answer false = answer true) :
    Rec (fun b => (answer b,extra b)) id ↔ extra false ≠ extra true := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).trans
  constructor
  · intro ok e
    have bad : false = true := ok false true (Prod.ext same e)
    contradiction
  · intro h a b e
    have q := congrArg Prod.snd e
    cases a <;> cases b
    · rfl
    · exact False.elim (h q)
    · exact False.elim (h q.symm)
    · rfl
#print axioms presentation
end Turn
