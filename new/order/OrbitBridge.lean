import OrbitFixed
import Complete

open ObeliskDictionary Preservation Geometry
namespace OrbitBridge
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {U : P n → P n} {l : List (P n)} {a : P n}

def Passive (U : P n → P n) (l : List (P n)) :=
  OrbitFixed.Complete D U (fun m => m ∈ l)
def Active (U : P n → P n) (l : List (P n)) :=
  Ledger.Full D (Ledger.finish D U l)

include sym diag
theorem fixed (k : Keeps D U) :
    Passive D U l ↔ Ledger.Covers D U l :=
  OrbitFixed.exact D sym U (fun m => m ∈ l) k diag

-- A passive list settles every crossing precisely when some subsequence
-- used as turns removes every nonzero fixed row. Both optima are attained
-- together on a subsequence, even with no reordering.
theorem extract (k : Keeps D U) :
    Passive D U l ↔ ∃ t : List (P n), t.Sublist l ∧ Passive D U t ∧ Active D U t ∧
      (∀ w, Passive D U w → t.length ≤ w.length) ∧
      (∀ w, Active D U w → t.length ≤ w.length) := by
  constructor
  · intro ok
    obtain ⟨t,j,f,e⟩ := Ledger.extract D sym diag k ((fixed D sym diag k).mp ok)
    refine ⟨t,j,(fixed D sym diag k).mpr (Ledger.necessary D sym k e),e,?_,?_⟩
    · exact fun w h => Ledger.bound D sym diag k f ((fixed D sym diag k).mp h)
    · exact fun _ h => Ledger.minimum D sym diag k f h
  · rintro ⟨_,j,_,e,_⟩
    exact (fixed D sym diag k).mpr (fun z i q =>
      Ledger.necessary D sym k e z i (fun w h => q w (j.subset h)))

-- Every minimum passive list, in its given order, is an optimal active
-- word, and conversely. Redundant lists need not be successful words.
theorem optimal (k : Keeps D U) :
    (Passive D U l ∧ ∀ w, Passive D U w → l.length ≤ w.length) ↔
    (Active D U l ∧ ∀ w, Active D U w → l.length ≤ w.length) := by
  constructor
  · rintro ⟨p,m⟩
    obtain ⟨_,j,u,v,_,r⟩ := (extract D sym diag k).mp p
    exact j.eq_of_length_le (m _ u) ▸ And.intro v r
  · rintro ⟨p,m⟩
    obtain ⟨_,j,u,v,r,_⟩ := (extract D sym diag k).mp
      ((fixed D sym diag k).mpr (Ledger.necessary D sym k p))
    exact j.eq_of_length_le (m _ v) ▸ And.intro u r

-- The same first image criterion works for both jobs.
theorem first (k : Keeps D U) (ok : Passive D U l) (i : a ∈ l) :
    (∃ t, (∀ b ∈ (a::t), b ∈ l) ∧ Passive D U (a::t) ∧
      ∀ w, Passive D U w → (a::t).length ≤ w.length) ↔ ¬ Ledger.Space D U a := by
  rw [← Ledger.first D sym diag k ((fixed D sym diag k).mp ok) i]
  exact exists_congr (fun _ => and_congr_right (fun _ => optimal D sym diag k))
end OrbitBridge
#print axioms OrbitBridge.fixed
#print axioms OrbitBridge.extract
#print axioms OrbitBridge.optimal
#print axioms OrbitBridge.first
