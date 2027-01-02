import Std

namespace ReturnCut

-- A path uses only positive support. The two relations allow random transitions.
variable {S A : Type}
inductive Miss (go : S → A → S → Prop) (bad : S → A → Prop) :
    S → List A → List S → Prop where
  | now {s x} (h : bad s x) : Miss go bad s [x] [s]
  | later {s x t w r} (step : go s x t) (tail : Miss go bad t w r) :
      Miss go bad s (x :: w) (s :: r)

variable {go : S → A → S → Prop} {bad : S → A → Prop}
variable {s : S} {w : List A} {r : List S}

theorem count (p : Miss go bad s w r) : w.length = r.length := by
  induction p with
  | now => rfl
  | later _ _ ih => simp [ih]

theorem suffix (p : Miss go bad s w r) (t : S) (ht : t ∈ r) :
    ∃ u l, u.Sublist w ∧ l.Sublist r ∧ Miss go bad t u l := by
  induction p with
  | @now a x h =>
    have eq : t = a := by simpa using ht
    subst t
    exact ⟨[x], [a], .refl _, .refl _, .now h⟩
  | @later a x b v k f p ih =>
    rcases List.mem_cons.mp ht with eq | tail
    · subst t
      exact ⟨x :: v, a :: k, .refl _, .refl _, .later f p⟩
    obtain ⟨u, l, sub, sub', m⟩ := ih tail
    exact ⟨u, l, .cons x sub, .cons a sub', m⟩

theorem erase (p : Miss go bad s w r) :
    ∃ u l, u.Sublist w ∧ l.Nodup ∧ Miss go bad s u l := by
  induction p with
  | @now a x h => exact ⟨[x], [a], .refl _, by simp, .now h⟩
  | @later a x b v k f _ ih =>
    obtain ⟨u, l, sub, nd, m⟩ := ih
    by_cases pass : a ∈ l
    · obtain ⟨u', l', su, sl, m'⟩ := suffix m a pass
      exact ⟨u', l', .cons x (su.trans sub), nd.sublist sl, m'⟩
    exact ⟨x :: u, a :: l, .cons_cons x sub, List.nodup_cons.mpr ⟨pass, nd⟩, .later f m⟩

theorem horizon (stock : List S) (full : ∀ t, t ∈ stock)
    (p : Miss go bad s w r) :
    ∃ u l, u.Sublist w ∧ u.length ≤ stock.length ∧ Miss go bad s u l := by
  obtain ⟨u, l, sub, nd, m⟩ := erase p
  have cover : l ⊆ stock := fun {t} _ => full t
  exact ⟨u, l, sub, by rw [count m]; exact nd.length_le_of_subset cover, m⟩

-- Bias of the unsignalled discrepancy and two successive noisy XORs.
def discrepancy (x : Nat) := x%2 * (1 - x/4%2)
theorem rare :
    ((List.range 16).filter fun x => discrepancy x == 1) = [1,3,9,11] := by
  decide +kernel

theorem prefixContrast (p q : Rat) :
    let a := (3*p+q)/4
    let b := (p+3*q)/4
    (3*a+b)/4 - (a+3*b)/4 = (p-q)/4 := by grind

#print axioms count
#print axioms suffix
#print axioms erase
#print axioms horizon
#print axioms rare
#print axioms prefixContrast
end ReturnCut
