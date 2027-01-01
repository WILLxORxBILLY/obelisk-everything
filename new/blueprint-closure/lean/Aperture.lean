import Std
namespace Aperture
set_option maxRecDepth 6000
set_option maxHeartbeats 4000000

-- Four independent positive marks as a basis, hence off-diagonal Gram.
abbrev V := BitVec 4
def par (x : V) := x[0] ^^ x[1] ^^ x[2] ^^ x[3]
def cross (x y : V) := (par x && par y) ^^ par (x &&& y)
def turn (a t : V) := if cross a t then a ^^^ t else t
def r (p q : V) := turn (turn p 5) (turn 6 q)
theorem unordered : r 1 2 = 4 ∧ r 2 1 = 4 ∧ turn 12 4 = 8 := by decide
def positive (x : V) := x == 1 || x == 2 || x == 4 || x == 8 ||
    x == 3 || x == 5 || x == 9 || x == 6 || x == 10 || x == 12
theorem closed : ∀ a b : V, positive a → positive b →
    positive (turn a b) := by decide
theorem unique : ∀ u v : V, positive u → positive v →
    cross 3 u → cross 12 v → cross 12 u = false → cross 3 v = false →
    (u = 1 ∨ u = 2) ∧ (v = 4 ∨ v = 8) ∧ cross u v := by decide
theorem escape : cross 7 11 ∧ cross 1 7 = false ∧ cross 1 11 = false ∧
    cross 2 7 = false ∧ cross 2 11 = false ∧ turn 12 7 = 11 := by decide

-- Bit j denotes the source bit j places beyond the start.
abbrev Rail := BitVec 14
def scan (m x : Rail) : Nat → Bool
  | 0 => false
  | k+1 => scan m x k ^^ (m.getLsbD k && x.getLsbD k)
theorem split4 (a b c d e : Bool) :
    ((a ^^ b) ^^ ((c ^^ d) && e)) = ((a ^^ (c && e)) ^^ (b ^^ (d && e))) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide
theorem linear (x a b : Rail) (k : Nat) :
    (scan a x k ^^ scan b x k) = scan (a ^^^ b) x k := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [scan, BitVec.getLsbD_xor, ← ih, split4]
def atMask (m x : Rail) := scan m x 14
theorem merge (x a b : Rail) : (atMask a x ^^ atMask b x) = atMask (a ^^^ b) x := linear x a b 14
def target (x : Rail) := atMask 1105 x
def u (x : Rail) := atMask 1360 x
def v (x : Rail) := atMask 259 x
def a (x : Rail) := atMask 2 x
def d (x : Rail) := atMask 325 x
def d2 (x : Rail) := atMask 1300 x
def r0 (x : Rail) := atMask 1305 x
def r1 (x : Rail) := atMask 40 x
def r2 (x : Rail) := atMask 352 x

theorem taps (x : Rail) : (u x ^^ v x ^^ a x) = target x ∧
     (d x ^^ d2 x) = target x ∧ (r0 x ^^ r1 x ^^ r2 x) = target x := by
  unfold u v a target d d2 r0 r1 r2
  simp only [merge] <;> repeat
    first | constructor | rfl
theorem torn (x y : Rail) :
    ((u x ^^ v y ^^ a x) = target x) ↔ v x = v y := by
  rw [← (taps x).1]
  generalize u x = i
  generalize v y = j
  generalize v x = k
  generalize a x = l
  cases i <;> cases j <;> cases k <;> cases l <;> decide
def six0 (x : Rail) := atMask 1028 x
def six1 (x : Rail) := atMask 1029 x
def six2 (x : Rail) := atMask 341 x
def six3 (x : Rail) := atMask 325 x
def six4 (x : Rail) := atMask 2056 x
def six5 (x : Rail) := atMask 2058 x
def six6 (x : Rail) := atMask 682 x
def six7 (x : Rail) := atMask 650 x
def six8 (x : Rail) := atMask 4112 x
def six9 (x : Rail) := atMask 4116 x
def six10 (x : Rail) := atMask 1364 x
def six11 (x : Rail) := atMask 1300 x
def six12 (x : Rail) := atMask 8224 x
def six13 (x : Rail) := atMask 8232 x
def six14 (x : Rail) := atMask 2728 x
def six15 (x : Rail) := atMask 2600 x
theorem sixInverse (x : Rail) :
    (six0 x ^^ six1 x) = atMask 1 x ∧
    (six4 x ^^ six5 x) = atMask 2 x ∧
    (six8 x ^^ six9 x) = atMask 4 x ∧
    (six12 x ^^ six13 x) = atMask 8 x ∧
    (six2 x ^^ six3 x) = atMask 16 x ∧
    (six6 x ^^ six7 x) = atMask 32 x ∧
    (six1 x ^^ six2 x ^^ six8 x ^^ six9 x ^^ six11 x) = atMask 64 x ∧
    (six5 x ^^ six6 x ^^ six12 x ^^ six13 x ^^ six15 x) = atMask 128 x ∧
    (six0 x ^^ six2 x ^^ six3 x ^^ six11 x) = atMask 256 x ∧
    (six4 x ^^ six6 x ^^ six7 x ^^ six15 x) = atMask 512 x ∧
    (six0 x ^^ six8 x ^^ six9 x) = atMask 1024 x ∧
    (six4 x ^^ six12 x ^^ six13 x) = atMask 2048 x ∧
    (six2 x ^^ six3 x ^^ six8 x) = atMask 4096 x ∧
    (six6 x ^^ six7 x ^^ six12 x) = atMask 8192 x := by
  unfold six0 six1 six2 six3 six4 six5 six6 six7 six8 six9 six11 six12 six13 six15
  simp only [merge] <;> repeat
    first | constructor | rfl
def eight0 (x : Rail) := atMask 1365 x
def eight1 (x : Rail) := atMask 1293 x
def eight2 (x : Rail) := atMask 259 x
def eight3 (x : Rail) := atMask 335 x
def eight4 (x : Rail) := atMask 2730 x
def eight5 (x : Rail) := atMask 2586 x
def eight6 (x : Rail) := atMask 518 x
def eight7 (x : Rail) := atMask 670 x
def eight8 (x : Rail) := atMask 5460 x
def eight9 (x : Rail) := atMask 5172 x
def eight10 (x : Rail) := atMask 1036 x
def eight11 (x : Rail) := atMask 1340 x
def eight12 (x : Rail) := atMask 10920 x
def eight13 (x : Rail) := atMask 10344 x
def eight14 (x : Rail) := atMask 2072 x
def eight15 (x : Rail) := atMask 2680 x
theorem eightInverse (x : Rail) :
    (eight0 x ^^ eight1 x ^^ eight3 x ^^ eight4 x ^^ eight5 x ^^ eight6 x ^^ eight8 x ^^ eight9 x ^^ eight12 x ^^ eight13 x) = atMask 1 x ∧
    (eight1 x ^^ eight2 x ^^ eight10 x) = atMask 2 x ∧
    (eight0 x ^^ eight2 x ^^ eight7 x ^^ eight10 x ^^ eight12 x ^^ eight13 x) = atMask 4 x ∧
    (eight0 x ^^ eight1 x ^^ eight8 x ^^ eight9 x ^^ eight10 x ^^ eight11 x) = atMask 8 x ∧
    (eight1 x ^^ eight3 x ^^ eight7 x ^^ eight10 x ^^ eight12 x ^^ eight13 x) = atMask 16 x ∧
    (eight0 x ^^ eight1 x ^^ eight4 x ^^ eight5 x ^^ eight6 x ^^ eight7 x ^^ eight8 x ^^ eight9 x ^^ eight10 x ^^ eight11 x) = atMask 32 x ∧
    (eight1 x ^^ eight3 x ^^ eight7 x ^^ eight8 x ^^ eight9 x ^^ eight11 x ^^ eight12 x ^^ eight13 x) = atMask 64 x ∧
    (eight0 x ^^ eight3 x ^^ eight6 x ^^ eight8 x ^^ eight9 x ^^ eight11 x ^^ eight12 x ^^ eight13 x) = atMask 128 x ∧
    (eight0 x ^^ eight3 x ^^ eight4 x ^^ eight5 x ^^ eight6 x ^^ eight8 x ^^ eight9 x ^^ eight10 x ^^ eight12 x ^^ eight13 x) = atMask 256 x ∧
    (eight0 x ^^ eight1 x ^^ eight6 x ^^ eight7 x ^^ eight12 x ^^ eight13 x) = atMask 512 x ∧
    (eight1 x ^^ eight2 x ^^ eight7 x ^^ eight8 x ^^ eight9 x ^^ eight10 x ^^ eight11 x ^^ eight12 x ^^ eight13 x) = atMask 1024 x ∧
    (eight2 x ^^ eight3 x ^^ eight5 x ^^ eight6 x ^^ eight8 x ^^ eight9 x ^^ eight10 x ^^ eight11 x) = atMask 2048 x ∧
    (eight1 x ^^ eight3 x ^^ eight4 x ^^ eight5 x ^^ eight6 x ^^ eight9 x ^^ eight12 x ^^ eight13 x) = atMask 4096 x ∧
    (eight1 x ^^ eight2 x ^^ eight4 x ^^ eight10 x ^^ eight12 x) = atMask 8192 x := by
  unfold eight0 eight1 eight2 eight3 eight4 eight5 eight6 eight7 eight8 eight9 eight10 eight11 eight12 eight13
  simp only [merge] <;> repeat
    first | constructor | rfl
def joined0 (x : Rail) := atMask 1028 x
def joined1 (x : Rail) := atMask 1029 x
def joined2 (x : Rail) := atMask 341 x
def joined3 (x : Rail) := atMask 325 x
def joined4 (x : Rail) := atMask 1365 x
def joined5 (x : Rail) := atMask 1293 x
def joined6 (x : Rail) := atMask 259 x
def joined7 (x : Rail) := atMask 335 x
def joined8 (x : Rail) := atMask 2056 x
def joined9 (x : Rail) := atMask 2058 x
def joined10 (x : Rail) := atMask 682 x
def joined11 (x : Rail) := atMask 650 x
def joined12 (x : Rail) := atMask 2730 x
def joined13 (x : Rail) := atMask 2586 x
def joined14 (x : Rail) := atMask 518 x
def joined15 (x : Rail) := atMask 670 x
theorem joinedInverse (x : Rail) :
    (joined0 x ^^ joined1 x) = atMask 1 x ∧
    (joined8 x ^^ joined9 x) = atMask 2 x ∧
    (joined0 x ^^ joined2 x ^^ joined4 x) = atMask 4 x ∧
    (joined0 x ^^ joined5 x ^^ joined6 x ^^ joined8 x ^^ joined9 x) = atMask 8 x ∧
    (joined2 x ^^ joined3 x) = atMask 16 x ∧
    (joined10 x ^^ joined11 x) = atMask 32 x ∧
    (joined0 x ^^ joined2 x ^^ joined3 x ^^ joined4 x ^^ joined6 x ^^ joined8 x ^^ joined9 x) = atMask 64 x ∧
    (joined0 x ^^ joined2 x ^^ joined3 x ^^ joined5 x ^^ joined6 x ^^ joined9 x ^^ joined11 x ^^ joined13 x) = atMask 128 x ∧
    (joined0 x ^^ joined1 x ^^ joined6 x ^^ joined8 x ^^ joined9 x) = atMask 256 x ∧
    (joined2 x ^^ joined3 x ^^ joined9 x ^^ joined13 x) = atMask 512 x ∧
    (joined2 x ^^ joined4 x) = atMask 1024 x ∧
    (joined0 x ^^ joined5 x ^^ joined6 x ^^ joined9 x) = atMask 2048 x := by
  unfold joined0 joined1 joined2 joined3 joined4 joined5 joined6 joined8 joined9 joined10 joined11 joined13
  simp only [merge] <;> repeat
    first | constructor | rfl

#print axioms linear
#print axioms unordered
#print axioms closed
#print axioms unique
#print axioms escape
#print axioms taps
#print axioms torn
#print axioms sixInverse
#print axioms eightInverse
#print axioms joinedInverse
end Aperture
