import Limits
open Boundary Next
namespace Fork
set_option autoImplicit false
variable {A : Type} (S : Space A)

-- The smallest possible unmarked pair. A predicate describes a set, not a draw.
theorem two_ends (E : Bool → Bool) (cov : ∀ x, E x ↔ E (!x)) :
    (∀ x, ¬ E x) ∨ (∀ x, E x) := by
  cases h : E false with
  | true =>
    right; intro x; cases x
    · exact h
    · exact (cov false).mp h
  | false =>
    left; intro x; cases x
    · simp [h]
    · exact fun k => Bool.false_ne_true (h.symm.trans ((cov false).mpr k))

def step (q : A) (s : A × A) : A × A :=
  (S.add s.1 q, Limits.second S s.1 s.2 q)

-- The head is applied last. The two labels are fixed at the input.
def run (a b : A) (s : A × A) : List Bool → A × A
  | [] => s
  | l :: w => step S (if l then b else a) (run a b s w)

structure Code where
  i : Bool
  j : Bool
  k : Bool
  deriving DecidableEq, Repr

def code : List Bool → Code
  | [] => ⟨false,false,false⟩
  | l :: w =>
    let c := code w
    if l then ⟨c.i,!c.j,c.k⟩ else ⟨!c.i,c.j,xor c.k c.j⟩

def dx (c : Code) (u v : Bool) := xor (c.i && u) (c.j && v)
def dy (c : Code) (r s u v : Bool) :=
  xor ((xor (c.i && r) c.k) && u)
      ((xor (xor (c.j && s) c.k) (c.i && c.j)) && v)

theorem secondRow (x y q t : A) :
    S.B t (Limits.second S x y q) = xor (S.B t y) (S.B x q && S.B t q) := by
  cases e : S.B x q <;> simp [Limits.second,e,S.law]

private theorem bits : ∀ (i j k r s u v x y : Bool),
    let c : Code := ⟨i,j,k⟩
    let d : Code := ⟨!i,j,xor k j⟩
    let e : Code := ⟨i,!j,k⟩
    (xor (xor x (dx c u v)) u = xor x (dx d u v)) ∧
    (xor (xor y (dy c r s u v)) (xor r (dx c false true) && u) = xor y (dy d r s u v)) ∧
    (xor (xor x (dx c u v)) v = xor x (dx e u v)) ∧
    (xor (xor y (dy c r s u v)) (xor s (dx c true false) && v) = xor y (dy e r s u v)) := by
  decide +kernel

theorem rows (a b x y : A) (h : S.B a b = true) (w : List Bool) (t : A) :
    S.B t (run S a b (x,y) w).1 = xor (S.B t x) (dx (code w) (S.B t a) (S.B t b)) ∧
    S.B t (run S a b (x,y) w).2 = xor (S.B t y)
      (dy (code w) (S.B a x) (S.B b x) (S.B t a) (S.B t b)) := by
  induction w generalizing t with
  | nil => simp [run,code,dx,dy]
  | cons l w ih =>
    have z := bits (code w).i (code w).j (code w).k (S.B a x) (S.B b x)
      (S.B t a) (S.B t b) (S.B t x) (S.B t y)
    cases l
    · simp only [run,step,Bool.false_eq_true,ite_false,S.law,secondRow,
        S.sym (run S a b (x,y) w).1 a,(ih t).1,(ih t).2,(ih a).1,S.alt,h,code]
      exact ⟨z.1,z.2.1⟩
    · simp only [run,step,ite_true,S.law,secondRow,
        S.sym (run S a b (x,y) w).1 b,(ih t).1,(ih t).2,(ih b).1,S.alt,(S.sym b a).trans h,code]
      exact z.2.2

private theorem swapBits : ∀ (i j k r s x y : Bool),
    let c : Code := ⟨i,j,k⟩
    xor x (dx c false true) = xor x (dx c true false) →
    xor y (dy c r s false true) = xor y (dy c s r true false) →
    i = false ∧ j = false := by decide +kernel

theorem necessary (a b x y : A) (h : S.B a b = true) (w : List Bool)
    (e : run S a b (x,y) w = run S b a (x,y) w) :
    (code w).i = false ∧ (code w).j = false := by
  have g := (S.sym b a).trans h
  have p := rows S a b x y h w a
  have q := rows S b a x y g w a
  rw [e] at p
  apply swapBits _ _ (code w).k (S.B a x) (S.B b x) (S.B a x) (S.B a y)
  · simpa only [S.alt,h] using p.1.symm.trans q.1
  · simpa only [S.alt,h] using p.2.symm.trans q.2

theorem closed (a b x y : A) (h : S.B a b = true) (w : List Bool)
    (hi : (code w).i = false) (hj : (code w).j = false) :
    run S a b (x,y) w = (x, if (code w).k then S.add y (S.add a b) else y) := by
  apply Prod.ext
  · apply S.sep; intro t
    simpa [dx,hi,hj] using (rows S a b x y h w t).1
  · apply S.sep; intro t
    cases k : (code w).k <;>
      simpa [dy,hi,hj,k,S.law] using (rows S a b x y h w t).2

theorem direction_free (a b x y : A) (h : S.B a b = true) (w : List Bool) :
    run S a b (x,y) w = run S b a (x,y) w ↔
      (code w).i = false ∧ (code w).j = false := by
  refine ⟨necessary S a b x y h w, ?_⟩
  rintro ⟨i,j⟩
  rw [closed S a b x y h w i j, closed S b a x y ((S.sym b a).trans h) w i j,comm S b a]

theorem opposite (a b x y : A) (h : S.B a b = true) (w : List Bool)
    (e : run S a b (x,y) w = run S b a (x,y) w)
    (moved : run S a b (x,y) w ≠ (x,y)) :
    run S a b (x,y) w = (x,S.add y (S.add a b)) := by
  obtain ⟨i,j⟩ := necessary S a b x y h w e
  rw [closed S a b x y h w i j] at moved ⊢
  cases k : (code w).k <;> simp [k] at moved ⊢

theorem realization (a b x y : A) (h : S.B a b = true) :
    run S a b (x,y) [true,false,true,false] = (x,S.add y (S.add a b)) ∧
    run S b a (x,y) [true,false,true,false] = (x,S.add y (S.add a b)) ∧
    (x,S.add y (S.add a b)) ≠ (x,y) := by
  constructor
  · exact closed S a b x y h _ rfl rfl
  constructor
  · rw [comm S a b]
    exact closed S b a x y ((S.sym b a).trans h) _ rfl rfl
  intro e
  have f := congrArg (fun z : A × A => S.B a z.2) e
  cases r : S.B a y <;> simp [S.law,S.alt,h,r] at f

theorem different_orders (a b x y : A) (h : S.B a b = true) :
    run S a b (x,y) [true,false] ≠ run S b a (x,y) [true,false] := by
  intro e
  have p := (necessary S a b x y h _ e).1
  contradiction

theorem shortest (a b x y : A) (h : S.B a b = true) (w : List Bool)
    (e : run S a b (x,y) w = run S b a (x,y) w)
    (moved : run S a b (x,y) w ≠ (x,y)) (len : w.length ≤ 4) :
    w = [true,false,true,false] ∨ w = [false,true,false,true] := by
  obtain ⟨i,j⟩ := necessary S a b x y h w e
  rw [closed S a b x y h w i j] at moved
  have k : (code w).k = true := by
    cases r : (code w).k
    · simp [r] at moved
    · rfl
  match w with
  | [] => contradiction
  | [u] => cases u <;> contradiction
  | [u,v] => cases u <;> cases v <;> contradiction
  | [u,v,z] => cases u <;> cases v <;> cases z <;> contradiction
  | [u,v,z,t] =>
    cases u <;> cases v <;> cases z <;> cases t <;> first | contradiction | decide
  | _::_::_::_::_::_ => simp at len

end Fork
#print axioms Fork.shortest
#print axioms Fork.two_ends
#print axioms Fork.rows
#print axioms Fork.direction_free
#print axioms Fork.opposite
#print axioms Fork.realization
#print axioms Fork.different_orders

namespace Fork
open Boundary Next
variable {A : Type} (S : Space A)

theorem diagonal (a b : A) (h : S.B a b = true) :
    run S a b (a,b) [true,false,true,false] = (a,a) ∧
    run S b a (a,b) [true,false,true,false] = (a,a) ∧
    run S a b (b,a) [true,false,true,false] = (b,b) ∧
    run S b a (b,a) [true,false,true,false] = (b,b) ∧
    (a,a) ≠ (b,b) ∧ S.B a a = false ∧ S.B b b = false := by
  have u := realization S a b a b h
  have v := realization S a b b a h
  have e : S.add b (S.add a b) = a := by rw [comm S b _,cancel]
  rw [e] at u
  rw [undo] at v
  refine ⟨u.1,u.2.1,v.1,v.2.1,?_,S.alt a,S.alt b⟩
  intro z
  have eq : a = b := congrArg Prod.fst z
  rw [eq,S.alt] at h
  contradiction
end Fork
#print axioms Fork.diagonal

namespace Fork
open Boundary
variable {A : Type} (S : Space A)

theorem current (a b q : A) (input : q = a ∨ q = b) :
    S.B (step S q (a,b)).1 (step S q (a,b)).2 = false := by
  rcases input with rfl | rfl
  · simp [step,Limits.second,S.alt,left]
  · cases h : S.B a q <;> simp [step,Limits.second,h,S.law,left,S.alt]

theorem endpoints_differ (a b : A) (h : S.B a b = true) :
    step S a (a,b) ≠ step S b (a,b) := by
  intro e
  have f := congrArg (fun z : A × A => S.B a z.1) e
  simp [step,S.law,S.alt,h] at f
end Fork
#print axioms Fork.current
#print axioms Fork.endpoints_differ

namespace Fork
open Boundary
variable {A : Type} (S : Space A)

theorem comparison (a b q : A) :
    S.B (step S q (a,b)).1 (step S q (a,b)).2 =
      xor (S.B a b) (S.B q (S.add a b)) := by
  cases e : S.B a q <;>
    simp [step,Limits.second,e,left,S.law,S.alt,(S.sym q a).trans e] <;>
    cases S.B a b <;> cases S.B q b <;> rfl
end Fork
#print axioms Fork.comparison
