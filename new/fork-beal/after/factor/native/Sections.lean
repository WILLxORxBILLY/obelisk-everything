import Init
set_option autoImplicit false
namespace FactorCut

def port (x y z : Bool) := (x && y, x && y && z)
def valid (p q : Bool) := q = true → p = true
def enabled (x y z t : Bool) := (x && y && z) ^^ t
def liftSeed (p q : Bool) := (p,p,q,!q)

/-- Reconstruct *a* witness at a feasible record. -/
theorem sectionAt {p q : Bool} (ok : valid p q) :
    let (x,y,z,t) := liftSeed p q
    port x y z = (p,q) ∧ enabled x y z t = true := by
  cases p <;> cases q <;> simp_all [port,liftSeed,valid,enabled]

theorem supported (p q : Bool) :
    (∃ x y z t, port x y z = (p,q) ∧ enabled x y z t = true) ↔ valid p q := by
  constructor
  · rintro ⟨x,y,z,t,h,_⟩
    cases x <;> cases y <;> cases z <;> simp_all [valid,port]
  · intro hp
    exact ⟨p,p,q,!q,sectionAt hp⟩

/-- Eliminate a dangling pair for an arbitrary continuation of its product. -/
theorem dropPair (k : Bool → Prop) :
    (∃ x y, k (x && y)) ↔ ∃ p, k p := by
  constructor
  · rintro ⟨x,y,h⟩
    exact ⟨x && y,h⟩
  · rintro ⟨p,h⟩
    exact ⟨p,p,by simpa using h⟩

theorem noHistory :
    ¬ ∃ undo : Bool × Bool → Bool, ∀ x y z t, enabled x y z t = true →
      undo (port x y z) = x := by
  rintro ⟨undo,h⟩
  have f := h false false false true rfl
  have g := h true false false true rfl
  exact Bool.false_ne_true (f.symm.trans g)

/-- Agreement on a shared port is the only extra condition under this scope. -/
theorem join {X Y Z : Type} (a : X → Y → Prop) (b : Y → Z → Prop) :
    (∃ x y z, a x y ∧ b y z) ↔
    ∃ y, (∃ x, a x y) ∧ (∃ z, b y z) := by
  constructor
  · rintro ⟨x,y,z,l,r⟩
    exact ⟨y,⟨x,l⟩,⟨z,r⟩⟩
  · rintro ⟨y,⟨x,l⟩,⟨z,r⟩⟩
    exact ⟨x,y,z,l,r⟩

def sumBit (f : Bool → Nat) := f false + f true

theorem countJoin (l r : Bool → Bool → Nat) :
    sumBit (fun y => sumBit (fun x => sumBit (fun z => l x y * r y z))) =
    sumBit (fun y => sumBit (fun x => l x y) * sumBit (fun z => r y z)) := by
  unfold sumBit
  simp only [Nat.add_mul,Nat.mul_add]
  ac_rfl

theorem countPair (k : Bool → Nat) :
    sumBit (fun x => sumBit (fun y => k (x && y))) = 3*k false + k true := by
  simp [sumBit]
  omega

abbrev Face := Bool → Bool → Bool → Bool
def aff (a b c d : Bool) : Face :=
  fun x y z => a ^^ (b && x) ^^ (c && y) ^^ (d && z)
def parity (f : Face) : Bool :=
  (((f false false false ^^ f false false true) ^^ (f false true false ^^ f false true true)) ^^
   ((f true false false ^^ f true false true) ^^ (f true true false ^^ f true true true)))

private theorem interchange (a b c d : Bool) :
    ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d)) := by
    cases a <;> cases b <;> cases c <;> cases d <;> rfl

theorem addParity (f g : Face) :
    parity (fun x y z => f x y z ^^ g x y z) = (parity f ^^ parity g) := by
  simp only [parity]
  rw [interchange (f false false false), interchange (f false true false),
      interchange (f true false false), interchange (f true true false),
      interchange (f false false false ^^ f false false true),
      interchange (f true false false ^^ f true false true),
      interchange ((f false false false ^^ f false false true) ^^
        (f false true false ^^ f false true true))]

theorem freeParity (a b c d : Bool) : parity (aff a b c d) = false := by
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

set_option maxHeartbeats 4000000 in
theorem productParity (a b c d i j k m : Bool) :
    parity (fun x y z => aff a b c d x y z && aff i j k m x y z) = false := by
  cases a <;> cases b <;> cases c <;> cases d <;>
    cases i <;> cases j <;> cases k <;> cases m <;> rfl

/-- Restrict to t=false. Any single product is either unused or added once. -/
theorem noOne (a b c d i j k m r s u v : Bool) :
    (fun x y z => aff r s u v x y z ^^ (aff a b c d x y z && aff i j k m x y z))
      ≠ (fun x y z => enabled x y z false) := by
  intro h
  have p := congrArg parity h
  rw [addParity,freeParity,productParity] at p
  exact Bool.false_ne_true p

#print axioms sectionAt
#print axioms supported
#print axioms dropPair
#print axioms noHistory
#print axioms join
#print axioms countJoin
#print axioms countPair
#print axioms addParity
#print axioms freeParity
#print axioms productParity
#print axioms noOne
end FactorCut
