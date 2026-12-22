import FourSlots
namespace TwistStudy.Memory.Return.Machine
open Circuit
variable (m : Machine)

theorem qp (h : m.Test) (x : X) : m.Q (m.P x) = m.S (m.P (m.Q x)) := by
  obtain ⟨y,rfl⟩ := m.r.2.2 x
  exact (m.other h y).symm

theorem rq (h : m.Test) (x : X) : m.R (m.Q x) = m.S (m.Q (m.R x)) := by
  have eq : m.P (m.R (m.Q x)) = m.U x := by
    have he : (m.P (m.R (m.Q x))).1 = x.1 := by
      simp only [m.p.1,m.q.1,m.r.1]
      generalize x.1 = v; revert v; decide
    rcases m.exhaust h x _ he with e|e|e|e
    · have k := (m.persists (m.Q x)).2.1
      apply False.elim; apply k; rw [e]
    · have k := (m.separate h (m.Q x)).2
      apply False.elim; apply k
      unfold U; rw [e,m.sq h]
    · exact False.elim (m.qr x (m.p.2.1 _ _ e).symm)
    · exact e
  apply m.p.2.1
  rw [m.sp,eq]; exact (m.other h x).symm

theorem rp (h : m.Test) (x : X) : m.R (m.P x) = m.S (m.P (m.R x)) := by
  have eq : m.Q (m.R (m.P x)) = m.T x := by
    have he : (m.Q (m.R (m.P x))).1 = x.1 := by
      simp only [m.p.1,m.q.1,m.r.1]
      generalize x.1 = v; revert v; decide
    rcases m.exhaust h x _ he with e|e|e|e
    · have k := (m.persists (m.P x)).1
      apply False.elim; apply k; rw [e]
    · have k := (m.separate h (m.P x)).1
      apply False.elim; apply k
      unfold T; rw [e,m.sp]
    · exact e
    · exact False.elim (m.pr x (m.q.2.1 _ _ e).symm)
  apply m.q.2.1
  rw [m.sq h,eq]
  change m.T x = m.S (m.U x)
  rw [← m.other h,m.involution h]

#print axioms qp
#print axioms rq
#print axioms rp
end TwistStudy.Memory.Return.Machine
