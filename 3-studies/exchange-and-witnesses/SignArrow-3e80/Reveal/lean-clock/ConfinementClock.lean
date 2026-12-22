import Obelisk.Recovery
import Mathlib.Analysis.InnerProductSpace.Spectrum
import Mathlib.Analysis.Matrix.Order

/-! One alternating hexagon, arbitrary finite complex fibres. Products act right to left. -/
noncomputable section
open Module LinearMap Submodule
open scoped InnerProductSpace
namespace ConfinementClock
abbrev V := Fin 6
abbrev Op (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H] := Module.End ℂ H
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
abbrev Space (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H] := Submodule ℂ H
def proj (S : Space H) : Op H := S.starProjection.toLinearMap

lemma pmem (S : Space H) (x : H) : proj S x ∈ S := S.starProjection_apply_mem x
lemma psub (S : Space H) (x : H) : x - proj S x ∈ Sᗮ :=
  Submodule.sub_starProjection_mem_orthogonal x
lemma pfix {S : Space H} {x : H} (hx : x ∈ S) : proj S x = x :=
  Submodule.starProjection_eq_self_iff.mpr hx
lemma pzero {S : Space H} {x : H} (hx : x ∈ Sᗮ) : proj S x = 0 :=
  (S.starProjection_apply_eq_zero_iff).mpr hx
lemma uniqueP (S : Space H) {x y : H} (hy : y ∈ S) (h : x-y ∈ Sᗮ) :
    proj S x = y := by
  have z := pzero h
  rwa [map_sub, pfix hy, sub_eq_zero] at z

lemma pstar (S : Space H) : star (proj S) = proj S := by
  apply (LinearMap.isSymmetric_iff_isSelfAdjoint _).mp
  intro x y
  have t := (S.mem_orthogonal _).mp (psub S y) _ (pmem S x)
  have u := (S.mem_orthogonal' _).mp (psub S x) _ (pmem S y)
  rw [inner_sub_right, sub_eq_zero] at t
  rw [inner_sub_left, sub_eq_zero] at u
  exact t.trans u.symm

def Keeps (f : Op H) (S : Space H) := ∀ x ∈ S, f x ∈ S
lemma adjKeep {f : Op H} {S : Space H} (hf : Keeps (star f) S) : Keeps f Sᗮ := by
  intro x hx
  apply (S.mem_orthogonal _).mpr
  intro y hy
  have e := (S.mem_orthogonal _).mp hx _ (hf y hy)
  rwa [star_eq_adjoint, adjoint_inner_left] at e

lemma ontoKeep {f : Op H} {S : Space H} (hf : Keeps f S) (inj : Function.Injective f) :
    ∀ y ∈ S, ∃ x ∈ S, f x = y := by
  let g := f.restrict hf
  have j : Function.Injective g := fun _ _ h => Subtype.ext (inj (congrArg Subtype.val h))
  intro y hy
  obtain ⟨x,h⟩ := LinearMap.surjective_of_injective j (⟨y,hy⟩ : S)
  exact ⟨x,x.property,congrArg Subtype.val h⟩

lemma pcomm {f : Op H} {S : Space H} (hf : Keeps f S) (ha : Keeps (star f) S) (x : H) :
    proj S (f x) = f (proj S x) := by
  apply uniqueP S (hf _ (pmem S x))
  rw [← map_sub]
  exact adjKeep ha _ (psub S x)

-- Finite spectral calculus at zero, without a choice of eigenbasis.
theorem kernel_mem (D : StarSubalgebra ℂ (Op H)) (E : Op H)
    (h : E ∈ D) (he : star E = E) : proj (ker E) ∈ D := by
  let S := D.toSubalgebra.toSubmodule
  let f := LinearMap.mulLeft ℂ E
  let W := S.map f
  have stable : ∀ y ∈ W, f y ∈ W := by
    rintro _ ⟨z,hz,rfl⟩
    exact ⟨f z, D.mul_mem h hz,rfl⟩
  let g := f.restrict stable
  have j : Function.Injective g := by
    apply (LinearMap.ker_eq_bot).mp
    apply eq_bot_iff.mpr
    rintro ⟨y,hy⟩ hg
    obtain ⟨z,_,rfl⟩ := hy
    have hz : E * (E * z) = 0 := congrArg Subtype.val (LinearMap.mem_ker.mp hg)
    apply Subtype.ext
    change E * z = 0
    ext x
    have u : E (E (z x)) = 0 := LinearMap.congr_fun hz x
    apply (inner_self_eq_zero (𝕜 := ℂ)).mp
    change ⟪E (z x), E (z x)⟫_ℂ = 0
    have e : adjoint E = E := (star_eq_adjoint E).symm.trans he
    rw [← adjoint_inner_right, e, u]; simp
  have hw : E ∈ W := ⟨1,D.one_mem,mul_one E⟩
  obtain ⟨⟨y,hy⟩,eq⟩ := LinearMap.surjective_of_injective j (⟨E,hw⟩ : W)
  have ey : E*y = E := congrArg Subtype.val eq
  obtain ⟨z,hz,rfl⟩ := hy
  have hproj : proj (ker E) = 1 - E*z := by
    ext x
    apply uniqueP
    · change E (x - E (z x)) = 0
      rw [map_sub, sub_eq_zero]
      exact (LinearMap.congr_fun ey x).symm
    · change x - (x - E (z x)) ∈ (ker E)ᗮ
      rw [sub_sub_cancel]
      apply (Submodule.mem_orthogonal _ _).mpr
      intro u hu
      have e : adjoint E = E := (star_eq_adjoint E).symm.trans he
      rw [← adjoint_inner_left, e, mem_ker.mp hu]; simp
  rw [hproj]
  exact D.sub_mem D.one_mem (D.mul_mem h hz)

def step (i : V) (b : Bool) : V := if decide (i.val % 2 = 1) == b then i+1 else i+5
def arc (c i : V) : Prop := i = c ∨ i = step c false ∨ i = step c true
def edge (i : V) (b : Bool) (j : V) : Prop := j = i ∨ j = step i b
instance (i j : V) : Decidable (arc i j) := by unfold arc; infer_instance
instance (i j : V) (b : Bool) : Decidable (edge i b j) := by unfold edge; infer_instance
lemma back : ∀ i b, step (step i b) b = i := by decide +kernel
lemma away : ∀ i b, ¬ edge i b (step i (!b)) := by decide +kernel
lemma cross : ∀ i b, ¬ edge i b (step (step i b) (!b)) := by decide +kernel
lemma unique : ∀ i b c, arc c i → arc c (step i b) → arc c (step (step i b) (!b)) →
    c = step i b := by decide +kernel

def room (P : V → Op H) (s : V → Prop) : Space H :=
  ⨅ i, ⨅ (_ : ¬ s i), ker (P i)
omit [FiniteDimensional ℂ H] in
lemma room_iff {P : V → Op H} {s : V → Prop} {x : H} :
    x ∈ room P s ↔ ∀ i, ¬ s i → P i x = 0 := by simp [room]

structure Device (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [FiniteDimensional ℂ H] (d : ℕ) where
  pos : 0 < d
  P : V → Op H
  T : Bool → Op H
  U : Op H
  uni : star U * U = 1
  split : ∀ b x, U x = T b x + T (!b) x
  sum : ∀ x, ∑ i, P i x = x
  orth : ∀ i j x, P i (P j x) = if i = j then P j x else 0
  herm : ∀ i, star (P i) = P i
  route : ∀ i b x, T b (P i x) = P (step i b) (T b x)
  size : ∀ i, finrank ℂ (range (P i)) = d
  fair : ∀ i b (S : Space H), S ≤ room P (edge i b) → Keeps U S → S = ⊥

namespace Device
variable {d : ℕ} (M : Device H d)

lemma spaceBound (s : V → Prop) (S : Space H) (h : ∀ i, s i → range (M.P i) ≤ S) :
    room M.P s ≤ S := by
  intro x hx
  rw [← M.sum x]
  apply Submodule.sum_mem
  intro i _
  by_cases a : s i
  · exact h i a ⟨x,rfl⟩
  rw [room_iff.mp hx _ a]
  exact zero_mem _

lemma two (i b) : finrank ℂ (room M.P (edge i b)) ≤ 2*d := by
  have l := M.spaceBound (edge i b) (range (M.P i) ⊔ range (M.P (step i b))) (by
    rintro j (rfl|rfl)
    · exact le_sup_left
    · exact le_sup_right)
  apply (Submodule.finrank_mono l).trans
  have h := Submodule.finrank_sup_add_finrank_inf_eq (range (M.P i)) (range (M.P (step i b)))
  rw [M.size,M.size] at h
  omega

lemma three (i) : finrank ℂ (room M.P (arc i)) ≤ 3*d := by
  let S := range (M.P (step i false)) ⊔ range (M.P (step i true))
  have l := M.spaceBound (arc i) (range (M.P i) ⊔ S) (by
    rintro j (rfl|rfl|rfl)
    · exact le_sup_left
    · exact le_sup_left.trans le_sup_right
    · exact le_sup_right.trans le_sup_right)
  apply (Submodule.finrank_mono l).trans
  have h := Submodule.finrank_sup_add_finrank_inf_eq (range (M.P i)) S
  have k := Submodule.finrank_sup_add_finrank_inf_eq (range (M.P (step i false))) (range (M.P (step i true)))
  rw [M.size] at h
  rw [M.size,M.size] at k
  unfold S at *
  omega

def safe (s : V → Prop) : ℕ → Space H
| 0 => room M.P s
| n+1 => room M.P s ⊓ ⨅ b, (safe s n).comap (M.T b)
lemma succ {s : V → Prop} {n : ℕ} {x : H} : x ∈ M.safe s (n+1) ↔
    x ∈ room M.P s ∧ ∀ b, M.T b x ∈ M.safe s n := by simp [safe]
lemma sub (s) (n) : M.safe s n ≤ room M.P s := by
  cases n with
  | zero => exact le_rfl
  | succ n => exact inf_le_left
lemma dec (s) (n) : M.safe s (n+1) ≤ M.safe s n := by
  induction n with
  | zero => exact M.sub s 1
  | succ n ih =>
    intro x h
    exact M.succ.mpr ⟨(M.succ.mp h).1, fun b => ih ((M.succ.mp h).2 b)⟩
lemma strict {s n} (h : ¬ M.safe s n ≤ M.safe s (n+1)) :
    finrank ℂ (M.safe s n) + n < finrank ℂ (room M.P s) + 1 := by
  induction n with
  | zero => simp [safe]; exact le_rfl
  | succ n ih =>
    have q : ¬ M.safe s n ≤ M.safe s (n+1) := by
      intro l
      apply h
      intro x hx
      exact M.succ.mpr ⟨(M.succ.mp hx).1, fun b => l ((M.succ.mp hx).2 b)⟩
    have := Submodule.finrank_lt_finrank_of_lt (lt_of_le_not_ge (M.dec s n) q)
    specialize ih q
    omega
lemma stable {s n} (cap : finrank ℂ (room M.P s) ≤ n) :
    M.safe s n ≤ M.safe s (n+1) := by
  by_contra h
  have := M.strict h
  have z : finrank ℂ (M.safe s n) = 0 := by omega
  exact h ((Submodule.finrank_eq_zero.mp z).le.trans bot_le)
lemma keep {s n} (cap : finrank ℂ (room M.P s) ≤ n) (b) : Keeps (M.T b) (M.safe s n) :=
  fun _ hx => (M.succ.mp (M.stable cap hx)).2 b
lemma keepU {s n} (cap : finrank ℂ (room M.P s) ≤ n) : Keeps M.U (M.safe s n) := by
  intro x hx
  rw [M.split false]
  exact add_mem (M.keep cap _ x hx) (M.keep cap _ x hx)
lemma fixed {i x} (h : M.P i x = x) (j) : M.P j x = if j = i then x else 0 := by
  simpa only [h] using M.orth j i x
lemma loc {i x} (h : M.P i x = x) (b) : M.P (step i b) (M.T b x) = M.T b x :=
  (M.route i b x).symm.trans (congrArg (M.T b) h)
lemma inside {s i x} (h : M.P i x = x) (hi : s i) : x ∈ room M.P s := by
  apply room_iff.mpr
  intro j hj
  rw [M.fixed h, ite_eq_right (show j ≠ i from fun e => hj (e.symm ▸ hi))]
lemma pk (s n i) : Keeps (M.P i) (M.safe s n) := by
  intro x hx
  have a : M.P i x ∈ room M.P s := by
    by_cases h : s i
    · exact M.inside (by simp [M.orth]) h
    · rw [room_iff.mp (M.sub s n hx) i h]
      exact zero_mem _
  induction n generalizing i x with
  | zero => exact a
  | succ n ih =>
    apply M.succ.mpr
    refine ⟨a,fun b => ?_⟩
    rw [M.route]
    apply ih _ _ ((M.succ.mp hx).2 b)
    rw [← M.route]
    by_cases h : s (step i b)
    · exact M.inside (M.loc (by simp [M.orth]) b) h
    · rw [M.route, room_iff.mp (M.sub s n ((M.succ.mp hx).2 b)) _ h]
      exact zero_mem _
lemma inj : Function.Injective M.U := by
  have h (x) : star M.U (M.U x) = x := LinearMap.congr_fun M.uni x
  exact Function.LeftInverse.injective (g := fun x => star M.U x) h
def trap (c) := M.safe (arc c) (3*d)
def total := ⨆ c, M.trap c
lemma tk (c b) : Keeps (M.T b) (M.trap c) := M.keep (M.three c) b
lemma tp (c i) : Keeps (M.P i) (M.trap c) := M.pk _ _ _
lemma tu (c) : Keeps M.U (M.trap c) := M.keepU (M.three c)
lemma ta (c) : Keeps (star M.U) (M.trap c) := by
  intro y hy
  obtain ⟨x,hx,rfl⟩ := ontoKeep (M.tu c) M.inj y hy
  exact (show star M.U (M.U x) = x from LinearMap.congr_fun M.uni x).symm ▸ hx
lemma pt (c i x) : proj (M.trap c) (M.P i x) = M.P i (proj (M.trap c) x) :=
  pcomm (M.tp c i) (by rw [M.herm]; exact M.tp c i) x
lemma block {i x} (h : M.P i x = x) (b) : M.P (step i b) (M.U x) = M.T b x := by
  rw [M.split b, map_add, M.loc h, M.fixed (M.loc h (!b)), ite_eq_right, add_zero]
  exact fun e => away i b (Or.inr e.symm)
lemma moveComm (c b x) : proj (M.trap c) (M.T b x) = M.T b (proj (M.trap c) x) := by
  rw [← M.sum x]
  simp only [map_sum]
  apply Finset.sum_congr rfl
  intro i _
  have h : M.P i (M.P i x) = M.P i x := by simp [M.orth]
  rw [← M.block h, M.pt, pcomm (M.tu c) (M.ta c), M.block (show
    M.P i (proj (M.trap c) (M.P i x)) = proj (M.trap c) (M.P i x) by rw [← M.pt, h])]
lemma perpT (b) : Keeps (M.T b) M.totalᗮ := by
  apply adjKeep
  change M.total ≤ M.total.comap (star (M.T b))
  apply iSup_le
  intro c x hx
  apply (le_iSup M.trap c : M.trap c ≤ M.total)
  have e : proj (M.trap c) * M.T b = M.T b * proj (M.trap c) := LinearMap.ext (M.moveComm c b)
  have f := congrArg star e
  rw [star_mul, star_mul, pstar] at f
  have g : star (M.T b) (proj (M.trap c) x) = proj (M.trap c) (star (M.T b) x) := LinearMap.congr_fun f x
  rw [pfix hx] at g
  exact g.symm ▸ pmem _ _
lemma perpP (i) : Keeps (M.P i) M.totalᗮ := by
  apply adjKeep
  rw [M.herm]
  change M.total ≤ M.total.comap (M.P i)
  apply iSup_le
  intro c x hx
  exact (le_iSup M.trap c : M.trap c ≤ M.total) (M.tp c i _ hx)
lemma noEdge (i b) : M.safe (edge i b) (2*d) = ⊥ :=
  M.fair i b _ (M.sub _ _) (M.keepU (M.two i b))

lemma forced {i b x} (h : M.P i x = x) (a : M.T (!b) x ≠ 0)
    (l : M.T b x ∈ M.safe (edge i b) (2*d-1)) (k : M.T b x ≠ 0) :
    ∀ y, M.P (step i b) y = y → M.T (!b) y = 0 := by
  let s := edge i b
  let W := M.safe s 1 ⊔ range (M.P i)
  have p := M.pos
  have low : M.safe s 1 < W := by
    refine lt_of_le_not_ge le_sup_left fun e => a ?_
    have hx := e (show x ∈ W from (le_sup_right : range (M.P i) ≤ W) ⟨x,h⟩)
    exact (M.loc h (!b)).symm.trans (room_iff.mp ((M.succ.mp hx).2 (!b)) _ (away i b))
  have up : W ≤ room M.P s := by
    apply sup_le (M.sub _ _)
    rintro _ ⟨u,rfl⟩
    exact M.inside (by simp [M.orth]) (Or.inl rfl : s i)
  have bound (n) (hn : 1 ≤ n) (lt : n < 2*d) (m : M.T b x ∈ M.safe s n) :
      finrank ℂ (M.safe s n) + n ≤ finrank ℂ W := by
    induction n,hn using Nat.le_induction with
    | base => exact Submodule.finrank_lt_finrank_of_lt low
    | succ n hn ih =>
      have q : ¬ M.safe s n ≤ M.safe s (n+1) := by
        intro z
        have st (r) : M.safe s n ≤ M.safe s (n+r) := by
          induction r with
          | zero => exact le_rfl
          | succ r hr =>
            intro t ht
            exact M.succ.mpr ⟨M.sub _ _ ht,fun c => hr ((M.succ.mp (z ht)).2 c)⟩
        have u := st (2*d-n) (M.dec s n m)
        rw [show n+(2*d-n) = 2*d by omega, show M.safe s (2*d) = ⊥ from M.noEdge i b] at u
        exact k u
      have := Submodule.finrank_lt_finrank_of_lt (lt_of_le_not_ge (M.dec s n) q)
      specialize ih (by omega) (M.dec s n m)
      omega
  have r := bound (2*d-1) (by omega) (by omega) l
  have nz : finrank ℂ (M.safe s (2*d-1)) ≠ 0 := by
    intro z
    have m : M.T b x ∈ M.safe s (2*d-1) := l
    rw [Submodule.finrank_eq_zero.mp z] at m
    exact k m
  have cap : finrank ℂ (room M.P s) ≤ 2*d := M.two i b
  have eq := Submodule.eq_of_le_of_finrank_le up (by omega)
  intro y hy
  have my : y ∈ W := eq.symm ▸ M.inside hy (Or.inr rfl : s (step i b))
  obtain ⟨u,hu,v,⟨w,rfl⟩,rfl⟩ := Submodule.mem_sup.mp my
  have g := M.pk s 1 (step i b) u hu
  rw [map_add, M.orth, ite_eq_right (show step i b ≠ i from (show ∀ j t, step j t ≠ j by decide +kernel) i b), add_zero] at hy
  rw [hy] at g
  exact (M.loc (by rw [← hy]; simp [M.orth]) (!b)).symm.trans
    (room_iff.mp ((M.succ.mp g).2 (!b)) _ (cross i b))

lemma cannotReturn {i b x} (h : M.P i x = x) (a : M.T (!b) x ≠ 0)
    (l : M.T b x ∈ M.safe (edge i b) (2*d-1)) (k : M.T b x ≠ 0)
    (r : M.T (!b) x ∈ M.safe (edge i (!b)) (2*d-1)) : False := by
  let j := step i b
  let f := M.U.comp (range (M.P j)).subtype
  have injf : Function.Injective f := fun _ _ e => Subtype.ext (M.inj e)
  have le : range f ≤ range (M.P i) := by
    rintro _ ⟨⟨y,⟨w,hw⟩⟩,rfl⟩
    have yj : M.P (step i b) y = y := by rw [← hw]; simp [j,M.orth]
    change M.U y ∈ _
    rw [M.split b, M.forced h a l k y yj, add_zero]
    have t := M.loc yj b
    rw [back] at t
    exact ⟨_,t⟩
  have eq := Submodule.eq_of_le_of_finrank_le le (by rw [finrank_range_of_inj injf,M.size,M.size])
  have p := M.pos
  have r1 : M.T (!b) x ∈ M.safe (edge i (!b)) 1 :=
    (antitone_nat_of_succ_le (M.dec (edge i (!b)))) (by omega : 1 ≤ 2*d-1) r
  have q := M.loc h (!b)
  have z := (M.loc q (!(!b))).symm.trans
    (room_iff.mp ((M.succ.mp r1).2 (!(!b))) _ (cross i (!b)))
  have atI : M.U (M.T (!b) x) ∈ range f := by
    rw [eq,M.split (!b),z,add_zero]
    have t := M.loc q (!b)
    rw [back] at t
    exact ⟨_,t⟩
  obtain ⟨⟨u,⟨w,hw⟩⟩,e⟩ := atI
  have t : u = M.T (!b) x := M.inj e
  rw [t] at hw
  have g : M.P j (M.T (!b) x) = M.T (!b) x := by rw [← hw]; simp [M.orth]
  rw [M.fixed q, ite_eq_right (show j ≠ step i (!b) from fun e => away i b (Or.inr e.symm))] at g
  exact a g.symm


def walk (c i : V) : List Bool → Prop
| [] => arc c i
| b::w => arc c i ∧ walk c (step i b) w
def rot (i j v : V) := if i.val % 2 = j.val % 2 then v-i+j else i+j-v
lemma rotSelf : ∀ i j, rot i j i = j := by decide +kernel
lemma rotStep : ∀ i j v b, rot i j (step v b) = step (rot i j v) b := by decide +kernel
lemma rotWalk (i j c v w) (a : walk c v w) : walk (rot i j c) (rot i j v) w := by
  have t (u) (h : arc c u) : arc (rot i j c) (rot i j u) := by
    rcases h with rfl|rfl|rfl <;> simp [arc,rotStep]
  induction w generalizing v with
  | nil => exact t _ a
  | cons b w ih =>
    rw [walk] at a ⊢
    rw [← rotStep]
    exact ⟨t _ a.1,ih _ a.2⟩

def K : List Bool → Op H
| [] => 1
| b::w => K w * M.T b
lemma cons (b w x) : M.K (b::w) x = M.K w (M.T b x) := rfl
def Live (n : ℕ) (i : V) (x : H) (s : V → Prop) :=
  ∀ w : List Bool, w.length = n → M.K w x ≠ 0 → ∃ c, s c ∧ walk c i w
lemma nextLive {n i x s} (h : M.Live (n+1) i x s) (b) :
    M.Live n (step i b) (M.T b x) (fun c => s c ∧ arc c i) := by
  intro w hw a
  obtain ⟨c,u,v⟩ := h (b::w) (by simp [hw]) a
  exact ⟨c,⟨u,v.1⟩,v.2⟩
lemma liveArc {n i x s c} (h : M.Live n i x s) (l : M.P i x = x)
    (u : ∀ j, s j → arc j i → j = c) : x ∈ M.safe (arc c) n := by
  induction n generalizing i x s with
  | zero =>
    by_cases z : x = 0
    · rw [z]; exact zero_mem _
    obtain ⟨j,a,b⟩ := h [] rfl z
    rw [← u j a b]
    exact M.inside l b
  | succ n ih =>
    by_cases z : x = 0
    · rw [z]; exact zero_mem _
    have r (b) := ih (M.nextLive h b) (M.loc l b) (fun j e _ => u j e.1 e.2)
    apply M.succ.mpr
    refine ⟨?_,r⟩
    by_cases a : arc c i
    · exact M.inside l a
    have dead (m y j t) (p : M.Live m j y t) (e : ∀ k, t k → False) : y = 0 := by
      clear h r
      induction m generalizing y j t with
      | zero =>
        by_contra ne
        obtain ⟨k,f,_⟩ := p [] rfl ne
        exact e k f
      | succ m ind =>
        apply M.inj
        rw [map_zero, M.split false]
        have g (b) := ind _ _ _ (M.nextLive p b) (fun k f => e k f.1)
        rw [g,g,add_zero]
    have g (b) := dead _ _ _ _ (M.nextLive h b) (fun j e => a (u j e.1 e.2 ▸ e.2))
    apply False.elim
    apply z
    apply M.inj
    rw [map_zero,M.split false,g,g,add_zero]

lemma vanish {c x} (a : x ∈ M.trap c) (p : x ∈ M.totalᗮ) : x = 0 :=
  (inner_self_eq_zero (𝕜 := ℂ)).mp ((M.total.mem_orthogonal _).mp p _
    ((le_iSup M.trap c : M.trap c ≤ M.total) a))

lemma onlyEdge {n i x s} (b) (h : M.Live (3*d+n) i x s) (l : M.P i x = x)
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
    · have et : t = !b := by cases t <;> cases b <;> simp_all
      subst t
      have q := M.liveArc (M.nextLive h (!b)) (M.loc l (!b))
        (c := i) (fun j v a => by
          have f := unique (step i b) b j (u j v.1)
          rw [back] at f
          exact f v.2 a)
      have m : M.T (!b) x ∈ M.trap i :=
        (antitone_nat_of_succ_le (M.dec (arc i))) (Nat.le_add_right _ _) q
      rw [M.vanish m (M.perpT _ _ p)]
      exact zero_mem _

theorem residual {i x} (h : M.Live (5*d) i x (fun _ => True)) (l : M.P i x = x)
    (p : x ∈ M.totalᗮ) : x = 0 := by
  have a := M.pos
  rw [show 5*d = 3*d+(2*d-1)+1 by omega] at h
  have q (b) : M.T b x ∈ M.safe (edge i b) (2*d-1) := by
    have f := M.onlyEdge b (M.nextLive h b) (M.loc l b) (M.perpT b _ p)
      (fun _ e => by rw [back]; exact e.2)
    rwa [show edge (step i b) b = edge i b by funext j; simp [edge,back,or_comm]] at f
  by_cases m : ∃ b, M.T b x = 0
  · obtain ⟨b,z⟩ := m
    have g : x ∈ M.safe (edge i (!b)) (2*d-1+1) := by
      apply M.succ.mpr
      refine ⟨M.inside l (Or.inl rfl : edge i (!b) i), fun t => ?_⟩
      by_cases e : t = b
      · rw [e,z]; exact zero_mem _
      have et : t = !b := by cases t <;> cases b <;> simp_all
      rw [et]
      exact q _
    rw [show 2*d-1+1 = 2*d by omega,M.noEdge] at g
    exact g
  exact False.elim (M.cannotReturn l (fun e => m ⟨_,e⟩) (q false) (fun e => m ⟨_,e⟩) (q _))

open Classical in
def tests (n : ℕ) (good : List Bool → Prop) :=
  (Finset.univ : Finset (Fin n → Bool)).filter fun f => ¬ good (List.ofFn f)
def effect (n : ℕ) (good : List Bool → Prop) : Op H :=
  ∑ f ∈ tests n good, star (M.K (List.ofFn f)) * M.K (List.ofFn f)
lemma effectStar (n good) : star (M.effect n good) = M.effect n good := by
  simp [effect,star_sum]
lemma test_iff (n good x) : x ∈ ker (M.effect n good) ↔
    ∀ w : List Bool, w.length = n → M.K w x ≠ 0 → good w := by
  classical
  let v := fun f : Fin n → Bool => M.K (List.ofFn f) x
  have t : ⟪x,M.effect n good x⟫_ℂ =
      ((∑ f ∈ tests n good, ‖v f‖^2 : ℝ) : ℂ) := by
    simp [v,effect,LinearMap.sum_apply,inner_sum,star_eq_adjoint,
      adjoint_inner_right,inner_self_eq_norm_sq_to_K]
  constructor
  · intro h w hw e
    rw [mem_ker.mp h] at t
    have z : (∑ f ∈ tests n good, ‖v f‖^2 : ℝ) = 0 := by
      apply Complex.ofReal_injective
      rw [← t]
      simp
    by_contra a
    subst n
    have m : w.get ∈ tests w.length good := by simp [tests,a]
    have r := (Finset.sum_eq_zero_iff_of_nonneg (fun f _ => sq_nonneg ‖v f‖)).mp z _ m
    exact e (by simpa [v] using r)
  · intro h
    rw [mem_ker,effect,LinearMap.sum_apply]
    apply Finset.sum_eq_zero
    intro f hf
    have a : ¬ good (List.ofFn f) := (Finset.mem_filter.mp hf).2
    have z : M.K (List.ofFn f) x = 0 := by_contra fun e => a (h _ (by simp) e)
    rw [mul_apply_eq_comp,z,map_zero]
lemma localWord (w i x) : M.K w x = 0 → M.K w (M.P i x) = 0 := by
  induction w generalizing i x with
  | nil => intro h; change x = 0 at h; change M.P i x = 0; rw [h,map_zero]
  | cons b w ih => rw [cons,cons,M.route]; exact ih _ _
lemma testP (n good i) : Keeps (M.P i) (ker (M.effect n good)) := by
  intro x hx
  rw [M.test_iff] at hx ⊢
  exact fun w h z => hx w h (fun e => z (M.localWord _ _ _ e))
lemma path {i x c} (a : x ∈ M.trap c) (l : M.P i x = x) (w) (z : M.K w x ≠ 0) :
    walk c i w := by
  induction w generalizing x i with
  | nil =>
    change arc c i
    by_contra e
    exact z (l.symm.trans (room_iff.mp (M.sub _ _ a) _ e))
  | cons b w ih =>
    refine ⟨?_,ih (M.tk c b _ a) (M.loc l b) z⟩
    by_contra e
    have f := l.symm.trans (room_iff.mp (M.sub _ _ a) _ e)
    rw [f,map_zero] at z
    exact z rfl
def covered (w) := ∃ c, walk c 0 w
def E := M.effect (5*d) covered
def C := ker (M.effect (5*d) (walk 0 0))
lemma pieces (S : Space H) (x : H) (h : ∀ i, M.P i x ∈ S) : x ∈ S := by
  rw [← M.sum x]
  exact Submodule.sum_mem _ fun i _ => h i
lemma trapKer : M.total ≤ ker M.E := by
  apply iSup_le
  intro c x hx
  apply M.pieces
  intro i
  apply (M.test_iff _ _ _).mpr
  intro w _ z
  exact ⟨rot i 0 c,by simpa only [rotSelf] using rotWalk i 0 c i w (M.path (M.tp c i _ hx) (by simp [M.orth] : M.P i (M.P i x) = _) w z)⟩
theorem visibility : ker M.E = M.total := by
  refine le_antisymm ?_ M.trapKer
  intro x hx
  let y := x - proj M.total x
  have hy : y ∈ ker M.E := sub_mem hx (M.trapKer (pmem _ _))
  have h (i) : M.P i y = 0 := by
    apply M.residual _ (by simp [M.orth] : M.P i (M.P i y) = _) (M.perpP i _ (psub _ _))
    intro w hw z
    obtain ⟨c,a⟩ := (M.test_iff _ _ _).mp (M.testP _ _ i _ hy) w hw z
    exact ⟨rot 0 i c,trivial,by simpa only [rotSelf] using rotWalk 0 i c 0 w a⟩
  have e : y = 0 := by rw [← M.sum y]; simp [h]
  exact (sub_eq_zero.mp e).symm ▸ pmem _ _

lemma central {i x} (l : M.P i x = x) : x ∈ M.C ↔ x ∈ M.trap i := by
  constructor
  · intro h
    have a : M.Live (5*d) i x (fun j => j = i) := by
      intro w hw z
      have g := (M.test_iff _ _ _).mp h w hw z
      exact ⟨i,rfl,by simpa only [rotSelf] using rotWalk 0 i 0 0 w g⟩
    exact (antitone_nat_of_succ_le (M.dec (arc i))) (by omega : 3*d ≤ 5*d)
      (M.liveArc a l fun _ e _ => e)
  · intro h
    apply (M.test_iff _ _ _).mpr
    intro w _ z
    simpa only [rotSelf] using rotWalk i 0 i i w (M.path h l w z)
lemma ct : M.C ≤ M.total := by
  rw [← M.visibility]
  intro x hx
  apply (M.test_iff _ _ _).mpr
  exact fun w hw z => ⟨0,(M.test_iff _ _ _).mp hx w hw z⟩
lemma arcOrth {i c} (e : i ≠ c) : M.trap i ⊓ M.trap c = ⊥ := by
  have geo : ∀ a b : V, a ≠ b → ∃ j t, ∀ k, arc a k → arc b k → edge j t k := by
    decide +kernel
  obtain ⟨j,t,f⟩ := geo i c e
  apply M.fair j t
  · intro x h
    apply room_iff.mpr
    intro k hk
    by_cases a : arc i k
    · exact room_iff.mp (M.sub (arc c) (3*d) h.2) k (fun g => hk (f k a g))
    exact room_iff.mp (M.sub (arc i) (3*d) h.1) k a
  · exact fun _ h => ⟨M.tu i _ h.1,M.tu c _ h.2⟩
lemma wordComm (c w x) : M.K w (proj (M.trap c) x) = proj (M.trap c) (M.K w x) := by
  induction w generalizing x with
  | nil => rfl
  | cons b w ih => rw [cons,cons,← M.moveComm,ih]
lemma clockPiece {c i x} (a : x ∈ M.trap c) (l : M.P i x = x) :
    proj M.C x = if i = c then x else 0 := by
  by_cases e : i = c
  · subst i
    simpa using pfix ((M.central l).mpr a)
  rw [ite_eq_right e]
  have pc : Keeps (proj (M.trap c)) M.C := by
    intro y hy
    apply (M.test_iff _ _ _).mpr
    intro w hw z
    apply (M.test_iff _ _ _).mp hy w hw
    intro g
    rw [M.wordComm,g,map_zero] at z
    exact z rfl
  have g := pcomm pc (by rw [pstar]; exact pc) x
  rw [pfix a] at g
  have k : Keeps (M.P i) M.C := M.testP _ _ _
  have f := pcomm k (by rw [M.herm]; exact k) x
  rw [l] at f
  have h : proj M.C x ∈ M.trap i ⊓ M.trap c :=
    ⟨(M.central f.symm).mp (pmem _ _),g.symm ▸ pmem _ _⟩
  rw [M.arcOrth e] at h
  exact h
lemma flipPiece {c i x} (a : x ∈ M.trap c) (l : M.P i x = x) (b) :
    proj M.C (M.T b x) = M.T b x - M.T b (proj M.C x) := by
  rw [M.clockPiece (M.tk c b _ a) (M.loc l b), M.clockPiece a l]
  by_cases z : M.T b x = 0
  · split <;> split <;> simp_all
  have h : arc c i := by
    by_contra q
    have t := l.symm.trans (room_iff.mp (M.sub _ _ a) _ q)
    exact z (by rw [t,map_zero])
  have g : arc c (step i b) := by
    by_contra q
    exact z ((M.loc l b).symm.trans (room_iff.mp (M.sub _ _ (M.tk c b _ a)) _ q))
  have r : ∀ j k t, arc j k → arc j (step k t) → (step k t = j ↔ k ≠ j) := by
    decide +kernel
  simp only [r c i b h g]
  by_cases e : i = c <;> simp [e]
def Q := proj M.total
def Q₀ := proj M.C
def Q₁ := M.Q - M.Q₀
lemma totalKeep : Keeps M.U M.total := by
  change M.total ≤ M.total.comap M.U
  apply iSup_le
  intro c x h
  exact (le_iSup M.trap c : M.trap c ≤ M.total) (M.tu c _ h)
lemma Qcomm (x) : M.Q (M.U x) = M.U (M.Q x) := by
  apply pcomm M.totalKeep
  intro y hy
  obtain ⟨a,ha,rfl⟩ := ontoKeep M.totalKeep M.inj y hy
  exact (show star M.U (M.U a) = a from LinearMap.congr_fun M.uni a).symm ▸ ha
lemma absorb (x) : M.Q₀ (M.Q x) = M.Q₀ x := by
  have a : x - M.Q x ∈ M.Cᗮ :=
    (M.C.mem_orthogonal _).mpr fun y hy => (M.total.mem_orthogonal _).mp (psub _ x) y (M.ct hy)
  have z := pzero a
  rw [map_sub,sub_eq_zero] at z
  exact z.symm
lemma flip : M.Q₀ * M.U = M.U * M.Q₁ := by
  have k : M.total ≤ ker (M.Q₀ * M.U - (M.U - M.U * M.Q₀)) := by
    apply iSup_le
    intro c x hx
    apply M.pieces
    intro i
    apply mem_ker.mpr
    change proj M.C (M.U (M.P i x)) - (M.U (M.P i x) - M.U (proj M.C (M.P i x))) = 0
    rw [M.split false, map_add, M.split false (proj _ _)]
    have g (b) := M.flipPiece (M.tp c i _ hx) (by simp [M.orth] : M.P i (M.P i x) = _) b
    rw [g,g]
    abel
  ext x
  have h := mem_ker.mp (k (pmem _ x))
  change M.Q₀ (M.U (M.Q x)) - (M.U (M.Q x) - M.U (M.Q₀ (M.Q x))) = 0 at h
  rw [← M.Qcomm,M.absorb,M.absorb,sub_eq_zero,M.Qcomm,← map_sub] at h
  exact h
theorem confinementClock : star M.U * (M.Q₀ - M.Q₁) * M.U = -(M.Q₀ - M.Q₁) := by
  have e : M.Q * M.U = M.U * M.Q := LinearMap.ext M.Qcomm
  have f : M.Q₁ * M.U = M.U * M.Q₀ := by
    unfold Q₁
    rw [sub_mul,e,M.flip,Q₁,mul_sub,sub_sub_cancel]
  rw [mul_assoc,sub_mul,M.flip,f,← mul_sub,← mul_assoc,M.uni,one_mul,neg_sub]

-- true preserves the left label, false preserves the right.
def label (b : Bool) (i : V) : Fin 3 :=
  ⟨((i.val + if b then 1 else 0)/2)%3, Nat.mod_lt _ (by decide)⟩
lemma same : ∀ b i, label b (step i b) = label b i := by decide +kernel
lemma diff : ∀ b i, label b (step i (!b)) ≠ label b i := by decide +kernel
def side (b : Bool) (j : Fin 3) : Op H := ∑ i : V, if label b i = j then M.P i else 0
lemma sideAt (b j i x) : M.side b j (M.P i x) = if label b i = j then M.P i x else 0 := by
  rw [side, LinearMap.sum_apply,Finset.sum_eq_single i]
  · split <;> simp [M.orth]
  · intro k _ ne
    split <;> simp [M.orth,ne]
  · simp
lemma sideLoc {i x} (l : M.P i x = x) (b j) :
    M.side b j x = if label b i = j then x else 0 := by
  simpa only [l] using M.sideAt b j i x
def pinch (b) := ∑ j, M.side b j * M.U * M.side b j
lemma pinchEq (b) : M.pinch b = M.T b := by
  ext x
  rw [← M.sum x,map_sum,map_sum]
  apply Finset.sum_congr rfl
  intro i _
  have l : M.P i (M.P i x) = M.P i x := by simp [M.orth]
  rw [pinch,LinearMap.sum_apply,Finset.sum_eq_single (label b i)]
  · simp only [mul_apply_eq_comp,M.sideAt,ite_true]
    rw [M.split b,map_add,M.sideLoc (M.loc l b),M.sideLoc (M.loc l (!b)),
      same,ite_eq_left rfl,ite_eq_right (diff b i),add_zero]
  · intro j _ ne
    simp [M.sideAt,Ne.symm ne]
  · simp
theorem twirl : M.U - M.pinch true = M.T false := by
  rw [M.pinchEq, sub_eq_iff_eq_add]
  exact LinearMap.ext (M.split false)
def Local (b) (D : StarSubalgebra ℂ (Op H)) := M.U ∈ D ∧ ∀ j, M.side b j ∈ D
lemma both {b D} (h : M.Local b D) (t) : M.T t ∈ D := by
  have r : M.T b ∈ D := by
    rw [← M.pinchEq,pinch]
    exact D.toSubalgebra.sum_mem fun j _ => D.mul_mem (D.mul_mem (h.2 j) h.1) (h.2 j)
  by_cases e : t = b
  · exact e.symm ▸ r
  have u : M.U = M.T b + M.T (!b) := LinearMap.ext (M.split b)
  have z := D.sub_mem h.1 r
  rw [u,add_sub_cancel_left] at z
  exact (show (!b) = t by cases t <;> cases b <;> simp_all) ▸ z
lemma available {b D} (h : M.Local b D) (n good) : proj (ker (M.effect n good)) ∈ D := by
  apply kernel_mem _ _ _ (M.effectStar n good)
  have w (l) : M.K l ∈ D := by
    induction l with
    | nil => exact D.one_mem
    | cons a l ih => exact D.mul_mem ih (M.both h a)
  have ws (l) : star (M.K l) ∈ D := star_mem (w l)
  exact D.toSubalgebra.sum_mem fun _ _ => D.mul_mem (ws _) (w _)
theorem localVisibility {b D} (h : M.Local b D) :
    M.T false ∈ D ∧ M.T true ∈ D ∧ M.Q ∈ D ∧ M.Q₀ ∈ D ∧ M.Q₁ ∈ D := by
  have q : M.Q ∈ D := by
    rw [Q,← M.visibility]
    exact M.available h _ _
  have c : M.Q₀ ∈ D := M.available h _ _
  exact ⟨M.both h _, M.both h _, q,c,D.sub_mem q c⟩

theorem maximal (c) (S : Space H) (support : S ≤ room M.P (arc c))
    (u : Keeps M.U S) (p : ∀ i, Keeps (M.P i) S) : S ≤ M.trap c := by
  have moves (b) : Keeps (M.T b) S := by
    intro x hx
    rw [← M.sum x,map_sum]
    apply Submodule.sum_mem
    intro i _
    rw [← M.block (by simp [M.orth] : M.P i (M.P i x) = M.P i x)]
    exact p _ _ (u _ (p i _ hx))
  have all (n) : S ≤ M.safe (arc c) n := by
    induction n with
    | zero => exact support
    | succ n ih =>
      intro x h
      exact M.succ.mpr ⟨support h, fun b => ih (moves b _ h)⟩
  exact all _

theorem clockProjections :
    star M.Q₀ = M.Q₀ ∧ star M.Q₁ = M.Q₁ ∧ M.Q₀ * M.Q₀ = M.Q₀ ∧
    M.Q₁ * M.Q₁ = M.Q₁ ∧ M.Q₀ * M.Q₁ = 0 ∧ M.Q₀ + M.Q₁ = M.Q := by
  have a : star M.Q₀ = M.Q₀ := pstar _
  have b : star M.Q = M.Q := pstar _
  have c : M.Q₀ * M.Q₀ = M.Q₀ := LinearMap.ext fun x => pfix (pmem M.C x)
  have e : M.Q * M.Q = M.Q := LinearMap.ext fun x => pfix (pmem M.total x)
  have f : M.Q₀ * M.Q = M.Q₀ := LinearMap.ext M.absorb
  have g : M.Q * M.Q₀ = M.Q₀ := LinearMap.ext fun x => pfix (M.ct (pmem M.C x))
  unfold Q₁
  exact ⟨a,by rw [star_sub,a,b],c,by rw [sub_mul,mul_sub,mul_sub,e,g,f,c,sub_self,sub_zero],
    by rw [mul_sub,f,c,sub_self],by abel⟩

theorem joint {L R : StarSubalgebra ℂ (Op H)} (left : M.Local true L) (right : M.Local false R) :
    M.U - M.pinch true ∈ L ⊓ R ∧ M.Q ∈ L ⊓ R ∧ M.Q₀ ∈ L ⊓ R ∧ M.Q₁ ∈ L ⊓ R := by
  rw [M.twirl]
  obtain ⟨a,_,b,c,e⟩ := M.localVisibility left
  obtain ⟨f,_,g,h,i⟩ := M.localVisibility right
  exact ⟨⟨a,f⟩,⟨b,g⟩,⟨c,h⟩,⟨e,i⟩⟩


-- Skip two equal moves only if the next one is still the same.
-- A change after the pair is an even switch. A change within is odd.
def ok : List Bool → Prop
| [] => True
| [_] => True
| b::t::w => b = t ∧ (w.head? = some b → ok w)
lemma centerOK (i w) (h : walk i i w) : ok w := by
  induction w using ok.induct generalizing i with
  | case1 => trivial
  | case2 => trivial
  | case3 b t w ih =>
    simp only [walk] at h
    have e : ∀ j a u, arc j (step (step j a) u) → a = u := by decide +kernel
    have g : ∀ j v, walk j v w → arc j v := by cases w <;> simp [walk]; grind
    have z := e i b t (g _ _ h.2.2)
    subst t
    rw [back] at h
    exact ⟨rfl,fun _ => ih _ h.2.2⟩
lemma outerOK (c i w) (a : i ≠ c) (h : walk c i w) (g : ok w) : walk i i w := by
  induction w using ok.induct generalizing c i with
  | case1 => exact Or.inl rfl
  | case2 b => exact ⟨Or.inl rfl,by cases b <;> simp [walk,arc]⟩
  | case3 b t w ih =>
    rw [ok] at g
    obtain ⟨rfl,m⟩ := g
    simp only [walk,back] at h ⊢
    refine ⟨Or.inl rfl,by cases b <;> simp [arc],?_⟩
    cases w with
    | nil => exact Or.inl rfl
    | cons u w =>
      have r : ∀ j v l, walk j v l → arc j v := by intro j v l; cases l <;> simp [walk]; grind
      have e : ∀ j v b u, v ≠ j → arc j v → arc j (step v b) → arc j (step v u) → u = b := by
        decide +kernel
      have z := e _ _ _ _ a h.1 h.2.1 (r _ _ _ h.2.2.2)
      exact ih c i a h.2.2 (m (by simp [z]))

def F := M.effect (2*d) ok
lemma doubleSafe {i c j b} (u : ∀ k, arc i k → arc c k → edge j b k) (n) :
    M.safe (arc i) n ⊓ M.trap c ≤ M.safe (edge j b) n := by
  induction n with
  | zero =>
    intro x h
    apply room_iff.mpr
    intro k hk
    by_cases a : arc i k
    · exact room_iff.mp (M.sub (arc c) _ h.2) k (fun v => hk (u k a v))
    exact room_iff.mp (M.sub (arc i) _ h.1) k a
  | succ n ih =>
    intro x h
    apply M.succ.mpr
    have m := M.sub _ n (ih ⟨M.dec _ _ h.1,h.2⟩)
    exact ⟨m, fun t => ih ⟨(M.succ.mp h.1).2 t,M.tk c t _ h.2⟩⟩
lemma shortArc {c x} (h : x ∈ M.trap c) (f : x ∈ ker M.F) : x ∈ M.C := by
  apply M.pieces
  intro i
  have l : M.P i (M.P i x) = M.P i x := by simp [M.orth]
  apply (M.central l).mpr
  by_cases e : i = c
  · subst i; exact M.tp c c _ h
  have a : M.Live (2*d) i (M.P i x) (fun j => j = i) := by
    intro w hw z
    have g := (M.test_iff _ _ _).mp (M.testP _ _ i _ f) w hw z
    exact ⟨i,rfl,outerOK c i w e (M.path (M.tp c i _ h) l w z) g⟩
  have geo : ∀ r s : V, r ≠ s → ∃ j t, ∀ k, arc r k → arc s k → edge j t k := by
    decide +kernel
  obtain ⟨j,t,u⟩ := geo i c e
  have v := M.doubleSafe u (2*d) (show M.P i x ∈ M.safe (arc i) (2*d) ⊓ M.trap c from
    ⟨M.liveArc a l (fun _ g _ => g),M.tp c i _ h⟩)
  rw [M.noEdge] at v
  rw [show M.P i x = 0 from v]
  exact zero_mem _
lemma centerF : M.C ≤ ker M.F := by
  intro x hx
  apply M.pieces
  intro i
  have l : M.P i (M.P i x) = M.P i x := by simp [M.orth]
  have h := (M.central l).mp (M.testP _ _ i _ hx)
  apply (M.test_iff _ _ _).mpr
  exact fun w _ z => centerOK i w (M.path h l w z)
lemma short {x} (h : x ∈ M.total) (f : x ∈ ker M.F) : x ∈ M.C := by
  let y := x - proj M.C x
  have hy : y ∈ M.total := sub_mem h (M.ct (pmem _ _))
  have fy : y ∈ ker M.F := sub_mem f (M.centerF (pmem _ _))
  have u : M.total ≤ (ℂ ∙ y)ᗮ := by
    apply iSup_le
    intro c z hz
    have k : proj (M.trap c) y ∈ ker M.F := by
      apply (M.test_iff _ _ _).mpr
      intro w hw ne
      apply (M.test_iff _ _ _).mp fy w hw
      intro g
      rw [M.wordComm,g,map_zero] at ne
      exact ne rfl
    have r := M.shortArc (pmem _ _) k
    have p : y ∈ M.Cᗮ := psub _ _
    have a := (M.C.mem_orthogonal _).mp p _ r
    have b := ((M.trap c).mem_orthogonal _).mp (psub _ y) _ (pmem _ y)
    rw [inner_sub_right,a,zero_sub,neg_eq_zero] at b
    have t := (inner_self_eq_zero (𝕜 := ℂ)).mp b
    have m := (M.trap c).mem_orthogonal' y
    have s := psub (M.trap c) y
    rw [t,sub_zero] at s
    apply (Submodule.mem_orthogonal _ _).mpr
    intro v hv
    obtain ⟨α,rfl⟩ := Submodule.mem_span_singleton.mp hv
    rw [inner_smul_left,m.mp s _ hz,mul_zero]
  have z := (inner_self_eq_zero (𝕜 := ℂ)).mp
    ((Submodule.mem_orthogonal _ _).mp (u hy) y (Submodule.mem_span_singleton_self _))
  exact (sub_eq_zero.mp z).symm ▸ pmem _ _

lemma zeroInner (n good x) (h : ⟪x,M.effect n good x⟫_ℂ = 0) : x ∈ ker (M.effect n good) := by
  classical
  let v := fun f : Fin n → Bool => M.K (List.ofFn f) x
  have t : ⟪x,M.effect n good x⟫_ℂ =
      ((∑ f ∈ tests n good, ‖v f‖^2 : ℝ) : ℂ) := by
    simp [v,effect,LinearMap.sum_apply,inner_sum,star_eq_adjoint,
      adjoint_inner_right,inner_self_eq_norm_sq_to_K]
  apply (M.test_iff _ _ _).mpr
  · intro w hw e
    rw [h] at t
    have z : (∑ f ∈ tests n good, ‖v f‖^2 : ℝ) = 0 := by
      apply Complex.ofReal_injective
      rw [← t]
      simp
    by_contra a
    subst n
    have m : w.get ∈ tests w.length good := by simp [tests,a]
    have r := (Finset.sum_eq_zero_iff_of_nonneg (fun f _ => sq_nonneg ‖v f‖)).mp z _ m
    exact e (by simpa [v] using r)
theorem shortClock : 1 - proj (ker (M.Q * M.F * M.Q)) = M.Q₁ := by
  have v : ker (M.Q * M.F * M.Q) = ker M.Q₁ := by
    ext x
    constructor
    · intro h
      have z : M.Q (M.F (M.Q x)) = 0 := mem_ker.mp h
      have g : adjoint M.Q = M.Q := (star_eq_adjoint _).symm.trans (pstar _)
      have k : ⟪M.Q x, M.F (M.Q x)⟫_ℂ = 0 := by
        rw [← adjoint_inner_right,g,z]
        simp
      have a := pfix (M.short (pmem _ x) (M.zeroInner _ _ _ k))
      change M.Q₀ (M.Q x) = M.Q x at a
      rw [M.absorb] at a
      change M.Q x - M.Q₀ x = 0
      rw [a,sub_self]
    · intro h
      change M.Q x - M.Q₀ x = 0 at h
      change M.Q (M.F (M.Q x)) = 0
      rw [sub_eq_zero.mp h,Q₀,mem_ker.mp (M.centerF (pmem _ x)),map_zero]
  rw [v]
  suffices he : proj (ker M.Q₁) = 1 - M.Q₁ by rw [he, sub_sub_cancel]
  ext x
  change proj _ x = x - M.Q₁ x
  apply uniqueP
  · rw [mem_ker,map_sub,sub_eq_zero]
    exact (LinearMap.congr_fun M.clockProjections.2.2.2.1 x).symm
  · rw [sub_sub_cancel]
    apply (Submodule.mem_orthogonal _ _).mpr
    intro y hy
    have g : adjoint M.Q₁ = M.Q₁ := (star_eq_adjoint _).symm.trans M.clockProjections.2.1
    rw [← adjoint_inner_left,g,mem_ker.mp hy]
    simp

-- A-only readout on a pair of devices. The exact supplementary record criterion.
theorem twoDeviceRepair {α β : Type} (a : Bool → α) (sameA : a false = a true)
    (r : Bool → β) :
    (∃ decode : {y // ∃ x, (a x,r x) = y} → Bool,
      ∀ x, decode ⟨(a x,r x),x,rfl⟩ = x) ↔ r false ≠ r true := by
  rw [Obelisk.recovery_iff_constant_on_fibres (fun x => (a x,r x)) (fun x => x)]
  constructor
  · intro h e
    exact Bool.false_ne_true (h false true (Prod.ext sameA e))
  · intro e x y h
    have q := congrArg Prod.snd h
    cases x <;> cases y
    · rfl
    · exact False.elim (e q)
    · exact False.elim (e q.symm)
    · rfl

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms pmem
#print axioms psub
#print axioms pfix
#print axioms pzero
#print axioms uniqueP
#print axioms pstar
#print axioms adjKeep
#print axioms ontoKeep
#print axioms pcomm
#print axioms kernel_mem
#print axioms back
#print axioms away
#print axioms cross
#print axioms unique
#print axioms room_iff
#print axioms succ
#print axioms sub
#print axioms dec
#print axioms strict
#print axioms stable
#print axioms keep
#print axioms keepU
#print axioms fixed
#print axioms loc
#print axioms inside
#print axioms pk
#print axioms inj
#print axioms tk
#print axioms tp
#print axioms tu
#print axioms ta
#print axioms pt
#print axioms block
#print axioms moveComm
#print axioms perpT
#print axioms perpP
#print axioms spaceBound
#print axioms two
#print axioms three
#print axioms noEdge
#print axioms forced
#print axioms cannotReturn
#print axioms rotSelf
#print axioms rotStep
#print axioms rotWalk
#print axioms cons
#print axioms nextLive
#print axioms liveArc
#print axioms vanish
#print axioms onlyEdge
#print axioms residual
#print axioms effectStar
#print axioms test_iff
#print axioms localWord
#print axioms testP
#print axioms path
#print axioms pieces
#print axioms trapKer
#print axioms visibility
#print axioms central
#print axioms ct
#print axioms arcOrth
#print axioms wordComm
#print axioms clockPiece
#print axioms flipPiece
#print axioms totalKeep
#print axioms Qcomm
#print axioms absorb
#print axioms flip
#print axioms confinementClock
#print axioms same
#print axioms diff
#print axioms sideAt
#print axioms sideLoc
#print axioms pinchEq
#print axioms twirl
#print axioms both
#print axioms available
#print axioms localVisibility
#print axioms maximal
#print axioms clockProjections
#print axioms joint
#print axioms centerOK
#print axioms outerOK
#print axioms doubleSafe
#print axioms shortArc
#print axioms centerF
#print axioms short
#print axioms zeroInner
#print axioms shortClock
#print axioms twoDeviceRepair
end Device
end ConfinementClock
