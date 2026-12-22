namespace Panel
abbrev K := ZMod 4

def wave (z : K) : ℤ := if z = 0 then 1 else if z = 2 then -1 else 0
theorem flip : ∀ z, wave (z + 2) = -wave z := by decide +kernel
theorem double : ∀ z : K, z ≠ 0 → z = 2 ∨ z + z = 2 := by decide +kernel

variable {X Y : Type} [AddCommGroup X] [AddCommGroup Y] [Fintype X] [Fintype Y]
theorem vanish (f : X →+ K) (c : K) (h : ∃ x, f x ≠ 0) :
    ∑ x, wave (f x + c) = 0 := by
  obtain ⟨x,hx⟩ := h
  have htwo : ∃ t, f t = 2 := by
    rcases double _ hx with a|a
    · exact ⟨x,a⟩
    · exact ⟨x+x,by rw [map_add,a]⟩
  obtain ⟨t,ht⟩ := htwo
  have heq : (∑ x, wave (f x + c)) = ∑ x, -wave (f x + c) := by
    rw [← Equiv.sum_comp (Equiv.addRight t) (fun x => wave (f x + c))]
    apply Finset.sum_congr rfl
    intro i _
    change wave (f (i+t) + c) = _
    rw [map_add,ht,add_right_comm,flip]
  rw [Finset.sum_neg_distrib] at heq
  omega

-- X assigns Z/4 heights to the split loops. d is the difference across the join.
-- P(x,y) pairs the active signed sums with a history of powers on the i-axis.
def joined (P : X →+ Y →+ K) (d : X →+ K) (y : Y) :=
  ∀ x, d x = 0 → P x y = 0
def free (P : X →+ Y →+ K) (y : Y) := ∀ x, P x y = 0
theorem oddLift (P : X →+ Y →+ K) (d : X →+ K)
    (split : ∃ x, d x = 1) (same : ∀ y, joined P d y → free P y) :
    ∃ x, (∀ y, P x y = 0) ∧ d x + d x ≠ 0 := by
  classical
  by_contra! bad
  let v (x : X) (y : Y) := wave (P x y + (d x + d x))
  have hc (y : Y) : ∑ x, v x y = 0 := by
    let g : X →+ K := {
      toFun := fun x => P x y + (d x + d x)
      map_zero' := by simp
      map_add' := by intros; simp only [map_add,AddMonoidHom.add_apply]; abel }
    have h : ∃ x, g x ≠ 0 := by
      by_contra! e
      have j : joined P d y := by
        intro x hx
        simpa [g,hx] using e x
      obtain ⟨x,hx⟩ := split
      have r : (1:K)+1 ≠ 0 := by decide +kernel
      apply r
      simpa [g,hx,same y j x] using e x
    simpa [g,v] using vanish g 0 h
  have hz : (∑ x, ∑ y, v x y) = 0 := by rw [Finset.sum_comm];simp [hc]
  have hp : 0 < ∑ x, ∑ y, v x y := by
    apply Finset.sum_pos'
    · intro x _
      by_cases h : ∀ y, P x y = 0
      · simp [v,h,bad x h,wave]
      · push Not at h
        exact le_of_eq (vanish (P x) (d x + d x) h).symm
    · refine ⟨0,Finset.mem_univ _,?_⟩
      simp [v,wave,Fintype.card_pos]
  omega

-- B sends split loop heights to signed prefix sums. The area identity
-- P(x,Bz) = P(z,Bx) holds for closed oriented routing.
theorem twoAxes (P : X →+ Y →+ K) (d : X →+ K) (B : X →+ Y)
    (split : ∃ x, d x = 1)
    (area : ∀ x z, P x (B z) = P z (B x))
    (sameI : ∀ y, joined P d y → free P y)
    (sameJ : ∀ y, free P y → (∃ x, (∀ z, P x z = 0) ∧ y = B x) →
      ∃ w, d w = 0 ∧ (∀ z, P w z + P w z = 0) ∧ y + y = B w + B w) :
    ∃ u, d u + d u ≠ 0 ∧ (∀ z, P u z + P u z = 0) ∧ B u + B u = 0 := by
  obtain ⟨x,hx,hd⟩ := oddLift P d split sameI
  obtain ⟨w,hw,hp,hb⟩ := sameJ (B x) (fun z => (area z x).trans (hx (B z))) ⟨x,hx,rfl⟩
  refine ⟨x-w,by rw [map_sub,hw,sub_zero];exact hd,?_,?_⟩
  · intro z
    rw [map_sub,AddMonoidHom.sub_apply,hx,zero_sub,←neg_add,hp,neg_zero]
  · rw [map_sub,sub_add_sub_comm,hb,sub_self]

-- Every such odd vector gives a second coset of the joined offset kernel.
def valid (P : X →+ Y →+ K) (B : X →+ Y) (x : X) :=
  (∀ z, P x z + P x z = 0) ∧ B x + B x = 0
omit [Fintype X] [Fintype Y] in
theorem strict (P : X →+ Y →+ K) (d : X →+ K) (B : X →+ Y)
    (u : X) (hu : d u + d u ≠ 0) (v : valid P B u) :
    {x | valid P B x ∧ d x + d x = 0} ⊂ {x | valid P B x} := by
  exact ⟨fun _ h => h.1,fun h => hu (h v).2⟩

-- A turn exchanges adjacent blocks u,v. Signed counts are additive.
theorem turnArea (ux vx uz vz : K) :
    (vx*uz - ux*vz) = (ux+vx)*uz - ux*(uz+vz) := by ring
end Panel
