import OneWait
namespace Overlap
theorem count (p : Int) (hp : 0≤p) :
    0≤p*(p-1) ∧ 2*p≤2+p*(p-1) := by
  by_cases h : 2≤p
  · have a := Int.mul_nonneg (show 0≤p-1 by omega) (show 0≤p-2 by omega)
    have b := Int.mul_nonneg hp (show 0≤p-1 by omega)
    grind
  · have : p=0 ∨ p=1 := by omega
    rcases this with rfl|rfl <;> decide

-- Twice the G charge. D=1 costs half an incidence on each side.
theorem overlap (p f g : Int) (hp : 0≤p) (hf : 0≤f) (h : g= -2 ∨ g=0 ∨ g=2) :
    g*(p-f)≤(if g=0 then 0 else 2)+p*(p-1)+f*(f-1) := by
  have a := count p hp
  have b := count f hf
  rcases h with rfl|rfl|rfl <;> simp <;> omega
theorem marked (p f g : Int) (hp : 0≤p) (hf : 0≤f) (h : g= -1 ∨ g=1) :
    g*(p-f)≤p+f+p*(p-1)+f*(f-1) := by
  have a := count p hp
  have b := count f hf
  rcases h with rfl|rfl <;> simp <;> omega
theorem opposed (n a b j : Int) :
    (j<a ∧ n-1-j<b → n<a+b) ∧
    (a≤j ∧ b≤n-1-j → a+b<n) := by omega
#print axioms count
#print axioms overlap
#print axioms marked
#print axioms opposed
end Overlap
