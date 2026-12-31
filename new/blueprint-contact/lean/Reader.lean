import Init
/- Local formulation of the premises for Origin 31's lifted proofs. -/
structure Frame (V : Type) where
  add : V → V → V
  B : V → V → Bool
  symm : ∀ x y, B x y = B y x
  self : ∀ x, B x x = false
  B_add : ∀ x y z, B x (add y z) = (B x y ^^ B x z)
  back : ∀ x y, add (add x y) y = x
  z : V
  idr : ∀ x, add x z = x
  idl : ∀ x, add z x = x
  twice : ∀ x, add x x = z
  empty : ∀ x, B z x = false
def turn {V : Type} (F : Frame V) (x y : V) :=
  if F.B x y then F.add y x else y
def Mark.Polar {V : Type} (F : Frame V) (Q : V → Bool) :=
  ∀ x y, Q (F.add x y) = (Q x ^^ Q y ^^ F.B x y)
namespace Lift
variable {V : Type} (F : Frame V) (Q : V → Bool)

abbrev Big (V : Type) := V × Bool × Bool
def plus (x y : Big V) : Big V :=
  (F.add x.1 y.1, x.2.1 ^^ y.2.1, x.2.2 ^^ y.2.2)
def pair (x y : Big V) :=
  (F.B x.1 y.1 ^^ (x.2.1 && y.2.2)) ^^ (x.2.2 && y.2.1)
def tag (x : V) : Big V := (x,!Q x,false)
def reader (d : V) (t : Bool) : Big V := (d,t,true)
def move (x y : Big V) := if pair F x y then plus F y x else y

theorem pair_tags (x y : V) :
    pair F (tag Q x) (tag Q y) = F.B x y := by simp [pair,tag]

theorem read_tag (x d : V) (t : Bool) :
    pair F (reader d t) (tag Q x) = !(Q x ^^ F.B d x) := by
  simp [pair,tag,reader]
  cases Q x <;> cases F.B d x <;> rfl

theorem generated (q : Mark.Polar F Q) (x y : V) (h : F.B x y = true) :
    plus F (tag Q x) (tag Q y) = tag Q (F.add x y) := by
  simp [plus,tag,q x y,h]

theorem moved_tag (q : Mark.Polar F Q) (x y : V) :
    move F (tag Q x) (tag Q y) = tag Q (turn F x y) := by
  unfold move turn
  rw [pair_tags]
  cases e : F.B x y with
  | false => rfl
  | true => exact generated F Q q y x ((F.symm y x).trans e)

theorem additive (x y z : Big V) :
    pair F x (plus F y z) = (pair F x y ^^ pair F x z) := by
  simp only [plus,pair,F.B_add]
  generalize F.B x.1 y.1 = a
  generalize F.B x.1 z.1 = b
  generalize x.2.1 = i
  generalize x.2.2 = j
  generalize y.2.1 = k
  generalize y.2.2 = l
  generalize z.2.1 = m
  generalize z.2.2 = n
  revert a b i j k l m n
  decide

theorem symmetric (x y : Big V) : pair F x y = pair F y x := by
  unfold pair
  rw [F.symm x.1 y.1,Bool.and_comm x.2.1,Bool.and_comm x.2.2]
  generalize F.B y.1 x.1 = a
  generalize (y.2.2 && x.2.1) = b
  generalize (y.2.1 && x.2.2) = c
  cases a <;> cases b <;> cases c <;> rfl

theorem diagonal (x y z : Big V) :
    pair F (move F x y) (move F x z) = pair F y z := by
  have h : pair F x x = false := by simp [pair,F.self,Bool.and_comm]
  have add : ∀ u v w, pair F (plus F u v) w = (pair F u w ^^ pair F v w) := by
    intro u v w
    rw [symmetric F _ w,additive,symmetric F w u,symmetric F w v]
  unfold move
  cases a : pair F x y <;> cases b : pair F x z <;>
    simp [additive,add,h,symmetric F y x,a,b]

theorem reversible (x y : Big V) : move F x (move F x y) = y := by
  have h : pair F x x = false := by simp [pair,F.self,Bool.and_comm]
  unfold move
  by_cases e : pair F x y = true
  · simp [e,additive,h]
    ext <;> simp [plus,F.back]
  · simp [e]

#print axioms read_tag
#print axioms generated
#print axioms moved_tag
#print axioms diagonal
#print axioms reversible
end Lift

namespace Lift
variable {V : Type} (F : Frame V) (Q : V → Bool)
def E (s : Bool) : Big V := (F.z,s,false)
def M (s : Bool) : Big V := (F.z,false,s)

theorem senseLaw (x y : V) :
    plus F (move F (tag Q x) (tag Q y))
           (move F (plus F (tag Q x) (E F true)) (tag Q y)) = E F (F.B x y) := by
  simp only [move,tag,plus,E,pair,F.idr,Bool.false_and,Bool.and_false,Bool.xor_false]
  cases h : F.B x y <;> cases Q x <;> cases Q y <;> simp [F.twice]

theorem senseRole (x : V) : pair F (M F true) (tag Q x) = !Q x := by
  simp [pair,tag,M,F.empty]

def mask (s : Bool) (y : V) :=
  plus F (plus F (move F (y,false,true) (E F s)) (E F s)) (M F s)

theorem maskedActor (s : Bool) (y : V) :
    mask F s y = if s then (y,false,false) else (F.z,false,false) := by
  have z : F.B y F.z = false := by rw [F.symm,F.empty]
  cases s <;> simp [mask,E,M,move,pair,plus,z,F.idl,F.idr]

def serve (s : Bool) (x y : V) := move F (mask F s y) (tag Q x)

theorem response (s : Bool) (x y : V) (neigh : F.B x y = true) :
    serve F Q s x y = (if s then plus F (tag Q x) (y,false,false) else tag Q x) ∧
    pair F (tag Q x) (serve F Q s x y) = s ∧
    move F (mask F s y) (serve F Q s x y) = tag Q x := by
  refine ⟨?_,?_,reversible F _ _⟩
  · cases s <;> simp [serve,maskedActor,move,tag,pair,F.empty,F.symm y x,neigh]
  · cases s <;> simp [serve,maskedActor,move,tag,pair,F.empty,F.symm y x,neigh,
                        plus,F.B_add,F.self]

theorem transfer (x y d : V) (t : Bool) :
    let a := tag Q x
    let p := tag Q y
    let r := reader d t
    let p' := move F a p
    let r' := move F a r
    pair F r' p' = !(Q y ^^ F.B d y) ∧ move F a p' = p ∧ move F a r' = r :=
  ⟨(diagonal F _ _ _).trans (read_tag F Q y d t),reversible F _ _,reversible F _ _⟩

theorem typed (law : Mark.Polar F Q) (x y : V) (h : F.B x y = true) :
    Q (F.add x y) = true ↔ Q x = Q y := by
  rw [law x y,h]
  cases Q x <;> cases Q y <;> decide

#print axioms senseLaw
#print axioms senseRole
#print axioms maskedActor
#print axioms response
#print axioms transfer
#print axioms typed
end Lift

namespace Lift
variable {V : Type} (F : Frame V) (Q : V → Bool)
theorem silent (law : Mark.Polar F Q) (x y : V) (h : F.B x y = false) :
    plus F (plus F (tag Q x) (tag Q y)) (tag Q (F.add x y)) = E F true := by
  simp only [plus,tag,E,F.twice,law x y,h]
  cases Q x <;> cases Q y <;> rfl

theorem tagsSilent (x : V) : pair F (E F true) (tag Q x) = false := by
  simp [E,tag,pair,F.empty]
theorem noPlans (bank : List (Big V)) (h : ∀ v ∈ bank, pair F (E F true) v = false) :
    pair F (E F true) (bank.foldr (plus F) (E F false)) = false := by
  induction bank with
  | nil => simp [pair,E,F.empty]
  | cons a l ih =>
    rw [List.foldr_cons,additive,h _ (List.mem_cons_self ..),
        ih (fun v hv => h v (List.mem_cons_of_mem a hv))]
    rfl

theorem needReader (names : List V) (d : V) (t : Bool) :
    ((names.map (tag Q)).foldr (plus F) (E F false)) ≠ reader d t := by
  intro eq
  have z := noPlans F (names.map (tag Q)) (by
    intro v hv
    obtain ⟨x,_,rfl⟩ := List.mem_map.mp hv
    exact tagsSilent F Q x)
  rw [eq] at z
  simp [pair,E,reader,F.empty] at z

abbrev code (charge : Nat → Bool) (x : Nat) := (x,!charge x,false)
def direct (a b : Big Nat) : Big Nat := (a.1 ^^^ b.1,a.2.1 ^^ b.2.1,a.2.2 ^^ b.2.2)
theorem vectorSum (charge : Nat → Bool) (xs : List Nat) :
    (xs.map (code charge)).foldr direct (0,false,false) =
      (xs.foldr Nat.xor 0,decide ((xs.filter fun x => !charge x).length % 2 = 1),false) := by
  induction xs with
  | nil => rfl
  | cons x l ih =>
    simp only [List.map_cons,List.foldr_cons,ih,code,direct,List.filter_cons]
    cases charge x <;> simp
    apply Bool.eq_iff_iff.mpr
    simp
    omega

theorem allNames (charge : Nat → Bool) (h : (((List.range 63).map Nat.succ).filter
      (fun x => !charge x)).length = 35) :
    (((List.range 63).map Nat.succ).map (code charge)).foldr direct (0,false,false) =
      (0,true,false) := by
  rw [vectorSum,h]
  decide
#print axioms silent
#print axioms tagsSilent
#print axioms noPlans
#print axioms needReader
#print axioms allNames
end Lift
namespace Star
variable {V : Type} (F : Frame V) (Q h : V → Bool) (z : V)
def shear (x : V) := if h x then F.add x z else x
def change (x : V) := Q x ^^ (!F.B z x && h x)

theorem undo (lin : ∀ x y, h (F.add x y) = (h x ^^ h y)) (hz : h z = false)
    (x : V) : shear F h z (shear F h z x) = x := by
  by_cases p : h x = true
  · simp [shear,p,lin,hz,F.back]
  · simp [shear,p]

theorem action (law : Mark.Polar F Q) (qz : Q z = true) (x : V) :
    Q (shear F h z x) = change F Q h z x := by
  unfold shear change
  cases e : h x
  · simp
  · simp [law x z,qz,F.symm x z]

theorem survive (x : V) :
    change F Q h z x = Q x ↔ (F.B z x = false → h x = false) := by
  unfold change
  cases Q x <;> cases F.B z x <;> cases h x <;> decide

theorem polar (law : Mark.Polar F Q) (lin : ∀ x y, h (F.add x y) = (h x ^^ h y))
    (x y : V) :
    change F Q h z (F.add x y) =
      (change F Q h z x ^^ change F Q h z y ^^
       (F.B x y ^^ (F.B z x && h y) ^^ (F.B z y && h x))) := by
  unfold change
  rw [law x y,lin,F.B_add]
  cases Q x <;> cases Q y <;> cases F.B x y <;> cases F.B z x <;>
    cases F.B z y <;> cases h x <;> cases h y <;> decide

-- Conversely two refinements with the same z-row and equal values on
-- the positive half differ on the silent half by this explicit linear form.
theorem converse (G : Frame V) (P : V → Bool)
    (law : Mark.Polar F Q) (other : Mark.Polar G P)
    (add : ∀ x y, G.add x y = F.add x y)
    (agree : ∀ x, F.B z x = true → P x = Q x)
    (a : V) (hit : F.B z a = true) (x : V) :
    P x = change F Q (fun y => G.B a y ^^ F.B a y) z x := by
  unfold change
  cases u : F.B z x with
  | true => simp [agree x u]
  | false =>
    have b := agree (F.add a x) (by rw [F.B_add,hit,u]; rfl)
    have c := other a x
    rw [add,agree a hit] at c
    rw [c,law a x] at b
    cases e : Q x <;> cases d : P x <;> cases f : G.B a x <;> cases g : F.B a x <;>
      cases j : Q a <;> simp [d,e,f,g,j] at b ⊢

#print axioms undo
#print axioms action
#print axioms survive
#print axioms polar
#print axioms converse
end Star

namespace Lift
variable {V : Type} (F : Frame V) (Q : V → Bool)
/-- Any finite expression of tags, zero, sums and turns stays in e-perp. -/
inductive Built : Big V → Prop
  | zero : Built (E F false)
  | named (x : V) : Built (tag Q x)
  | sum {u v} (a : Built u) (b : Built v) : Built (plus F u v)
  | turn {u v} (a : Built u) (b : Built v) : Built (move F u v)

theorem invariant {z : Big V} (h : Built F Q z) : pair F (E F true) z = false := by
  induction h with
  | zero => simp [E,pair,F.empty]
  | named x => exact tagsSilent F Q x
  | sum _ _ a b => simp [additive,a,b]
  | turn _ _ a b =>
    unfold move
    split <;> simp [additive,a,b]

theorem outside (d : V) (t : Bool) : ¬ Built F Q (reader d t) := by
  intro h
  have u := invariant F Q h
  simp [pair,E,reader,F.empty] at u
#print axioms invariant
#print axioms outside
end Lift

namespace Lift
set_option maxRecDepth 6000
set_option maxHeartbeats 4000000
/-- On a punctured binary three-plane each monomial of degree 1 or 2
    occurs an even number of times. The constant lift bit occurs seven times. -/
theorem seven (Q : Nat → Bool) (a b c : Bool)
    (h3 : Q 3 = (Q 1 ^^ Q 2 ^^ a))
    (h5 : Q 5 = (Q 1 ^^ Q 4 ^^ b))
    (h6 : Q 6 = (Q 2 ^^ Q 4 ^^ c))
    (h7 : Q 7 = (Q 3 ^^ Q 4 ^^ b ^^ c)) :
    (([1,2,3,4,5,6,7] : List Nat).map (code Q)).foldr direct (0,false,false) =
    (0,true,false) := by
  simp only [List.map_cons,List.map_nil,List.foldr_cons,List.foldr_nil,code,direct,
    h7,h6,h5,h3]
  generalize Q 1 = p
  generalize Q 2 = q
  generalize Q 4 = r
  clear h3 h5 h6 h7
  revert p q r a b c
  decide

variable {V : Type} (F : Frame V) (Q : V → Bool)
def rail2 := plus F (E F true) (M F true)
def rho (x : V) := move F (rail2 F)
  (plus F (move F (M F true) (tag Q x)) (tag Q x))
theorem prep (x : V) :
    rho F Q x = E F (!Q x) ∧
    plus F (tag Q x) (rho F Q x) = (x,false,false) ∧
    move F (rho F Q x) (rail2 F) = (if Q x then rail2 F else M F true) := by
  cases h : Q x <;> simp [rho,rail2,M,E,move,tag,pair,plus,F.empty,F.twice,
             F.idr,h]
theorem swapRail (s : Bool) : move F (rail2 F) (E F s) = M F s := by
  cases s <;> simp [rail2,M,E,move,pair,plus,F.empty,F.idl]
#print axioms seven
#print axioms prep
#print axioms swapRail
end Lift
