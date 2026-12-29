import Upper
import Lower
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Single
namespace Sharp
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
local notation "B" => pairD D

def separatesOn (p : P n) (xs : List (P n)) (t : Test n) :=
  separates (fun x => x ∈ xs) (tape D p t)

-- For distinct positive inputs this is the dual form of
-- rank(X)=k and budget ≥ k−1 + [p belongs to span(X)].
def feasible (p : P n) (xs : List (P n)) (budget : Nat) :=
  Upper.full D xs ∧ xs.length ≤ budget + 1 ∧
    (xs.length = budget + 1 → Upper.full D (p :: xs))

include sym diag
theorem bound (p : P n) (xs : List (P n)) (nonempty : xs ≠ []) (nd : xs.Nodup)
    (positive : ∀ x ∈ xs, B p x = true) (budget : Nat) :
    (∃ t, Lower.height t ≤ budget ∧ separatesOn D p xs t) ↔ feasible D p xs budget := by
  obtain ⟨x,m⟩ := List.exists_mem_of_ne_nil xs nonempty
  have active : Activity.Active D p := ⟨x,positive x m⟩
  constructor
  · rintro ⟨t,l,e⟩
    obtain ⟨k,u⟩ := Lower.sharp D sym diag p active t xs nd positive e
    exact ⟨Single.start D p _ _ positive e,by omega,fun _ => u (by omega)⟩
  · rintro ⟨h,k,g⟩
    by_cases c : xs.length = budget + 1
    · obtain ⟨w,l,e⟩ := Upper.short D sym diag p xs (g c) nd positive
      exact ⟨fixed w,by rw [Lower.fixedLength]; omega,e⟩
    by_cases big : 2 ≤ xs.length
    · obtain ⟨w,l,e⟩ := Upper.extra D sym diag p xs h nd positive big
      exact ⟨fixed w,by rw [Lower.fixedLength]; omega,e⟩
    obtain ⟨w,l,e⟩ := Single.sufficient D sym diag p xs positive h
    exact ⟨fixed w,by rw [Lower.fixedLength]; omega,e⟩

theorem fixed_bound (p : P n) (xs : List (P n)) (nonempty : xs ≠ []) (nd : xs.Nodup)
    (positive : ∀ x ∈ xs, B p x = true) (budget : Nat) :
    (∃ w, w.length ≤ budget ∧ separatesOn D p xs (fixed w)) ↔ feasible D p xs budget := by
  constructor
  · rintro ⟨w,l,e⟩
    exact (bound D sym diag p xs nonempty nd positive budget).mp
      ⟨fixed w,by rw [Lower.fixedLength]; exact l,e⟩
  · rintro ⟨h,k,g⟩
    by_cases c : xs.length = budget + 1
    · obtain ⟨w,l,e⟩ := Upper.short D sym diag p xs (g c) nd positive
      exact ⟨w,by omega,e⟩
    by_cases big : 2 ≤ xs.length
    · obtain ⟨w,l,e⟩ := Upper.extra D sym diag p xs h nd positive big
      exact ⟨w,by omega,e⟩
    obtain ⟨w,l,e⟩ := Single.sufficient D sym diag p xs positive h
    exact ⟨w,by omega,e⟩
end Sharp
#print axioms Sharp.bound
#print axioms Sharp.fixed_bound
