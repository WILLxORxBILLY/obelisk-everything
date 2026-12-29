import Through
import Composition
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Visibility OwnState Activity Encounter
open Witness Enact Deriv
namespace Parent
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {x y a b z w : P n} {U V : P n → P n}
local notation "B" => pairD D
local infixl:65 " +ₒ " => otherProfile
local notation "T" => turnProfile D
local notation "F" => produceProfile D
local notation "Z" => (fun _ : Fin n => false)

-- Marked input and transported mark.
def iter (U : P n → P n) (x : P n) : Nat → P n
  | 0 => x
  | k+1 => U (iter U x k)

include sym diag
theorem marked (r : Reads D (x +ₒ y) U) :
    B x (U x) = B x y ∧ B y (U y) = B x y := by
  rw [r,r,Routing.add,Routing.add,pairD_self D sym diag,pairD_self D sym diag,
    pairD_symm D sym y x,Bool.false_xor,Bool.xor_false]
  exact ⟨rfl,rfl⟩

theorem transported (u : Keeps D U) (r : Reads D (x +ₒ y) U) (k : Nat) :
    B (iter U x k) (iter U x (k+1)) = B x y ∧
    B (iter U y k) (iter U y (k+1)) = B x y := by
  induction k with
  | zero => exact marked D sym diag r
  | succ k ih =>
    exact ⟨(u (iter U x k) (iter U x (k+1))).trans ih.1,
      (u (iter U y k) (iter U y (k+1))).trans ih.2⟩

theorem mark_iff (r : Reads D (x +ₒ y) U) (a : P n) :
    B a (U a) = B x y ↔ B (x +ₒ y) (x +ₒ a) = false := by
  rw [Routing.addR,← r,← r a,(marked D sym diag r).1]
  cases B x y <;> cases B a (U a) <;> decide

-- A net change on some input despite the silent before-after comparison.
def HiddenMove (U : P n → P n) := ∃ w, B w (U w) = false ∧ ¬ Row D (U w) w

omit sym diag in
theorem same_move (f : Same D U V) (g : HiddenMove D U) : HiddenMove D V := by
  obtain ⟨i,t,h⟩ := g
  exact ⟨i,(f i i).symm.trans t,fun a => h (fun j => (f i j).trans (a j))⟩

theorem single_quiet (z : P n) : ¬ HiddenMove D (T z) := by
  rintro ⟨i,t,h⟩
  rw [single D sym diag] at t
  exact h (by rw [turnProfile,ite_eq_right (Bool.eq_false_iff.mp t)]; exact fun _ => rfl)

theorem fixed_iff (k : Keeps D U) (r : Reads D z U) :
    ¬ HiddenMove D U ↔ Same D U (T z) := by
  constructor
  · intro no
    apply Enact.fixed_forces_turn D sym diag k r
    intro t h
    exact Classical.byContradiction (fun g => no ⟨t,(r t).trans h,g⟩)
  · exact fun f g => single_quiet D sym diag z (same_move D f g)

variable {M : P n → P n → P n → P n}
-- Assumptions on the whole family. No span bound on any silent pair.
def Family (M : P n → P n → P n → P n) :=
  ∀ x y, Domain D x y →
    Keeps D (M x y) ∧ Reads D (x +ₒ y) (M x y) ∧
      (B x y = true → Same D (M x y) (T (x +ₒ y)))

theorem included (g : Admissible D M) : Family D M := by
  intro i j d
  have f := g i j d
  exact ⟨f.1,f.2.1,fun k => positive D sym diag k f⟩

theorem criterion (g : Family D M) :
    RecoversBit D M ↔ ∀ i j, Domain D i j → (HiddenMove D (M i j) ↔ B i j = false) := by
  constructor
  · intro recov i j d
    obtain ⟨a,b,p⟩ := g i j d
    constructor
    · intro h
      exact Bool.eq_false_iff.mpr (fun e => single_quiet D sym diag _
        (same_move D (p e) h))
    · intro e
      apply Classical.byContradiction
      intro no
      have f := (fixed_iff D sym diag a b).mp no
      obtain ⟨t,h⟩ := d.2.2
      obtain ⟨u,v⟩ := slide D sym i j t
      rw [e,h,pairD_self D sym diag] at v
      have k := positive_case D sym diag v
      have s := (g _ _ k).2.2 v
      rw [u] at s
      have diff := recov i j _ _ d k (fun w r => (f w r).trans (s w r).symm)
      rw [e,v] at diff; contradiction
  · intro test i j p q d e s
    cases l : B i j <;> cases r : B p q
    · rfl
    · have k := (test p q e).mp (same_move D s ((test i j d).mpr l))
      rw [r] at k; contradiction
    · have k := (test i j d).mp
        (same_move D (fun w t => (s w t).symm) ((test p q e).mpr r))
      rw [l] at k; contradiction
    · rfl

-- Explicitly controlling the computation with the bit still cannot help
-- if the available profile values lie in the span of z and the target.
theorem one_direction (k : Keeps D U) (r : Reads D z U) (a : Active D z)
    (t : ∀ w, Enact.Built z z w (U w)) : Same D U (T z) := by
  obtain ⟨b,h⟩ := a
  apply Witness.determine D sym k (Turns.invariant D sym diag _) h
  intro v g
  have m := Enact.allowed_delta D sym diag (pairD_self D sym diag z) k t (Or.inl g)
  have f : B (delta U v) v = true := (hit_delta D sym diag _).trans ((r v).trans g)
  have d : delta U v = z := by
    rcases m with j|j|j|j
    · rw [j,pairD_symm D sym,zero_read] at f;contradiction
    · exact j
    · exact j
    · rw [j,Routing.add,Bool.xor_self] at f;contradiction
  rw [turnProfile,ite_eq_left g,← d,delta,Activity.cancel]
  exact fun _ => rfl

end Parent
#print axioms Parent.marked
#print axioms Parent.transported
#print axioms Parent.mark_iff
#print axioms Parent.same_move
#print axioms Parent.single_quiet
#print axioms Parent.fixed_iff
#print axioms Parent.included
#print axioms Parent.criterion
#print axioms Parent.one_direction
