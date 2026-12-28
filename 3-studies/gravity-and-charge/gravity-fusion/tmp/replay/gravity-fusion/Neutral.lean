import Sparse

namespace GravityFusion
noncomputable section
/-- One independent calibration of a channel. -/
theorem outgoing {I : Type} (p : I → V) (H : Multiset I → M)
    (pos : ∀ i, 0 < p i 0) (side : ∀ w i, walls (p i) (delta H w i))
    (i j : I) (link : channel p H 0 i j)
    (n : V) (a : through n (p i) = p i 0) (b : through n (p j) = p j 0) :
    flux n (H (j ::ₘ i ::ₘ 0) - H 0) 0 =
      gain (p i) (delta H 0 i) * (p i 0 + p j 0) := by
  have eq : flux n (delta H 0 i) 0 + flux n (delta H (i ::ₘ 0) j) 0 =
      flux n (H (j ::ₘ i ::ₘ 0) - H 0) 0 := by
    unfold flux delta
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro _ _
    simp only [Pi.sub_apply]
    ring
  rw [← eq,carried (pos i) (side _ i) a,carried (pos j) (side _ j) b,
    (step pos side link).2,mul_add]

abbrev Port := Bool × Bool
def mate (i : Port) : Port := (!i.1,!i.2)
def beam (p : Bool → V) (i : Port) := p i.1

/-- First bit is velocity, second is charge. Two disconnected edges are
joined by equality of just one geometric flux component at their outputs. -/
theorem neutralJoin (p : Bool → V) (H : Multiset Port → M)
    (pos : ∀ i, 0 < p i 0)
    (side : ∀ w i, walls (beam p i) (delta H w i))
    (react : ∀ w i, parallelOnly (beam p) w i → channel (beam p) H w i (mate i))
    (n : V) (norm : ∀ i, through n (p i) = p i 0)
    (common : flux n (H ((true,true) ::ₘ (false,false) ::ₘ 0) - H 0) 0 =
              flux n (H ((true,false) ::ₘ (false,true) ::ₘ 0) - H 0) 0) :
    ∃ κ : ℝ, ∀ w, H w = H 0 + κ • total (beam p) w := by
  have good : ∀ i, 0 < beam p i 0 := fun i => pos i.1
  have edge (i : Port) := react 0 i (by simp [parallelOnly])
  have e (i : Port) := outgoing (beam p) H good side i (mate i) (edge i) n
    (norm i.1) (norm (mate i).1)
  have z := (e (false,false)).symm.trans (common.trans (e (false,true)))
  let k (i : Port) := gain (beam p i) (delta H 0 i)
  have a : k (false,false) = k (false,true) :=
    mul_right_cancel₀ (show p false 0 + p true 0 ≠ 0 from
      (add_pos (pos false) (pos true)).ne') z
  have b : k (true,true) = k (false,false) :=
    (step good side (edge (false,false))).1.symm
  have c : k (true,false) = k (false,true) :=
    (step good side (edge (false,true))).1.symm
  apply extendGain (beam p) H (k (false,false)) good side
  · rintro ⟨(_|_),(_|_)⟩
    · rfl
    · exact a.symm
    · exact c.trans a.symm
    · exact b
  · exact fun w i _ par => ⟨mate i,react w i par⟩

#print axioms outgoing
#print axioms neutralJoin
end
end GravityFusion
