import Std
namespace Rank34

-- Total odd cohorts can be sent in either direction.
theorem budget (u v z : Int) (hu : 0 ≤ u) (hv : 0 ≤ v) (hz : 0 ≤ z) :
    (∃ a : Int, 0 ≤ a ∧ a ≤ z ∧ a ≤ u ∧ z-a ≤ v) ↔ z ≤ u+v := by
  constructor
  · rintro ⟨a, ha⟩
    omega
  · intro h
    exact ⟨min u z, by omega⟩

theorem oddBase (i L R S : Int) (_hl : 0 ≤ L) (hi : L ≤ i) :
    (∃ a : Int, 0 ≤ a ∧ a ≤ i-L ∧ L+a ≤ R ∧ L+(i-L-a) ≤ S) ↔
    (L ≤ R ∧ L ≤ S ∧ L ≤ R+S-i) := by
  constructor
  · rintro ⟨a, h⟩
    omega
  · intro h
    exact ⟨min (R-L) (i-L), by omega⟩

theorem shear (x parity orient answer : Bool) :
    ((((x ^^ (parity ^^ orient)) ^^ parity) ^^ answer)) =
      ((x ^^ orient) ^^ answer) := by
  cases x <;> cases parity <;> cases orient <;> cases answer <;> decide

def next (i d : Nat) (T : Int × Int) : Int × Int :=
  let cap := fun (h : Nat) =>
    let a := (d+h+1)/2
    let b := (d+h)/2
    let r := (if a == 0 then T.1 else T.2) - Int.ofNat b
    let s := (if b == 0 then T.1 else T.2) - Int.ofNat a
    if min r s < 0 then (-1 : Int)
    else if d == 0 then min i (r+s)
    else max (-1) (min (min i r) (min s (r+s-i)))
  (cap 0, cap 1)

def instance24 (n : Nat) :=
  ((List.range 20).reverse.foldl (fun t i => next i ((n / 2^i)%2) t) (16,11)).1

theorem frontier : instance24 620928 = 0 ∧ instance24 655360 = 0 ∧
    instance24 655361 = -1 := by decide +kernel

#print axioms budget
#print axioms oddBase
#print axioms shear
#print axioms frontier
end Rank34
