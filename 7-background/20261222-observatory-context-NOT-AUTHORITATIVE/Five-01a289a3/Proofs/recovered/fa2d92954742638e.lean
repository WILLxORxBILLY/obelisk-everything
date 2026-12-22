import Std
/-! Four consecutive pairs of bits. The alternating form is the polar
form of q. Its value on the generators of a line is the line activity.
A witness encodes two ends per line. Its third end is their binary sum. -/
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 3000000
namespace Cover
abbrev Row := Nat × Nat
abbrev Table := List Row
def site (x i : Nat) : Nat := ((x.testBit i) && x.testBit (i+1)).toNat
def q (x : Nat) := (site x 0 + site x 2 + site x 4 + site x 6) % 2
def polar (x y : Nat) := (q x + (q y + q (x ^^^ y))) % 2
def points : Table → List Nat
  | [] => []
  | (x,y) :: l => x :: y :: (x ^^^ y) :: points l
def active : Table → Nat
  | [] => 0
  | (x,y) :: l => polar x y + active l
def Valid (l : Table) := (points l).Perm (List.range' 1 255)
def Attain (k : Nat) := ∃ l : Table, Valid l ∧ active l = k

def bucket : Nat → List Nat → List Nat
  | 0,l => l
  | k+1,l =>
    bucket k (l.filter (fun x => !(x.testBit k))) ++
    bucket k (l.filter (fun x => x.testBit k))

theorem bucket_perm (l : List Nat) (k : Nat) : (bucket k l).Perm l := by
  induction k generalizing l with
  | zero => exact List.Perm.refl l
  | succ k ih =>
    rw [bucket]
    refine ((ih _).append (ih _)).trans ?_
    simpa only [Bool.not_not] using List.filter_append_perm (fun x : Nat => !(x.testBit k)) l

theorem test (l : Table) (k : Nat)
    (sorted : bucket 8 (points l) = List.range' 1 255)
    (score : active l = k) : Attain k := by
  refine ⟨l,?_,score⟩
  unfold Valid
  exact sorted ▸ (bucket_perm (points l) 8).symm

theorem perm_sum {a b : List Nat} (p : a.Perm b) : a.sum = b.sum := by
  induction p with
  | nil => rfl
  | cons x _ ih => simp only [List.sum_cons, ih]
  | swap x y l => simp only [List.sum_cons]; omega
  | trans _ _ a b => exact a.trans b

theorem count (l : Table) :
    (points l).length = 3 * l.length ∧ active l ≤ l.length ∧
    active l % 2 = ((points l).map q).sum % 2 := by
  induction l with
  | nil => decide
  | cons p l ih =>
    rcases p with ⟨x,y⟩
    simp only [points,List.length_cons,active,List.map_cons,List.sum_cons,polar]
    omega

theorem total : ((List.range' 1 255).map q).sum = 120 := by decide +kernel
theorem necessary {k : Nat} (h : Attain k) : k ≤ 84 ∧ k % 2 = 0 := by
  obtain ⟨l,h,rfl⟩ := h
  unfold Valid at h
  have a := h.length_eq
  rw [List.length_range'] at a
  have b := (perm_sum (h.map q)).trans total
  have c := count l
  omega
end Cover
#print axioms Cover.necessary
