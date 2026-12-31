import Init

/- Pure sensor bus. Coordinates in a finite binary space are packed
   as natural numbers with XOR as addition. The two extra coordinates
   are e and f in that order. A turn takes actor first, recipient second.
   The reader f, the tag and a hitting direction are inputs. -/
namespace Echo
set_option autoImplicit false
set_option maxHeartbeats 1000000
structure Form where
  b : Nat → Nat → Bool
  sym : ∀ x y, b x y = b y x
  alt : ∀ x, b x x = false
  lin : ∀ x y z, b x (y ^^^ z) = (b x y ^^ b x z)
  zero : ∀ x, b 0 x = false

abbrev Vec := Nat × Bool × Bool
def plus (u v : Vec) : Vec := (u.1 ^^^ v.1, u.2.1 ^^ v.2.1, u.2.2 ^^ v.2.2)
def H (s : Bool) : Vec := (0,s,true)
def tag (x : Nat) (q : Bool) : Vec := (x,!q,false)
def V (y : Nat) (q : Bool) : Vec := (if q then y else 0,false,true)
variable (B : Form)
def hit (x y : Vec) := B.b x.1 y.1 ^^ (x.2.1 && y.2.2) ^^ (x.2.2 && y.2.1)
def turn (x y : Vec) := if hit B x y then plus y x else y

theorem sym (x y : Vec) : hit B x y = hit B y x := by
  unfold hit
  rw [B.sym x.1 y.1, Bool.and_comm x.2.1, Bool.and_comm x.2.2]
  rw [Bool.xor_assoc, Bool.xor_assoc, Bool.xor_comm (y.2.2 && x.2.1)]

theorem alt (x : Vec) : hit B x x = false := by
  simp [hit, B.alt, Bool.and_comm]

theorem lin (x y z : Vec) :
    hit B x (plus y z) = (hit B x y ^^ hit B x z) := by
  simp only [hit, plus, B.lin]
  generalize B.b x.1 y.1 = a
  generalize B.b x.1 z.1 = b
  generalize x.2.1 = i
  generalize x.2.2 = j
  generalize y.2.1 = k
  generalize y.2.2 = l
  generalize z.2.1 = m
  generalize z.2.2 = n
  revert a b i j k l m n
  decide

theorem undo (a u : Vec) : turn B a (turn B a u) = u := by
  cases h : hit B a u <;> simp [turn,h,lin,alt] <;> simp [plus,Nat.xor_assoc]

theorem changes (a u : Vec) : turn B a u ≠ u ↔ hit B a u = true := by
  cases h : hit B a u with
  | false => simp [turn,h]
  | true =>
    simp only [turn,h,ite_true,iff_true]
    intro e
    have b := lin B u u a
    rw [e,alt,sym B u a,h] at b
    contradiction

theorem chart {x y : Nat} (neighbor : B.b x y = true) (q s : Bool) :
    hit B (V y q) (tag x q) = true ∧ hit B (V y q) (H s) = s := by
  have z : B.b y 0 = false := by rw [B.sym,B.zero]
  cases q <;> simp [V,tag,H,hit,B.zero,z,B.sym y x,neighbor]

/- The following results need only the two incident comparisons.
   In particular, the original H-to-tag comparison is unrestricted. -/
def K (v t : Vec) := plus v t
def send (v t h : Vec) := turn B (K v t) h

theorem stroke {v t : Vec} (ht : hit B v t = true) (h : Vec) :
    hit B (send B v t h) t = hit B v h := by
  have u := sym B t v
  rw [ht] at u
  have w : hit B (K v t) h = (hit B v h ^^ hit B h t) := by
    rw [sym,K,lin,sym B h v]
  rw [sym,send,turn,w]
  cases a : hit B v h <;> cases b : hit B h t <;>
    simp [K,lin,alt,u,sym B t h,b]

theorem returnTurn {v t : Vec} (ht : hit B v t = true) (h : Vec) :
    turn B (K v t) (turn B t (send B v t h)) = turn B v h := by
  have u : hit B t (send B v t h) = hit B v h := (sym B _ _).trans (stroke B ht h)
  have kt : hit B (K v t) t = true := by
    rw [sym,K,lin,sym B t v,ht,alt]
    rfl
  have w : hit B (K v t) (send B v t h) = hit B (K v t) h := by
    unfold send turn
    split <;> simp [lin,alt]
  cases s : hit B v h with
  | false =>
    rw [turn.eq_def B t,u,s,ite_eq_right (by decide),send,undo]
    simp [turn,s]
  | true =>
    rw [turn.eq_def B t,u,s,ite_eq_left rfl,turn.eq_def B (K v t),lin,w,kt]
    cases a : hit B (K v t) h <;>
      simp [send,turn,a,s] <;>
      simp [K,plus,Nat.xor_assoc,Nat.xor_comm v.1 t.1,
            Bool.xor_comm v.2.1 t.2.1,Bool.xor_comm v.2.2 t.2.2] <;>
      rw [← Nat.xor_assoc t.1, Nat.xor_self, Nat.zero_xor]

-- First issue twice with g fixed. The restored t now acts on g.
def bus (v t h : Vec) : Vec × Vec :=
  let g := send B v t h
  let moved := turn B g t
  let restored := turn B g moved
  let reply := turn B restored g
  (restored,turn B v (turn B (K v t) reply))

def bypass (v t h : Vec) := turn B v (turn B (K v t) (send B v t h))

theorem complete {x y : Nat} (neighbor : B.b x y = true) (q s : Bool) :
    let t := tag x q
    let v := V y q
    let h := H s
    let g := send B v t h
    (turn B g t ≠ t ↔ s = true) ∧
    (turn B t g ≠ g ↔ s = true) ∧
    bus B v t h = (t,h) ∧
    bypass B v t h = turn B v h ∧
    (bypass B v t h ≠ h ↔ s = true) := by
  obtain ⟨ht,hs⟩ := chart B neighbor q s
  have a := (stroke B ht (H s)).trans hs
  have b := (sym B (tag x q) _).trans a
  have intact : bus B (V y q) (tag x q) (H s) = (tag x q,H s) := by
    simp only [bus,undo,returnTurn B ht]
  have skip : bypass B (V y q) (tag x q) (H s) = turn B (V y q) (H s) := by
    simp only [bypass,send,undo]
  simp only [changes,a,b,intact,skip,hs,and_self]

-- With H held as a reference, the comparison is 0 on response and
-- exactly the submitted strobe s when the reverse incidence is missing.
theorem indicator {x y : Nat} (neighbor : B.b x y = true) (q s : Bool) :
    hit B (H s) (bus B (V y q) (tag x q) (H s)).2 = false ∧
    hit B (H s) (bypass B (V y q) (tag x q) (H s)) = s := by
  obtain ⟨_,_,ok,absent,_⟩ := complete B neighbor q s
  have a := (chart B neighbor q s).2
  have b := (sym B _ _).trans a
  rw [ok,absent]
  cases s <;> simp_all [turn,lin,alt]

#print axioms sym
#print axioms alt
#print axioms lin
#print axioms undo
#print axioms changes
#print axioms chart
#print axioms stroke
#print axioms returnTurn
#print axioms complete
#print axioms indicator
end Echo
