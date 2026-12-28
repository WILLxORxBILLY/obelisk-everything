import Maintenance

namespace Recall
open Obelisk Obelisk.One
variable {X Y R : Type} {F : X → X}

/-- The whole state map repeats after arbitrarily large delays. -/
theorem repeatAfter [Finite X] (rev : Function.Injective F) (delay : Nat) :
    ∃ n > delay, ∀ x, F^[n] x = x := by
  obtain ⟨i,j,ne,e⟩ := Finite.exists_ne_map_eq_of_infinite
    (fun k : Nat => F^[(delay+1)*k])
  have ret (a b : Nat) (lt : a < b)
      (eq : F^[(delay+1)*a] = F^[(delay+1)*b]) :
      ∃ n > delay, ∀ x, F^[n] x = x := by
    refine ⟨(delay+1)*b - (delay+1)*a,?_,fun x =>
      Function.iterate_cancel rev (congrFun eq.symm x)⟩
    have ineq := Nat.mul_le_mul_left (delay+1) (show a+1 ≤ b from lt)
    rw [Nat.mul_add,Nat.mul_one] at ineq
    omega
  rcases lt_or_gt_of_ne ne with h|h
  · exact ret i j h e
  · exact ret j i h e.symm

theorem again [Finite X] (rev : Function.Injective F) (obs : X → Y)
    (x y : X) (diff : obs x ≠ obs y) (d : Nat) :
    ∃ n > d, obs (F^[n] x) ≠ obs (F^[n] y) := by
  obtain ⟨n,lt,ret⟩ := repeatAfter rev d
  exact ⟨n,lt,by rwa [ret x,ret y]⟩

theorem recoverPast [Finite X] (rev : Function.Injective F) (obs : X → Y) (delay : Nat) :
    Visibility.Rec (fun x n => obs (F^[n+delay] x)) obs := by
  rw [Visibility.Rec, Obelisk.recovery_iff_constant_on_fibres]
  intro x y same
  obtain ⟨n,lt,ret⟩ := repeatAfter rev delay
  have e : obs (F^[n-delay+delay] x) = obs (F^[n-delay+delay] y) :=
    congrFun same (n-delay)
  rwa [Nat.sub_add_cancel lt.le,ret x,ret y] at e

/-- A forward-predictive observation of a finite permutation also retrodicts. -/
theorem backward [Finite X] (rev : Function.Injective F) (obs : X → Y)
    (pred : Visibility.Rec obs (obs ∘ F)) : Visibility.Rec (obs ∘ F) obs := by
  rw [Visibility.Rec, Obelisk.recovery_iff_constant_on_fibres] at pred ⊢
  intro x y same
  have allEq (k : Nat) : obs (F^[k+1] x) = obs (F^[k+1] y) := by
    induction k with
    | zero => exact same
    | succ k ih =>
      rw [Function.iterate_succ_apply' F (k+1), Function.iterate_succ_apply' F (k+1)]
      exact pred _ _ ih
  obtain ⟨n,lt,ret⟩ := repeatAfter rev 0
  have e := allEq (n-1)
  rwa [Nat.sub_add_cancel lt,ret x,ret y] at e

abbrev Bits := Bool × Bool × Bool
def next (w : Bits) : Bits := (w.2.1,w.2.2,w.1 ^^ w.2.1)

theorem seven : ∀ w, next^[7] w = w := by decide
theorem observable (w : Bits) : (w.1,(next w).1,(next (next w)).1) = w := rfl

def history (n : Nat) (w : Bits) (k : Fin n) := (next^[k.val] w).1

theorem fullHistory {n : Nat} (hn : 3 ≤ n) (r : Bits → R) :
    Visibility.Rec r (history n) ↔ Function.Injective r := by
  rw [Visibility.Rec, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro ok x y e
    have t := ok x y e
    exact Prod.ext (congrFun t ⟨0,by omega⟩) (Prod.ext (congrFun t ⟨1,by omega⟩)
      (congrFun t ⟨2,by omega⟩))
  · intro inj x y e
    rw [inj e]

#print axioms again
#print axioms recoverPast
#print axioms backward
#print axioms seven
#print axioms fullHistory
end Recall

namespace Recall
open Obelisk.One
variable {P : Type} {H : Op P} {u y b : P}

noncomputable def gate (H : Op P) (u b v z : P) := s H u (s H b v u) z
noncomputable def advance (H : Op P) (u b : P) (q : P × P × P) :=
  (q.2.1,q.2.2,gate H u b q.2.1 q.1)
noncomputable def previous (H : Op P) (u b : P) (q : P × P × P) :=
  (gate H u b q.1 q.2.2,q.1,q.2.1)

theorem undo (h : Axiom H) (u b : P) (q : P × P × P) :
    previous H u b (advance H u b q) = q ∧ advance H u b (previous H u b q) = q := by
  simp [previous,advance,gate,((axiom_iff H).mp h).twice]

/-- The repair sees the advanced source and damaged target only. -/
noncomputable def tick (H : Op P) (u b : P) (q : P × P × P) (z : P) :=
  let damaged := gate H u b q.1 z
  let now := advance H u b q
  (now,gate H u b (gate H u b now.1 now.2.2) damaged)

theorem restores (h : Axiom H) (u b : P) (q : P × P × P) (z : P) :
    tick H u b q z = (advance H u b q,z) := by
  simp [tick,advance,gate,((axiom_iff H).mp h).twice]

noncomputable def bit (H : Op P) (u y b : P) (i : Bool) :=
  if i then s H u y b else b
noncomputable def encode (H : Op P) (u y b : P) (w : Bits) :=
  (bit H u y b w.1,bit H u y b w.2.1,bit H u y b w.2.2)

theorem action (h : Axiom H) (room : Room P) (uy : u ≠ y) (ub : u ≠ b)
    (yb : y ≠ b) (i : Bool) (z : P) :
    gate H u b (bit H u y b i) z = if i then s H u y z else z := by
  have k := (axiom_iff H).mp h
  have move := (Intermediate.active h room u y b).mpr ⟨uy,ub,yb⟩
  have eq : s H b (s H u y b) u = y :=
    (k.exchange room).reciprocal uy move.symm rfl
  cases i
  · simp [gate,bit,s]
  · simp [gate,bit,eq]

theorem native (h : Axiom H) (room : Room P) (uy : u ≠ y) (ub : u ≠ b)
    (yb : y ≠ b) (w : Bits) :
    advance H u b (encode H u y b w) = encode H u y b (next w) := by
  unfold advance encode next
  simp only [action h room uy ub yb]
  cases w.1 <;> cases w.2.1 <;> simp [bit,((axiom_iff H).mp h).twice]

theorem cycle (h : Axiom H) (room : Room P) (uy : u ≠ y) (ub : u ≠ b)
    (yb : y ≠ b) (w : Bits) :
    (advance H u b)^[7] (encode H u y b w) = encode H u y b w := by
  have iterate (n : Nat) : (advance H u b)^[n] (encode H u y b w) =
      encode H u y b (next^[n] w) := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [Function.iterate_succ_apply',ih,native h room uy ub yb,
          Function.iterate_succ_apply' next]
  rw [iterate,seven]

#print axioms undo
#print axioms restores
#print axioms action
#print axioms native
#print axioms cycle
end Recall
