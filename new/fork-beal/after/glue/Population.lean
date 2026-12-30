import One
namespace Glue.Pop
open One.Local
set_option autoImplicit false
variable {S : Type} {F : Tests S → Prop} {μ : Counts S}

def Exclude (F : Tests S → Prop) (i : S) (v : Bool) (c : Tests S) :=
  F c ∨ c = [(i,!v)]

theorem addZero {d : Nat} {i : S} {v : Bool} (h : Tables F d μ)
    (zero : μ [(i,!v)] = 0) : Tables (Exclude F i v) d μ := by
  refine ⟨h.perm,h.split,?_⟩
  intro c no le
  rcases no with bad|rfl
  · exact h.forbid c bad le
  exact zero

theorem readBit (i : S) (v : Bool) {x : S → Bool}
    (h : ∀ c, Exclude F i v c → ¬Respects x c) :
    x i = v ∧ ∀ c, F c → ¬Respects x c := by
  refine ⟨?_,fun c hc => h c (Or.inl hc)⟩
  have ne : x i ≠ !v := by
    intro bad
    apply h [(i,!v)] (Or.inr rfl)
    intro p mem
    rw [List.mem_singleton.mp mem]
    exact bad
  cases v <;> cases e : x i <;> simp_all

theorem extend {j : Nat} (i : S) (v : Bool)
    (arity : ∀ c, F c → c.length ≤ 3)
    (h : Tables F (3+j) μ) (lim : μ [] ≤ 2^j)
    (diag : μ [(i,v),(i,!v)] = 0) (pos : 0 < μ [(i,v)]) :
    ∃ x : S → Bool, x i = v ∧ ∀ c, F c → ¬Respects x c := by
  have len : ∀ c, Exclude F i v c → c.length ≤ 3 := by
    rintro c (bad|rfl)
    · exact arity c bad
    simp
  have eq := h.split [] i (by simp; omega)
  have plus : μ [(i,v)] + μ [(i,!v)] = μ [] := by
    cases v <;> simp <;> omega
  by_cases zero : μ [(i,!v)] = 0
  · have low : μ [] < 2^(j+1) := by rw [Nat.pow_succ]; omega
    obtain ⟨x,hx⟩ := extraction len (addZero h zero) (by omega) low
    exact ⟨x,readBit i v hx⟩
  have smaller : μ [(i,v)] < 2^j := by omega
  cases j with
  | zero => simp at smaller; omega
  | succ k =>
    have hp : Tables F (3+k) (fun l => μ ((i,v)::l)) := pin h (i,v)
    have hz : Tables (Exclude F i v) (3+k) (fun l => μ ((i,v)::l)) :=
      addZero hp diag
    obtain ⟨x,hx⟩ := extraction len hz pos smaller
    exact ⟨x,readBit i v hx⟩

theorem forced {j : Nat} (i : S) (v : Bool)
    (arity : ∀ c, F c → c.length ≤ 3)
    (h : Tables F (3+j) μ) (lim : μ [] ≤ 2^j)
    (diag : μ [(i,!v),(i,v)] = 0)
    (fixed : ∀ x, (∀ c, F c → ¬Respects x c) → x i = v) :
    μ [(i,!v)] = 0 := by
  apply Decidable.byContradiction; intro bad
  obtain ⟨x,e,hx⟩ := extend i (!v) arity h lim (by simpa using diag) (by omega)
  rw [fixed x hx] at e
  cases v <;> contradiction

theorem exactBudget (k L H E : Nat) (pos : H > 0) (ratio : 4*L = 3*H)
    (base : 0 < k) (cost : L*k ≤ E) (upper : E ≤ H) : k = 1 := by
  apply Decidable.byContradiction; intro no
  have l := Nat.mul_le_mul_left L (show 2 ≤ k by omega)
  omega

theorem integerEquation (z M : Int) (pos : 0 < M) (small : -M < z ∧ z < M)
    (budget : (-z)%M + z%M < M) : z = 0 := by
  rw [One.paired_penalty z M pos] at budget
  split at budget
  · rename_i h
    by_cases nz : 0 ≤ z
    · rw [Int.emod_eq_of_lt nz small.2] at h
      exact h
    have a : (z+M)%M = z+M := Int.emod_eq_of_lt (by omega) (by omega)
    rw [Int.add_emod_right,h] at a
    omega
  omega

#print axioms addZero
#print axioms readBit
#print axioms extend
#print axioms forced
#print axioms exactBudget
#print axioms integerEquation
end Glue.Pop
