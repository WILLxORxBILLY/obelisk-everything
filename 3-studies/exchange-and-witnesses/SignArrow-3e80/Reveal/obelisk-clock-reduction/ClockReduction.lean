import ConfinementClock
import Obelisk.Recovery
noncomputable section
open Module LinearMap Submodule
open scoped InnerProductSpace
namespace ConfinementClock.Device
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} (M : Device H d)
def mid (c : V) (n : ℕ) := M.safe (arc c) (2*n) ⊓ range (M.P c)
lemma midDown (c) : Antitone (M.mid c) := by
  intro n m e
  exact inf_le_inf ((antitone_nat_of_succ_le (M.dec (arc c))) (by omega : 2*n ≤ 2*m)) le_rfl
lemma midStep {c n m} (t : M.mid c n ≤ M.mid c m) :
    M.mid c (n+1) ≤ M.mid c (m+1) := by
  rintro x ⟨h,r⟩
  refine ⟨?_,r⟩
  rw [show 2*(n+1) = 2*n+1+1 by omega] at h
  rw [show 2*(m+1) = 2*m+1+1 by omega]
  apply M.succ.mpr
  refine ⟨(M.succ.mp h).1,fun b => ?_⟩
  have g := M.succ.mp ((M.succ.mp h).2 b)
  apply M.succ.mpr
  refine ⟨g.1,fun a => ?_⟩
  have l : M.P c x = x := by obtain ⟨y,rfl⟩ := r; simp [M.orth]
  have f := M.loc (M.loc l b) a
  by_cases z : step (step c b) a = c
  · rw [z] at f
    exact (t (show M.T a (M.T b x) ∈ M.mid c n from ⟨g.2 a,⟨_,f⟩⟩)).1
  have e : ∀ j u v, step (step j u) v ≠ j → ¬ arc j (step (step j u) v) := by decide +kernel
  rw [f.symm.trans (room_iff.mp (M.sub _ _ (g.2 a)) _ (e _ _ _ z))]
  exact zero_mem _
lemma midStable (c) : M.mid c d ≤ M.mid c (d+1) := by
  by_contra h
  have k (n) (q : ¬ M.mid c n ≤ M.mid c (n+1)) :
      finrank ℂ (M.mid c n) + n ≤ d := by
    induction n with
    | zero =>
      rw [Nat.add_zero]
      apply le_trans _ (M.size c).le
      exact Submodule.finrank_mono inf_le_right
    | succ n ih =>
      have r : ¬ M.mid c n ≤ M.mid c (n+1) := fun z => q (M.midStep z)
      have := Submodule.finrank_lt_finrank_of_lt
        (lt_of_le_not_ge (M.midDown c (show n ≤ n+1 by omega)) r)
      specialize ih r
      omega
  have y := k d h
  have z : finrank ℂ (M.mid c d) = 0 := by omega
  exact h ((Submodule.finrank_eq_zero.mp z).le.trans bot_le)

lemma bridge {c x} (h : x ∈ M.safe (arc c) (2*d+1)) : x ∈ M.trap c := by
  have u (n) : M.mid c d ≤ M.mid c (d+n) := by
    induction n with
    | zero => exact le_rfl
    | succ n ih => exact (M.midStable c).trans (M.midStep ih)
  have up {y} (a : y ∈ M.safe (arc c) (2*d)) (l : M.P c y = y) :
      y ∈ M.safe (arc c) (3*d) := by
    have q := u d (show y ∈ M.mid c d from ⟨a,⟨_,l⟩⟩)
    exact (antitone_nat_of_succ_le (M.dec _)) (by omega : 3*d ≤ 2*(d+d)) q.1
  apply M.pieces
  intro i
  have g := M.pk _ _ i _ h
  have l : M.P i (M.P i x) = M.P i x := by simp [M.orth]
  by_cases z : i=c
  · subst i; exact up (M.dec _ _ g) l
  apply M.dec _ (3*d)
  apply M.succ.mpr
  refine ⟨(M.succ.mp g).1,fun b => ?_⟩
  have a := (M.succ.mp g).2 b
  by_cases r : arc c i
  · by_cases e : arc c (step i b)
    · have f : ∀ j k t, k ≠ j → arc j k → arc j (step k t) → step k t = j := by decide +kernel
      have m := M.loc l b
      rw [f _ _ _ z r e] at m
      exact up a m
    rw [(M.loc l b).symm.trans (room_iff.mp (M.sub _ _ a) _ e)]
    exact zero_mem _
  rw [room_iff.mp (M.sub _ _ h) _ r,map_zero]
  exact zero_mem _

lemma iso (x y) : ⟪M.U x,M.U y⟫_ℂ = ⟪x,y⟫_ℂ := by
  have e : adjoint M.U (M.U y) = y := by rw [← star_eq_adjoint]; exact LinearMap.congr_fun M.uni y
  rw [← adjoint_inner_right,e]
lemma orthLoc {i j x y} (h : M.P i x = x) (g : M.P j y = y) (ne : i ≠ j) :
    ⟪x,y⟫_ℂ = 0 := by
  have u : adjoint (M.P i) = M.P i := (star_eq_adjoint _).symm.trans (M.herm i)
  calc
    _ = ⟪M.P i x,y⟫_ℂ := by rw [h]
    _ = 0 := by rw [← adjoint_inner_right,u,M.fixed g,ite_eq_right ne]; simp
lemma liftMove {i x} (h : M.P i x = x) (b) :
    ∃ y, M.P i y = y ∧ M.T b y = M.T b x ∧ M.T (!b) y = 0 := by
  obtain ⟨y,e⟩ := LinearMap.surjective_of_injective M.inj (M.T b x)
  have off (j) (ne : i ≠ j) : M.P j y = 0 := by
    have q : M.P j (M.P j y) = M.P j y := by simp [M.orth]
    have k : ⟪M.T b x,M.U (M.P j y)⟫_ℂ = 0 := by
      by_cases a : step i b = step j (!b)
      · have u : ∀ c r t, c ≠ r → step c t = step r (!t) →
            step c (!t) ≠ step r t ∧ step c (!t) ≠ step r (!t) := by decide +kernel
        obtain ⟨f,g⟩ := u _ _ _ ne a
        have z := (M.iso x (M.P j y)).trans (M.orthLoc h q ne)
        rw [M.split b,inner_add_left] at z
        have w : ⟪M.T (!b) x,M.U (M.P j y)⟫_ℂ = 0 := by
          rw [M.split b,inner_add_right,M.orthLoc (M.loc h _) (M.loc q _) f,
            M.orthLoc (M.loc h _) (M.loc q _) g,add_zero]
        rwa [w,add_zero] at z
      have u : step i b ≠ step j b := by
        intro t
        have m := congrArg (fun v => step v b) t
        simp only [back] at m
        exact ne m
      rw [M.split b,inner_add_right,M.orthLoc (M.loc h _) (M.loc q _) u,
        M.orthLoc (M.loc h _) (M.loc q _) a,add_zero]
    rw [← e,M.iso] at k
    have u : adjoint (M.P j) = M.P j := (star_eq_adjoint _).symm.trans (M.herm j)
    apply (inner_self_eq_zero (𝕜 := ℂ)).mp
    rwa [← adjoint_inner_right,u,q]
  have l : M.P i y = y := by
    conv => rhs; rw [← M.sum y]
    rw [Finset.sum_eq_single i]
    · exact fun j _ ne => off j (Ne.symm ne)
    · simp
  refine ⟨y,l,?_,?_⟩
  · rw [← M.block l,e,M.loc h b]
  rw [← M.block l,e,M.fixed (M.loc h b),ite_eq_right]
  exact fun t => away i b (Or.inr t)
def pairSafe (i b n) := M.safe (edge i b) (2*n) ⊓ range (M.P i)
lemma pairStep {i b n m} (t : M.pairSafe i b n ≤ M.pairSafe i b m) :
    M.pairSafe i b (n+1) ≤ M.pairSafe i b (m+1) := by
  rintro x ⟨h,r⟩
  refine ⟨?_,r⟩
  rw [show 2*(n+1) = 2*n+1+1 by omega] at h
  rw [show 2*(m+1) = 2*m+1+1 by omega]
  apply M.succ.mpr
  refine ⟨(M.succ.mp h).1,fun a => ?_⟩
  have g := M.succ.mp ((M.succ.mp h).2 a)
  apply M.succ.mpr
  refine ⟨g.1,fun v => ?_⟩
  have l : M.P i x = x := by obtain ⟨y,rfl⟩ := r; simp [M.orth]
  have f := M.loc (M.loc l a) v
  by_cases z : step (step i a) v = i
  · rw [z] at f
    exact (t (show M.T v (M.T a x) ∈ M.pairSafe i b n from ⟨g.2 v,⟨_,f⟩⟩)).1
  have e : ∀ j t u w, step (step j u) w ≠ j → ¬ edge j t (step (step j u) w) := by decide +kernel
  rw [f.symm.trans (room_iff.mp (M.sub _ _ (g.2 v)) _ (e _ _ _ _ z))]
  exact zero_mem _

lemma pairCap {i b x} (l : M.P i x = x) (h : x ∈ M.safe (edge i b) (2*(d-1))) (ne : x ≠ 0) :
    d ≤ finrank ℂ (M.pairSafe i b 1) + 1 := by
  have p := M.pos
  by_cases small : d ≤ 1
  · omega
  have down (n) : M.pairSafe i b (n+1) ≤ M.pairSafe i b n :=
    inf_le_inf ((antitone_nat_of_succ_le (M.dec _)) (by omega : 2*n ≤ 2*(n+1))) le_rfl
  have bound (n) (hn : 1 ≤ n) (lt : n < d) (m : x ∈ M.pairSafe i b n) :
      finrank ℂ (M.pairSafe i b n) + n ≤ finrank ℂ (M.pairSafe i b 1) + 1 := by
    induction n,hn using Nat.le_induction with
    | base => exact le_rfl
    | succ n hn ih =>
      have q : ¬ M.pairSafe i b n ≤ M.pairSafe i b (n+1) := by
        intro z
        have st (r) : M.pairSafe i b n ≤ M.pairSafe i b (n+r) := by
          induction r with
          | zero => exact le_rfl
          | succ r hr => exact z.trans (M.pairStep hr)
        have u := st (d-n) (down n m)
        rw [show n+(d-n) = d by omega] at u
        have w : x ∈ M.safe (edge i b) (2*d) := u.1
        rw [M.noEdge] at w
        exact ne w
      have := Submodule.finrank_lt_finrank_of_lt (lt_of_le_not_ge (down n) q)
      specialize ih (by omega) (down n m)
      omega
  have w : x ∈ M.pairSafe i b (d-1) := ⟨h,⟨x,l⟩⟩
  have nz : finrank ℂ (M.pairSafe i b (d-1)) ≠ 0 := by
    intro e
    rw [Submodule.finrank_eq_zero.mp e] at w
    exact ne w
  have g := bound (d-1) (by omega) (by omega) w
  omega

lemma oneExit {i b x} (l : M.P i x = x) (h : x ∈ M.safe (edge i b) (2*(d-1))) (ne : x ≠ 0) :
    ∃ c, edge i b c ∧ ∀ j, edge i b j → j ≠ c → ∀ w, M.P j w = w →
      (∃ v, M.P (step j b) v = v ∧ M.T b v = w) → M.T (!b) w = 0 := by
  let W := M.safe (edge i b) 1 ⊓ range (M.P i)
  have u : W ≤ range (M.P i) := inf_le_right
  have down : M.pairSafe i b 1 ≤ W := inf_le_inf (M.dec _ 1) le_rfl
  by_cases e : range (M.P i) ≤ W
  · refine ⟨step i b,Or.inr rfl,fun j hj nj => ?_⟩
    rw [hj.resolve_right nj]
    intro w r _
    have hw := e (show w ∈ range (M.P i) from ⟨_,r⟩)
    exact (M.loc r (!b)).symm.trans (room_iff.mp ((M.succ.mp hw.1).2 (!b)) _ (away i b))
  have t := Submodule.finrank_lt_finrank_of_lt (lt_of_le_not_ge u e)
  rw [M.size] at t
  have k := M.pairCap l h ne
  have eq := Submodule.eq_of_le_of_finrank_le down (by omega)
  refine ⟨i,Or.inl rfl,fun j hj nj => ?_⟩
  rw [hj.resolve_left nj,back]
  rintro _ r ⟨v,hv,rfl⟩
  obtain ⟨y,ly,m,o⟩ := M.liftMove hv b
  have wy : y ∈ W := by
    refine ⟨M.succ.mpr ⟨M.inside ly (Or.inl rfl : edge i b i),fun a => ?_⟩,⟨_,ly⟩⟩
    by_cases z : a = b
    · rw [z]; exact M.inside (M.loc ly b) (Or.inr rfl : edge i b (step i b))
    have et : a = !b := by revert z; cases a <;> cases b <;> decide
    rw [et,o]; exact zero_mem _
  rw [← eq] at wy
  have g := ((M.succ (n := 1)).mp wy.1).2 b
  rw [m] at g
  exact (M.loc r (!b)).symm.trans (room_iff.mp ((M.succ.mp g).2 (!b)) _ (cross i b))

lemma edgeDelay {n i x s} (b) (h : M.Live ((2*d+1)+n) i x s) (l : M.P i x = x)
    (p : x ∈ M.totalᗮ) (u : ∀ j, s j → arc j (step i b)) :
    x ∈ M.safe (edge i b) n := by
  induction n generalizing i x s with
  | zero => exact M.inside l (Or.inl rfl : edge i b i)
  | succ n ih =>
    apply M.succ.mpr
    refine ⟨M.inside l (Or.inl rfl : edge i b i),fun t => ?_⟩
    by_cases e : t = b
    · subst t
      have q := ih (M.nextLive h b) (M.loc l b) (M.perpT b _ p)
        (fun _ v => by rw [back]; exact v.2)
      rwa [show edge (step i b) b = edge i b by funext j; simp [edge,back,or_comm]] at q
    · have et : t = !b := by revert e; cases t <;> cases b <;> decide
      subst t
      have q := M.liveArc (M.nextLive h (!b)) (M.loc l (!b))
        (c := i) (fun j v a => by
          have f := unique (step i b) b j (u j v.1)
          rw [back] at f
          exact f v.2 a)
      have m : M.T (!b) x ∈ M.trap i := M.bridge <|
        (antitone_nat_of_succ_le (M.dec (arc i))) (Nat.le_add_right _ _) q
      rw [M.vanish m (M.perpT _ _ p)]
      exact zero_mem _

lemma oneWay {n i x s} (b c) (h : M.Live n i x s) (l : M.P i x = x)
    (u : ∀ j, s j → arc j (step i b)) (hc : edge i b c)
    (z : ∀ j, edge i b j → j ≠ c → ∀ y, M.P j y = y →
      (∃ v, M.P (step j b) v = v ∧ M.T b v = y) → M.T (!b) y = 0)
    (arr : ∃ v, M.P (step i b) v = v ∧ M.T b v = x) :
    x ∈ M.safe (arc c) n := by
  have geo : ∀ i b c, edge i b c → arc c i := by decide +kernel
  induction n generalizing i x s with
  | zero => exact M.inside l (geo _ _ _ hc)
  | succ n ih =>
    apply M.succ.mpr
    refine ⟨M.inside l (geo _ _ _ hc),fun t => ?_⟩
    by_cases e : t = b
    · subst t
      have f : edge (step i b) b = edge i b := by funext j; simp [edge,back,or_comm]
      exact ih (M.nextLive h b) (M.loc l b) (fun _ v => by rw [back]; exact v.2)
        (by rwa [f]) (by rwa [f]) ⟨x,by rw [back]; exact l,rfl⟩
    have et : t = !b := by revert e; cases t <;> cases b <;> decide
    subst t
    by_cases r : i = c
    · subst c
      apply M.liveArc (M.nextLive h (!b)) (M.loc l (!b))
      intro j v a
      have f := unique (step i b) b j (u j v.1)
      rw [back] at f
      exact f v.2 a
    rw [z i (Or.inl rfl) r x l arr]
    exact zero_mem _

theorem fourResidual {i x} (h : M.Live (4*d-1) i x (fun _ => True)) (l : M.P i x = x)
    (p : x ∈ M.totalᗮ) : x = 0 := by
  have a := M.pos
  rw [show 4*d-1 = 4*d-2+1 by omega] at h
  have q (b) : M.T b x = 0 := by
    by_contra ne
    have flip : edge (step i b) b = edge i b := by funext j; simp [edge,back,or_comm]
    obtain ⟨y,ly,m,o⟩ := M.liftMove l b
    have yne : y ≠ 0 := fun e => ne (by rw [← m,e,map_zero])
    have stay : y ∈ M.safe (edge i b) (2*(d-1)) := by
      by_cases hd : d = 1
      · rw [show 2*(d-1) = 0 by omega]
        exact M.inside ly (Or.inl rfl : edge i b i)
      have h' := M.nextLive h b
      rw [show 4*d-2 = (2*d+1)+(2*d-3) by omega] at h'
      have f := M.edgeDelay b h' (M.loc l b) (M.perpT b _ p)
        (fun _ e => by rw [back]; exact e.2)
      rw [flip] at f
      rw [show 2*(d-1) = 2*d-3+1 by omega]
      apply M.succ.mpr
      refine ⟨M.inside ly (Or.inl rfl : edge i b i),fun t => ?_⟩
      by_cases e : t = b
      · rw [e,m]; exact f
      have et : t = !b := by revert e; cases t <;> cases b <;> decide
      rw [et,o]; exact zero_mem _
    obtain ⟨c,hc,z⟩ := M.oneExit ly stay yne
    have v := M.oneWay b c (M.nextLive h b) (M.loc l b)
      (fun _ e => by rw [back]; exact e.2) (by rwa [flip]) (by rwa [flip]) ⟨x,by rw [back]; exact l,rfl⟩
    have gy : y ∈ M.safe (arc c) (4*d-2+1) := by
      have geo : ∀ j t u, edge j t u → arc u j := by decide +kernel
      apply M.succ.mpr
      refine ⟨M.inside ly (geo _ _ _ hc),fun t => ?_⟩
      by_cases e : t = b
      · rw [e,m]; exact v
      have et : t = !b := by revert e; cases t <;> cases b <;> decide
      rw [et,o]; exact zero_mem _
    have yt := M.bridge ((antitone_nat_of_succ_le (M.dec _))
      (by omega : 2*d+1 ≤ 4*d-2+1) gy)
    have g := M.tk c b y yt
    rw [m] at g
    exact ne (M.vanish g (M.perpT b _ p))
  apply M.inj
  rw [map_zero,M.split false,q,q,add_zero]
lemma fourTrap : M.total ≤ ker (M.effect (4*d-1) covered) := by
  apply iSup_le
  intro c x hx
  apply M.pieces
  intro i
  apply (M.test_iff _ _ _).mpr
  intro w _ z
  exact ⟨rot i 0 c,by simpa only [rotSelf] using rotWalk i 0 c i w (M.path (M.tp c i _ hx) (by simp [M.orth] : M.P i (M.P i x) = _) w z)⟩
theorem fourVisibility : ker (M.effect (4*d-1) covered) = M.total := by
  refine le_antisymm ?_ M.fourTrap
  intro x hx
  let y := x - proj M.total x
  have hy : y ∈ ker (M.effect (4*d-1) covered) := sub_mem hx (M.fourTrap (pmem _ _))
  have h (i) : M.P i y = 0 := by
    apply M.fourResidual _ (by simp [M.orth] : M.P i (M.P i y) = _) (M.perpP i _ (psub _ _))
    intro w hw z
    obtain ⟨c,a⟩ := (M.test_iff _ _ _).mp (M.testP _ _ i _ hy) w hw z
    exact ⟨rot 0 i c,trivial,by simpa only [rotSelf] using rotWalk 0 i c 0 w a⟩
  have e : y = 0 := by rw [← M.sum y]; simp [h]
  exact (sub_eq_zero.mp e).symm ▸ pmem _ _


#print axioms midDown
#print axioms midStep
#print axioms midStable
#print axioms bridge
#print axioms iso
#print axioms orthLoc
#print axioms liftMove
#print axioms pairStep
#print axioms pairCap
#print axioms oneExit
#print axioms edgeDelay
#print axioms oneWay
#print axioms fourResidual
#print axioms fourTrap
#print axioms fourVisibility
end ConfinementClock.Device

open Module LinearMap Submodule
namespace ConfinementClock
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {ι : Type}
def branch (B : ι → Op H) : List ι → Op H
| [] => 1
| a::w => branch B w * B a

/-- N is the all-covered subspace and S the sum of fixed-arc spaces.
A successful switch gives a nonzero descendant in S. -/
theorem exactInflow (B : ι → Op H) (N S : Space H)
    (le : S ≤ N) 
    (progress : ∀ x ∈ N, x ≠ 0 → ∃ w, branch B w x ≠ 0 ∧ branch B w x ∈ S) :
    N = S ↔ ∀ i, Keeps (B i) (N ⊓ Sᗮ) := by
  have vanish {x : H} (m : x ∈ S) (n : x ∈ Sᗮ) : x = 0 :=
    (inner_self_eq_zero (𝕜 := ℂ)).mp ((S.mem_orthogonal _).mp n _ m)
  constructor
  · intro e i x h
    have m : x ∈ S := e ▸ (show x ∈ N from h.1)
    rw [vanish m h.2,map_zero]
    exact zero_mem _
  · intro h
    have u (w) : Keeps (branch B w) (N ⊓ Sᗮ) := by
      induction w with
      | nil => exact fun _ hx => hx
      | cons a w ih => exact fun _ hx => ih _ (h a _ hx)
    apply le_antisymm _ le
    intro x hx
    have m : x - proj S x ∈ N ⊓ Sᗮ := ⟨sub_mem hx (le (pmem _ _)),psub _ _⟩
    by_cases z : x - proj S x = 0
    · exact (sub_eq_zero.mp z).symm ▸ pmem _ _
    obtain ⟨w,n,t⟩ := progress _ m.1 z
    exact False.elim (n (vanish t (u w _ m).2))

namespace Device
variable {d : ℕ} (M : Device H d)
theorem exactHorizon (n : ℕ) :
    ker (M.effect n covered) = M.total ↔
    finrank ℂ (ker (M.effect n covered)) = finrank ℂ (ker (M.effect (4*d-1) covered)) := by
  rw [M.fourVisibility]
  constructor
  · intro h; rw [h]
  intro e
  symm
  refine Submodule.eq_of_le_of_finrank_le ?_ e.le
  apply iSup_le
  intro c x hx
  apply M.pieces
  intro i
  apply (M.test_iff _ _ _).mpr
  intro w _ z
  exact ⟨rot i 0 c,by simpa only [rotSelf] using rotWalk i 0 c i w (M.path (M.tp c i _ hx) (by simp [M.orth] : M.P i (M.P i x) = _) w z)⟩
theorem localFour {b D} (h : M.Local b D) :
    proj (ker (M.effect (4*d-1) covered)) ∈ D ∧ proj (ker (M.effect (4*d-1) covered)) = M.Q :=
  ⟨M.available h _ _,by rw [M.fourVisibility];rfl⟩


#print axioms ConfinementClock.exactInflow
#print axioms exactHorizon
#print axioms localFour
end Device
end ConfinementClock

open Matrix
namespace Fork
abbrev I := Fin 9
abbrev J := Fin 10
abbrev Op := Matrix I I ℂ
def src (a : J) : I := ⟨min a.val 8,by omega⟩
def dst : J → I := ![1,2,3,0,5,6,7,4,1,5]
def amp (a : J) : ℂ := if a = 8 then 3/5 else if a = 9 then 4/5 else 1
def K (a : J) : Op := fun i j => if i = dst a ∧ j = src a then amp a else 0
def send (ρ : Op) := ∑ a, K a * ρ * (K a)ᴴ
lemma term (a : J) (ρ : Op) (i j) :
    (K a * ρ * (K a)ᴴ) i j =
    if i = dst a ∧ j = dst a then amp a * ρ (src a) (src a) * star (amp a) else 0 := by
  by_cases h : i = dst a <;> by_cases g : j = dst a <;>
    simp [Matrix.mul_apply,K,h,g,apply_ite]
lemma normTerm (a : J) (i j) :
    ((K a)ᴴ * K a) i j =
    if i = src a ∧ j = src a then star (amp a) * amp a else 0 := by
  by_cases h : i = src a <;> by_cases g : j = src a <;>
    simp [Matrix.mul_apply,K,h,g,apply_ite]
theorem complete : ∑ a, (K a)ᴴ * K a = (1 : Op) := by
  ext i j
  rw [Matrix.sum_apply]
  simp only [normTerm,Matrix.one_apply]
  by_cases h : i = j
  · subst j
    fin_cases i <;> norm_num [Fin.sum_univ_succ,src,amp,Fin.val_succ,map_ofNat]
  · have u (a : J) : ¬ (i = src a ∧ j = src a) := fun e => h (e.1.trans e.2.symm)
    simp [u,h]
def prep (b : Bool) : Op := diagonal (if b then ![0,0,0,0,0,0,0,0,1] else ![9/25,0,0,0,16/25,0,0,0,0])
theorem merge : send (prep false) = send (prep true) := by
  ext i j
  simp only [send,Matrix.sum_apply,term]
  norm_num [Fin.sum_univ_succ,src,dst,amp,prep,Fin.val_succ,map_ofNat]

def site : I → Fin 6 := ![0,1,2,1,0,1,0,5,0]
def next : I → I := ![1,2,3,0,5,6,7,4,1]
def arc (c v : Fin 6) := v=c ∨ v=c+1 ∨ v=c+5
instance (c v : Fin 6) : Decidable (arc c v) := by unfold arc; infer_instance
def inArc (c : Fin 6) (i : I) :=
  ∀ a : J, src a = i → ∀ t : Fin 4, arc c (site (next^[t.val] (dst a)))
instance (c i) : Decidable (inArc c i) := by unfold inArc; infer_instance
theorem routing : ∀ a, site (dst a) = site (src a)+1 ∨ site (dst a) = site (src a)+5 :=
  by decide +kernel
theorem periodic : ∀ a, next^[4] (dst a) = dst a := by decide +kernel
theorem support : ∀ i : I, (∃ c, inArc c i) ↔ i ≠ 8 := by decide +kernel
theorem noEdge : ∀ a : J, ∀ c : Fin 6, ∃ t : Fin 4,
    site (next^[t.val] (dst a)) ≠ c ∧ site (next^[t.val] (dst a)) ≠ c+1 := by decide +kernel

def read (b : Bool) := send (prep b)
def target (b : Bool) := prep b 8 8
theorem collision : read false = read true ∧ target false ≠ target true :=
  ⟨merge,by norm_num [target,prep]⟩
theorem repair {B : Type} (r : Bool → B) :
    (∃ decode : {y // ∃ x, (read x,r x) = y} → ℂ,
      ∀ x, decode ⟨(read x,r x),x,rfl⟩ = target x) ↔ r false ≠ r true := by
  rw [Obelisk.recovery_iff_constant_on_fibres (fun x => (read x,r x)) target]
  constructor
  · exact fun h e => collision.2 (h false true (Prod.ext collision.1 e))
  · intro h x y e
    have g := congrArg Prod.snd e
    cases x <;> cases y
    · rfl
    · exact False.elim (h g)
    · exact False.elim (h g.symm)
    · rfl
theorem permanent {Y : Type} (continuation : Op → Y) :
    continuation (read false) = continuation (read true) := congrArg continuation merge
def z : I → ℚ := ![-1,1,-1,1,1,-1,1,-1,0]
def pull (g : I → ℚ) (i : I) :=
  if i = 8 then 9/25 * g 1 + 16/25 * g 5 else g (next i)
theorem clockInside : ∀ i, i ≠ 8 → pull z i = -z i := by decide +kernel
theorem noDamping (r : ℚ) : ¬ ∀ i, pull z i = -r*z i := by
  intro h
  have a := h 8
  norm_num [pull,z] at a

#print axioms term
#print axioms normTerm
#print axioms complete
#print axioms merge
#print axioms routing
#print axioms periodic
#print axioms support
#print axioms noEdge
#print axioms collision
#print axioms repair
#print axioms permanent
#print axioms clockInside
#print axioms noDamping
end Fork

namespace Lower
abbrev Site := Fin 6
abbrev Slot := Fin 18
def label : Bool → Slot → Site
| false => ![0,1,2,1,0,1,0,5,4,3,2,3,2,3,4,5,4,5]
| true => ![0,1,2,1,0,1,0,5,4,3,2,3,2,3,4,5,4,5]
def tick : Bool → Slot → Slot
| false => ![1,2,3,4,5,0,7,8,9,10,11,12,13,14,15,16,17,6]
| true => fun i => i+1
def orbit (b) (i) (t : ℕ) := label b ((tick b)^[t] i)
def trapped (b : Bool) := ∃ c : Site, ∀ j : Fin 18,
  let v := orbit b 0 j.val
  v = c ∨ v = c+1 ∨ v = c+5
instance (b) : Decidable (trapped b) := by unfold trapped; infer_instance
theorem geometry : ∀ b i, label b (tick b i) = label b i+1 ∨ label b (tick b i) = label b i+5 :=
  by decide +kernel
theorem reversible : ∀ b i j, tick b i = tick b j → i = j := by decide +kernel
theorem capacity : ∀ b v, ((List.finRange 18).filter (fun i => label b i == v)).length = 3 :=
  by decide +kernel
theorem fair : ∀ b i, ∀ c : Site, ∃ t : Fin 7, orbit b i t.val ≠ c ∧ orbit b i t.val ≠ c+1 :=
  by decide +kernel
theorem outcome : trapped false ∧ ¬ trapped true := by decide +kernel
theorem repeats : (tick false)^[6] 0 = 0 := by decide +kernel
def move (b : Bool) (n : ℕ) : Bool :=
  decide ((orbit b 0 n).val/2 = (orbit b 0 (n+1)).val/2)
def obs (n : ℕ) (b : Bool) := (List.range n).map (move b)
theorem delay : obs 6 false = obs 6 true ∧ obs 7 false ≠ obs 7 true := by decide +kernel
theorem minimum {B : Type} (r : Bool → B) :
    (∃ decode : {y // ∃ x, (obs 6 x,r x) = y} → Bool,
      ∀ x, decode ⟨(obs 6 x,r x),x,rfl⟩ = x) ↔ r false ≠ r true := by
  rw [Obelisk.recovery_iff_constant_on_fibres (fun x => (obs 6 x,r x)) (fun x => x)]
  constructor
  · intro h e
    exact Bool.false_ne_true (h false true (Prod.ext delay.1 e))
  · intro h x y e
    have g := congrArg Prod.snd e
    cases x <;> cases y
    · rfl
    · exact False.elim (h g)
    · exact False.elim (h g.symm)
    · rfl
theorem attained : move false 6 ≠ move true 6 := by decide +kernel

#print axioms geometry
#print axioms reversible
#print axioms capacity
#print axioms fair
#print axioms outcome
#print axioms repeats
#print axioms delay
#print axioms minimum
#print axioms attained
end Lower

#print axioms Obelisk.recovery_iff_constant_on_fibres
