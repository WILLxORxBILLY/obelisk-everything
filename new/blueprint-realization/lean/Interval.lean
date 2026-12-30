import Init

namespace Interval

/-- Within one fixed input and destination block, source copies have consecutive
indices off through off + width - 1. dest is the target copy capacity. -/
theorem fits {off i width dest R : Nat} (hp : 0 < R)
    (hi : i < width) (h : off + width ≤ dest * R) :
    (off + i) / R < dest ∧ (off + i) % R < R := by
  exact ⟨(Nat.div_lt_iff_lt_mul hp).mpr (by omega), Nat.mod_lt _ hp⟩

theorem restore (k R : Nat) : R * (k / R) + k % R = k := by
  rw [Nat.add_comm, Nat.mod_add_div]

theorem recover (off i R : Nat) :
    R * ((off + i) / R) + (off + i) % R - off = i := by
  rw [restore]; omega

theorem injective {k l R : Nat} (eq : k / R = l / R) (digit : k % R = l % R) :
    k = l := by
  calc
    k = R * (k / R) + k % R := (restore k R).symm
    _ = R * (l / R) + l % R := by rw [eq, digit]
    _ = l := restore l R

theorem different_sources {off other width i j R : Nat} (hi : i < width)
    (ordered : off + width ≤ other) :
    ¬ ((off+i) / R = (other+j) / R ∧ (off+i) % R = (other+j) % R) := by
  intro h
  have := injective h.1 h.2
  omega

#print axioms fits
#print axioms restore
#print axioms recover
#print axioms injective
#print axioms different_sources
end Interval
