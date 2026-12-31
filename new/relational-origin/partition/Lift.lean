import Mark
open OnlyThoseTwo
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
