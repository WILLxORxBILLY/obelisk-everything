import Init
set_option autoImplicit false
namespace Obelisk
variable {X D A B C : Type}
def Keeps (r : X → A) (q : X → B) := ∀ x y, r x = r y → q x = q y
def Forces (r : X → A) (a : A) (q : X → B) (b : B) :=
  (∃ x, r x = a) ∧ ∀ x, r x = a → q x = b

theorem local_global (r : X → A) (q : X → B) :
    Keeps r q ↔ ∀ x, Forces r (r x) q (q x) := by
  constructor
  · intro h x
    exact ⟨⟨x,rfl⟩,fun y eq => h y x eq⟩
  · intro h x y eq
    exact (h y).2 x eq

theorem compose (r : X → A) (m : X → B) (q : X → C)
    (h : Keeps r m) (g : Keeps m q) : Keeps r q :=
  fun x y e => g x y (h x y e)

-- Public has to carry the question and disclose at most the permitted projection.
theorem audience (q : X → A) (permission : X → B) :
    (∃ v : X → A, Keeps v q ∧ Keeps permission v) ↔ Keeps permission q := by
  constructor
  · rintro ⟨v,h,k⟩
    exact compose permission v q k h
  · intro h
    exact ⟨q,fun _ _ e => e,h⟩

-- Arbitrary observation families, including output, refusal, and future behavior.
theorem joint (r : X → A) (q : D → X → B) :
    Keeps r (fun x d => q d x) ↔ ∀ d, Keeps r (q d) := by
  constructor
  · intro h d x y e
    exact congrFun (h x y e) d
  · intro h x y e
    exact funext (fun d => h d x y e)

-- A chosen public view V, private supplement S and license P.
-- Feasibility forces equal answers along P fibres, and S need only separate
-- residual target collisions inside each public class.
theorem separation (pub : X → A) (priv : X → B) (goal : X → C) :
    Keeps (fun x => (pub x,priv x)) goal ↔
    ∀ x y, pub x = pub y → goal x ≠ goal y → priv x ≠ priv y := by
  constructor
  · intro h x y u v w
    exact v (h x y (Prod.ext u w))
  · intro h x y e
    exact Classical.byContradiction (fun n =>
      h x y (congrArg Prod.fst e) n (congrArg Prod.snd e))

-- One precise connection between the four charges and answer support:
-- pooling possibilities is union, while fusion is symmetric difference.
def unionMask (x y : Bool × Bool) := (x.1 || y.1, x.2 || y.2)
def fusion (x y : Bool × Bool) := (x.1 ^^ y.1, x.2 ^^ y.2)
theorem distinct (x : Bool × Bool) (h : x ≠ (false,false)) :
    unionMask x x ≠ fusion x x := by
  rcases x with ⟨a,b⟩
  cases a <;> cases b <;> simp_all [unionMask,fusion]

def diff (x : Bool × Bool) := x.1 ^^ x.2
def both (x : Bool × Bool) := x.1 && x.2
theorem kernel : Forces diff true both false ∧ ¬ Keeps diff both ∧
    ∀ x, both x = (x.1 && !diff x) := by
  refine ⟨⟨⟨(true,false),rfl⟩,?_⟩,?_,?_⟩
  · rintro ⟨a,b⟩
    cases a <;> cases b <;> decide
  · intro h
    have bad := h (false,false) (true,true) rfl
    contradiction
  · rintro ⟨a,b⟩
    cases a <;> cases b <;> decide

-- The new policy labels worlds by low and high bits within answer.
-- The old two-tap decoder requires two different bits.
def left (q l h : Bool) := l ^^ (q && !h)
def right (q l h : Bool) := left q l h ^^ h
theorem roundtrip (q l h : Bool) :
    let u := left q l h
    let v := right q l h
    (u ^^ (q && !(u ^^ v)),u ^^ v) = (l,h) := by
  cases q <;> cases l <;> cases h <;> decide
inductive Free : (Bool → Bool → Bool → Bool) → Prop where
 | q : Free (fun q _ _ => q)
 | l : Free (fun _ l _ => l)
 | high : Free (fun _ _ h => h)
 | c (b : Bool) : Free (fun _ _ _ => b)
 | add {u v} : Free u → Free v → Free (fun q l h => u q l h ^^ v q l h)
def square (u : Bool → Bool → Bool → Bool) :=
 (u false false false ^^ u false false true) ^^ (u true false false ^^ u true false true)
theorem even {u} (a : Free u) : square u = false := by
  induction a with
  | q | l | high => decide
  | c b => cases b <;> decide
  | @add f g _ _ ih jh =>
    have eq : square (fun q l h => f q l h ^^ g q l h) = (square f ^^ square g) := by
      unfold square
      simp only [Bool.xor_left_comm, Bool.xor_comm]
    rw [eq,ih,jh]; rfl
theorem one_required : ¬ Free left := fun h => (by decide : square left ≠ false) (even h)
#print axioms local_global
#print axioms compose
#print axioms audience
#print axioms joint
#print axioms separation
#print axioms distinct
#print axioms kernel
#print axioms roundtrip
#print axioms one_required
end Obelisk
