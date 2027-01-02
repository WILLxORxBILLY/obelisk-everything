import Obelisk.Recovery
import Mathlib.Analysis.InnerProductSpace.Spectrum
import Mathlib.Analysis.Matrix.Order
import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Analysis.Normed.Ring.Units

/- ../../../lean-clock/ConfinementClock.lean -/
section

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

end Device
end ConfinementClock
end
end

/- ../../ClockReduction.lean -/
section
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

end Lower

end
end

/- ../Horizon.lean -/
section
noncomputable section
open Module LinearMap Submodule
open scoped InnerProductSpace
namespace Sharp
abbrev Op (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H] := Module.End ℂ H
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
variable {κ : Type} [Fintype κ]
-- Scalar data of the divided difference of the squarefree spectral polynomial.
structure FilterData (κ : Type) [Fintype κ] (n : ℕ) where
  val : κ → ℂ
  b : ℕ → κ → ℂ
  c : ℕ → ℂ
  start : ∀ k, b 0 k = 1
  recur : ∀ i k, b (i+1) k = b i k * val k + c i
  off : ∀ k l, k ≠ l → ∑ i ∈ Finset.range (n+1), val k ^ (n-i) * b i l = 0
  diag : ∀ k, ∑ i ∈ Finset.range (n+1), val k ^ (n-i) * b i k ≠ 0
variable {n : ℕ}
structure Frame (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    (D : FilterData κ n) where
  U : Op H
  E : κ → Op H
  iso : ∀ x y, ⟪U x,U y⟫_ℂ = ⟪x,y⟫_ℂ
  sum : ∀ x, ∑ k, E k x = x
  par : ∀ x y, ⟪x,y⟫_ℂ = ∑ k, ⟪E k x,E k y⟫_ℂ
  left : ∀ k x, E k (U x) = D.val k • E k x
  right : ∀ k x, U (E k x) = D.val k • E k x
variable {D : FilterData κ n} (F : Frame H D)

def v (x : H) (i : ℕ) := ∑ k, D.b i k • F.E k x
lemma initial (x) : v F x 0 = x := by simp [v,D.start,F.sum]
lemma next (x i) : v F x (i+1) = F.U (v F x i) + D.c i • x := by
  simp [v,D.recur,map_sum,map_smul,F.right,add_smul,mul_smul,Finset.sum_add_distrib,
    ← Finset.smul_sum,F.sum]
lemma leftPow (k x m) : F.E k ((F.U^m) x) = D.val k ^ m • F.E k x := by
  induction m with
  | zero => simp
  | succ m ih => rw [pow_succ',mul_apply_eq_comp,F.left,ih,← mul_smul,← pow_succ']
lemma isop (m : ℕ) (x y) : ⟪(F.U^m) x,(F.U^m) y⟫_ℂ = ⟪x,y⟫_ℂ := by
  induction m with
  | zero => simp
  | succ m ih => rw [pow_succ',mul_apply_eq_comp,mul_apply_eq_comp,F.iso,ih]

def Mixed (P Q : Op H) (x : H) (gap : ℕ) :=
  ∀ a t : ℕ, gap ≤ t → a + t ≤ n → Q ((F.U^t) (P ((F.U^a) x))) = 0
lemma extend {P Q x gap} (h : Mixed F P Q x gap) (j a t : ℕ) (u : gap ≤ t)
    (w : j+a+t ≤ n) : Q ((F.U^t) (P ((F.U^a) (v F x j)))) = 0 := by
  induction j generalizing a with
  | zero => rw [initial]; exact h a t u (by omega)
  | succ j ih =>
    rw [next,map_add,map_smul,← mul_apply_eq_comp (F.U^a) F.U,← pow_succ,map_add,map_add,map_add,
      ih (a+1) (by omega),zero_add,map_smul,map_smul,map_smul,h a t u (by omega),smul_zero]

def wave (P : Op H) (x : H) := ∑ i ∈ Finset.range (n+1), (F.U^(n-i)) (P (v F x i))
variable [FiniteDimensional ℂ H]
lemma half {P Q x gap} (hq : star Q = Q) (h : Mixed F P Q x gap)
    (i j : ℕ) (ij : j+gap ≤ i) (b : i ≤ n) :
    ⟪(F.U^(n-i)) (Q (v F x i)),(F.U^(n-j)) (P (v F x j))⟫_ℂ = 0 := by
  have e := extend F h j 0 (i-j) (by omega) (by omega)
  rw [pow_zero,one_apply_eq_self] at e
  have q : adjoint Q = Q := (star_eq_adjoint _).symm.trans hq
  rw [show n-j = (n-i)+(i-j) by omega,pow_add,mul_apply_eq_comp,isop,
    ← adjoint_inner_right,q]
  simp [e]
lemma perp {P Q x} (hp : star P = P) (hq : star Q = Q)
    (a : Mixed F P Q x 0) (b : Mixed F Q P x 1) :
    ⟪wave F Q x,wave F P x⟫_ℂ = 0 := by
  rw [wave,wave,sum_inner]
  apply Finset.sum_eq_zero
  intro i hi
  rw [inner_sum]
  apply Finset.sum_eq_zero
  intro j hj
  rw [Finset.mem_range] at hi hj
  by_cases e : j ≤ i
  · exact half F hq a i j (by omega) (by omega)
  rw [← inner_conj_symm,half F hp b j i (by omega) (by omega),map_zero]

def weight (D : FilterData κ n) (k) := ∑ i ∈ Finset.range (n+1), D.val k ^ (n-i) * D.b i k
omit [FiniteDimensional ℂ H] in
lemma focus (P : Op H) (x k) :
    F.E k (wave F P x) = weight D k • F.E k (P (F.E k x)) := by
  simp only [wave,v,map_sum,leftPow,map_smul,mul_comm (D.b _ _) (D.val _ ^ _),smul_smul]
  rw [Finset.sum_comm,Finset.sum_eq_single k]
  · rw [weight,Finset.sum_smul]
  · intro l _ ne
    rw [← Finset.sum_smul,D.off k l (Ne.symm ne),zero_smul]
  · simp

structure Gate (F : Frame H D) where
  A : Op H
  herm : star A = A
  level : κ → ℝ
  pos : ∀ k, 0 ≤ level k
  compress : ∀ k x, F.E k (A (F.E k x)) = (level k : ℂ) • F.E k x
  dark : ∀ k, level k = 0 → ∀ x, A (F.E k x) = 0

def mode (x : H) (k : κ) := weight D k • F.E k x
lemma resolve (P : Gate F) (x : H) (k) :
    F.E k (wave F P.A x) = (P.level k : ℂ) • mode F x k := by
  rw [focus,P.compress,mode,smul_comm]
theorem separate (P Q : Gate F) {x}
    (a : Mixed F P.A Q.A x 0) (b : Mixed F Q.A P.A x 1) (k : κ) :
    P.A (F.E k x) = 0 ∨ Q.A (F.E k x) = 0 := by
  have z := perp F P.herm Q.herm a b
  rw [F.par] at z
  have u : ∑ j, Q.level j * (P.level j * ‖mode F x j‖ ^ 2) = 0 := by
    apply Complex.ofReal_injective
    simp only [Complex.ofReal_sum, Complex.ofReal_mul, Complex.ofReal_pow,Complex.ofReal_zero]
    simp only [resolve,inner_smul_left,inner_smul_right,Complex.conj_ofReal,
      inner_self_eq_norm_sq_to_K,mul_left_comm] at z ⊢
    exact z
  have t := (Finset.sum_eq_zero_iff_of_nonneg
    (fun j _ => mul_nonneg (Q.pos j) (mul_nonneg (P.pos j) (sq_nonneg ‖mode F x j‖)))).mp u k
    (Finset.mem_univ _)
  rcases mul_eq_zero.mp t with h|h
  · exact Or.inr (Q.dark k h x)
  rcases mul_eq_zero.mp h with h|h
  · exact Or.inl (P.dark k h x)
  have m : mode F x k = 0 := by simpa using h
  have y : F.E k x = 0 := (smul_eq_zero.mp m).resolve_left (D.diag k)
  simp [y]

theorem split (P Q : Gate F) {x}
    (a : Mixed F P.A Q.A x 0) (b : Mixed F Q.A P.A x 1) :
    ∃ y z : H, x = y + z ∧ (∀ j : ℕ, P.A ((F.U ^ j) y) = 0) ∧
      (∀ j : ℕ, Q.A ((F.U ^ j) z) = 0) := by
  classical
  let y := fun k => if P.A (F.E k x) = 0 then F.E k x else 0
  let z := fun k => if P.A (F.E k x) = 0 then 0 else F.E k x
  have e (k j) : (F.U ^ j) (F.E k x) = D.val k ^ (j : ℕ) • F.E k x := by
    induction j with
    | zero => simp
    | succ j ih => rw [pow_succ',mul_apply_eq_comp,ih,map_smul,F.right,← mul_smul,pow_succ]
  refine ⟨∑ k, y k, ∑ k, z k, ?_, ?_, ?_⟩
  · rw [← Finset.sum_add_distrib]
    exact (F.sum x).symm.trans (Finset.sum_congr rfl fun k _ => by
      by_cases h : P.A (F.E k x) = 0 <;> simp [y,z,h])
  · intro j
    rw [map_sum,map_sum]
    exact Finset.sum_eq_zero fun k _ => by
      by_cases h : P.A (F.E k x) = 0 <;> simp [y,h,e]
  · intro j
    rw [map_sum,map_sum]
    apply Finset.sum_eq_zero
    intro k _
    by_cases h : P.A (F.E k x) = 0
    · simp [z,h]
    simp [z,h,e,(separate F P Q a b k).resolve_left h]

end Sharp
namespace Sharp
open Module LinearMap Submodule
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
variable {ι : Type}
def prod (T : ι → Op H) : List ι → Op H
| [] => 1
| a::w => prod T w * T a
def hit (p : ι → Prop) (w : List ι) := ∃ a ∈ w, p a

def avoid (T : ι → Op H) (p : ι → Prop) : ℕ → Submodule ℂ H
| 0 => ⊤
| n+1 => (⨅ a, ⨅ (_ : p a), ker (T a)) ⊓ ⨅ a, (avoid T p n).comap (T a)

variable (T : ι → Op H) (p : ι → Prop)
lemma step {n x} : x ∈ avoid T p (n+1) ↔
    (∀ a, p a → T a x = 0) ∧ ∀ a, T a x ∈ avoid T p n := by simp [avoid]

lemma finite {n x} : x ∈ avoid T p n ↔
    ∀ w, List.length w ≤ n → hit p w → prod T w x = 0 := by
  induction n generalizing x with
  | zero => simp [avoid,hit]
  | succ n ih =>
    rw [step]
    constructor
    · rintro ⟨a,b⟩ w h ⟨i,hi,r⟩
      cases w with
      | nil => simp at hi
      | cons j w =>
        change prod T w (T j x) = 0
        rcases List.mem_cons.mp hi with e|e
        · subst i; rw [a j r,map_zero]
        exact (ih.mp (b j)) w (Nat.le_of_succ_le_succ h) ⟨i,e,r⟩
    · intro h
      constructor
      · exact fun a ha => h [a] (by simp) ⟨a,by simp,ha⟩
      intro a
      apply ih.mpr
      rintro w hw ⟨i,hi,r⟩
      exact h (a::w) (Nat.succ_le_succ hw) ⟨i,List.mem_cons_of_mem _ hi,r⟩

lemma down (n) : avoid T p (n+1) ≤ avoid T p n :=
  fun _ h => (finite T p).mpr fun w e => (finite T p).mp h w (e.trans (Nat.le_succ n))

variable [FiniteDimensional ℂ H]
lemma stable (r) (d : finrank ℂ H ≤ r) : avoid T p r ≤ avoid T p (r+1) := by
  have drop (n) (h : ¬ avoid T p n ≤ avoid T p (n+1)) :
      finrank ℂ (avoid T p n) + n ≤ r := by
    induction n with
    | zero => rw [Nat.add_zero]; exact (Submodule.finrank_le _).trans d
    | succ n ih =>
      have g : ¬ avoid T p n ≤ avoid T p (n+1) := by
        intro z
        apply h
        intro x hx
        obtain ⟨u,v⟩ := (step T p).mp hx
        exact (step T p).mpr ⟨u,fun a => z (v a)⟩
      have := Submodule.finrank_lt_finrank_of_lt (lt_of_le_not_ge (down T p n) g)
      specialize ih g
      omega
  by_contra e
  have := drop r e
  have z : finrank ℂ (avoid T p r) = 0 := by omega
  exact e ((Submodule.finrank_eq_zero.mp z).le.trans bot_le)

theorem forever {r x} (d : finrank ℂ H ≤ r) (h : x ∈ avoid T p r) :
    ∀ w, hit p w → prod T w x = 0 := by
  intro w
  induction w generalizing x with
  | nil => simp [hit]
  | cons a w ih =>
    obtain ⟨u,v⟩ := (step T p).mp (stable T p r d h)
    rintro ⟨j,m,k⟩
    change prod T w (T a x) = 0
    rcases List.mem_cons.mp m with f|f
    · subst j; rw [u a k,map_zero]
    exact ih (v a) ⟨j,f,k⟩

variable {κ : Type} [Fintype κ] {n : ℕ} {D : FilterData κ n}
variable (q : ι → Prop) (F : Frame H D) (P Q : Gate F)

omit [FiniteDimensional ℂ H] in
lemma blanks (o : ι) (e : T o = F.U) (j : ℕ) (w) (x : H) :
    prod T (List.replicate j o ++ w) x = prod T w ((F.U^j) x) := by
  induction j generalizing x with
  | zero => simp
  | succ j ih =>
    rw [List.replicate_succ,List.cons_append,prod,mul_apply_eq_comp,e,ih,pow_succ,mul_apply_eq_comp]

lemma ordered {x r} (dim : n+1 ≤ r) (o u v : ι)
    (eo : T o = F.U) (eu : T u = F.U * P.A) (ev : T v = F.U * Q.A)
    (pu : p u) (qv : q v)
    (tests : ∀ w, List.length w ≤ r → hit p w → hit q w → prod T w x = 0) :
    Mixed F P.A Q.A x 1 := by
  intro a t l h
  cases t with
  | zero => omega
  | succ t =>
    let w := List.replicate a o ++ u :: (List.replicate t o ++ [v])
    have m : prod T w x = 0 :=
      tests w (by simp [w]; omega) ⟨u,by simp [w],pu⟩ ⟨v,by simp [w],qv⟩
    unfold w at m
    rw [blanks T F o eo,prod,mul_apply_eq_comp,eu,mul_apply_eq_comp,
      blanks T F o eo,prod,mul_apply_eq_comp,prod,one_apply_eq_self,ev,mul_apply_eq_comp,
      ← mul_apply_eq_comp (F.U^t) F.U,← pow_succ] at m
    have j : Function.Injective F.U := by
      intro b c g
      apply sub_eq_zero.mp
      apply (inner_self_eq_zero (𝕜 := ℂ)).mp
      rw [← F.iso,map_sub,g,sub_self]
      simp
    exact j (m.trans (map_zero F.U).symm)

theorem bondSeparation {x r} (d : finrank ℂ H ≤ r) (dim : n+1 ≤ r)
    (o u v w : ι) (eo : T o = F.U) (eu : T u = F.U * P.A) (ev : T v = F.U * Q.A)
    (ew : T w = F.U * (Q.A * P.A)) (pu : p u) (qv : q v) (pw : p w) (qw : q w)
    (base : ∀ a, ¬ p a → ¬ q a → T a = F.U)
    (killA : ∀ a, p a → ∀ y, P.A y = 0 → T a y = 0)
    (killB : ∀ a, q a → ¬ p a → ∀ y, Q.A y = 0 → T a y = 0)
    (tests : ∀ l, List.length l ≤ r → hit p l → hit q l → prod T l x = 0) :
    ∃ y z : H, x = y+z ∧ (∀ l, hit p l → prod T l y = 0) ∧
      (∀ l, hit q l → prod T l z = 0) := by
  have pq : Mixed F P.A Q.A x 0 := by
    intro a t _ ht
    by_cases e : t = 0
    · subst t
      let l := List.replicate a o ++ [w]
      have h := tests l (by simp [l]; omega) ⟨w,by simp [l],pw⟩ ⟨w,by simp [l],qw⟩
      unfold l at h
      rw [blanks T F o eo,prod,mul_apply_eq_comp,prod,one_apply_eq_self,ew,mul_apply_eq_comp,
        mul_apply_eq_comp] at h
      rw [pow_zero,one_apply_eq_self]
      apply (inner_self_eq_zero (𝕜 := ℂ)).mp
      rw [← F.iso,h]
      simp
    exact ordered T p q F P Q dim o u v eo eu ev pu qv tests a t (by omega) ht
  have qp := ordered T q p F Q P dim o v u eo ev eu qv pu (x := x)
    (fun l h f g => tests l h g f)
  obtain ⟨y,z,e,hy,hz⟩ := Sharp.split F P Q pq qp
  subst x
  have sep (l : List ι) (h : hit p l ∨ hit q l) :
      (hit p l ∧ prod T l y = 0) ∨ (hit q l ∧ prod T l z = 0) := by
    suffices g : ∀ j : ℕ, (hit p l ∧ prod T l ((F.U^j) y) = 0) ∨
        (hit q l ∧ prod T l ((F.U^j) z) = 0) by simpa using g 0
    induction l with
    | nil => simp [hit] at h
    | cons a l ih =>
      intro j
      rw [prod,mul_apply_eq_comp,mul_apply_eq_comp]
      by_cases ha : p a
      · exact Or.inl ⟨⟨a,by simp,ha⟩,by rw [killA a ha _ (hy j),map_zero]⟩
      by_cases hb : q a
      · exact Or.inr ⟨⟨a,by simp,hb⟩,by rw [killB a hb ha _ (hz j),map_zero]⟩
      rw [base a ha hb,← mul_apply_eq_comp F.U (F.U^j),← mul_apply_eq_comp F.U (F.U^j),← pow_succ']
      simp [hit,ha,hb] at h ⊢
      simpa [hit] using ih h (j+1)
  refine ⟨y,z,rfl,forever T p d ((finite T p).mpr ?_),forever T q d ((finite T q).mpr ?_)⟩
  · intro l h hp
    rcases sep l (.inl hp) with u1|⟨hq,g⟩
    · exact u1.2
    simpa [g] using tests l h hp hq
  · intro l h hq
    rcases sep l (.inr hq) with ⟨hp,g⟩|u1
    · simpa [g] using tests l h hp hq
    exact u1.2
end Sharp

-- At a shortest successful path, a suffix at position j kills every
-- earlier arrival. These separating suffixes certify the return budget.
namespace ReturnBudget
open Module
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
  [FiniteDimensional ℂ H]

theorem visits {s : ℕ} (entry : Fin s → H) (suffix : Fin s → Sharp.Op H)
    (live : ∀ i, suffix i (entry i) ≠ 0)
    (splice : ∀ i j, j < i → suffix i (entry j) = 0) :
    s ≤ finrank ℂ H := by
  classical
  have h : LinearIndependent ℂ entry := by
    rw [Fintype.linearIndependent_iff]
    intro c e i
    by_contra ni
    let W := Finset.univ.filter fun j => c j ≠ 0
    have ne : W.Nonempty := ⟨i,by simp [W,ni]⟩
    let k := W.max' ne
    have nk : c k ≠ 0 := (Finset.mem_filter.mp (W.max'_mem ne)).2
    have a := congrArg (suffix k) e
    rw [map_sum,map_zero,Finset.sum_eq_single k] at a
    · rw [map_smul] at a
      exact (live k) ((smul_eq_zero.mp a).resolve_left nk)
    · intro j _ nj
      by_cases z : c j = 0
      · rw [z,zero_smul,map_zero]
      have l : j ≤ k := Finset.le_max' W j (by simp [W,z])
      rw [map_smul,splice _ _ (lt_of_le_of_ne l nj),smul_zero]
    · simp
  simpa using h.fintype_card_le_finrank

theorem ticks {r d s : ℕ} (entry : Fin s → H) (suffix : Fin s → Sharp.Op H)
    (live : ∀ i, suffix i (entry i) ≠ 0)
    (splice : ∀ i j, j < i → suffix i (entry j) = 0)
    (capacity : r + finrank ℂ H ≤ d) : 1 + 2*r + 2*s ≤ 2*d+1 := by
  have := visits entry suffix live splice
  omega
end ReturnBudget
namespace Small
abbrev Site := Fin 6
abbrev Slot := Fin 12
def label : Bool → Slot → Site
| false => ![0,1,2,1,0,5,4,3,2,3,4,5]
| true => ![0,1,2,1,0,5,4,3,2,3,4,5]
def tick : Bool → Slot → Slot
| false => ![1,2,3,0,5,6,7,8,9,10,11,4]
| true => fun i => i+1
def orbit (b) (i) (t : ℕ) := label b ((tick b)^[t] i)
def trapped (b : Bool) := ∃ c : Site, ∀ j : Fin 12,
  let v := orbit b 0 j.val
  v = c ∨ v = c+1 ∨ v = c+5
instance (b) : Decidable (trapped b) := by unfold trapped; infer_instance
theorem geometry : ∀ b i, label b (tick b i) = label b i+1 ∨ label b (tick b i) = label b i+5 :=
  by decide +kernel
theorem reversible : ∀ b i j, tick b i = tick b j → i = j := by decide +kernel
theorem capacity : ∀ b v, ((List.finRange 12).filter (fun i => label b i == v)).length = 2 :=
  by decide +kernel
theorem fair : ∀ b i, ∀ c : Site, ∃ t : Fin 7, orbit b i t.val ≠ c ∧ orbit b i t.val ≠ c+1 :=
  by decide +kernel
theorem outcome : trapped false ∧ ¬ trapped true := by decide +kernel
theorem repeats : (tick false)^[4] 0 = 0 := by decide +kernel
def move (b : Bool) (n : ℕ) : Bool :=
  decide ((orbit b 0 n).val/2 = (orbit b 0 (n+1)).val/2)
def obs (n : ℕ) (b : Bool) := (List.range n).map (move b)
theorem delay : obs 4 false = obs 4 true ∧ obs 5 false ≠ obs 5 true := by decide +kernel
theorem minimum {B : Type} (r : Bool → B) :
    (∃ decode : {y // ∃ x, (obs 4 x,r x) = y} → Bool,
      ∀ x, decode ⟨(obs 4 x,r x),x,rfl⟩ = x) ↔ r false ≠ r true := by
  rw [Obelisk.recovery_iff_constant_on_fibres (fun x => (obs 4 x,r x)) (fun x => x)]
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
theorem attained : move false 4 ≠ move true 4 := by decide +kernel

end Small
end
end

/- ../closure/Scalar.lean -/
section
noncomputable section
open Polynomial
namespace TP
variable {κ : Type} [Fintype κ] [DecidableEq κ] {n : ℕ}
def rest (v : κ → ℂ) (k : κ) := ∏ j ∈ Finset.univ.erase k, (X - C (v j))
lemma restMul (v : κ → ℂ) (k : κ) :
    rest v k * (X - C (v k)) = ∏ j, (X - C (v j)) :=
  Finset.prod_erase_mul _ _ (Finset.mem_univ k)
lemma restEval (v : κ → ℂ) (size : Fintype.card κ = n+1) (k l) :
    (∑ i ∈ Finset.range (n+1), v k ^ (n-i) * (rest v l).coeff (n-i)) =
    (rest v l).eval (v k) := by
  have e : (rest v l).natDegree = n := by
    unfold rest
    rw [natDegree_prod_of_monic _ _ (fun i _ => monic_X_sub_C _)]
    simp [Finset.card_erase_of_mem,size]
  rw [eval_eq_sum_range,e,← Finset.sum_range_reflect]
  apply Finset.sum_congr rfl
  intro i hi
  rw [Finset.mem_range] at hi
  rw [show n+1-1-i = n-i by omega,show n-(n-i) = i by omega,mul_comm]
def coeffs (n : ℕ) (v : κ → ℂ) (i : ℕ) := (∏ j, (X - C (v j))).coeff (n-i)
def syn (n : ℕ) (v : κ → ℂ) : ℕ → κ → ℂ
| 0,_ => 1
| i+1,k => syn n v i k * v k + coeffs n v i
lemma syn_eq (v : κ → ℂ) (size : Fintype.card κ = n+1) (k i) (h : i ≤ n) :
    syn n v i k = (rest v k).coeff (n-i) := by
  induction i with
  | zero =>
    have e : (rest v k).natDegree = n := by
      unfold rest
      rw [natDegree_prod_of_monic _ _ (fun i _ => monic_X_sub_C _)]
      simp [Finset.card_erase_of_mem,size]
    have m : (rest v k).Monic := monic_prod_X_sub_C v _
    rw [syn,Nat.sub_zero,← e,m.coeff_natDegree]
  | succ i ih =>
    rw [syn,ih (by omega),coeffs,← restMul v k,
        show n-i = (n-(i+1))+1 by omega,coeff_mul_X_sub_C]
    ring
def data (v : κ → ℂ) (size : Fintype.card κ = n+1) (inj : Function.Injective v) :
    Sharp.FilterData κ n where
  val := v
  b := syn n v
  c := coeffs n v
  start _ := rfl
  recur _ _ := rfl
  off k l h := by
    apply Eq.trans _ (show (rest v l).eval (v k) = 0 by
      rw [rest,eval_prod]
      exact Finset.prod_eq_zero (Finset.mem_erase.mpr ⟨h,Finset.mem_univ _⟩) (by simp))
    rw [← restEval v size]
    apply Finset.sum_congr rfl
    intro i hi
    rw [syn_eq v size _ _ (Nat.le_of_lt_succ (Finset.mem_range.mp hi))]
  diag k := by
    have e : (rest v k).eval (v k) ≠ 0 := by
      rw [rest,eval_prod]
      apply Finset.prod_ne_zero_iff.mpr
      intro j h
      simp [sub_ne_zero.mpr (show v k ≠ v j from fun t => (Finset.mem_erase.mp h).1 (inj t).symm)]
    rw [← restEval v size] at e
    convert e using 1
    apply Finset.sum_congr rfl
    intro i hi
    rw [syn_eq v size _ _ (Nat.le_of_lt_succ (Finset.mem_range.mp hi))]
end TP
end
end

/- ../closure/Spectrum.lean -/
section
noncomputable section
open Module Module.End LinearMap Submodule ConfinementClock
open scoped InnerProductSpace
namespace TP
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
structure Uni (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H] where
  A : Op H
  iso : ∀ x y, ⟪A x,A y⟫_ℂ = ⟪x,y⟫_ℂ
namespace Uni
variable (u : Uni H)
omit [FiniteDimensional ℂ H] in
lemma inj : Function.Injective u.A := by
  intro x y h
  apply sub_eq_zero.mp
  apply (inner_self_eq_zero (𝕜 := ℂ)).mp
  rw [← u.iso,map_sub,h,sub_self]; simp
abbrev Roots := {z : ℂ // u.A.HasEigenvalue z}
instance : Fintype u.Roots := (Module.End.finite_hasEigenvalue u.A).fintype
def slot (k : u.Roots) := u.A.eigenspace k.val
def E (k : u.Roots) := proj (u.slot k)
omit [FiniteDimensional ℂ H] in
lemma ev {k : u.Roots} {x : H} (h : x ∈ u.slot k) : u.A x = k.val • x :=
  mem_eigenspace_iff.mp h
lemma right (k : u.Roots) (x) : u.A (u.E k x) = k.val • u.E k x := u.ev (pmem _ _)
omit [FiniteDimensional ℂ H] in
lemma keeps (k) : Keeps u.A (u.slot k) := by
  intro x h
  rw [u.ev h]
  exact smul_mem _ _ h
lemma perp (k) : Keeps u.A (u.slot k)ᗮ := by
  intro x h
  apply (Submodule.mem_orthogonal _ _).mpr
  intro y hy
  obtain ⟨z,hz,rfl⟩ := ontoKeep (u.keeps k) u.inj y hy
  rw [u.iso]
  exact (Submodule.mem_orthogonal _ _).mp h z hz
lemma left (k : u.Roots) (x) : u.E k (u.A x) = k.val • u.E k x := by
  rw [← u.right]
  apply uniqueP _ (u.keeps k _ (pmem _ x))
  rw [← map_sub]
  exact u.perp k _ (psub _ _)
lemma vanish (x : H) (h : ∀ k, u.E k x = 0) : x = 0 := by
  let S : Space H := ⨅ k, ker (u.E k)
  have t : ∀ y, y ∈ S ↔ ∀ k, u.E k y = 0 := by simp [S]
  have a : Keeps u.A S := by
    intro y hy
    apply (t _).mpr
    intro k
    rw [u.left,(t _).mp hy k,smul_zero]
  by_contra e
  let : Nontrivial S := ⟨⟨⟨x,(t _).mpr h⟩,0,fun q => e (congrArg Subtype.val q)⟩⟩
  obtain ⟨z,p⟩ := Module.End.exists_eigenvalue (u.A.restrict a)
  obtain ⟨w,f⟩ := p.exists_hasEigenvector
  have j : u.A w = z • (w:H) := congrArg Subtype.val f.apply_eq_smul
  have ne : (w:H) ≠ 0 := fun q => f.2 (Subtype.ext q)
  have r : u.A.HasEigenvalue z := hasEigenvalue_iff.mpr fun q => ne (show (w:H) ∈ (⊥ : Space H)
    from q ▸ (mem_eigenspace_iff.mpr j : (w:H) ∈ u.A.eigenspace z))
  exact ne ((pfix (show (w:H) ∈ u.slot ⟨z,r⟩ from mem_eigenspace_iff.mpr j)).symm.trans
    ((t _).mp w.property ⟨z,r⟩))
lemma sum (x : H) : ∑ k, u.E k x = x := by
  apply sub_eq_zero.mp
  apply u.vanish
  intro k
  rw [map_sub,map_sum,Finset.sum_eq_single k]
  · rw [show u.E k (u.E k x) = u.E k x from pfix (pmem _ _),sub_self]
  · intro j _ ne
    have e := u.left k (u.E j x)
    rw [u.right,map_smul,← sub_eq_zero,← sub_smul] at e
    exact (smul_eq_zero.mp e).resolve_left (sub_ne_zero.mpr (fun q => ne (Subtype.ext q)))
  · simp
lemma par (x y : H) : ⟪x,y⟫_ℂ = ∑ k, ⟪u.E k x,u.E k y⟫_ℂ := by
  conv => lhs; lhs; rw [← u.sum x]
  rw [sum_inner]
  apply Finset.sum_congr rfl
  intro k _
  have a := ((u.slot k).mem_orthogonal _).mp (psub _ y) _ (pmem _ x)
  rwa [inner_sub_right,sub_eq_zero] at a
lemma bound : Fintype.card u.Roots ≤ finrank ℂ H := by
  choose xs h using fun k : u.Roots => k.property.exists_hasEigenvector
  let : Fintype ↑{z | u.A.HasEigenvalue z} := inferInstanceAs (Fintype u.Roots)
  exact (u.A.eigenvectors_linearIndependent {z | u.A.HasEigenvalue z} xs h).fintype_card_le_finrank
def frame {n : ℕ} (h : Fintype.card u.Roots = n+1) :
    Sharp.Frame H (data (fun k : u.Roots => k.val) h Subtype.val_injective) :=
  ⟨u.A,u.E,u.iso,u.sum,u.par,u.left,u.right⟩
end Uni
end TP
end
end

/- ../closure/Tangent.lean -/
section
open Module LinearMap Submodule Filter Topology ConfinementClock
open scoped InnerProductSpace
noncomputable section
namespace TP
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
abbrev CL (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H] := H →L[ℂ] H
def br (u : Op H) : Op H →ₗ[ℂ] CL H :=
  LinearMap.toContinuousLinearMap.toLinearMap.comp (
  { toFun := fun f => u * f - f * u
    map_add' := by intros; simp only [mul_add,add_mul]; abel
    map_smul' := by intros; simp [smul_sub] } : Op H →ₗ[ℂ] Op H)
lemma rankLimit {V W : Type} [AddCommGroup V] [Module ℂ V] [NormedAddCommGroup W]
    [NormedSpace ℂ W] [FiniteDimensional ℂ V] (f : V →ₗ[ℂ] W)
    (g : ℕ → V →ₗ[ℂ] W) (h : ∀ n, finrank ℂ (range (g n)) ≤ finrank ℂ (range f))
    (t : ∀ v, Tendsto (fun n => g n v) atTop (𝓝 (f v)))
    {y : W} (s : ℕ → W) (e : ∀ n, s n ∈ range (g n)) (l : Tendsto s atTop (𝓝 y)) :
    y ∈ range f := by
  by_contra bad
  let b := finBasis ℂ (range f)
  choose a ha using fun i => (b i).property
  have hi := b.linearIndependent.map' (range f).subtype (ker_eq_bot.mpr (injective_subtype _))
  have hy : y ∉ span ℂ (Set.range ((range f).subtype ∘ b)) := by
    exact fun w => bad (span_le.mpr (by rintro _ ⟨i,rfl⟩; exact (b i).property) w)
  let w := fun n (o : Option (Fin (finrank ℂ (range f)))) => o.casesOn' (s n) (fun i => g n (a i))
  have lt : Tendsto w atTop (𝓝 (fun o => o.casesOn' y ((range f).subtype ∘ b))) := by
    apply tendsto_pi_nhds.mpr
    rintro (_|i)
    · exact l
    · change Tendsto (fun n => g n (a i)) atTop (𝓝 ((b i) : W))
      rw [← ha i]
      exact t _
  obtain ⟨n,hn⟩ := (lt.eventually (isOpen_setOfPred_linearIndependent.eventually_mem
    (hi.option hy))).exists
  have hw : ∀ i, w n i ∈ range (g n) := by
    rintro (_|i)
    · exact e n
    · exact mem_range_self _ _
  let z := fun i => (⟨w n i,hw i⟩ : range (g n))
  have hz : LinearIndependent ℂ z := LinearIndependent.of_comp (range (g n)).subtype hn
  have q := hz.fintype_card_le_finrank.trans (h n)
  simp at q
theorem tangent (u p : Op H) (a : ℕ → Op H) (c : ℕ → ℂ)
    (maximal : ∀ n, finrank ℂ (range (br (a n))) ≤ finrank ℂ (range (br u)))
    (t : ∀ v, Tendsto (fun n => br (a n) v) atTop (𝓝 (br u v)))
    (l : ∀ v, Tendsto (fun n => c n • (br (a n) v - br u v)) atTop (𝓝 (br (u*p) v)))
    (v : Op H) (comm : u*v = v*u) : ∃ w : Op H, u*w-w*u = (u*p)*v-v*(u*p) := by
  have h : br u v = 0 := by
    change LinearMap.toContinuousLinearMap (u*v-v*u) = 0
    rw [comm,sub_self,map_zero]
  obtain ⟨w,hw⟩ := rankLimit (br u) (fun n => br (a n)) maximal t _ (by
    intro n
    rw [h,sub_zero]
    exact smul_mem _ _ (mem_range_self _ _)) (l v)
  exact ⟨w,LinearMap.toContinuousLinearMap.injective hw⟩
end TP
end
end

/- ../closure/Ports.lean -/
section
open Module LinearMap Submodule Filter Topology ConfinementClock
open scoped InnerProductSpace
noncomputable section
namespace TP.Uni
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
def Smooth (u : Uni H) (p : Op H) := ∀ v : Op H, u.A*v = v*u.A →
  ∃ w : Op H, u.A*w-w*u.A = (u.A*p)*v-v*(u.A*p)
lemma scalar (u : Uni H) (p : Op H) (h : u.Smooth p) (k : u.Roots) :
    ∃ c : ℂ, ∀ x, u.E k (p (u.E k x)) = c • u.E k x := by
  obtain ⟨y,hy⟩ := k.property.exists_hasEigenvector
  have fy : u.E k y = y := pfix hy.1
  have dy : ⟪y,y⟫_ℂ ≠ 0 := fun e => hy.2 (inner_self_eq_zero.mp e)
  have nz : k.val ≠ 0 := by
    intro e
    apply hy.2
    apply u.inj
    rw [hy.apply_eq_smul,e,zero_smul,map_zero]
  let g : H →ₗ[ℂ] ℂ := ((innerₛₗ ℂ y).comp (u.E k))
  have gy : g y = ⟪y,y⟫_ℂ := by change ⟪y,u.E k y⟫_ℂ = _; rw [fy]
  refine ⟨g (p y) / ⟪y,y⟫_ℂ,fun x => ?_⟩
  let v := g.smulRight (u.E k x)
  have hv (z) : v z = g z • u.E k x := rfl
  have gg (z) : g (u.A z) = k.val * g z := by
      change ⟪y,u.E k (u.A z)⟫_ℂ = k.val * ⟪y,u.E k z⟫_ℂ
      rw [u.left,inner_smul_right]
  have comm : u.A * v = v * u.A := by
    apply LinearMap.ext
    intro z
    rw [mul_apply_eq_comp,mul_apply_eq_comp,hv,hv,gg,map_smul,u.right,mul_smul,smul_comm]
  obtain ⟨w,hw⟩ := h v comm
  have a := congrArg (fun f : Op H => u.E k (f y)) hw
  change u.E k (u.A (w y) - w (u.A y)) =
    u.E k (u.A (p (v y)) - v (u.A (p y))) at a
  rw [map_sub,map_sub,u.left,hy.apply_eq_smul,map_smul,map_smul,sub_self,
    hv y,gy,map_smul,map_smul,map_smul,u.left,hv,gg,map_smul,
    show u.E k (u.E k x) = u.E k x from pfix (pmem _ _),mul_smul,
    eq_comm,sub_eq_zero,smul_comm ⟪y,y⟫_ℂ k.val] at a
  apply smul_right_injective H dy
  dsimp only
  rw [smul_smul,mul_div_cancel₀ _ dy]
  exact smul_right_injective H nz a
end TP.Uni
open ConfinementClock.Device
theorem rankOneVisibility {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [FiniteDimensional ℂ H] (M : Device H 1) :
    ker (M.effect (2*1+1) covered) = M.total := M.fourVisibility

open Module LinearMap Submodule Filter Topology ConfinementClock
open scoped InnerProductSpace
noncomputable section
namespace TP.Uni
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
structure Positive (p : Op H) : Prop where
  herm : star p = p
  energy : ∀ x, ∃ t : ℝ, 0 ≤ t ∧ ⟪x,p x⟫_ℂ = t ∧ (t = 0 → p x = 0)
lemma levels (u : Uni H) (p : Op H) (h : u.Smooth p) (pos : Positive p) (k : u.Roots) :
    ∃ c : ℝ, 0 ≤ c ∧ (∀ x, u.E k (p (u.E k x)) = (c:ℂ) • u.E k x) ∧
    (c = 0 → ∀ x, p (u.E k x) = 0) := by
  obtain ⟨a,ha⟩ := u.scalar p h k
  have e (x : H) : ⟪u.E k x,p (u.E k x)⟫_ℂ = a * (‖u.E k x‖:ℂ)^2 := by
    have j := ((u.slot k).mem_orthogonal _).mp (psub _ (p (u.E k x))) _ (pmem _ x)
    change ⟪u.E k x,p (u.E k x) - u.E k (p (u.E k x))⟫_ℂ = 0 at j
    rw [inner_sub_right,sub_eq_zero,ha,inner_smul_right,inner_self_eq_norm_sq_to_K] at j
    exact j
  obtain ⟨y,hy⟩ := k.property.exists_hasEigenvector
  have fy : u.E k y = y := pfix hy.1
  have ny : ‖y‖ ≠ 0 := norm_ne_zero_iff.mpr hy.2
  obtain ⟨t,ht,et,_⟩ := pos.energy y
  have ay := e y
  rw [fy,et] at ay
  have eq : ((t / ‖y‖^2 : ℝ) : ℂ) = a := by
    rw [Complex.ofReal_div,Complex.ofReal_pow,div_eq_iff (by exact pow_ne_zero _ (Complex.ofReal_ne_zero.mpr ny))]
    exact ay
  refine ⟨_,div_nonneg ht (sq_nonneg ‖y‖),by rw [eq]; exact ha,?_⟩
  intro z x
  rw [z,Complex.ofReal_zero] at eq
  obtain ⟨r,_,er,dr⟩ := pos.energy (u.E k x)
  apply dr
  rw [e,← eq,zero_mul] at er
  exact Complex.ofReal_injective (by rw [← er,Complex.ofReal_zero])
def gate (u : Uni H) {n : ℕ} (sz : Fintype.card u.Roots = n+1)
    (p : Op H) (h : u.Smooth p) (pos : Positive p) : Sharp.Gate (u.frame sz) :=
  ⟨p,pos.herm,fun k => (u.levels p h pos k).choose,
    fun k => (u.levels p h pos k).choose_spec.1,
    fun k => (u.levels p h pos k).choose_spec.2.1,
    fun k => (u.levels p h pos k).choose_spec.2.2⟩

open Sharp
theorem splitPorts {ι : Type} (T : ι → ConfinementClock.Op H) (p q : ι → Prop)
    (f : Uni H) (P Q : ConfinementClock.Op H) (hp : f.Smooth P) (hq : f.Smooth Q)
    (ap : Positive P) (aq : Positive Q) {x r} (d : finrank ℂ H ≤ r)
    (o u v w : ι) (eo : T o = f.A) (eu : T u = f.A * P) (ev : T v = f.A * Q)
    (ew : T w = f.A * (Q * P)) (pu : p u) (qv : q v) (pw : p w) (qw : q w)
    (base : ∀ a, ¬ p a → ¬ q a → T a = f.A)
    (killA : ∀ a, p a → ∀ y, P y = 0 → T a y = 0)
    (killB : ∀ a, q a → ¬ p a → ∀ y, Q y = 0 → T a y = 0)
    (tests : ∀ l, List.length l ≤ r → hit p l → hit q l → prod T l x = 0) :
    ∃ y z : H, x = y+z ∧ (∀ l, hit p l → prod T l y = 0) ∧
      (∀ l, hit q l → prod T l z = 0) := by
  by_cases h : x = 0
  · exact ⟨0,0,by simp [h],fun l _ => map_zero _,fun l _ => map_zero _⟩
  let : Nontrivial H := ⟨⟨x,0,h⟩⟩
  obtain ⟨z,hz⟩ := Module.End.exists_eigenvalue f.A
  have e : 0 < Fintype.card f.Roots := Fintype.card_pos_iff.mpr ⟨⟨z,hz⟩⟩
  let n := Fintype.card f.Roots - 1
  have sz : Fintype.card f.Roots = n+1 := by unfold n; omega
  exact Sharp.bondSeparation T p q (f.frame sz) (f.gate sz P hp ap) (f.gate sz Q hq aq)
    d (sz ▸ f.bound.trans d) o u v w eo eu ev ew pu qv pw qw base killA killB tests
lemma smooth_of_limits (u : Uni H) (p : ConfinementClock.Op H)
    (a : ℕ → ConfinementClock.Op H) (c : ℕ → ℂ)
    (maximal : ∀ n, finrank ℂ (range (br (a n))) ≤ finrank ℂ (range (br u.A)))
    (t : ∀ v, Tendsto (fun n => br (a n) v) atTop (𝓝 (br u.A v)))
    (l : ∀ v, Tendsto (fun n => c n • (br (a n) v - br u.A v)) atTop (𝓝 (br (u.A*p) v))) :
    u.Smooth p := TP.tangent u.A p a c maximal t l
end TP.Uni
end
end
end

/- ../closure/Directed.lean -/
section
open Module LinearMap Submodule
open scoped InnerProductSpace
namespace ConfinementClock.Device
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} (M : Device H d)
lemma directedImage (i b) :
    M.total ≤ (M.trap i ⊔ M.trap (step i b)).comap ((M.T b).comp (M.P i)) := by
  apply iSup_le
  intro c x hx
  change M.T b (M.P i x) ∈ M.trap i ⊔ M.trap (step i b)
  by_cases z : M.T b (M.P i x) = 0
  · rw [z]; exact zero_mem _
  have a := M.tp c i x hx
  have j := M.path a (by simp [M.orth] : M.P i (M.P i x) = _) [b] (by
    rw [M.cons,K,one_apply_eq_self];exact z)
  have geo : ∀ (c i : V) b, walk c i [b] → c = i ∨ c = step i b := by
    simp only [walk]
    decide +kernel
  have t := M.tk c b _ a
  rcases geo c i b j with rfl|rfl
  · exact Submodule.mem_sup_left t
  · exact Submodule.mem_sup_right t

lemma trapAll (n : ℕ) : M.total ≤ ker (M.effect n covered) := by
  apply iSup_le
  intro c x hx
  apply M.pieces
  intro i
  apply (M.test_iff _ _ _).mpr
  intro w _ z
  exact ⟨rot i 0 c,by simpa only [rotSelf] using rotWalk i 0 c i w (M.path (M.tp c i _ hx) (by simp [M.orth] : M.P i (M.P i x) = _) w z)⟩

def Directed (n : ℕ) := ∀ i b x, M.P i x = x → M.T (!b) x = 0 →
    x ∈ ker (M.effect n covered) → M.T b x ∈ M.trap i ⊔ M.trap (step i b)

theorem directedCriterion (n : ℕ) :
    ker (M.effect (n+1) covered) = M.total ↔ M.Directed (n+1) := by
  constructor
  · intro e i b x l _ hx
    rw [e] at hx
    have t := M.directedImage i b hx
    rw [mem_comap,comp_apply,l] at t
    exact t
  intro h
  refine le_antisymm ?_ (M.trapAll _)
  intro x hx
  let y := x - proj M.total x
  have hy : y ∈ ker (M.effect (n+1) covered) := sub_mem hx (M.trapAll _ (pmem _ _))
  have kill (i) (b : Bool) : M.T b (M.P i y) = 0 := by
    have l : M.P i (M.P i y) = M.P i y := by simp [M.orth]
    obtain ⟨v,lv,m,o⟩ := M.liftMove l b
    have hv : v ∈ ker (M.effect (n+1) covered) := by
      apply (M.test_iff _ _ _).mpr
      rintro (_|⟨a,w⟩) hw z
      · simp at hw
      rw [M.cons] at z
      by_cases e : a = b
      · subst a
        rw [m] at z
        exact (M.test_iff _ _ _).mp (M.testP _ _ i _ hy) (b::w) hw (by rw [M.cons];exact z)
      have ne : a = !b := by revert e; cases a <;> cases b <;> decide
      rw [ne,o,map_zero] at z
      contradiction
    have r := h i b v lv o hv
    rw [m] at r
    have t : M.T b (M.P i y) ∈ M.total :=
      (sup_le (le_iSup M.trap i) (le_iSup M.trap (step i b))) r
    have p := M.perpT b _ (M.perpP i _ (psub M.total x))
    exact (inner_self_eq_zero (𝕜 := ℂ)).mp ((M.total.mem_orthogonal _).mp p _ t)
  have q (i) : M.P i y = 0 := by
    apply M.inj
    rw [map_zero,M.split false,kill,kill,add_zero]
  have e : y = 0 := by rw [← M.sum y]; simp [q]
  exact (sub_eq_zero.mp e).symm ▸ pmem _ _

theorem sharpCriterion :
    ker (M.effect (2*d+1) covered) = M.total ↔
    ∀ i b x, M.P i x = x → M.T (!b) x = 0 →
    x ∈ ker (M.effect (2*d+1) covered) →
    M.T b x ∈ M.safe (arc i) (2*d+1) ⊔ M.safe (arc (step i b)) (2*d+1) := by
  have size := M.pos
  have e (c) : M.safe (arc c) (2*d+1) = M.trap c :=
    le_antisymm (fun _ h => M.bridge h)
      ((antitone_nat_of_succ_le (M.dec _)) (by omega : 2*d+1 ≤ 3*d))
  simp only [e]
  exact M.directedCriterion _
end ConfinementClock.Device
end

/- Orbit.lean -/
section
open Module LinearMap Submodule
open scoped InnerProductSpace
namespace ConfinementClock.Device
noncomputable section
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} (M : Device H d)
def cycleOp (a : Bool) : Op H := M.T a * M.T a
def orbit (x : H) : Space H :=
  ⨅ S : Space H, ⨅ (_ : x ∈ S), ⨅ (_ : ∀ a, Keeps (M.cycleOp a) S), S
lemma seed (x) : x ∈ M.orbit x := by
  simp only [orbit,mem_iInf]
  exact fun _ h _ => h
lemma closeOrb {x S} (a : x ∈ S) (b : ∀ i, Keeps (M.cycleOp i) S) : M.orbit x ≤ S :=
  iInf_le_of_le S (iInf_le_of_le a (iInf_le _ b))
lemma turn (x a) : Keeps (M.cycleOp a) (M.orbit x) := by
  intro y hy
  simp only [orbit,mem_iInf] at hy ⊢
  exact fun S h t => t a y (hy S h t)
lemma twice {i x} (l : M.P i x = x) (a) : M.P i (M.cycleOp a x) = M.cycleOp a x := by
  have t := M.loc (M.loc l a) a
  rw [back] at t
  exact t
lemma localOrb {i x} (l : M.P i x = x) : M.orbit x ≤ range (M.P i) := by
  refine M.closeOrb (S := range (M.P i)) ⟨x,l⟩ ?_
  rintro a _ ⟨z,rfl⟩
  exact ⟨_,M.twice (by simp [M.orth] : M.P i (M.P i z) = _) a⟩

def screen (i : V) (S : Space H) : ℕ → Space H
| 0 => range (M.P i)
| n+1 => range (M.P i) ⊓ S ⊓ ⨅ a, (screen i S n).comap (M.cycleOp a)
lemma screenStep {i S n x} : x ∈ M.screen i S (n+1) ↔
    x ∈ range (M.P i) ∧ x ∈ S ∧ ∀ a, M.cycleOp a x ∈ M.screen i S n := by
  simp [screen, and_assoc]
lemma screenDown (i S n) : M.screen i S (n+1) ≤ M.screen i S n := by
  induction n with
  | zero => exact fun _ h => (M.screenStep.mp h).1
  | succ n ih =>
    intro x hx
    obtain ⟨l,s,t⟩ := M.screenStep.mp hx
    exact M.screenStep.mpr ⟨l,s,fun a => ih (t a)⟩
lemma screenStable (i S) : M.screen i S d ≤ M.screen i S (d+1) := by
  have drop (n) (h : ¬ M.screen i S n ≤ M.screen i S (n+1)) :
      finrank ℂ (M.screen i S n) + n ≤ d := by
    induction n with
    | zero => exact (M.size i).le
    | succ n ih =>
      have g : ¬ M.screen i S n ≤ M.screen i S (n+1) := by
        intro z
        apply h
        intro x hx
        obtain ⟨l,s,t⟩ := M.screenStep.mp hx
        exact M.screenStep.mpr ⟨l,s,fun a => z (t a)⟩
      have := Submodule.finrank_lt_finrank_of_lt (lt_of_le_not_ge (M.screenDown i S n) g)
      specialize ih g
      omega
  by_contra e
  have := drop d e
  have z : finrank ℂ (M.screen i S d) = 0 := by omega
  exact e ((Submodule.finrank_eq_zero.mp z).le.trans bot_le)
lemma screened {i S x} (h : x ∈ M.screen i S d) : M.orbit x ≤ S := by
  have t (a) : Keeps (M.cycleOp a) (M.screen i S d) := fun _ hx =>
    (M.screenStep.mp (M.screenStable i S hx)).2.2 a
  exact (M.closeOrb h t).trans fun _ hx => (M.screenStep.mp (M.screenStable i S hx)).2.1
#print axioms seed
#print axioms closeOrb
#print axioms turn
#print axioms twice
#print axioms localOrb
#print axioms screenStep
#print axioms screenDown
#print axioms screenStable
#print axioms screened
end
end ConfinementClock.Device
end

/- Four.lean -/
section
open Module LinearMap Submodule
open scoped InnerProductSpace
namespace ConfinementClock.Device
noncomputable section
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} (M : Device H d)
lemma hasCover {n i x s} (h : M.Live n i x s) (e : x ≠ 0) : ∃ c, s c ∧ arc c i := by
  induction n generalizing i x s with
  | zero => exact h [] rfl e
  | succ n ih =>
    by_contra r
    have q (b) : M.T b x = 0 := by
      by_contra z
      obtain ⟨c,k,_⟩ := ih (M.nextLive h b) z
      exact r ⟨c,k⟩
    apply e
    apply M.inj
    rw [map_zero,M.split false,q,q,add_zero]

def constraint (b : Bool) (y : H) : Space H :=
  ker ((M.T b).comp (M.T (!b))) ⊓
    ((M.orbit y).map (M.T (!b))).comap ((M.T (!b)).comp (M.T b))

lemma certify {n m i b x y s} (l : M.P i x = x) (h : M.Live (2*n+m) i x s)
    (a : ∀ c, s c → arc c (step i b))
    (r : M.T b x ∈ M.orbit y ∨ ∀ c, s c → c = i) :
    x ∈ M.screen i (M.constraint b y) n := by
  induction n generalizing x s with
  | zero => exact ⟨x,l⟩
  | succ n ih =>
    rw [show 2*(n+1)+m = 2*n+m+1+1 by omega] at h
    have side (c) (ci : arc c i) (co : arc c (step i (!b))) (cs : s c) : c = i := by
      have g : ∀ (c i : V) b, arc c i → arc c (step i (!b)) → arc c (step i b) → c = i :=
        by decide +kernel
      exact g c i b ci co (a c cs)
    apply M.screenStep.mpr
    refine ⟨⟨x,l⟩,⟨?_,?_⟩,?_⟩
    · change M.T b (M.T (!b) x) = 0
      by_contra ne
      obtain ⟨c,⟨⟨cs,ci⟩,co⟩,cf⟩ := M.hasCover (M.nextLive (M.nextLive h (!b)) b) ne
      have g : ∀ (i : V) b, ¬ arc i (step (step i (!b)) b) := by decide +kernel
      exact g i b (side c ci co cs ▸ cf)
    · change M.T (!b) (M.T b x) ∈ (M.orbit y).map (M.T (!b))
      rcases r with R|R
      · exact ⟨_,R,rfl⟩
      have z : M.T (!b) (M.T b x) = 0 := by
        by_contra ne
        obtain ⟨c,⟨⟨cs,_⟩,_⟩,cf⟩ := M.hasCover (M.nextLive (M.nextLive h b) (!b)) ne
        have g : ∀ (i : V) b, ¬ arc i (step (step i b) (!b)) := by decide +kernel
        exact g i b (R c cs ▸ cf)
      rw [z];exact zero_mem _
    · intro t
      have u := M.nextLive (M.nextLive h t) t
      rw [back] at u
      apply ih (M.twice l t) u (fun c e => a c e.1.1)
      by_cases eq : t = b
      · subst t
        rcases r with R|R
        · exact Or.inl (M.turn y b _ R)
        exact Or.inr fun c e => R c e.1.1
      have et : t = !b := by revert eq; cases t <;> cases b <;> decide
      subst t
      exact Or.inr fun c e => side c e.1.2 e.2 e.1.1
#print axioms hasCover
#print axioms certify
end
end ConfinementClock.Device
end

/- Hub.lean -/
section
open Module LinearMap Submodule
open scoped InnerProductSpace
namespace ConfinementClock.Device
noncomputable section
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} (M : Device H d)
def hub (b : Bool) (x y : H) := M.orbit x ⊔ (M.orbit y).map (M.T b)
lemma hubCross {b x y v} (h : v ∈ M.hub b x y) : M.T b v ∈ M.hub b y x := by
  obtain ⟨s,hs,t,⟨z,hz,rfl⟩,rfl⟩ := Submodule.mem_sup.mp h
  rw [map_add]
  exact add_mem (Submodule.mem_sup_right ⟨s,hs,rfl⟩) (Submodule.mem_sup_left (M.turn y b z hz))
lemma hubLoc {i b x y v} (l : M.P i x = x) (j : M.P (step i b) y = y) (h : v ∈ M.hub b x y) :
    M.P i v = v := by
  obtain ⟨s,hs,t,⟨z,hz,rfl⟩,rfl⟩ := Submodule.mem_sup.mp h
  obtain ⟨u,rfl⟩ := M.localOrb l hs
  obtain ⟨w,rfl⟩ := M.localOrb j hz
  have q := M.loc (by simp [M.orth] : M.P (step i b) (M.P (step i b) w) = _) b
  rw [back] at q
  rw [map_add,q];simp [M.orth]
lemma hubOut {b x y v} (p : M.orbit y ≤ M.constraint b x)
    (h : v ∈ M.hub b x y) : ∃ z ∈ M.orbit x, M.T (!b) z = M.T (!b) v := by
  obtain ⟨s,hs,t,⟨z,hz,rfl⟩,rfl⟩ := Submodule.mem_sup.mp h
  obtain ⟨a,ha,ea⟩ := (p hz).2
  exact ⟨s+a,add_mem hs ha,by rw [map_add,map_add,ea];rfl⟩

structure Pair (i : V) (b : Bool) (S D : Space H) : Prop where
  loc : ∀ v ∈ S, M.P i v = v
  across : ∀ v ∈ S, M.T b v ∈ D
  stop : ∀ v ∈ S, M.T b (M.T (!b) v) = 0
  bounce : Keeps (M.cycleOp (!b)) S
lemma hubPair {i b x y} (l : M.P i x = x) (j : M.P (step i b) y = y)
    (p : M.orbit x ≤ M.constraint b y) (q : M.orbit y ≤ M.constraint b x) :
    M.Pair i b (M.hub b x y) (M.hub b y x) := by
  refine ⟨fun _ h => M.hubLoc l j h,fun _ h => M.hubCross h,?_,?_⟩
  · intro v hv
    obtain ⟨z,hz,e⟩ := M.hubOut q hv
    rw [← e];exact (p hz).1
  · intro v hv
    obtain ⟨z,hz,e⟩ := M.hubOut q hv
    change M.T (!b) (M.T (!b) v) ∈ _
    rw [← e];exact Submodule.mem_sup_left (M.turn x (!b) z hz)

theorem fourSite {i b x} (l : M.P i x = x) (o : M.T (!b) x = 0)
    (h : x ∈ ker (M.effect (2*d+1) covered)) :
    ∃ S D, x ∈ S ∧ M.Pair i b S D ∧ M.Pair (step i b) b D S := by
  let y := M.T b x
  have j : M.P (step i b) y = y := M.loc l b
  have a : M.Live (2*d+1) i x (fun c => arc c (step i b)) := by
    rintro (_|⟨t,w⟩) hw z
    · simp at hw
    obtain ⟨c,g⟩ := (M.test_iff _ _ _).mp h _ hw z
    have f : walk (rot 0 i c) i (t::w) := by simpa only [rotSelf] using rotWalk 0 i c 0 _ g
    by_cases e : t = b
    · subst t
      refine ⟨_,?_,f⟩
      cases w with
      | nil => exact f.2
      | cons => exact f.2.1
    have et : t = !b := by revert e; cases t <;> cases b <;> decide
    rw [M.cons,et,o,map_zero] at z;contradiction
  have p : M.orbit x ≤ M.constraint b y :=
    M.screened (M.certify l a (fun _ e => e) (Or.inl (M.seed y)))
  have q : M.orbit y ≤ M.constraint b x := by
    have v : M.Live (2*d+0) (step i b) y (fun c => arc c (step i b) ∧ arc c i) :=
      M.nextLive a b
    exact M.screened (M.certify j v (fun _ e => by rw [back];exact e.2)
      (Or.inl (M.turn x b x (M.seed x))))
  exact ⟨_,_,Submodule.mem_sup_left (M.seed x),M.hubPair l j p q,
    M.hubPair j (by rw [back];exact l) q p⟩
#print axioms hubCross
#print axioms hubLoc
#print axioms hubOut
#print axioms hubPair
#print axioms fourSite
end
end ConfinementClock.Device
end

/- Coin.lean -/
section
open Module LinearMap Submodule
open scoped InnerProductSpace ComplexConjugate
namespace ConfinementClock.Device
noncomputable section
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} (M : Device H d)
def pitch (b : Bool) (S : Space H) := S.map (M.T b)
def sideSpace (b : Bool) (S : Space H) := S.map (M.cycleOp (!b))
variable {M} {i : V} {b : Bool} {S D : Space H}
lemma Pair.returnU (f : M.Pair i b S D) {x} (h : x ∈ S) :
    M.U (M.T (!b) x) = M.cycleOp (!b) x := by
  rw [M.split b,f.stop x h,zero_add];rfl
lemma Pair.balance (f : M.Pair i b S D) {x y} (h : x ∈ S) (g : y ∈ S) :
    ⟪M.T b x,M.T b y⟫_ℂ + ⟪M.cycleOp (!b) x,M.cycleOp (!b) y⟫_ℂ = ⟪x,y⟫_ℂ := by
  rw [← f.returnU h,← f.returnU g,M.iso,← M.iso x y,M.split b x,M.split b y,
    inner_add_left,inner_add_right,inner_add_right]
  have n : step i b ≠ step i (!b) := by
    have a : ∀ i b, step i b ≠ step i (!b) := by decide +kernel
    exact a _ _
  rw [M.orthLoc (M.loc (f.loc x h) b) (M.loc (f.loc y g) (!b)) n,
    M.orthLoc (M.loc (f.loc x h) (!b)) (M.loc (f.loc y g) b) n.symm,zero_add,add_zero]
lemma Pair.separate (f : M.Pair i b S D) (g : M.Pair (step i b) b D S)
    {v w} (hv : v ∈ M.pitch b D) (hw : w ∈ M.sideSpace b S) : ⟪v,w⟫_ℂ = 0 := by
  obtain ⟨x,hx,rfl⟩ := hv
  obtain ⟨y,hy,rfl⟩ := hw
  have t := M.iso x (M.T (!b) y)
  have j : ∀ i b, step i b ≠ step i (!b) := by decide +kernel
  have k : ∀ i b, step (step i b) (!b) ≠ i := by decide +kernel
  rw [f.returnU hy,M.split b x,inner_add_left,
    M.orthLoc (g.loc x hx) (M.loc (f.loc y hy) (!b)) (j i b),
    M.orthLoc (M.loc (g.loc x hx) (!b)) (f.loc _ (f.bounce y hy)) (k i b),add_zero] at t
  exact t
lemma Pair.receive (f : M.Pair i b S D) : M.pitch b S ≤ D := by
  rintro _ ⟨x,h,rfl⟩;exact f.across x h
lemma Pair.ret (f : M.Pair i b S D) : M.sideSpace b S ≤ S := by
  rintro _ ⟨x,h,rfl⟩;exact f.bounce x h
lemma Pair.budget (f : M.Pair i b S D) (g : M.Pair (step i b) b D S) :
    finrank ℂ (M.pitch b D) + finrank ℂ (M.sideSpace b S) ≤ d := by
  have e : M.pitch b D ⊓ M.sideSpace b S = ⊥ := by
    apply eq_bot_iff.mpr
    intro x hx
    exact (inner_self_eq_zero (𝕜 := ℂ)).mp (f.separate g hx.1 hx.2)
  have t : M.pitch b D ⊔ M.sideSpace b S ≤ range (M.P i) :=
    (sup_le g.receive f.ret).trans (fun x h => ⟨x,f.loc x h⟩)
  have u := Submodule.finrank_mono t
  rw [M.size] at u
  rw [← Submodule.finrank_sup_add_finrank_inf_eq,e,finrank_bot,add_zero]
  exact u

lemma Pair.noLoop (f : M.Pair i b S D) {x} (h : x ∈ S) {z : ℂ}
    (unit : conj z * z = 1) (e : x = z • M.cycleOp (!b) x) : x = 0 := by
  have k := f.balance h h
  have a : ⟪x,x⟫_ℂ = ⟪M.cycleOp (!b) x,M.cycleOp (!b) x⟫_ℂ := by
    conv => lhs;rw [e,inner_smul_left,inner_smul_right,← mul_assoc,unit,one_mul]
  have r : M.T b x = 0 := (inner_self_eq_zero (𝕜 := ℂ)).mp (add_right_cancel
    (k.trans (a.trans (zero_add _).symm)))
  have c : M.cycleOp (!b) x = conj z • x := by
    conv => rhs;rw [e,smul_smul,unit,one_smul]
  have p (n) : x ∈ M.safe (edge i (!b)) n ∧ M.T (!b) x ∈ M.safe (edge i (!b)) n := by
    have u := M.inside (s := edge i (!b)) (f.loc x h) (Or.inl rfl : edge i (!b) i)
    have v := M.inside (s := edge i (!b)) (M.loc (f.loc x h) (!b)) (Or.inr rfl : edge i (!b) (step i (!b)))
    induction n with
    | zero => exact ⟨u,v⟩
    | succ n ih =>
      refine ⟨M.succ.mpr ⟨u,?_⟩,M.succ.mpr ⟨v,?_⟩⟩
      · intro t
        by_cases et : t = b
        · rw [et,r];exact zero_mem _
        have a' : t = !b := by revert et; cases t <;> cases b <;> decide
        rw [a'];exact ih.2
      · intro t
        by_cases et : t = b
        · rw [et,f.stop x h];exact zero_mem _
        have a' : t = !b := by revert et; cases t <;> cases b <;> decide
        rw [a']
        change M.cycleOp (!b) x ∈ _
        rw [c];exact smul_mem _ _ ih.1
  have q := (p (2*d)).1
  rw [M.noEdge] at q;exact q
#print axioms Pair.returnU
#print axioms Pair.balance
#print axioms Pair.separate
#print axioms Pair.receive
#print axioms Pair.ret
#print axioms Pair.budget
#print axioms Pair.noLoop
end
end ConfinementClock.Device
end

/- Feed.lean -/
section
open Module LinearMap Submodule
open scoped InnerProductSpace ComplexConjugate
namespace ConfinementClock.Device
noncomputable section
abbrev Phase := {z : ℂ // conj z * z = 1}
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} {M : Device H d} {i : V} {b : Bool} {S D : Space H}
namespace Pair
variable (f : M.Pair i b S D) (g : M.Pair (step i b) b D S)
def delay := (M.cycleOp (!b)).restrict f.bounce
def line (z : Phase) : Op S := 1 - z.val • f.delay
lemma faithful (z : Phase) : Function.Injective (f.line z) := by
  apply (LinearMap.ker_eq_bot).mp
  apply eq_bot_iff.mpr
  intro x hx
  change x = 0
  apply Subtype.ext
  have h : x - z.val • f.delay x = 0 := hx
  exact f.noLoop x.property z.property (congrArg Subtype.val (sub_eq_zero.mp h))
def loop (z : Phase) := LinearEquiv.ofBijective (f.line z)
  ⟨f.faithful z,LinearMap.surjective_of_injective (f.faithful z)⟩
def entry : M.pitch b D →ₗ[ℂ] S := inclusion g.receive
def wave (z : Phase) : M.pitch b D →ₗ[ℂ] H :=
  S.subtype.comp ((f.loop z).symm.toLinearMap.comp g.entry)
lemma insideWave (z : Phase) (x : M.pitch b D) : f.wave g z x ∈ S :=
  ((f.loop z).symm (g.entry x)).property
lemma equation (z : Phase) (x : M.pitch b D) :
    f.wave g z x = (x:H) + z.val • M.cycleOp (!b) (f.wave g z x) := by
  have h := congrArg Subtype.val ((f.loop z).apply_symm_apply (g.entry x))
  exact sub_eq_iff_eq_add.mp h
def feed (z : Phase) : M.pitch b D →ₗ[ℂ] M.pitch b S :=
  ((M.T b).comp (f.wave g z)).codRestrict _ fun x => ⟨_,f.insideWave g z x,rfl⟩
def echo (z : Phase) := (M.cycleOp (!b)).comp (f.wave g z)
lemma law (z w : Phase) (x y : M.pitch b D) :
    ⟪f.feed g z x,f.feed g w y⟫_ℂ =
    ⟪x,y⟫_ℂ + (conj z.val * w.val - 1) * ⟪f.echo g z x,f.echo g w y⟫_ℂ := by
  have r := f.balance (f.insideWave g z x) (f.insideWave g w y)
  have rx : f.echo g z x ∈ M.sideSpace b S := ⟨_,f.insideWave g z x,rfl⟩
  have ry : f.echo g w y ∈ M.sideSpace b S := ⟨_,f.insideWave g w y,rfl⟩
  have h : ⟪f.wave g z x,f.wave g w y⟫_ℂ =
      ⟪(x:H),(y:H)⟫_ℂ + conj z.val * w.val * ⟪f.echo g z x,f.echo g w y⟫_ℂ := by
    conv => lhs;rw [f.equation g z x,f.equation g w y]
    change ⟪(x:H) + z.val • f.echo g z x,(y:H) + w.val • f.echo g w y⟫_ℂ = _
    rw [inner_add_left,inner_add_right,inner_add_right,inner_smul_right,inner_smul_left,
      inner_smul_left,inner_smul_right,f.separate g x.property ry,
      ← inner_conj_symm (f.echo g z x) (y:H),f.separate g y.property rx]
    simp [mul_assoc]
  rw [h] at r
  change ⟪f.feed g z x,f.feed g w y⟫_ℂ + ⟪f.echo g z x,f.echo g w y⟫_ℂ =
    ⟪x,y⟫_ℂ + _ at r
  rw [sub_mul,one_mul,← add_sub_assoc,← r,add_sub_cancel_right]
lemma lossless (z : Phase) (x y : M.pitch b D) :
    ⟪f.feed g z x,f.feed g z y⟫_ℂ = ⟪x,y⟫_ℂ := by
  rw [f.law,z.property,sub_self,zero_mul,add_zero]
#print axioms faithful
#print axioms insideWave
#print axioms equation
#print axioms law
#print axioms lossless
end Pair
end
end ConfinementClock.Device
end

/- Budget.lean -/
section
open Module LinearMap Submodule
open scoped InnerProductSpace
namespace ConfinementClock.Device
noncomputable section
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} (M : Device H d)
def test (b : Bool) : ℕ → ℕ → Space H
| _,0 => ⊤
| 0,_+1 => ⊤
| n+1,k+1 => ker ((M.T (!b)).comp (M.T b)) ⊓
    (test b n (k+1)).comap (M.cycleOp b) ⊓ (test b (n+1) k).comap (M.cycleOp (!b))
lemma rule {b n k x} : x ∈ M.test b (n+1) (k+1) ↔
    M.T (!b) (M.T b x) = 0 ∧ M.cycleOp b x ∈ M.test b n (k+1) ∧
    M.cycleOp (!b) x ∈ M.test b (n+1) k := by simp [test,and_assoc]
lemma weaker (b n k) : M.test b (n+1) k ≤ M.test b n k := by
  induction k generalizing n with
  | zero => simp [test]
  | succ k ih =>
    induction n with
    | zero => simp [test]
    | succ n j =>
      intro x hx
      obtain ⟨e,r,o⟩ := M.rule.mp hx
      exact M.rule.mpr ⟨e,j r,ih _ o⟩

variable {M} {i : V} {b : Bool} {S D : Space H}
namespace Pair
variable (f : M.Pair i b S D) (g : M.Pair (step i b) b D S)
include f g in
lemma drop {n k x} (h : x ∈ S) (p : x ∈ M.test b n k) (q : x ∉ M.test b n (k+1)) :
    finrank ℂ (M.sideSpace b S ⊓ M.test b n k : Space H) + k ≤ finrank ℂ (M.sideSpace b S) := by
  induction k generalizing n x with
  | zero => exact Submodule.finrank_mono inf_le_left
  | succ k ih =>
    induction n generalizing x with
    | zero => simp [test] at q
    | succ n j =>
      obtain ⟨a,r,o⟩ := M.rule.mp p
      by_cases u : M.cycleOp b x ∈ M.test b n (k+1+1)
      · have v : M.cycleOp (!b) x ∉ M.test b (n+1) (k+1) := fun e => q (M.rule.mpr ⟨a,u,e⟩)
        have t := ih (f.bounce _ h) o v
        have dec (n k) : M.test b n (k+1) ≤ M.test b n k := by
          induction k generalizing n with
          | zero => simp [test]
          | succ k ik =>
            induction n with
            | zero => simp [test]
            | succ n it =>
              intro y hy
              obtain ⟨e,w,z⟩ := M.rule.mp hy
              exact M.rule.mpr ⟨e,it w,ik _ z⟩
        have s := Submodule.finrank_lt_finrank_of_lt
          (lt_of_le_not_ge (inf_le_inf (le_refl (M.sideSpace b S)) (dec (n+1) k))
            (fun z => v (show M.cycleOp (!b) x ∈ M.sideSpace b S ⊓ M.test b (n+1) (k+1)
              from z (show M.cycleOp (!b) x ∈ M.sideSpace b S ⊓ M.test b (n+1) k from
                ⟨⟨x,h,rfl⟩,o⟩)).2))
        omega
      · have t := j (g.across _ (f.across _ h)) r u
        exact le_trans (Nat.add_le_add_right (Submodule.finrank_mono
          (inf_le_inf le_rfl (M.weaker _ _ _))) _) t

include f g in
lemma saturate {n k x} (h : x ∈ M.sideSpace b S) (p : x ∈ M.test b n k)
    (cap : finrank ℂ (M.sideSpace b S) ≤ k) : ∀ j, x ∈ M.test b n j := by
  have grow {l} (t : k ≤ l) (r : x ∈ M.test b n l) : x ∈ M.test b n (l+1) := by
    by_contra q
    have u := f.drop g (f.ret h) r q
    have eq : finrank ℂ (M.sideSpace b S ⊓ M.test b n l : Space H) = 0 := by omega
    have v : x ∈ (⊥ : Space H) := (Submodule.finrank_eq_zero.mp eq).le ⟨h,r⟩
    exact q (by rw [show x = 0 from v];exact zero_mem _)
  have dec (a l) : M.test b a (l+1) ≤ M.test b a l := by
    induction l generalizing a with
    | zero => simp [test]
    | succ l ik =>
      induction a with
      | zero => simp [test]
      | succ a it =>
        intro y hy
        obtain ⟨e,w,z⟩ := M.rule.mp hy
        exact M.rule.mpr ⟨e,it w,ik _ z⟩
  intro j
  rcases le_total j k with e|e
  · exact antitone_nat_of_succ_le (dec n) e p
  induction j,e using Nat.le_induction with
  | base => exact p
  | succ j e ih => exact grow e ih
#print axioms rule
#print axioms weaker
#print axioms drop
#print axioms saturate
end Pair
end
end ConfinementClock.Device
end

/- Guard.lean -/
section
open Module LinearMap Submodule
namespace ConfinementClock.Device
noncomputable section
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} (M : Device H d)
def shield (b : Bool) (n : ℕ) : Space H := ⨅ k, M.test b n k
lemma fromSafe {b i n k m x} (l : M.P i x = x) (h : x ∈ M.safe (arc i) m)
    (r : 2*n+2*k ≤ m+2) : x ∈ M.test b n k := by
  induction k generalizing n m x with
  | zero => simp [test]
  | succ k ih =>
    induction n generalizing m x with
    | zero => simp [test]
    | succ n j =>
      obtain ⟨u,rfl⟩ : ∃ u, m = u+1+1 := ⟨m-2,by omega⟩
      have p (a t) := (M.succ.mp ((M.succ.mp h).2 a)).2 t
      apply M.rule.mpr
      refine ⟨?_,j (M.twice l b) (p b b) (by omega),ih (M.twice l (!b)) (p (!b) (!b)) (by omega)⟩
      have g : ∀ (i : V) b, ¬ arc i (step (step i b) (!b)) := by decide +kernel
      exact (M.loc (M.loc l b) (!b)).symm.trans
        (room_iff.mp (M.sub _ _ (p b (!b))) _ (g i b))
lemma hold {b n x} (h : x ∈ M.shield b n) : M.cycleOp (!b) x ∈ M.shield b n := by
  apply (mem_iInf _).mpr
  intro k
  cases n with
  | zero => cases k <;> simp [test]
  | succ n => exact (M.rule.mp ((mem_iInf _).mp h (k+1))).2.2
def ready (b : Bool) : ℕ → Space H
| 0 => ⊤
| n+1 => (ready b n).comap (M.T b) ⊓ (M.shield b ((n+1)/2)).comap (M.cycleOp (!b))
def guard (b : Bool) (n : ℕ) (a c : Prop) : Space H := by
  classical
  exact if c then if a then ⊥ else
    match n with
    | 0 => ⊤
    | t+1 => ker (M.cycleOp (!b)) ⊓ (M.shield b (t/2)).comap (M.T b)
  else if a then M.shield b (n/2) else M.ready b n
lemma mark {b n a c x} (h : x ∈ M.guard b (n+1) a c) :
    M.cycleOp (!b) x ∈ M.guard b (n+1) True c := by
  by_cases u : c <;> by_cases v : a <;> simp only [guard,ite_eq_left,ite_eq_right,u,v,not_false_eq_true,
    mem_inf,mem_ker,mem_bot] at h ⊢
  · rw [h,map_zero]
  · exact h.1
  · exact M.hold h
  · exact h.2
lemma crossGuard {b n a c x} (h : x ∈ M.guard b (n+1) a c) :
    M.T b x ∈ M.guard b n c a := by
  by_cases u : c <;> by_cases v : a <;> simp [guard,u,v] at h ⊢
  · rw [h,map_zero]
  · exact h.2
  · cases n with
    | zero => exact mem_top
    | succ n =>
      have s : x ∈ M.shield b (n/2+1) := by rwa [show n/2+1 = (n+1+1)/2 by omega]
      have e := (M.rule.mp ((mem_iInf _).mp s 1)).1
      refine ⟨?_,(mem_iInf _).mpr fun k => ?_⟩
      · change M.T (!b) (M.T (!b) (M.T b x)) = 0
        rw [e,map_zero]
      · cases k with
        | zero => simp [test]
        | succ k => exact (M.rule.mp ((mem_iInf _).mp s (k+1))).2.1
  · exact h.1
#print axioms fromSafe
#print axioms hold
#print axioms mark
#print axioms crossGuard
end
end ConfinementClock.Device
end

/- Start.lean -/
section
open Module LinearMap Submodule
namespace ConfinementClock.Device
noncomputable section
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} {M : Device H d} {i : V} {b : Bool} {S D : Space H}
namespace Pair
lemma start {n k x s} (f : M.Pair i b S D) (g : M.Pair (step i b) b D S)
    (u : finrank ℂ (M.sideSpace b S) ≤ k) (v : finrank ℂ (M.sideSpace b D) ≤ k)
    (h : x ∈ S) (a : M.Live (n+2*k) i x s) (w : ∀ c, s c → arc c (step i b)) :
    x ∈ M.ready b n := by
  induction n generalizing i S D x s with
  | zero => exact mem_top
  | succ n ih =>
    rw [show n+1+2*k = n+2*k+1 by omega] at a
    rw [ready]
    constructor
    · exact ih g (by rw [back];exact f) v u (f.across _ h)
        (M.nextLive a b) (fun c e => by rw [back];exact e.2)
    · apply (mem_iInf _).mpr
      have t : M.cycleOp (!b) x ∈ M.sideSpace b S := ⟨_,h,rfl⟩
      apply f.saturate g t _ u
      cases k with
      | zero => simp [test]
      | succ k =>
        have q := M.nextLive a (!b)
        rw [show n+2*(k+1) = n+2*k+1+1 by omega] at q
        have e := M.nextLive q (!b)
        rw [back] at e
        have p := M.liveArc (c := i) e (M.twice (f.loc _ h) (!b)) (by
          intro j r _
          have geo : ∀ (j i : V) b, arc j i → arc j (step i (!b)) → arc j (step i b) → j = i :=
            by decide +kernel
          exact geo j i b r.1.2 r.2 (w _ r.1.1))
        exact M.fromSafe (M.twice (f.loc _ h) (!b)) p (by omega)
#print axioms start
end Pair
end
end ConfinementClock.Device
end

/- Lim.lean -/
section
open Module LinearMap Filter Topology ConfinementClock
open scoped InnerProductSpace ComplexConjugate
noncomputable section
namespace Motion
variable {E F G K : Type} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [FiniteDimensional ℂ E]
  [NormedAddCommGroup F] [InnerProductSpace ℂ F] [FiniteDimensional ℂ F]
  [NormedAddCommGroup G] [InnerProductSpace ℂ G] [FiniteDimensional ℂ G]
  [NormedAddCommGroup K] [InnerProductSpace ℂ K] [FiniteDimensional ℂ K]
def Lim (a : ℕ → E →ₗ[ℂ] F) (u : E →ₗ[ℂ] F) :=
  Tendsto (fun n => toContinuousLinearMap (a n)) atTop (𝓝 (toContinuousLinearMap u))
omit [FiniteDimensional ℂ K] in
lemma Lim.map {a : ℕ → E →ₗ[ℂ] F} {u} (l : Lim a u)
    (f : (E →ₗ[ℂ] F) →ₗ[ℂ] (G →ₗ[ℂ] K)) : Lim (fun n => f (a n)) (f u) := by
  let t := toContinuousLinearMap.toLinearMap.comp (f.comp toContinuousLinearMap.symm.toLinearMap)
  have r := (t.continuous_of_finiteDimensional.tendsto _).comp l
  simpa only [Lim,t,Function.comp_def,comp_apply,LinearEquiv.coe_coe,LinearEquiv.symm_apply_apply] using r
omit [FiniteDimensional ℂ K] in
lemma Lim.post {a : ℕ → E →ₗ[ℂ] F} {u} (l : Lim a u) (v : F →ₗ[ℂ] K) :
    Lim (fun n => v.comp (a n)) (v.comp u) :=
  l.map { toFun := fun f => v.comp f
          map_add' := by intros;ext;simp
          map_smul' := by intros;ext;simp }
lemma Lim.pre {a : ℕ → E →ₗ[ℂ] F} {u} (l : Lim a u) (v : K →ₗ[ℂ] E) :
    Lim (fun n => (a n).comp v) (u.comp v) :=
  l.map { toFun := fun f => f.comp v
          map_add' := by intros;ext;simp
          map_smul' := by intros;ext;simp }
lemma Lim.inv {a : ℕ → E ≃ₗ[ℂ] E} {u : E ≃ₗ[ℂ] E}
    (l : Lim (fun n => (a n).toLinearMap) u.toLinearMap) :
    Lim (fun n => (a n).symm.toLinearMap) u.symm.toLinearMap := by
  let t (e : E ≃ₗ[ℂ] E) : (E →L[ℂ] E)ˣ :=
    ⟨toContinuousLinearMap e.toLinearMap,toContinuousLinearMap e.symm.toLinearMap,
      by ext x;exact e.apply_symm_apply x,by ext x;exact e.symm_apply_apply x⟩
  have h : Tendsto (fun n => (t (a n)).val) atTop (𝓝 (t u).val) := l
  have e := (NormedRing.inverse_continuousAt (t u)).tendsto.comp h
  simp only [Function.comp_def,Ring.inverse_unit] at e
  exact e
lemma Lim.smooth {a : ℕ → Op E} {u : TP.Uni E} {c : ℕ → ℂ} {p : Op E}
    (h : Lim a u.A) (l : Lim (fun n => c n • (a n - u.A)) (u.A*p))
    (maximal : ∀ n, finrank ℂ (range (TP.br (a n))) ≤ finrank ℂ (range (TP.br u.A))) :
    u.Smooth p := by
  let t (v : Op E) : Op E →ₗ[ℂ] Op E :=
    { toFun := fun x => x * v - v * x
      map_add' := by intros; simp only [add_mul,mul_add];abel
      map_smul' := by intros; simp [smul_sub] }
  apply TP.Uni.smooth_of_limits u p a c maximal
  · intro v
    exact h.map (t v)
  · intro v
    have q := l.map (t v)
    simp only [Lim,map_smul,map_sub] at q
    exact q
lemma Lim.mem {a : ℕ → E →ₗ[ℂ] F} {u} (l : Lim a u) (x : E) (S : Space F)
    (h : ∀ n, a n x ∈ S) : u x ∈ S := by
  let t : (E →L[ℂ] F) →ₗ[ℂ] F :=
    { toFun := fun f => f x
      map_add' := by intros;rfl
      map_smul' := by intros;rfl }
  exact S.isClosed_of_finiteDimensional.mem_of_tendsto
    ((t.continuous_of_finiteDimensional.tendsto _).comp l) (Eventually.of_forall h)
#print axioms Lim.map
#print axioms Lim.post
#print axioms Lim.pre
#print axioms Lim.inv
#print axioms Lim.smooth
#print axioms Lim.mem
end Motion
end
end

/- Phase.lean -/
section
open Module LinearMap Filter Topology ConfinementClock ConfinementClock.Device
open scoped InnerProductSpace ComplexConjugate
noncomputable section
namespace Motion
lemma drift (z : Phase) : ∃ w : ℕ → Phase, Tendsto (fun n => (w n).val) atTop (𝓝 z.val) ∧
    ∀ n, conj z.val * (w n).val - 1 ≠ 0 := by
  let t (n : ℕ) : ℝ := 1 / (n+1:ℝ)
  have tp (n) : 0 < t n := by unfold t; positivity
  have tl : Tendsto t atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  let a (n) := (1:ℂ) + (t n:ℂ) * Complex.I
  have an (n) : a n ≠ 0 := by
    intro h
    have e := congrArg Complex.re h
    simp [a] at e
  have bn (n) : conj (a n) ≠ 0 := (map_ne_zero _).mpr (an n)
  have neq (n) : a n ≠ conj (a n) := by
    intro h
    have e := congrArg Complex.im h
    simp [a] at e
    linarith [tp n]
  have one (n) : conj (z.val * (a n / conj (a n))) * (z.val * (a n / conj (a n))) = 1 := by
    rw [map_mul,map_div₀,starRingEnd_self_apply,mul_mul_mul_comm,z.property,one_mul]
    rw [← inv_div (a n) (conj (a n)),inv_mul_cancel₀ (div_ne_zero (an n) (bn n))]
  refine ⟨fun n => ⟨_,one n⟩,?_,?_⟩
  · have al : Tendsto a atTop (𝓝 1) := by
      simpa using (tendsto_const_nhds (x := (1:ℂ))).add ((Complex.continuous_ofReal.continuousAt.tendsto.comp tl).mul_const Complex.I)
    have bl := (continuous_star.continuousAt.tendsto.comp al)
    change Tendsto (fun n => z.val * (a n / conj (a n))) atTop _
    have b : Tendsto (fun n => conj (a n)) atTop (𝓝 1) := by
      rw [star_one] at bl;exact bl
    simpa using (al.div b one_ne_zero).const_mul z.val
  · intro n
    change conj z.val * (z.val * (a n / conj (a n))) - 1 ≠ 0
    rw [← mul_assoc,z.property,one_mul]
    exact sub_ne_zero.mpr (fun e => neq n ((div_eq_one_iff_eq (bn n)).mp e))
#print axioms drift
end Motion
end
end

/- Leg.lean -/
section
open Module LinearMap Filter Topology ConfinementClock ConfinementClock.Device
open scoped InnerProductSpace ComplexConjugate
noncomputable section
namespace Motion
variable {E F H : Type} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [FiniteDimensional ℂ E]
  [NormedAddCommGroup F] [InnerProductSpace ℂ F] [FiniteDimensional ℂ F]
  [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
structure Leg (E F H : Type) [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [NormedAddCommGroup F] [InnerProductSpace ℂ F] [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ E] [FiniteDimensional ℂ F] [FiniteDimensional ℂ H] where
  A : Phase → E →ₗ[ℂ] F
  C : Phase → E →ₗ[ℂ] H
  law : ∀ z w x y, ⟪A z x,A w y⟫_ℂ = ⟪x,y⟫_ℂ +
    (conj z.val * w.val - 1) * ⟪C z x,C w y⟫_ℂ
  cont : ∀ z (w : ℕ → Phase), Tendsto (fun n => (w n).val) atTop (𝓝 z.val) → Lim (fun n => C (w n)) (C z)
variable (a : Leg E F H) (b : Leg F E H)
lemma Leg.iso (z : Phase) (x y) : ⟪a.A z x,a.A z y⟫_ℂ = ⟪x,y⟫_ℂ := by
  rw [a.law,z.property,sub_self,zero_mul,add_zero]
def round (z w : Phase) : TP.Uni E :=
  ⟨(b.A w).comp (a.A z),fun x y => (b.iso w _ _).trans (a.iso z x y)⟩
def gram (c : E →ₗ[ℂ] H) : Op E := (adjoint c).comp c
lemma gramPos (c : E →ₗ[ℂ] H) : TP.Uni.Positive (gram c) := by
  constructor
  · rw [star_eq_adjoint,gram,adjoint_comp,adjoint_adjoint]
  · intro x
    refine ⟨‖c x‖^2,sq_nonneg _,?_,?_⟩
    · rw [gram,comp_apply,adjoint_inner_right,inner_self_eq_norm_sq_to_K,Complex.ofReal_pow];rfl
    · intro h
      have e : c x = 0 := norm_eq_zero.mp (sq_eq_zero_iff.mp h)
      rw [gram,comp_apply,e,map_zero]
lemma gramZero (c : E →ₗ[ℂ] H) (x) : gram c x = 0 ↔ c x = 0 := by
  constructor
  · intro h
    apply (inner_self_eq_zero (𝕜 := ℂ)).mp
    rw [← adjoint_inner_right,show adjoint c (c x) = 0 from h,inner_zero_right]
  · intro h;rw [gram,comp_apply,h,map_zero]
include b in
lemma Leg.onto (z w : Phase) : Function.Surjective (a.A z) := by
  intro y
  obtain ⟨x,hx⟩ := LinearMap.surjective_of_injective (round b a w z).inj y
  exact ⟨b.A w x,hx⟩
def Leg.grad (z : Phase) := (a.A z).comp (gram (a.C z))
include b in
lemma Leg.diff (z w : Phase) : a.A w - a.A z =
    (conj z.val * w.val - 1) • (a.A z).comp ((adjoint (a.C z)).comp (a.C w)) := by
  apply LinearMap.ext
  intro y
  apply sub_eq_zero.mp
  suffices ∀ v, ⟪v,(a.A w - a.A z) y -
      ((conj z.val * w.val - 1) • (a.A z).comp ((adjoint (a.C z)).comp (a.C w))) y⟫_ℂ = 0 from
    (inner_self_eq_zero (𝕜 := ℂ)).mp (this _)
  intro v
  obtain ⟨x,rfl⟩ := a.onto b z z v
  rw [LinearMap.sub_apply,LinearMap.smul_apply,comp_apply,comp_apply,inner_sub_right,inner_sub_right,
    inner_smul_right,a.iso,a.iso,a.law,adjoint_inner_right,add_sub_cancel_left,sub_self]
include b in
lemma Leg.move (z : Phase) : ∃ (w : ℕ → Phase) (s : ℕ → ℂ),
    Lim (fun n => a.A (w n)) (a.A z) ∧
    Lim (fun n => s n • (a.A (w n) - a.A z)) (a.grad z) := by
  obtain ⟨w,t,h⟩ := drift z
  let δ := fun n => conj z.val * (w n).val - 1
  have dt : Tendsto δ atTop (𝓝 0) := by
    simpa [z.property] using (t.const_mul (conj z.val)).sub_const 1
  have j := ((a.cont z w t).post (adjoint (a.C z))).post (a.A z)
  refine ⟨w,fun n => (δ n)⁻¹,?_,?_⟩
  · have q := (dt.smul (show Tendsto _ _ _ from j)).add_const (toContinuousLinearMap (a.A z))
    rw [zero_smul,zero_add] at q
    apply q.congr'
    filter_upwards with n
    rw [← map_smul,← map_add]
    exact congrArg (fun v => toContinuousLinearMap v) (sub_eq_iff_eq_add.mp (a.diff b z (w n))).symm
  · unfold Lim
    simp only [fun n => a.diff b z (w n),smul_smul,δ,inv_mul_cancel₀ (h _),one_smul]
    exact j
#print axioms Leg.iso
#print axioms gramPos
#print axioms gramZero
#print axioms Leg.onto
#print axioms Leg.diff
#print axioms Leg.move
end Motion
end
end

/- Realty.lean -/
section
open Module LinearMap Filter Topology ConfinementClock Motion
open scoped InnerProductSpace ComplexConjugate
namespace ConfinementClock.Device.Pair
noncomputable section
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} {M : Device H d} {i : V} {b : Bool} {S D : Space H}
variable (f : M.Pair i b S D) (g : M.Pair (step i b) b D S)
set_option maxHeartbeats 1200000
def leg : Leg (M.pitch b D) (M.pitch b S) H where
  A := f.feed g
  C := f.echo g
  law := f.law g
  cont := by
    intro z w h
    have l : Lim (fun n => (f.loop (w n)).toLinearMap) (f.loop z).toLinearMap := by
      change Lim (fun n => f.line (w n)) (f.line z)
      simp only [line,Lim,map_sub,map_smul]
      exact tendsto_const_nhds.sub (h.smul tendsto_const_nhds)
    exact (((Lim.inv (a := fun n => f.loop (w n)) (u := f.loop z) l).pre g.entry).post
      S.subtype).post (M.cycleOp (!b))
include f in
lemma flip : M.Pair (step (step i b) b) b S D := by rw [back];exact f
lemma dark (z : Phase) (x : M.pitch b D) :
    f.echo g z x = 0 ↔ M.cycleOp (!b) (x:H) = 0 := by
  constructor
  · intro h
    have e := f.equation g z x
    change M.cycleOp (!b) (f.wave g z x) = 0 at h
    rw [h,smul_zero,add_zero] at e
    rwa [← e]
  · intro h
    have a := f.equation g z x
    have r : f.wave g z x - (x:H) ∈ S := sub_mem (f.insideWave g z x) (g.receive x.property)
    have t := f.noLoop r z.property (by rw [map_sub,h,sub_zero];exact sub_eq_iff_eq_add'.mpr a)
    change M.cycleOp (!b) (f.wave g z x) = 0
    rwa [sub_eq_zero.mp t]
#print axioms flip
#print axioms dark
end
end ConfinementClock.Device.Pair
end

/- Max.lean -/
section
open Module LinearMap Filter Topology ConfinementClock ConfinementClock.Device
open scoped InnerProductSpace ComplexConjugate
noncomputable section
namespace Motion
variable {E F H : Type} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [FiniteDimensional ℂ E]
  [NormedAddCommGroup F] [InnerProductSpace ℂ F] [FiniteDimensional ℂ F]
  [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable (a : Leg E F H) (b : Leg F E H)
def far (z w : Phase) := gram ((b.C w).comp (a.A z))
lemma transport (z w : Phase) (x : E) :
    b.grad w (a.A z x) = (round a b z w).A (far a b z w x) := by
  apply congrArg (b.A w)
  change gram (b.C w) (a.A z x) = a.A z (far a b z w x)
  apply sub_eq_zero.mp
  suffices ∀ v, ⟪v,gram (b.C w) (a.A z x) - a.A z (far a b z w x)⟫_ℂ = 0 from
    (inner_self_eq_zero (𝕜 := ℂ)).mp (this _)
  intro v
  obtain ⟨y,rfl⟩ := a.onto b z w v
  rw [inner_sub_right,a.iso,far,gram,gram,comp_apply,comp_apply,adjoint_inner_right,
    adjoint_inner_right,comp_apply,comp_apply,sub_self]
def score (z w : Phase) := finrank ℂ (range (TP.br (round a b z w).A))
theorem best : ∃ z w : Phase, (round a b z w).Smooth (gram (a.C z)) ∧
    (round a b z w).Smooth (far a b z w) := by
  let e : Phase := ⟨1,by simp⟩
  let s := Set.range (fun p : Phase × Phase => score a b p.1 p.2)
  have bound : s ⊆ Set.Iic (finrank ℂ (Op E)) := by
    rintro _ ⟨p,rfl⟩;exact LinearMap.finrank_range_le _
  obtain ⟨m,⟨⟨z,w⟩,rfl⟩,mx⟩ := Set.exists_max_image s id
    ((Set.finite_Iic _).subset bound) ⟨_,(Set.mem_range_self (e,e))⟩
  have h (i j) : score a b i j ≤ score a b z w := mx _ ⟨(i,j),rfl⟩
  refine ⟨z,w,?_,?_⟩
  · obtain ⟨v,c,l,t⟩ := a.move b z
    apply Lim.smooth (a := fun n => (round a b (v n) w).A) (c := c)
    · exact l.post (b.A w)
    · have j := t.post (b.A w)
      simp only [LinearMap.comp_smul,LinearMap.comp_sub] at j
      exact j
    · exact fun n => h _ _
  · obtain ⟨v,c,l,t⟩ := b.move a w
    apply Lim.smooth (a := fun n => (round a b z (v n)).A) (c := c)
    · exact l.pre (a.A z)
    · have j := t.pre (a.A z)
      have eq : (b.grad w).comp (a.A z) = (round a b z w).A * far a b z w :=
        LinearMap.ext (transport a b z w)
      simp only [LinearMap.smul_comp,LinearMap.sub_comp,eq] at j
      exact j
    · exact fun n => h _ _
#print axioms transport
#print axioms best
end Motion
end
end

/- Shot.lean -/
section
open Module LinearMap Submodule Motion
open scoped InnerProductSpace
namespace ConfinementClock.Device
noncomputable section
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} {M : Device H d} {i : V} {b : Bool} {S D : Space H}
def Pass (M : Device H d) (b : Bool) (S D : Space H)
    (u : M.pitch b D →ₗ[ℂ] M.pitch b S) :=
  ∀ (x : M.pitch b D) (B : Space H), Keeps (M.cycleOp (!b)) B → M.cycleOp (!b) (x:H) ∈ B →
    (u x : H) ∈ B.map (M.T b)
structure Shot (M : Device H d) (b : Bool) (S D : Space H)
    (A : M.pitch b D →ₗ[ℂ] M.pitch b S) where
  op : M.pitch b D →ₗ[ℂ] M.pitch b S
  mark : Prop
  base : ¬ mark → op = A
  pass : mark → Pass M b S D op
namespace Shot
variable {A : M.pitch b D →ₗ[ℂ] M.pitch b S}
def empty (A : M.pitch b D →ₗ[ℂ] M.pitch b S) : Shot M b S D A :=
  ⟨A,False,fun _ => rfl,False.elim⟩
def tag (A : M.pitch b D →ₗ[ℂ] M.pitch b S) {u} (p : Pass M b S D u) : Shot M b S D A :=
  ⟨u,True,fun h => False.elim (h trivial),fun _ => p⟩
lemma kills (t : Shot M b S D A) (h : t.mark) (x : M.pitch b D) (e : M.cycleOp (!b) (x:H) = 0) :
    t.op x = 0 := by
  have v := t.pass h x ⊥ (by intro a ha;rw [show a = 0 from ha,map_zero];exact zero_mem _) e
  rw [Submodule.map_bot] at v
  exact Subtype.ext v
end Shot
namespace Pair
variable (f : M.Pair i b S D) (g : M.Pair (step i b) b D S)
lemma diffWave (z : Phase) (x : M.pitch b D) (B : Space H) (k : Keeps (M.cycleOp (!b)) B)
    (u : M.cycleOp (!b) (x:H) ∈ B) : f.wave g z x - (x:H) ∈ B := by
  let W := B.comap S.subtype
  have h : Keeps (f.line z) W := by
    intro v hv
    change (v:H) - z.val • M.cycleOp (!b) (v:H) ∈ B
    exact sub_mem hv (smul_mem _ _ (k _ hv))
  let y := (f.loop z).symm (g.entry x) - g.entry x
  have a : f.line z y ∈ W := by
    rw [show f.line z y = g.entry x - f.line z (g.entry x) from
      (map_sub (f.line z) _ _).trans (congrArg (fun r => r - f.line z (g.entry x))
        ((f.loop z).apply_symm_apply (g.entry x)))]
    change (x:H) - ((x:H) - z.val • M.cycleOp (!b) (x:H)) ∈ B
    rw [sub_sub_cancel];exact smul_mem _ _ u
  obtain ⟨v,hv,eq⟩ := ontoKeep h (f.faithful z) _ a
  exact (show y ∈ W from f.faithful z eq ▸ hv)
lemma ripple (z : Phase) {B : Space H} (k : Keeps (M.cycleOp (!b)) B)
    (x : M.pitch b D) (u : (x:H) ∈ B) : (f.feed g z x : H) ∈ B.map (M.T b) := by
  have q := f.diffWave g z x B k (k _ u)
  exact ⟨_,(sub_mem_iff_left _ u).mp q,rfl⟩
lemma gradPass (z : Phase) : Pass M b S D ((f.leg g).grad z) := by
  obtain ⟨w,c,_,l⟩ := (f.leg g).move (g.leg f.flip) z
  intro x B k u
  apply l.mem x ((B.map (M.T b)).comap (M.pitch b S).subtype)
  intro n
  have t := sub_mem (f.diffWave g (w n) x B k u) (f.diffWave g z x B k u)
  rw [sub_sub_sub_cancel_right] at t
  change c n • (M.T b (f.wave g (w n) x) - M.T b (f.wave g z x)) ∈ B.map (M.T b)
  rw [← map_sub];exact smul_mem _ _ ⟨_,t,rfl⟩
#print axioms diffWave
#print axioms ripple
#print axioms gradPass
end Pair
end
end ConfinementClock.Device
end

/- March.lean -/
section
open Module LinearMap Submodule Motion
open scoped InnerProductSpace
namespace ConfinementClock.Device
noncomputable section
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} (M : Device H d)
lemma clear {b n a c x} (h : x ∈ M.guard b n a c) : x ∈ M.ready b n := by
  induction n generalizing a c x with
  | zero => exact mem_top
  | succ n ih =>
    rw [ready]
    refine ⟨ih (M.crossGuard h),?_⟩
    have t := M.mark h
    by_cases e : c
    · simp [guard,e] at t
      change M.cycleOp (!b) x ∈ M.shield b ((n+1)/2)
      rw [t];exact zero_mem _
    · simpa [guard,e] using t
lemma loosen {b n a c x} (h : x ∈ M.guard b n True c) : x ∈ M.guard b n a c := by
  by_cases e : c
  · simp [guard,e] at h
    rw [h];exact zero_mem _
  by_cases v : a
  · simpa [v] using h
  simpa [guard,v,e] using M.clear h
lemma stay (b n a c) : Keeps (M.cycleOp (!b)) (M.guard b (n+1) a c) :=
  fun _ h => M.loosen (M.mark h)
variable {M} {i : V} {b : Bool} {S D : Space H}
namespace Pair
variable (f : M.Pair i b S D) (g : M.Pair (step i b) b D S)
lemma march {z : Phase} {n : ℕ} {a c : Prop} (t : Shot M b S D (f.feed g z))
    {x : M.pitch b D} (h : (x:H) ∈ M.guard b (n+1) a c) :
    (t.op x : H) ∈ M.guard b n c (a ∨ t.mark) := by
  by_cases e : t.mark
  · obtain ⟨y,hy,q⟩ := t.pass e x _ (M.stay b n True c) (M.mark h)
    rw [← q]
    simpa [e] using M.crossGuard hy
  · rw [t.base e]
    obtain ⟨y,hy,q⟩ := f.ripple g z (M.stay b n a c) x h
    rw [← q]
    simpa [e] using M.crossGuard hy
end Pair
abbrev Duo (M : Device H d) (b : Bool) (S D : Space H)
    (A : M.pitch b D →ₗ[ℂ] M.pitch b S) (B : M.pitch b S →ₗ[ℂ] M.pitch b D) :=
    Shot M b S D A × Shot M b D S B
namespace Duo
variable {A : M.pitch b D →ₗ[ℂ] M.pitch b S} {B : M.pitch b S →ₗ[ℂ] M.pitch b D}
def act (t : Duo M b S D A B) : Op (M.pitch b D) := t.2.op.comp t.1.op
def left (t : Duo M b S D A B) := t.1.mark
def right (t : Duo M b S D A B) := t.2.mark
end Duo
namespace Pair
open Duo Sharp
variable (f : M.Pair i b S D) (g : M.Pair (ConfinementClock.step i b) b D S)
lemma mixed {z w : Phase} {r} {x : M.pitch b D} (h : (x:H) ∈ M.ready b (2*r))
    (l : List (Duo M b S D (f.feed g z) (g.feed f.flip w))) (e : l.length ≤ r)
    (p : hit left l) (q : hit right l) :
    prod act l (x : M.pitch b D) = 0 := by
  suffices ∀ (a c : Prop) (v : M.pitch b D), (v:H) ∈ M.guard b (2*r) a c →
      (a ∨ hit left l) → (c ∨ hit right l) → prod act l v = 0 by
    exact this False False x (by simpa [guard] using h) (.inr p) (.inr q)
  clear p q h
  induction l generalizing r with
  | nil =>
    intro a c v hv p q
    simp [hit] at p q
    simp [guard,p,q] at hv
    exact hv
  | cons t l ih =>
    intro a c v hv p q
    cases r with
    | zero => simp at e
    | succ r =>
      rw [show 2*(r+1) = 2*r+1+1 by omega] at hv
      have u := f.march g t.1 hv
      have y := g.march f.flip t.2 u
      apply ih (Nat.le_of_succ_le_succ e) _ _ _ y
      · simp only [hit,List.mem_cons,left] at p ⊢;aesop
      · simp only [hit,List.mem_cons,right] at q ⊢;aesop
#print axioms march
#print axioms mixed
end Pair
end
end ConfinementClock.Device
end

/- Quiet.lean -/
section
open Module LinearMap Submodule Motion
open scoped InnerProductSpace
namespace ConfinementClock.Device
noncomputable section
open Duo Sharp
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} {M : Device H d} {i : V} {b : Bool} {S D : Space H}
def Link (M : Device H d) (b : Bool) (S D : Space H)
    (A : M.pitch b D →ₗ[ℂ] M.pitch b S) (p : Prop)
    (X : Space (M.pitch b D)) (Y : Space (M.pitch b S)) : Prop :=
  ∀ x ∈ X, ∀ t : Shot M b S D A, t.op x ∈ Y ∧ (p → t.mark → t.op x = 0)
namespace Pair
variable (f : M.Pair i b S D) (g : M.Pair (ConfinementClock.step i b) b D S)
lemma faithfulFeed (z : Phase) : Function.Injective (f.feed g z) := by
  intro x y e
  apply sub_eq_zero.mp
  apply (inner_self_eq_zero (𝕜 := ℂ)).mp
  rw [← f.lossless g z,map_sub,e,sub_self,inner_zero_left]
lemma links {z w : Phase} {p q : Prop} {x : M.pitch b D}
    (h : ∀ l : List (Duo M b S D (f.feed g z) (g.feed f.flip w)),
      ((p ∧ hit left l) ∨ (q ∧ hit right l)) → prod act l x = 0) :
    ∃ X Y, x ∈ X ∧ Link M b S D (f.feed g z) p X Y ∧ Link M b D S (g.feed f.flip w) q Y X := by
  let A := f.feed g z
  let B := g.feed f.flip w
  let X := ⨅ l : List (Duo M b S D A B), ⨅ (_ : (p ∧ hit left l) ∨ (q ∧ hit right l)), ker (prod act l)
  let Y := ⨅ t : Shot M b D S B, (X.comap t.op ⊓ ⨅ (_ : q ∧ t.mark), ker t.op)
  have xx (v) : v ∈ X ↔ ∀ l : List (Duo M b S D A B),
      ((p ∧ hit left l) ∨ (q ∧ hit right l)) → prod act l v = 0 := by simp [X]
  have yy (v) : v ∈ Y ↔ ∀ t : Shot M b D S B,
      t.op v ∈ X ∧ (q ∧ t.mark → t.op v = 0) := by simp [Y]
  refine ⟨X,Y,(xx x).mpr h,?_,?_⟩
  · intro v hv t
    have u := (xx _).mp hv
    constructor
    · apply (yy _).mpr
      intro s
      constructor
      · apply (xx _).mpr
        intro l e
        apply u ((t,s)::l)
        rcases e with ⟨a,j,m,r⟩|⟨a,j,m,r⟩
        · exact Or.inl ⟨a,j,List.mem_cons_of_mem _ m,r⟩
        · exact Or.inr ⟨a,j,List.mem_cons_of_mem _ m,r⟩
      · rintro ⟨a,k⟩
        exact u [(t,s)] (Or.inr ⟨a,_,List.mem_singleton_self _,k⟩)
    · intro a k
      apply g.faithfulFeed f.flip w
      rw [map_zero]
      exact u [(t,Shot.empty B)] (Or.inl ⟨a,_,List.mem_singleton_self _,k⟩)
  · intro v hv t
    obtain ⟨a,c⟩ := (yy _).mp hv t
    exact ⟨a,fun r s => c ⟨r,s⟩⟩
#print axioms faithfulFeed
#print axioms links
end Pair
end
end ConfinementClock.Device
end

/- Raw.lean -/
section
open Module LinearMap Submodule Motion
open scoped InnerProductSpace
namespace ConfinementClock.Device.Pair
noncomputable section
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} {M : Device H d} {i : V} {b : Bool} {S D : Space H}
variable (f : M.Pair i b S D) (g : M.Pair (step i b) b D S)
include f g in
lemma repeated (j : ℕ) (x : M.pitch b D) :
    (M.cycleOp (!b)^j) (x:H) ∈ S := by
  induction j with
  | zero => rw [pow_zero,one_apply_eq_self];exact g.receive x.property
  | succ j ih => rw [pow_succ',mul_apply_eq_comp];exact f.bounce _ ih
def raw (j : ℕ) : M.pitch b D →ₗ[ℂ] M.pitch b S :=
  ((M.T b).comp ((M.cycleOp (!b)^j).comp (M.pitch b D).subtype)).codRestrict _
    (fun x => ⟨_,f.repeated g j x,rfl⟩)
lemma rawPass (j : ℕ) : Pass M b S D (f.raw g (j+1)) := by
  intro x B k u
  have a : (M.cycleOp (!b)^(j+1)) (x:H) ∈ B := by
    induction j with
    | zero => rw [zero_add,pow_one];exact u
    | succ j ih => rw [pow_succ',mul_apply_eq_comp];exact k _ ih
  exact ⟨_,a,rfl⟩
lemma basePass (z : Phase) : Pass M b S D (f.feed g z - f.raw g 0) := by
  intro x B k u
  refine ⟨_,f.diffWave g z x B k u,?_⟩
  change M.T b (f.wave g z x - (x:H)) =
    M.T b (f.wave g z x) - M.T b ((M.cycleOp (!b)^0) (x:H))
  rw [map_sub,pow_zero,one_apply_eq_self]
variable {z : Phase} {p : Prop} {X : Space (M.pitch b D)} {Y : Space (M.pitch b S)}
lemma physical (h : Link M b S D (f.feed g z) p X Y) {x} (v : x ∈ X) (j) :
    f.raw g j x ∈ Y := by
  cases j with
  | zero =>
    have a : f.feed g z x ∈ Y := (h _ v (Shot.empty _)).1
    have q : (f.feed g z - f.raw g 0) x ∈ Y := (h _ v (Shot.tag _ (f.basePass g z))).1
    rw [LinearMap.sub_apply] at q
    exact (sub_mem_iff_right _ a).mp q
  | succ j => exact (h _ v (Shot.tag _ (f.rawPass g j))).1
lemma ban (h : Link M b S D (f.feed g z) p X Y) {x} (v : x ∈ X) (a : p) :
    M.T (!b) (x:H) = 0 := by
  have u : (f.leg g).grad z x = 0 := (h _ v (Shot.tag _ (f.gradPass g z))).2 a trivial
  have k : gram (f.echo g z) x = 0 := f.faithfulFeed g z (u.trans (map_zero _).symm)
  have e := (f.dark g z x).mp ((gramZero _ _).mp k)
  apply M.inj
  rw [map_zero,f.returnU (g.receive x.property),e]
#print axioms repeated
#print axioms rawPass
#print axioms basePass
#print axioms physical
#print axioms ban
end
end ConfinementClock.Device.Pair
end

/- Split.lean -/
section
open Module LinearMap Submodule Motion
open scoped InnerProductSpace
namespace ConfinementClock.Device.Pair
noncomputable section
open Duo Sharp
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} {M : Device H d} {i : V} {b : Bool} {S D : Space H}
variable (f : M.Pair i b S D) (g : M.Pair (ConfinementClock.step i b) b D S)
set_option maxHeartbeats 2400000
lemma divide {x : M.pitch b D} (h : (x:H) ∈ M.ready b (2*finrank ℂ (M.pitch b D))) :
    ∃ (z w : Phase) (u v : M.pitch b D), x = u+v ∧
      (∀ l : List (Duo M b S D (f.feed g z) (g.feed f.flip w)), hit left l → prod act l u = 0) ∧
      (∀ l : List (Duo M b S D (f.feed g z) (g.feed f.flip w)), hit right l → prod act l v = 0) := by
  let a := f.leg g
  let c := g.leg f.flip
  obtain ⟨z,w,p,q⟩ := best a c
  let A := f.feed g z
  let B := g.feed f.flip w
  let e := Shot.empty (M := M) (b := b) (S := S) (D := D) A
  let j := Shot.empty (M := M) (b := b) (S := D) (D := S) B
  let t := Shot.tag A (f.gradPass g z)
  let s := Shot.tag B (g.gradPass f.flip w)
  refine ⟨z,w,?_⟩
  apply TP.Uni.splitPorts (ι := Duo M b S D A B) act left right
    (round a c z w) (gram (a.C z)) (far a c z w) p q (gramPos _) (gramPos _)
    (le_refl _) (e,j) (t,j) (e,s) (t,s) rfl rfl
    (LinearMap.ext (transport a c z w))
    (LinearMap.ext (fun y => transport a c z w (gram (a.C z) y))) trivial trivial trivial trivial
  · intro m l r
    rw [act,m.1.base l,m.2.base r];rfl
  · intro m l y hy
    have k := (gramZero _ _).mp hy
    have v := m.1.kills l y ((f.dark g z y).mp k)
    rw [act,comp_apply,v,map_zero]
  · intro m r l y hy
    have k := (gramZero ((c.C w).comp (a.A z)) y).mp hy
    have v := m.2.kills r (A y) ((g.dark f.flip w (A y)).mp k)
    rw [act,comp_apply,m.1.base l];exact v
  · exact f.mixed g h
#print axioms divide
end
end ConfinementClock.Device.Pair
end

/- Arc.lean -/
section
open Module LinearMap Submodule Motion
open scoped InnerProductSpace
namespace ConfinementClock.Device.Pair
noncomputable section
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} {M : Device H d} {i : V} {b : Bool} {S D : Space H}
variable (f : M.Pair i b S D) (g : M.Pair (step i b) b D S)
set_option maxHeartbeats 1400000
lemma confined {z w : Phase} {p q : Prop} {X : Space (M.pitch b D)} {Y : Space (M.pitch b S)}
    (h : Link M b S D (f.feed g z) p X Y)
    (k : Link M b D S (g.feed f.flip w) q Y X)
    {c : V} (a : c = i ∨ p) (t : c = step i b ∨ q) (e : c = i ∨ c = step i b)
    {x} (v : x ∈ X) (n j : ℕ) :
    (M.cycleOp (!b)^j) (x:H) ∈ M.safe (arc c) n ∧
    M.T (!b) ((M.cycleOp (!b)^j) (x:H)) ∈ M.safe (arc c) n := by
  induction n generalizing i S D X Y z w p q x j with
  | zero =>
    have l := f.loc _ (f.repeated g j x)
    have r : arc c i := by
      rcases e with rfl|rfl
      · exact Or.inl rfl
      · have geo : ∀ i b, arc (step i b) i := by decide +kernel
        exact geo _ _
    refine ⟨M.inside (s := arc c) l r,?_⟩
    rcases a with rfl|u
    · exact M.inside (s := arc _) (M.loc l (!b)) (by
        have geo : ∀ i b, arc i (step i b) := by decide +kernel
        exact geo _ _)
    · have y := f.ban g h v u
      cases j with
      | zero => rw [pow_zero,one_apply_eq_self,y];exact zero_mem _
      | succ j =>
        have z' : M.cycleOp (!b) (x:H) = 0 := by
          rw [cycleOp,mul_apply_eq_comp,y,map_zero]
        rw [pow_succ,mul_apply_eq_comp,z',map_zero,map_zero];exact zero_mem _
  | succ n ih =>
    have old := ih f g h k a t e v j
    have next := ih f g h k a t e v (j+1)
    have back' : M.Pair (step (step i b) b) b S D := f.flip
    have cross := ih g back' k h t (by rw [back];exact a) (by rw [back];exact e.elim Or.inr Or.inl)
      (f.physical g h v j) 0
    rw [pow_zero,one_apply_eq_self] at cross
    refine ⟨M.succ.mpr ⟨M.sub _ _ old.1,?_⟩,M.succ.mpr ⟨M.sub _ _ old.2,?_⟩⟩
    · intro r
      by_cases u : r = b
      · rw [u];exact cross.1
      have m : r = !b := by revert u; cases r <;> cases b <;> decide
      rw [m];exact old.2
    · intro r
      by_cases u : r = b
      · rw [u,f.stop _ (f.repeated g j x)];exact zero_mem _
      have m : r = !b := by revert u; cases r <;> cases b <;> decide
      rw [m]
      rw [pow_succ',mul_apply_eq_comp] at next
      exact next.1

include f g in
lemma discharge {x : M.pitch b D} (h : (x:H) ∈ M.ready b (2*finrank ℂ (M.pitch b D))) :
    (x:H) ∈ M.trap (step i b) ⊔ M.trap i := by
  obtain ⟨z,w,u,v,eq,hu,hv⟩ := f.divide g h
  obtain ⟨X,Y,m,j,k⟩ := f.links g (z := z) (w := w) (p := True) (q := False) (x := u)
    (by intro l a;exact hu l (a.resolve_right (fun e => e.1)).2)
  obtain ⟨P,Q,r,s,t⟩ := f.links g (z := z) (w := w) (p := False) (q := True) (x := v)
    (by intro l a;exact hv l (a.resolve_left (fun e => e.1)).2)
  have a := (f.confined g j k (c := step i b) (.inr trivial) (.inl rfl) (.inr rfl) m (3*d) 0).1
  have c := (f.confined g s t (c := i) (.inl rfl) (.inr trivial) (.inl rfl) r (3*d) 0).1
  rw [pow_zero,one_apply_eq_self] at a c
  exact Submodule.mem_sup.mpr ⟨_,a,_,c,congrArg Subtype.val eq.symm⟩
#print axioms confined
#print axioms discharge
end
end ConfinementClock.Device.Pair
end

/- TwoPort.lean -/
section
open Module LinearMap Submodule
open scoped InnerProductSpace
namespace ConfinementClock.Device
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} (M : Device H d)
set_option maxHeartbeats 1600000
theorem directedSharp : M.Directed (2*d+1) := by
  intro i b x l o h
  obtain ⟨S,D,m,f,g⟩ := M.fourSite l o h
  let r := finrank ℂ (M.pitch b S)
  let k := d-r
  let z : Phase := ⟨1,by simp⟩
  have c : r ≤ finrank ℂ (M.pitch b D) :=
    LinearMap.finrank_le_finrank_of_injective (g.faithfulFeed f.flip z)
  have a := f.budget g
  have t := g.budget f.flip
  have u : finrank ℂ (M.sideSpace b D) ≤ k := by unfold k r;omega
  have v : finrank ℂ (M.sideSpace b S) ≤ k := by unfold k;omega
  have live : M.Live (2*d+1) i x (fun _ => True) := by
    intro w hw ne
    obtain ⟨j,e⟩ := (M.test_iff _ _ _).mp h w hw ne
    exact ⟨rot 0 i j,trivial,by simpa only [rotSelf] using rotWalk 0 i j 0 w e⟩
  have first := M.nextLive live b
  have len : 2*d = 2*r + 2*k := by unfold k r;omega
  rw [len] at first
  have pass := g.start f.flip u v (f.across _ m) first
    (fun j e => by rw [back];exact e.2)
  let y : M.pitch b S := ⟨M.T b x,x,m,rfl⟩
  have ans := g.discharge f.flip (x := y) pass
  rw [back] at ans
  exact ans

/-- Two-Port Visibility. All dimensions, with only the Device axioms. -/
theorem twoPortVisibility : ker (M.effect (2*d+1) covered) = M.total :=
  (M.directedCriterion (2*d)).mpr M.directedSharp
#print axioms directedSharp
#print axioms twoPortVisibility
end ConfinementClock.Device
end

/- Uniform.lean -/
section
open Module LinearMap Submodule
namespace ConfinementClock.Device
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} (M : Device H d)

lemma cutWord (c i : V) (w : List Bool) (b : Bool) :
    walk c i (w ++ [b]) → walk c i w := by
  induction w generalizing i with
  | nil => exact fun h => h.1
  | cons a w ih => exact fun h => ⟨h.1,ih _ h.2⟩

lemma appendMove (w : List Bool) (b : Bool) (x : H) :
    M.K (w ++ [b]) x = M.T b (M.K w x) := by
  induction w generalizing x with
  | nil => rfl
  | cons a w ih => exact ih _

lemma visibilityDown (n : ℕ) :
    ker (M.effect (n+1) covered) ≤ ker (M.effect n covered) := by
  intro x hx
  apply (M.test_iff _ _ _).mpr
  intro w hw ne
  by_contra h
  have kill (b) : M.T b (M.K w x) = 0 := by
    by_contra e
    obtain ⟨c,hc⟩ := (M.test_iff _ _ _).mp hx (w ++ [b]) (by simp [hw])
      (by rw [M.appendMove];exact e)
    exact h ⟨c,cutWord c 0 w b hc⟩
  apply ne
  apply M.inj
  rw [map_zero,M.split false,kill,kill,add_zero]

theorem visibilityAfter (n : ℕ) (h : 2*d+1 ≤ n) :
    ker (M.effect n covered) = M.total := by
  refine le_antisymm ?_ (M.trapAll n)
  have dec : Antitone (fun j => ker (M.effect j covered)) := antitone_nat_of_succ_le M.visibilityDown
  exact (dec h).trans M.twoPortVisibility.le

def settles (d n : ℕ) : Prop :=
  ∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
    (M : Device H d) (m : ℕ), n ≤ m → ker (M.effect m covered) = M.total

noncomputable def horizon (d : ℕ) : ℕ := sInf {n | settles d n}
theorem twoPortHorizon (d : ℕ) : settles d (horizon d) ∧ horizon d ≤ 2*d+1 := by
  have t : 2*d+1 ∈ {n | settles d n} := by
    intro H _ _ _ M m h
    exact M.visibilityAfter m h
  exact ⟨Nat.sInf_mem ⟨_,t⟩,Nat.sInf_le t⟩
#print axioms cutWord
#print axioms appendMove
#print axioms visibilityDown
#print axioms visibilityAfter
#print axioms twoPortHorizon
end ConfinementClock.Device
end
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Sharp.bondSeparation
#print axioms TP.Uni.splitPorts
#print axioms ConfinementClock.Device.Shot.kills
#print axioms ConfinementClock.Device.clear
#print axioms ConfinementClock.Device.loosen
#print axioms ConfinementClock.Device.stay
#check @ConfinementClock.Device.twoPortVisibility
#check ConfinementClock.Device.twoPortHorizon

/- The matching lower bound. -/
open Module LinearMap Submodule ConfinementClock ConfinementClock.Device
open scoped InnerProductSpace
noncomputable section
namespace LastTick
variable {n : ℕ}
abbrev Slot (n : ℕ) := V × Fin (n+1)
abbrev H (n : ℕ) := EuclideanSpace ℂ (Slot n)
def odd (i : V) := decide (i.val % 2 = 1)
def bump (k : Fin (n+1)) : Fin (n+1) :=
  if e : k.val < n then ⟨k.val+1,by omega⟩ else 0
def color (p : Slot n) : Bool := odd p.1 && decide (p.2.val = n)
def tick (p : Slot n) : Slot n :=
  (step p.1 (color p), if odd p.1 then bump p.2 else p.2)
lemma twice (i : V) (k : Fin (n+1)) :
    tick (tick (i,k)) = (if k.val = n then i+2 else i,bump k) := by
  have flip : ∀ i b, odd (step i b) = !odd i := by decide +kernel
  have geo : ∀ (i : V) (b : Bool), step (step i (odd i && b)) ((!odd i) && b) =
      (if b then i+2 else i) := by decide +kernel
  simp only [tick,color,flip]
  have a := geo i (decide (k.val=n))
  cases h : odd i <;> simp [h] at a ⊢ <;> exact a
lemma bumpInj : Function.Injective (@bump n) := by
  intro i j h
  apply Fin.ext
  unfold bump at h
  split at h <;> split at h <;> simp at h <;> omega
lemma tickInj : Function.Injective (@tick n) := by
  rintro ⟨i,k⟩ ⟨j,l⟩ e
  have a := congrArg tick e
  rw [twice,twice,Prod.mk.injEq] at a
  obtain rfl := bumpInj a.2
  by_cases t : k.val = n <;> simp [t] at a <;> rw [a]
def perm (n : ℕ) : Equiv.Perm (Slot n) :=
  Equiv.ofBijective tick (Finite.injective_iff_bijective.mp tickInj)
lemma run (i : V) (k : Fin (n+1)) (t : ℕ) (h : k.val+t ≤ n) :
    tick^[2*t] (i,k) = (i,⟨k.val+t,by omega⟩) := by
  induction t with
  | zero => rfl
  | succ t ih =>
    rw [Nat.mul_succ,Nat.add_comm,Function.iterate_add_apply,ih (by omega)]
    change tick (tick _) = _
    rw [twice]
    have j : k.val+t < n := by omega
    simp [bump,j,j.ne,Nat.add_assoc]
lemma leave (i : V) (k : Fin (n+1)) :
    tick^[2*(n-k.val)+2] (i,k) = (i+2,0) := by
  rw [Nat.add_comm, Function.iterate_add_apply, run i k _ (by omega)]
  change tick (tick _) = _
  rw [twice]
  simp [bump, show k.val+(n-k.val) = n by omega]

def pin (i : V) : Op (H n) where
  toFun x := WithLp.toLp 2 fun p => if p.1 = i then x p else 0
  map_add' x y := by
    ext p
    change (if p.1 = i then x p + y p else 0) =
      (if p.1 = i then x p else 0) + (if p.1 = i then y p else 0)
    split <;> simp
  map_smul' a x := by
    ext p
    change (if p.1 = i then a * x p else 0) = a * (if p.1 = i then x p else 0)
    split <;> simp
lemma pinAt (i : V) (x : H n) (p) : pin i x p = if p.1 = i then x p else 0 := rfl

def roll : Op (H n) where
  toFun x := WithLp.toLp 2 fun p => x ((perm n).symm p)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

def part (b : Bool) : Op (H n) where
  toFun x := WithLp.toLp 2 fun p => if color ((perm n).symm p) = b then x ((perm n).symm p) else 0
  map_add' x y := by
    ext p
    let j := (perm n).symm p
    change (if color j = b then x j + y j else 0) =
      (if color j = b then x j else 0) + (if color j = b then y j else 0)
    split <;> simp
  map_smul' a x := by
    ext p
    let j := (perm n).symm p
    change (if color j = b then a * x j else 0) = a * (if color j = b then x j else 0)
    split <;> simp
lemma rollAt (x : H n) (p) : roll x (tick p) = x p := by
  change x ((perm n).symm (perm n p)) = _
  rw [Equiv.symm_apply_apply]
lemma partAt (b : Bool) (x : H n) (p) :
    part b x (tick p) = if color p = b then x p else 0 := by
  change (if color ((perm n).symm (perm n p)) = b then x ((perm n).symm (perm n p)) else 0) = _
  rw [Equiv.symm_apply_apply]
lemma rank (i : V) : finrank ℂ (range (@pin n i)) = n+1 := by
  let r : range (@pin n i) →ₗ[ℂ] (Fin (n+1) → ℂ) :=
    { toFun := fun x k => x.val (i,k)
      map_add' := by intros;rfl
      map_smul' := by intros;rfl }
  have t : Function.Injective r := by
    rintro ⟨_,x,rfl⟩ ⟨_,y,rfl⟩ e
    apply Subtype.ext
    ext ⟨j,k⟩
    by_cases h : j = i
    · subst j;exact congrFun e k
    · simp [pinAt,h]
  have u : Function.Surjective r := by
    intro x
    let a : H n := WithLp.toLp 2 fun p => x p.2
    refine ⟨⟨pin i a,a,rfl⟩,?_⟩
    funext k
    change pin i a (i,k) = x k
    rw [pinAt,ite_eq_left rfl]
  simpa using (LinearEquiv.ofBijective r ⟨t,u⟩).finrank_eq
lemma leavesEdge (i : V) (b : Bool) (S : Space (H n)) (loc : S ≤ room pin (edge i b))
    (inv : Keeps roll S) : S = ⊥ := by
  apply eq_bot_iff.mpr
  intro x hx
  change x = 0
  ext ⟨j,k⟩
  have observe (p : Slot n) (miss : ¬edge i b p.1) (y : H n) (hy : y ∈ S) : y p = 0 := by
    have z := congrArg (fun a : H n => a p) (room_iff.mp (loc hy) _ miss)
    simpa [pinAt] using z
  by_cases a : edge i b j
  · have keep (m : ℕ) : ∃ y ∈ S, y (tick^[m] (j,k)) = x (j,k) := by
      induction m with
      | zero => exact ⟨x,hx,rfl⟩
      | succ m ih =>
        obtain ⟨y,hy,e⟩ := ih
        refine ⟨roll y, inv _ hy,?_⟩
        rw [Function.iterate_succ_apply',rollAt,e]
    obtain ⟨y,hy,e⟩ := keep (2*(n-k.val)+2)
    rw [leave] at e
    have miss : ¬edge i b (j+2) :=
      (by decide +kernel : ∀ i b j, edge i b j → ¬edge i b (j+2)) i b j a
    exact e.symm.trans (observe (j+2,0) miss y hy)
  · exact observe (j,k) a x hx

def model (n : ℕ) : Device (H n) (n+1) where
  pos := by omega
  P := pin
  T := part
  U := roll
  uni := by
    apply LinearMap.ext
    intro x
    apply ext_inner_left ℂ
    intro y
    change ⟪y,star roll (roll x)⟫_ℂ = ⟪y,x⟫_ℂ
    rw [star_eq_adjoint,adjoint_inner_right,PiLp.inner_apply,PiLp.inner_apply]
    exact Equiv.sum_comp (perm n).symm (fun i => ⟪y i,x i⟫_ℂ)
  split := by
    intro b x
    ext j
    obtain ⟨p,rfl⟩ := (Finite.injective_iff_surjective.mp (@tickInj n)) j
    simp only [PiLp.add_apply,partAt,rollAt]
    cases b <;> cases color p <;> simp
  sum := by
    intro x
    ext j
    rw [show (∑ i, pin i x) j = ∑ i, pin i x j from map_sum
      (EuclideanSpace.proj j : H n →L[ℂ] ℂ) (fun i => pin i x) Finset.univ]
    simp [pinAt]
  orth := by
    intro i j x
    ext k
    by_cases e : i = j
    · subst j; by_cases h : k.1 = i <;> simp [h,pinAt]
    · by_cases h : k.1 = i <;> simp [pinAt,h,e]
  herm := by
    intro i
    apply (LinearMap.isSymmetric_iff_isSelfAdjoint _).mp
    intro x y
    simp [PiLp.inner_apply,pinAt,apply_ite (starRingEnd ℂ),ite_mul,mul_ite]
  route := by
    intro i b x
    ext j
    obtain ⟨p,rfl⟩ := (Finite.injective_iff_surjective.mp (@tickInj n)) j
    rw [partAt,pinAt,pinAt,partAt]
    by_cases e : color p = b
    · have r : (tick p).1 = step i b ↔ p.1 = i := by
        change step p.1 (color p) = step i b ↔ _
        rw [e]
        exact (Function.LeftInverse.injective (g := fun i => step i b)
          (f := fun i => step i b) (fun i => back i b)).eq_iff
      simp only [ite_eq_left e,r]
    · simp only [ite_eq_right e,ite_self]
  size := rank
  fair := leavesEdge
def ket (p : Slot n) : H n := EuclideanSpace.single p 1
lemma ket_ne (p : Slot n) : ket p ≠ 0 := by
  intro h
  have e := congrArg (fun x : H n => x p) h
  simp [ket] at e
lemma advance (p : Slot n) (b : Bool) : (model n).T b (ket p) =
    if color p = b then ket (tick p) else 0 := by
  ext j
  obtain ⟨q,rfl⟩ := (Finite.injective_iff_surjective.mp (@tickInj n)) j
  change part b (ket p) (tick q) = _
  rw [partAt]
  by_cases e : q = p
  · subst q;split <;> simp [ket]
  · have z : tick q ≠ tick p := fun h => e (tickInj h)
    by_cases u : color p = b <;> simp [u,ket,e,z]

lemma routeWalk (p : Slot n) (w : List Bool) (c : V)
    (h : (model n).K w (ket p) ≠ 0) :
    walk c p.1 w ↔ ∀ t ≤ w.length, arc c (tick^[t] p).1 := by
  induction w generalizing p with
  | nil =>
    simp [walk]
  | cons b w ih =>
    rw [Device.cons,advance] at h
    by_cases z : color p = b
    · rw [ite_eq_left z] at h
      have e : step p.1 b = (tick p).1 := by rw [← z];rfl
      rw [walk,e,ih (tick p) h]
      constructor
      · rintro ⟨a,u⟩ (_|t) ht
        · exact a
        rw [Function.iterate_succ_apply]
        exact u t (Nat.le_of_succ_le_succ ht)
      · intro a
        refine ⟨a 0 (Nat.zero_le _),fun t ht => ?_⟩
        exact (Function.iterate_succ_apply tick t p) ▸ a (t+1) (Nat.succ_le_succ ht)
    · rw [ite_eq_right z,map_zero] at h
      contradiction

lemma itinerary (p : Slot n) (m : ℕ) :
    ∃ w : List Bool, w.length = m ∧ (model n).K w (ket p) ≠ 0 := by
  induction m generalizing p with
  | zero => exact ⟨[],rfl,ket_ne p⟩
  | succ m ih =>
    obtain ⟨w,e,h⟩ := ih (tick p)
    refine ⟨color p::w,by simp [e],?_⟩
    rw [Device.cons,advance,ite_eq_left rfl]
    exact h

def first (n : ℕ) : Slot n := (0,0)
lemma middle (n : ℕ) : tick^[2*(n+1)] (first n) = (2,0) := by
  simpa only [Fin.val_zero,Nat.sub_zero,Nat.mul_succ,first,show (0:V)+2 = 2 from rfl] using
    leave (0:V) (0 : Fin (n+1))
lemma early (n t : ℕ) (h : t ≤ 2*(n+1)) :
    arc 1 (tick^[t] (first n)).1 := by
  by_cases e : t = 2*(n+1)
  · rw [e,middle];exact (by decide : arc 1 2)
  let k := t / 2
  have r := run (0:V) (0 : Fin (n+1)) k (by simp [k];omega)
  change tick^[2*k] (first n) = _ at r
  have z : t = 2*k ∨ t = 2*k+1 := by unfold k;omega
  rcases z with j|j
  · rw [j,r];exact (by decide : arc 1 0)
  · rw [j,Function.iterate_succ_apply',r]
    exact (by decide : arc 1 1)
lemma late (n : ℕ) (c : V) (h : ∀ t ≤ 2*(n+1)+1, arc c (tick^[t] (first n)).1) : False := by
  have a : arc c 0 := h 0 (by omega)
  have b := h (2*(n+1)+1) le_rfl
  rw [Function.iterate_succ_apply',middle] at b
  have e : (tick ((2,0) : Slot n)).1 = 3 := by
    simp only [tick,color,show odd 2 = false by decide,Bool.false_and]
    decide
  rw [e] at b
  exact (by decide +kernel : ∀ c, arc c 0 → ¬ arc c 3) c a b

theorem short (n : ℕ) : ket (first n) ∈ ker ((model n).effect (2*(n+1)) covered) := by
  apply ((model n).test_iff _ _ _).mpr
  intro w hw z
  refine ⟨1,(routeWalk (first n) w 1 z).mpr ?_⟩
  rw [hw]
  exact early n

theorem long (n : ℕ) : ket (first n) ∉ ker ((model n).effect (2*(n+1)+1) covered) := by
  intro h
  obtain ⟨w,l,v⟩ := itinerary (first n) (2*(n+1)+1)
  obtain ⟨c,a⟩ := ((model n).test_iff _ _ _).mp h w l v
  have e := (routeWalk (first n) w c v).mp a
  rw [l] at e
  exact late n c e

theorem witness (n : ℕ) : ket (first n) ∉ (model n).total :=
  fun h => long n ((model n).trapAll _ h)

theorem exact (d : ℕ) (hd : 1 ≤ d) : horizon d = 2*d+1 := by
  cases d with
  | zero => omega
  | succ n =>
    obtain ⟨e,u⟩ := twoPortHorizon (n+1)
    have h : 2*(n+1) < horizon (n+1) := by
      by_contra z
      have t := e (H n) (model n) (2*(n+1)) (by omega)
      exact witness n (t ▸ short n)
    omega
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms twoPortHorizon
#print axioms twice
#print axioms bumpInj
#print axioms tickInj
#print axioms run
#print axioms leave
#print axioms pinAt
#print axioms rollAt
#print axioms partAt
#print axioms rank
#print axioms leavesEdge
#print axioms model
#print axioms ket_ne
#print axioms advance
#print axioms routeWalk
#print axioms itinerary
#print axioms middle
#print axioms early
#print axioms late
#print axioms short
#print axioms long
#print axioms witness
#print axioms exact
#check exact
end LastTick
