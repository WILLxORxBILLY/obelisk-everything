import OneBit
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

def gate (a t : P n) := F a (F a t)
def picked (x y w : P n) := gate D w x +ₒ gate D w y
def actor (x y w : P n) := picked D x y w +ₒ gate D (F x y) w
def path (x y w : P n) :=
  let h := actor D x y w
  T h (T (x +ₒ y) (T h w))

include sym diag in
theorem gate_eq (a t : P n) : gate D a t = if B a t then t else Z := by
  cases e : B a t <;>
    simp [gate,produceProfile,e,Routing.addR,pairD_self D sym diag,Activity.cancel,zero_read]

include sym diag
theorem selects (hit : B (x +ₒ y) w = true) :
    picked D x y w = if B x w then x else y := by
  have g := only_one D hit
  unfold picked
  rw [gate_eq D sym diag,gate_eq D sym diag,pairD_symm D sym w x,pairD_symm D sym w y,g]
  funext i
  cases e : B x w <;> simp [otherProfile]

theorem actor_properties (x y w : P n) :
    B (actor D x y w) (x +ₒ y) = false ∧ B (actor D x y w) w = B (x +ₒ y) w := by
  have h (a b t : P n) : B (gate D a b) t = (B a b && B b t) := by
    rw [gate_eq D sym diag]
    cases e : B a b <;> simp [pairD_symm D sym Z,zero_read]
  have g : B (F x y) w = (B x y && B (x +ₒ y) w) := by
    cases e : B x y <;> simp [produceProfile,e,pairD_symm D sym Z,zero_read]
  simp only [actor,picked,Routing.add,h,g,Routing.addR,pairD_self D sym diag,
    pairD_symm D sym w x,pairD_symm D sym w y,pairD_symm D sym y x]
  cases B x y <;> cases B x w <;> cases B y w <;> decide

theorem net (x y : P n) : path D x y = T (x +ₒ y) := by
  funext w
  let h := actor D x y w
  have k : T h (x +ₒ y) = x +ₒ y := by
    rw [turnProfile,ite_eq_right (Bool.eq_false_iff.mp (actor_properties D sym diag x y w).1)]
  have inv : T h (T h w) = w := Consequences.cancellation D sym diag h w
  change T h (T (x +ₒ y) (T h w)) = _
  rw [Oriented.cross D sym diag h (x +ₒ y),k,inv]

theorem all_three (x y w : P n) :
    let h := actor D x y w
    let z := x +ₒ y
    B h w = B z w ∧ B z (T h w) = B z w ∧ B h (T z (T h w)) = B z w := by
  let h := actor D x y w
  let z := x +ₒ y
  obtain ⟨l,r⟩ := actor_properties D sym diag x y w
  exact ⟨r,joint D ((pairD_symm D sym z h).trans l),
    (joint D l).trans ((joint D (pairD_self D sym diag h)).trans r)⟩

theorem legal : Admissible D (path D) := by
  intro i j _
  rw [net D sym diag]
  refine ⟨Turns.invariant D sym diag _,single D sym diag _,?_⟩
  intro t
  exact (closed_ops D (.add .left .right) .input).1

omit diag in
theorem slide (x y t : P n) :
    (x +ₒ t) +ₒ (y +ₒ t) = x +ₒ y ∧
    B (x +ₒ t) (y +ₒ t) = (B x y ^^ B (x +ₒ y) t ^^ B t t) := by
  constructor
  · rw [Activity.comm y t,delta_pair]
  · rw [Routing.add,Routing.addR,Routing.addR,Routing.add,pairD_symm D sym t y]
    cases B x y <;> cases B x t <;> cases B y t <;> cases B t t <;> rfl

-- Every independent silent pair has an opposite-bit pair with the same net action.
theorem collision (d : Domain D x y) (k : B x y = false) :
    ∃ u v, Domain D u v ∧ B u v = true ∧ path D x y = path D u v := by
  obtain ⟨t,h⟩ := d.2.2
  obtain ⟨e,f⟩ := slide D sym x y t
  rw [k,h,pairD_self D sym diag] at f
  exact ⟨x +ₒ t,y +ₒ t,positive_case D sym diag f,f,by rw [net D sym diag,net D sym diag,e]⟩

theorem lost (d : Domain D x y) (k : B x y = false) : ¬ RecoversBit D (path D) := by
  obtain ⟨u,v,g,e,f⟩ := collision D sym diag d k
  intro r
  have a := r x y u v d g (by rw [f];exact fun _ _ => rfl)
  rw [k,e] at a;contradiction

end Parent
#print axioms Parent.gate_eq
#print axioms Parent.selects
#print axioms Parent.actor_properties
#print axioms Parent.net
#print axioms Parent.all_three
#print axioms Parent.legal
#print axioms Parent.slide
#print axioms Parent.collision
#print axioms Parent.lost
