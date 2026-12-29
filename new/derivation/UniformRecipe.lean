import OneBit
import SameTable
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Visibility OwnState Activity Encounter
open Witness Enact
namespace Deriv
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {x y a b z w : P n} {U V : P n → P n}
local notation "B" => pairD D
local infixl:65 " +ₒ " => otherProfile
local notation "T" => turnProfile D
local notation "F" => produceProfile D
local notation "Z" => (fun _ : Fin n => false)

-- A mathematical upper bound on uniform expressions. The last case
-- even allows a conditional based on an internal comparison.
inductive Recipe where
  | left | right | target | zero
  | add (u v : Recipe)
  | turn (u v : Recipe)
  | produce (u v : Recipe)
  | test (p q u v : Recipe)

def value (x y w : P n) : Recipe → P n
  | .left => x
  | .right => y
  | .target => w
  | .zero => Z
  | .add u v => value x y w u +ₒ value x y w v
  | .turn u v => T (value x y w u) (value x y w v)
  | .produce u v => F (value x y w u) (value x y w v)
  | .test p q u v =>
    if B (value x y w p) (value x y w q) then value x y w u else value x y w v

def act (r : Recipe) (x y w : P n) := value D x y w r
theorem support (r : Recipe) (x y w : P n) : Enact.Built x y w (act D r x y w) := by
  unfold act
  induction r with
  | left => exact .left
  | right => exact .right
  | target => exact .input
  | zero => exact .zero
  | add _ _ i j => exact .add i j
  | turn _ _ i j => exact (closed_ops D i j).1
  | produce _ _ i j => exact (closed_ops D i j).2
  | test _ _ _ _ _ _ i j => rw [value];split <;> assumption

inductive Slot | left | right | input | mark
def seed (x y w a : P n) : Slot → P n
  | .left => x
  | .right => y
  | .input => w
  | .mark => a

variable {x' y' w' a' : P n} {r : Recipe}
open LocalTable
theorem observe (g : Gram D D (seed x y w a) (seed x' y' w' a')) (r : Recipe) :
    B a (act D r x y w) = B a' (act D r x' y' w') := by
  apply column D D _ _ g .mark
  unfold act
  induction r with
  | left => exact .seed Slot.left
  | right => exact .seed Slot.right
  | target => exact .seed Slot.input
  | zero => exact .neutral
  | add _ _ i j => exact .add i j
  | turn _ _ i j => exact (after_contact D D _ _ g i j).1
  | produce _ _ i j => exact (after_contact D D _ _ g i j).2
  | test _ _ _ _ h k i j => exact branch D D _ _ g h k i j

def Quiet (x y : P n) := Domain D x y ∧ B x y = false
def Frame (x y w a : P n) :=
  B x y = false ∧ B x w = true ∧ B y w = false ∧
  B a x = true ∧ B a y = true ∧ B a w = false

include sym diag
theorem frame_exists (d : Quiet D x y) : ∃ w a, Frame D x y w a := by
  obtain ⟨i,j,h,k,g⟩ := probes D sym d.1
  have l := (pairD_symm D sym x i).trans h
  have m := (pairD_symm D sym y i).trans k
  have t : ∃ u, B x u = true ∧ B y u = false := by
    have e := only_one D g
    cases p : B x j with
    | true => exact ⟨j,p,by rw [e,p];rfl⟩
    | false => exact ⟨j +ₒ i,by rw [Routing.addR,p,l];rfl,by rw [Routing.addR,e,p,m];rfl⟩
  obtain ⟨u,f,v⟩ := t
  cases b : B i u with
  | false => exact ⟨u,i,d.2,f,v,h,k,b⟩
  | true =>
    exact ⟨u,i +ₒ x,d.2,f,v,by rw [Routing.add,h,pairD_self D sym diag];rfl,
      by rw [Routing.add,k,d.2];rfl,by rw [Routing.add,b,f];rfl⟩

theorem same_frame (h : Frame D x y w a) (k : Frame D x' y' w' a') :
    Gram D D (seed x y w a) (seed x' y' w' a') := by
  obtain ⟨p,q,u,i,j,m⟩ := h
  obtain ⟨p',q',u',i',j',m'⟩ := k
  intro r t
  cases r <;> cases t <;> simp [seed,pairD_self D sym diag,
    pairD_symm D sym y x,pairD_symm D sym y' x',pairD_symm D sym w x,
    pairD_symm D sym w' x',pairD_symm D sym w y,pairD_symm D sym w' y',
    pairD_symm D sym x a,pairD_symm D sym x' a',pairD_symm D sym y a,
    pairD_symm D sym y' a',pairD_symm D sym w a,pairD_symm D sym w' a',
    p,q,u,i,j,m,p',q',u',i',j',m']

theorem uniform (f : Fits D x y (act D r x y)) (g : Fits D x' y' (act D r x' y'))
    (d : Quiet D x y) (e : Quiet D x' y') :
    Same D (act D r x y) (Witness.two D x y) ↔
    Same D (act D r x' y') (Witness.two D x' y') := by
  obtain ⟨v,i,h⟩ := frame_exists D sym diag d
  obtain ⟨u,j,k⟩ := frame_exists D sym diag e
  have obs := observe D (same_frame D sym diag h k) r
  obtain ⟨p,q,l,m,o,t⟩ := h
  obtain ⟨p',q',l',m',o',t'⟩ := k
  have hit : B (x +ₒ y) v = true := by rw [Routing.add,q,l];rfl
  have hit' : B (x' +ₒ y') u = true := by rw [Routing.add,q',l'];rfl
  rw [Enact.strict D sym diag p f.1 f.2.2 f.2.1 m o hit,
      Enact.strict D sym diag p' g.1 g.2.2 g.2.1 m' o' hit',obs,t,t']

-- Even one pair of inequivalent net maps over equal sums suffices.
theorem contrast (f : Fits D x y (act D r x y)) (g : Fits D x' y' (act D r x' y'))
    (d : Quiet D x y) (e : Quiet D x' y') (eq : Row D (x +ₒ y) (x' +ₒ y'))
    (diff : ¬ Same D (act D r x y) (act D r x' y')) {u v : P n}
    (s : Quiet D u v) (k : Fits D u v (act D r u v)) :
    Same D (act D r u v) (Witness.two D u v) := by
  obtain ⟨i,j,h,l,w⟩ := probes D sym d.1
  obtain ⟨i',j',h',l',w'⟩ := probes D sym e.1
  rcases dichotomy D sym diag d.2 f.1 f.2.2 f.2.1 h l w with a|a
  · rcases dichotomy D sym diag e.2 g.1 g.2.2 g.2.1 h' l' w' with b|b
    · apply False.elim
      apply diff
      intro t z
      have m := Oriented.congrTurn D sym eq (x:=t) (y:=t) (fun _ => rfl)
      exact (a t z).trans ((m z).trans (b t z).symm)
    · exact (uniform D sym diag g k e s).mp b
  · exact (uniform D sym diag f k d s).mp a

end Deriv
#print axioms Deriv.support
#print axioms Deriv.observe
#print axioms Deriv.frame_exists
#print axioms Deriv.same_frame
#print axioms Deriv.uniform
#print axioms Deriv.contrast
