import Slice
open Preservation ObeliskDictionary Price
namespace Copies

-- Cap d r counts leaves with d remaining independent bits and r available
-- targets. The indices are hidden dimension first, copy budget second.
def cap : Nat → Nat → Nat
  | 0, _ => 1
  | _+1, 0 => 1
  | d+1, r+1 => cap d (r+1) + cap d r

theorem positive (d r : Nat) : 0 < cap d r := by
  induction d generalizing r with
  | zero => simp [cap]
  | succ d ih =>
    cases r with
    | zero => simp [cap]
    | succ r => rw [cap]; exact Nat.add_pos_left (ih _) _

theorem single (d : Nat) : cap d 1 = d+1 := by
  induction d with
  | zero => rfl
  | succ d ih =>
    rw [cap,ih]
    have z : cap d 0 = 1 := by cases d <;> rfl
    rw [z]

theorem ceiling (d r : Nat) : cap d r ≤ 2^d := by
  induction d generalizing r with
  | zero => simp [cap]
  | succ d ih =>
    cases r with
    | zero => rw [cap];exact Nat.pow_pos (by decide)
    | succ r => rw [cap,Nat.pow_succ];have := ih r;have := ih (r+1);omega

theorem sharp (d r : Nat) : cap d r = 2^d ↔ d ≤ r := by
  induction d generalizing r with
  | zero => simp [cap]
  | succ d ih =>
    rw [Nat.pow_succ]
    cases r with
    | zero =>
      rw [cap]
      have : 0 < 2^d := Nat.pow_pos (by decide)
      omega
    | succ r =>
      rw [cap]
      have h := ih r
      have h' := ih (r+1)
      have p := ceiling d r
      have q := ceiling d (r+1)
      omega

variable {n : Nat} {L : List (P n)} {f : Wire n}
local infixl:65 " +ₒ " => otherProfile

-- Closure under triple sums is the affine-space property needed here.
structure Aff (L : List (P n)) : Prop where
  nd : L.Nodup
  sum : ∀ x ∈ L, ∀ y ∈ L, ∀ z ∈ L, x +ₒ (y +ₒ z) ∈ L

def Test (L : List (P n)) (f : Wire n) :=
  ∀ x ∈ L, ∀ y ∈ L, ∀ z ∈ L,
    f (x +ₒ (y +ₒ z)) = (f x ^^ (f y ^^ f z))

def side (L : List (P n)) (f : Wire n) (b : Bool) := L.filter fun x => f x == b

theorem mem {x : P n} {b : Bool} : x ∈ side L f b ↔ x ∈ L ∧ f x = b := by
  simp [side]

theorem closed (s : Aff L) (t : Test L f) (b : Bool) : Aff (side L f b) := by
  refine ⟨List.filter_sublist.nodup s.nd,?_⟩
  intro x h y i z j
  obtain ⟨u,r⟩ := mem.mp h
  obtain ⟨v,q⟩ := mem.mp i
  obtain ⟨w,p⟩ := mem.mp j
  exact mem.mpr ⟨s.sum x u y v z w, by rw [t x u y v z w,r,q,p,Bool.xor_self,Bool.xor_false]⟩

theorem inject (s : Aff L) (t : Test L f) (b c : Bool)
    (u : ∃ x, x ∈ side L f b) (v : ∃ y, y ∈ side L f c) :
    (side L f b).length ≤ (side L f c).length := by
  obtain ⟨x,h⟩ := u
  obtain ⟨y,i⟩ := v
  obtain ⟨a,p⟩ := mem.mp h
  obtain ⟨a',q⟩ := mem.mp i
  let tr := fun z => y +ₒ (x +ₒ z)
  have nd : ((side L f b).map tr).Nodup := by
    refine translate _ ?_ (closed s t b).nd
    intro w z e
    have m := congrArg (fun z => x +ₒ (y +ₒ z)) e
    simpa only [tr, Activity.cancel] using m
  have sub : (side L f b).map tr ⊆ side L f c := by
    intro w z
    obtain ⟨l,m,rfl⟩ := List.mem_map.mp z
    obtain ⟨j,k⟩ := mem.mp m
    refine mem.mpr ⟨s.sum y a' x a l j,?_⟩
    simp only [tr,t y a' x a l j,q,p,k,Bool.xor_self,Bool.xor_false]
  simpa using nd.length_le_of_subset sub

-- A compressed transcript tree, even granting immediate notice of a miss.
-- Unary stretches with no split have been removed. Unused copies are allowed.
inductive Outcomes : List (P n) → Nat → Nat → Prop where
  | stop {L r} : Outcomes L r 1
  | fork {L r i j f} (t : Test L f)
      (yes : ∃ x, x ∈ side L f true) (no : ∃ y, y ∈ side L f false)
      (hit : Outcomes (side L f true) (r+1) i)
      (miss : Outcomes (side L f false) r j) : Outcomes L (r+1) (i+j)

theorem bound {r m : Nat} (p : Outcomes L r m) (s : Aff L)
    (d : Nat) (len : L.length = 2^d) : m ≤ cap d r := by
  induction p generalizing d with
  | stop => exact positive _ _
  | @fork L r i j f t yes no _ _ h k =>
    have a := inject s t true false yes no
    have b := inject s t false true no yes
    have e : (side L f true).length + (side L f false).length = L.length := by
      simpa [side] using size_split f L
    cases d with
    | zero => simp only [Nat.pow_zero] at len;omega
    | succ d =>
      rw [cap]
      rw [Nat.pow_succ] at len
      exact Nat.add_le_add (h (closed s t _) d (by omega)) (k (closed s t _) d (by omega))

theorem sixteen : [cap 4 0, cap 4 1, cap 4 2, cap 4 3, cap 4 4] = [1,5,11,15,16] := by
  decide
end Copies
#print axioms Copies.positive
#print axioms Copies.single
#print axioms Copies.ceiling
#print axioms Copies.sharp
#print axioms Copies.mem
#print axioms Copies.closed
#print axioms Copies.inject
#print axioms Copies.bound
#print axioms Copies.sixteen
