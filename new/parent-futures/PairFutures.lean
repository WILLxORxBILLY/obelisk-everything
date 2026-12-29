import Through
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Visibility OwnState Activity Encounter
open Witness Enact Deriv
namespace Pairs
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {x y a b z w : P n} {U V : P n → P n}
local notation "B" => pairD D
local infixl:65 " +ₒ " => otherProfile
local notation "T" => turnProfile D
local notation "F" => produceProfile D
local notation "Z" => (fun _ : Fin n => false)

variable {u v : P n} {A G : P n → Prop}

-- One common continuation word, applied to two retained profiles.
-- The only view is the sum of the resulting two profiles.
def Future (A G : P n → Prop) (x y u v : P n) :=
  ∀ w : List (Label A G),
    runMix D x w +ₒ runMix D y w = runMix D u w +ₒ runMix D v w

-- Production actors seen through arbitrary preceding turn words.
inductive Probe (A G : P n → Prop) : P n → Prop
  | start {p} : G p → Probe A G p
  | back {p a} : Probe A G p → A a → Probe A G (T a p)

def EqualBits (a x y u v : P n) :=
  B a x = B a y ∧ B a x = B a u ∧ B a x = B a v

def Flat (A G : P n → Prop) (x y u v : P n) :=
  ∀ a, Probe D A G a → EqualBits D a x y u v

def Apart (x y u v : P n) :=
  x ≠ y ∧ x ≠ u ∧ x ≠ v ∧ y ≠ u ∧ y ≠ v ∧ u ≠ v

theorem zeroR (x : P n) : x +ₒ Z = x := by funext i; simp [otherProfile]
theorem zeroL (x : P n) : Z +ₒ x = x := by rw [Activity.comm,zeroR]
theorem cancel (a b c : P n) : (a +ₒ b = a +ₒ c) ↔ b = c :=
  ⟨fun e => by simpa only [Activity.cancel] using congrArg (otherProfile a) e,congrArg _⟩
theorem vanishes (a b : P n) : (a +ₒ b = Z) ↔ a = b := by
  constructor
  · intro h
    have k := congrArg (otherProfile a) h
    rw [Activity.cancel,zeroR] at k
    exact k.symm
  · intro h;rw [h];funext i;simp [otherProfile]

theorem double (a x y : P n) : (a +ₒ x) +ₒ (a +ₒ y) = x +ₒ y := by
  rw [Activity.comm a x,delta_pair]

theorem one_test (d : Apart x y u v) (s : x +ₒ y = u +ₒ v)
    (f : F a x +ₒ F a y = F a u +ₒ F a v) : EqualBits D a x y u v := by
  have b := congrArg (B a) s
  simp only [Routing.addR] at b
  obtain ⟨xy,xu,xv,yu,yv,uv⟩ := d
  have no : Z ≠ u +ₒ v := fun h => uv ((vanishes _ _).mp h.symm)
  cases i : B a x <;> cases j : B a y <;> cases k : B a u <;> cases l : B a v <;>
    simp [i,j,k,l,EqualBits,produceProfile,zeroL,zeroR,double,cancel,no,vanishes,
      xy,xu,xv,yu,yv] at b f ⊢

theorem shift_flat (h : Flat D A G x y u v) (t : P n) :
    Flat D A G (t +ₒ x) (t +ₒ y) (t +ₒ u) (t +ₒ v) := by
  intro i g
  obtain ⟨k,l,m⟩ := h i g
  simp only [EqualBits,Routing.addR,← k,← l,← m,and_self]

include sym diag
theorem rev (a x y : P n) : B (T a x) y = B x (T a y) := by
  have k : T a (T a y) = y := Consequences.cancellation D sym diag a y
  exact (congrArg (B (T a x)) k.symm).trans (Turns.invariant D sym diag _ _ _)

omit sym diag in
theorem sum_turn (a x y : P n) : T a (x +ₒ y) = T a x +ₒ T a y := by
  funext i
  cases h : B a x <;> cases k : B a y <;>
    simp [turnProfile,Routing.addR,h,k,otherProfile,Bool.xor_left_comm,Bool.xor_comm]

theorem move_bits (a p x y u v : P n) :
    EqualBits D (T a p) x y u v ↔ EqualBits D p (T a x) (T a y) (T a u) (T a v) := by
  simp only [EqualBits,rev D sym diag a p]

theorem necessary (d : Apart x y u v) (f : Future D A G x y u v) : Flat D A G x y u v := by
  intro p g
  induction g generalizing x y u v with
  | @start p k =>
    exact one_test D d (f []) (f [.prod p k])
  | @back p t _ k ih =>
    have sep {i j : P n} (h : i ≠ j) : T t i ≠ T t j := by
      intro e
      have inv (r) : T t (T t r) = r := Consequences.cancellation D sym diag t r
      exact h (by simpa only [inv] using congrArg (T t) e)
    obtain ⟨ij,ik,il,jk,jl,kl⟩ := d
    exact (move_bits D sym diag t p x y u v).mpr (ih
      ⟨sep ij,sep ik,sep il,sep jk,sep jl,sep kl⟩ (fun w => f (.turn t k :: w)))

theorem sufficient (s : x +ₒ y = u +ₒ v) (h : Flat D A G x y u v) :
    Future D A G x y u v := by
  intro w
  induction w generalizing x y u v with
  | nil => exact s
  | cons i w ih =>
    cases i with
    | turn t g =>
      simp only [runMix,step]
      apply ih
      · rw [← sum_turn D,← sum_turn D,s]
      · exact fun p r => (move_bits D sym diag t p x y u v).mp (h _ (.back r g))
    | prod t g =>
      obtain ⟨k,l,m⟩ := h t (.start g)
      cases e : B t x with
      | false => simp [runMix,step,produceProfile,← k,← l,← m,e]
      | true =>
        simp only [runMix,step,produceProfile,← k,← l,← m,e,↓reduceIte]
        exact ih (by rw [double,double,s]) (shift_flat D h t)

theorem exact_test (d : Apart x y u v) (s : x +ₒ y = u +ₒ v) :
    Future D A G x y u v ↔ Flat D A G x y u v :=
  ⟨necessary D sym diag d, sufficient D sym diag s⟩

end Pairs
#print axioms Pairs.zeroR
#print axioms Pairs.zeroL
#print axioms Pairs.cancel
#print axioms Pairs.vanishes
#print axioms Pairs.double
#print axioms Pairs.one_test
#print axioms Pairs.shift_flat
#print axioms Pairs.rev
#print axioms Pairs.sum_turn
#print axioms Pairs.move_bits
#print axioms Pairs.necessary
#print axioms Pairs.sufficient
#print axioms Pairs.exact_test
