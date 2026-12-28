import VacancyMemory

/-! Partner reuse makes erasure a different problem. Both local encoders
see only their own ordered record. For the joint test the same four
physical ports remain together. -/
namespace Erasure
open Obelisk.Readings.MixedWrites.Persistent
open Op
set_option maxHeartbeats 3000000

abbrev System := Pair × Pair
def encounter (q : System) := obs (plain q.1 q.2)
def apart {A B : Type} (l : Pair → A) (r : Pair → B) (q : System) := (l q.1,r q.2)
def faithful {A B : Type} (m : A → B) := ∀ x y, m x = m y → x = y

def decode (z p q : Bool) : V := if z then 0 else if p then 2 else if q then 1 else 3
def words (a b : Pair) := encounter (a,b)
def dEmpty (a b : Pair) (o : Op) := (words a b [o]).2.2.1
def xEmpty (a b : Pair) (o : Op) := (words a b [o]).1

theorem decodeLeft (a : Pair) :
    (decode (words a (1,3) []).1 (dEmpty a (1,3) dxy) (dEmpty a (2,3) dxy),
     decode (words a (1,3) []).2.1 (dEmpty a (1,3) dry) (dEmpty a (2,3) dry)) = a := by
  rcases a with ⟨x,y⟩; revert x y; decide +kernel

theorem decodeRight (a : Pair) :
    (decode (words (1,3) a []).2.2.1 (xEmpty (1,3) a xrd) (xEmpty (2,3) a xrd),
     decode (words (1,3) a []).2.2.2 (xEmpty (1,3) a xry) (xEmpty (2,3) a xry)) = a := by
  rcases a with ⟨x,y⟩; revert x y; decide +kernel

theorem separate {A B : Type} (l : Pair → A) (r : Pair → B) :
    predicts (apart l r) encounter ↔ faithful l ∧ faithful r := by
  unfold predicts
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    constructor
    · intro x y e
      have u (b : Pair) : words x b = words y b :=
        h (x,b) (y,b) (Prod.ext e rfl)
      apply (decodeLeft x).symm.trans
      unfold dEmpty
      rw [u,u]
      exact decodeLeft y
    · intro x y e
      have u (b : Pair) : words b x = words b y :=
        h (b,x) (b,y) (Prod.ext rfl e)
      apply (decodeRight x).symm.trans
      unfold xEmpty
      rw [u,u]
      exact decodeRight y
  · rintro ⟨u,v⟩ x y e
    exact congrArg encounter (Prod.ext (u _ _ (congrArg Prod.fst e)) (v _ _ (congrArg Prod.snd e)))

def relative (a b : V) (u : Bool × Bool) (h : State) :=
  obs (board a b u.1 u.2 h)
def parity (u : Bool × Bool) := u.1 ^^ u.2

theorem sameTable (a b : V) (k : active a b) (i j : Bool) :
    read (board a b i j (0,0,0,0)) =
      read (board 1 2 false (i ^^ j) (0,0,0,0)) := by
  unfold active at k
  have all : ∀ x y : V, ∀ u v : Bool, x ≠ 0 → y ≠ 0 → x ≠ y →
      read (board x y u v (0,0,0,0)) =
      read (board 1 2 false (u ^^ v) (0,0,0,0)) := by decide +kernel
  exact all a b i j k.1 k.2.1 k.2.2

theorem relative_iff (a b c d : V) (k : active a b) (l : active c d)
    (u v : Bool × Bool) (h g : State) :
    relative a b u h = relative c d v g ↔ parity u = parity v := by
  constructor
  · intro z
    have p := congrFun z contact
    simp only [relative,obs,second _ _ _ _ _ k,second _ _ _ _ _ l,Prod.mk.injEq,
      true_and,and_true] at p
    exact p
  · intro e
    apply funext
    apply future
    exact (sameTable a b k u.1 u.2).trans
      ((congrArg (fun q => read (board 1 2 false q (0,0,0,0))) e).trans
      (sameTable c d l v.1 v.2).symm)

theorem noLocalErase {X Y : Type} (a b : V) (k : active a b) (h : State)
    (L : Bool → X) (R : Bool → Y) :
    predicts (fun u : Bool × Bool => (L u.1,R u.2)) (fun u => relative a b u h) ↔
    faithful L ∧ faithful R := by
  unfold predicts
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro p
    constructor
    · intro i j e
      have w := (relative_iff a b a b k k (i,false) (j,false) h h).mp
        (p (i,false) (j,false) (Prod.ext e rfl))
      simpa [parity] using w
    · intro i j e
      have w := (relative_iff a b a b k k (false,i) (false,j) h h).mp
        (p (false,i) (false,j) (Prod.ext rfl e))
      simpa [parity] using w
  · rintro ⟨l,r⟩ x y e
    rw [show x = y from Prod.ext (l _ _ (congrArg Prod.fst e)) (r _ _ (congrArg Prod.snd e))]

theorem anonymous (a b : V) (k : active a b) (u v : Bool × Bool) (h : State)
    (e : parity u = parity v) (o : Op) :
    read (step (board a b u.1 u.2 h) o) = read (step (board a b v.1 v.2 h) o) := by
  have p := (relative_iff a b a b k k u v h h).mpr e
  rw [descend,descend,(exactMemory _ _).mpr (congrFun p)]

end Erasure
#print axioms Erasure.decodeLeft
#print axioms Erasure.decodeRight
#print axioms Erasure.separate
#print axioms Erasure.sameTable
#print axioms Erasure.relative_iff
#print axioms Erasure.noLocalErase
#print axioms Erasure.anonymous
