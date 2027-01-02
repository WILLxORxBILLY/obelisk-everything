import Std
namespace Returns
-- Edges in order 01, 02, 12. Columns are coefficient masks.
inductive Pattern where | out | inward | tri
def incidence : Pattern → List Bool
  | .out => [true,true,false]
  | .inward => [true,false,true]
  | .tri => [true,true,true]

def contact (g : List Bool) (x y : Nat) : Bool :=
  let pair := fun i j => xor (x.testBit i && y.testBit j) (x.testBit j && y.testBit i)
  xor (g[0]! && pair 0 1) (xor (g[1]! && pair 0 2) (g[2]! && pair 1 2))

def walk (g : List Bool) (prev : Nat) (v : List Nat) : List Nat → Bool
  | [] => v == [1,2,4] && prev != 1
  | e::es =>
    let i := e / 10
    let j := e % 10
    i < 3 && j < 3 && e != prev && contact g v[i]! v[j]! &&
      walk g e (v.set j (v[i]! ^^^ v[j]!)) es

def block : Pattern → Nat → List Nat
  | .out, 4 => [1,2,1,2]
  | .out, 5 => [1,12,1,12,2]
  | .out, 7 => [1,2,1,10,12,2,10]
  | .inward, 4 => [1,21,1,21]
  | .inward, 5 => [1,12,1,2,12]
  | .inward, 7 => [1,10,12,10,1,2,12]
  | .tri, 4 => [1,2,1,2]
  | .tri, 5 => [1,2,12,1,12]
  | .tri, 7 => [1,2,1,10,2,10,12]
  | _, _ => [1,10,1,10,1,10]

def valid (g : Pattern) (k : Nat) : Bool :=
  let w := block g k
  w.length == k && w.head? == some 1 && walk (incidence g) 99 [1,2,4] w

theorem small (g : Pattern) (k : Nat) (lo : 4 ≤ k) (hi : k ≤ 7) : valid g k = true := by
  have h : k = 4 ∨ k = 5 ∨ k = 6 ∨ k = 7 := by omega
  rcases h with rfl|rfl|rfl|rfl <;> cases g <;> decide

-- Each block restarts from the same basis with edge 01, ends away from 01.
theorem partition (g : Pattern) (n : Nat) (lo : 4 ≤ n) :
    ∃ ks : List Nat, ks.sum = n ∧ ∀ k ∈ ks, valid g k = true := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hi : n ≤ 7
    · exact ⟨[n], by simp, by simpa using small g n lo hi⟩
    obtain ⟨ks, s, ok⟩ := ih (n-4) (by omega) (by omega)
    refine ⟨4::ks, ?_, ?_⟩
    · rw [List.sum_cons,s]
      omega
    intro k hk
    rcases List.mem_cons.mp hk with rfl|ht
    · exact small g _ (by decide) (by decide)
    exact ok k ht
#print axioms small
#print axioms partition
end Returns
