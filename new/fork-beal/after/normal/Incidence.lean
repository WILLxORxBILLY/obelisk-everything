import Four
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Module.Pi

/-!
Affine families of resolving frames. Each direction labels one orthogonal
summand, with at most two disjoint presentations of exactly the same span.
All arguments use Report 17's symmetric table and its fourth-moment theorem.
-/

open Finset FourFrames
set_option autoImplicit false
namespace Incidence

variable {ι P : Type} [AddCommMonoid P]
variable {T : Table ι} {F H : P → Finset ι} {p q : P} {v w : ι}

def Quartic (T : Table ι) (F : P → Finset ι) : Prop :=
  ∀ p q, FourFrames.Zero T (F 0) (F p) (F q) (F (p + q))

def Active (F : P → Finset ι) (v : ι) : Prop := ∃ p, v ∈ F p

variable [DecidableEq ι]

def dir (F : P → Finset ι) (v : ι) (p : P) : Bit :=
  indicator (F p) v + indicator (F 0) v

def Affine (F : P → Finset ι) : Prop :=
  ∀ v p q, dir F v (p+q) = dir F v p + dir F v q

theorem quartic_iff (sep : Separated T) (fr : ∀ p, Frame T (F p)) :
    Quartic T F ↔ Affine F := by
  have bit : ∀ a b c d : Bit, a+b+c+d=0 ↔ d+a=(b+a)+(c+a) := by decide
  constructor
  · intro h v p q
    exact (bit _ _ _ _).mp (four_frame (h p q) sep v)
  · intro h p q
    apply (four_iff (fr _) (fr _) (fr _) (fr _) sep).mpr
    intro v
    exact (bit _ _ _ _).mpr (h v p q)

theorem shift (h : Affine F) (v : ι) (p q : P) :
    indicator (F (p+q)) v = indicator (F p) v + dir F v q :=
  (show ∀ a b c d : Bit, d+a=(b+a)+c → d=b+c by decide) _ _ _ _ (h v p q)

theorem present {S : Finset ι} : indicator S v = 1 ↔ v ∈ S := by
  by_cases h : v ∈ S <;> simp [indicator,h]

theorem absent {S : Finset ι} : indicator S v = 0 ↔ v ∉ S := by
  by_cases h : v ∈ S <;> simp [indicator,h]

theorem local_step (h : Affine F) (hp : v ∈ F p) (hq : w ∈ F q)
    (hit : T.g v w ≠ 0) (t : P) (op : Ortho T (F p)) (oq : Ortho T (F q))
    (opt : Ortho T (F (p+t))) (oqt : Ortho T (F (q+t))) :
    dir F v t = dir F w t := by
  by_cases e : v = w
  · rw [e]
  have dis {s : P} (o : Ortho T (F s)) (a : v ∈ F s) (b : w ∈ F s) :
      False := hit (o.sep _ a _ b e)
  have excl (s : P) (o : Ortho T (F (s+t))) : indicator (F s) v + dir F v t = 1 →
      indicator (F s) w + dir F w t = 1 → False := by
    rw [← shift h, ← shift h, present, present]
    exact dis o
  have ep := excl p opt
  have eq := excl q oqt
  rw [present.mpr hp, absent.mpr (dis op hp)] at ep
  rw [present.mpr hq, absent.mpr (fun a => dis oq a hq)] at eq
  exact (show ∀ a b : Bit, (1+a=1 → 0+b=1 → False) →
    (0+a=1 → 1+b=1 → False) → a=b by decide) _ _ ep eq

theorem equal_dir (h : Affine F) (fr : ∀ p, Frame T (F p))
    (hv : Active F v) (hw : Active F w) (hit : T.g v w ≠ 0) :
    dir F v = dir F w := by
  obtain ⟨p,hp⟩ := hv
  obtain ⟨q,hq⟩ := hw
  funext t
  exact local_step h hp hq hit t (fr _).toOrtho (fr _).toOrtho (fr _).toOrtho (fr _).toOrtho

theorem complementary (h : Affine F) (fr : ∀ p, Frame T (F p))
    (hv : Active F v) (hw : Active F w) (hit : T.g v w ≠ 0) (ne : v ≠ w) (s : P) :
    indicator (F s) v + indicator (F s) w = 1 := by
  have e := equal_dir h fr hv hw hit
  obtain ⟨p,hp⟩ := hv
  have e₁ := congrFun e p
  have e₂ := congrFun e s
  unfold dir at e₁ e₂
  rw [present.mpr hp, absent.mpr (fun a => hit ((fr p).sep _ hp _ a ne))] at e₁
  exact (show ∀ a b c d : Bit, 1+a=0+b → c+a=d+b → c+d=1 by decide) _ _ _ _ e₁ e₂

theorem orthogonal (h : Affine F) (fr : ∀ p, Frame T (F p))
    (hv : Active F v) (hw : Active F w) (diff : dir F v ≠ dir F w) :
    T.g v w = 0 := by
  by_contra hit
  exact diff (equal_dir h fr hv hw hit)

variable {χ : P → Bit}

noncomputable def slice (F : P → Finset ι) (χ : P → Bit) (p : P) : Finset ι := by
  classical exact (F p).filter (fun i => dir F i = χ)

theorem mem_slice : v ∈ slice F χ p ↔ v ∈ F p ∧ dir F v = χ := by
  classical exact mem_filter

theorem same_slice (e : χ p = χ q) : slice F χ p = slice F χ q := by
  ext a
  rw [mem_slice, mem_slice]
  by_cases ha : dir F a = χ
  · rw [← ha] at e
    unfold dir at e
    rw [add_right_cancel_iff] at e
    rw [← present, ← present, e]
  · simp [ha]

theorem disjoint_slice (e : χ p ≠ χ q) : Disjoint (slice F χ p) (slice F χ q) := by
  rw [Finset.disjoint_left]
  intro a ha hb
  obtain ⟨hp,hd⟩ := mem_slice.mp ha
  obtain ⟨hq,_⟩ := mem_slice.mp hb
  apply e
  rw [← hd, dir, dir, present.mpr hp, present.mpr hq]

def column (T : Table ι) (v : ι) (y : ι) : Bit := T.g y v

def space (T : Table ι) (S : Finset ι) : Submodule Bit (ι → Bit) :=
  Submodule.span Bit (column T '' (S : Set ι))

theorem slice_span (h : Affine F) (fr : ∀ p, Frame T (F p))
    (hv : Active F v) (hd : dir F v = χ) (p : P) :
    column T v ∈ space T (slice F χ p) := by
  have expansion : column T v = ∑ a ∈ hitSet T v (F p), column T a := by
    funext y
    let ev : (ι → Bit) →+ Bit := { toFun := fun f => f y, map_zero' := rfl, map_add' := fun _ _ => rfl }
    exact ((fr p).sum_hits v y).symm.trans (map_sum ev (column T) (hitSet T v (F p))).symm
  rw [expansion]
  apply Submodule.sum_mem
  intro a ha
  obtain ⟨hp,hit⟩ := mem_filter.mp ha
  have link := equal_dir h fr hv (show Active F a from ⟨p,hp⟩) (by rw [hit]; decide)
  exact Submodule.subset_span ⟨a,mem_slice.mpr ⟨hp,link.symm.trans hd⟩,rfl⟩

theorem equal_span (h : Affine F) (fr : ∀ p, Frame T (F p)) (χ : P → Bit) (p q : P) :
    space T (slice F χ p) = space T (slice F χ q) := by
  have sub (x y : P) : space T (slice F χ x) ≤ space T (slice F χ y) := by
    apply Submodule.span_le.mpr
    rintro _ ⟨v,hv,rfl⟩
    obtain ⟨hx,hd⟩ := mem_slice.mp hv
    exact slice_span h fr ⟨x,hx⟩ hd y
  exact le_antisymm (sub p q) (sub q p)

def Generates (G : Finset P) : Prop :=
  ∀ p, ∃ S : Finset P, S ⊆ G ∧ ∑ x ∈ S, x = p

theorem from_samples (h : Affine F) (v : ι) (S : Finset P) :
    dir F v (∑ x ∈ S, x) = ∑ x ∈ S, dir F v x := by
  let d : P →+ Bit := { toFun := dir F v, map_zero' := CharTwo.add_self_eq_zero _,
                        map_add' := h v }
  exact map_sum d (fun x => x) S

variable {G : Finset P}

theorem support (h : Affine F) (hg : Generates G) (p : P) :
    F p ⊆ F 0 ∪ G.biUnion F := by
  intro v hv
  by_contra e
  rw [mem_union, mem_biUnion, not_or] at e
  obtain ⟨S,hS,rfl⟩ := hg p
  have x := from_samples h v S
  rw [dir, present.mpr hv, absent.mpr e.1, add_zero, sum_eq_zero] at x
  · exact one_ne_zero x
  · intro i hi
    rw [dir, absent.mpr (fun a => e.2 ⟨i,hS hi,a⟩), absent.mpr e.1, add_zero]

theorem determined (h : Affine F) (k : Affine H) (hg : Generates G) (base : F 0 = H 0)
    (agree : ∀ x ∈ G, F x = H x) : F = H := by
  funext p
  obtain ⟨S,hS,rfl⟩ := hg p
  ext v
  have e : dir F v (∑ x ∈ S, x) = dir H v (∑ x ∈ S, x) := by
    rw [from_samples h,from_samples k]
    exact sum_congr rfl (fun i hi => by rw [dir, dir, base, agree i (hS hi)])
  rw [dir,dir,base,add_right_cancel_iff] at e
  rw [← present, ← present, e]

/-- Independent selection of one local presentation for each direction.
    This need not be an attained parameter. -/
def splice (F : P → Finset ι) (U : Finset ι) (pick : (P → Bit) → P) : Finset ι :=
  U.filter fun v => v ∈ F (pick (dir F v))

variable {U : Finset ι} {pick : (P → Bit) → P}

theorem mem_splice (cover : ∀ p, F p ⊆ U) :
    v ∈ splice F U pick ↔ v ∈ F (pick (dir F v)) :=
  mem_filter.trans ⟨And.right, fun t => ⟨cover _ t,t⟩⟩

theorem splice_ortho (h : Affine F) (fr : ∀ p, Frame T (F p))
    (cover : ∀ p, F p ⊆ U) (pick : (P → Bit) → P) : Ortho T (splice F U pick) := by
  refine ⟨fun _ hv => (fr _).norm _ ((mem_splice cover).mp hv),?_⟩
  intro v hv w hw ne
  rw [mem_splice cover] at hv hw
  by_cases e : dir F v = dir F w
  · rw [e] at hv
    exact (fr _).sep _ hv _ hw ne
  exact orthogonal h fr ⟨_,hv⟩ ⟨_,hw⟩ e

theorem splice_hits (h : Affine F) (fr : ∀ p, Frame T (F p))
    (cover : ∀ p, F p ⊆ U) (pick : (P → Bit) → P) (hv : Active F v) :
    hitSet T v (splice F U pick) = hitSet T v (F (pick (dir F v))) := by
  ext w
  rw [hitSet,hitSet,mem_filter,mem_filter,mem_splice cover]
  constructor
  · rintro ⟨hw,hw'⟩
    rw [equal_dir h fr hv ⟨_,hw⟩ (by rw [hw']; decide)]
    exact ⟨hw,hw'⟩
  · rintro ⟨hw,hw'⟩
    rw [← equal_dir h fr hv ⟨_,hw⟩ (by rw [hw']; decide)]
    exact ⟨hw,hw'⟩

variable {A B : Finset ι}

omit [DecidableEq ι] in
theorem local_resolution {S : Finset ι} (fa : Frame T A) (os : Ortho T S)
    (lift : ∀ a ∈ A, ∃ B, Frame T B ∧ hitSet T a S = hitSet T a B) : Frame T S := by
  refine ⟨os,?_⟩
  intro x y
  have localEq (a : ι) (ha : a ∈ A) :
      ∑ s ∈ S, T.g a s * T.g y s = T.g y a := by
    obtain ⟨B,fb,hb⟩ := lift a ha
    have hits := fb.sum_hits a y
    rw [← hb, hitSet, sum_filter] at hits
    refine Eq.trans ?_ hits
    apply sum_congr rfl
    intro s _
    exact (show ∀ i j : Bit, i*j = if i=1 then j else 0 by decide) _ _
  calc
    _ = ∑ s ∈ S, (∑ a ∈ A, T.g x a * T.g s a) * T.g y s :=
      sum_congr rfl (fun s _ => by rw [fa.resolve])
    _ = ∑ a ∈ A, ∑ s ∈ S, T.g x a * T.g s a * T.g y s := by
      simp only [sum_mul]
      exact sum_comm
    _ = ∑ a ∈ A, T.g x a * T.g y a := by
      apply sum_congr rfl
      intro a ha
      rw [← localEq a ha,mul_sum]
      exact sum_congr rfl (fun s _ => by rw [T.symm s a, mul_assoc])
    _ = _ := fa.resolve _ _

theorem splice_frame (h : Affine F) (fr : ∀ p, Frame T (F p))
    (cover : ∀ p, F p ⊆ U) (pick : (P → Bit) → P) : Frame T (splice F U pick) := by
  apply local_resolution (fr 0) (splice_ortho h fr cover pick)
  exact fun a ha => ⟨_,fr _,splice_hits h fr cover pick ⟨0,ha⟩⟩

/-- Change of coordinates restricted to two finite sets of columns. -/
def transfer (T : Table ι) (A B : Finset ι) (c : A → Bit) (b : B) : Bit :=
  ∑ a : A, c a * T.g a b

omit [DecidableEq ι] in
theorem transfer_left (oa : Ortho T A)
    (rb : ∀ a ∈ A, ∀ y, ∑ b ∈ B, T.g a b * T.g y b = T.g a y) :
    Function.LeftInverse (transfer T B A) (transfer T A B) := by
  intro c
  funext a
  have resolve (x : A) : ∑ b : B, T.g x b * T.g a b = T.g x a :=
    (sum_coe_sort B (fun b => T.g x b * T.g a b)).trans (rb _ x.property _)
  calc
    _ = ∑ x : A, ∑ b : B, c x * T.g x b * T.g b a := by
      unfold transfer
      simp only [sum_mul]
      exact sum_comm
    _ = ∑ x : A, c x * T.g x a := by
      apply sum_congr rfl
      intro x _
      rw [← resolve x,mul_sum]
      exact sum_congr rfl (fun b _ => by rw [T.symm b a,mul_assoc])
    _ = c a := by
      rw [Fintype.sum_eq_single a, oa.norm _ a.property,mul_one]
      intro x hx
      rw [oa.sep _ x.property _ a.property (fun e => hx (Subtype.ext e)),mul_zero]

theorem size_le (oa : Ortho T A)
    (rb : ∀ a ∈ A, ∀ y, ∑ b ∈ B, T.g a b * T.g y b = T.g a y) :
    A.card ≤ B.card := by
  have le := Fintype.card_le_of_injective _ (transfer_left oa rb).injective
  rw [Fintype.card_fun, Fintype.card_fun, Fintype.card_coe, Fintype.card_coe,
      ZMod.card, Nat.pow_le_pow_iff_right (by decide : 1 < 2)] at le
  exact le

theorem frame_size (fa : Frame T A) (fb : Frame T B) : A.card = B.card :=
  le_antisymm (size_le fa.toOrtho (fun a _ => fb.resolve a))
    (size_le fb.toOrtho (fun b _ => fa.resolve b))

theorem subset_hits (h : Affine F) (fr : ∀ p, Frame T (F p))
    (hv : v ∈ slice F χ p) (q : P) : hitSet T v (F q) ⊆ slice F χ q := by
  obtain ⟨hp,hd⟩ := mem_slice.mp hv
  intro w hw
  obtain ⟨hq,hit⟩ := mem_filter.mp hw
  have link := equal_dir h fr ⟨p,hp⟩ ⟨q,hq⟩ (by rw [hit]; decide)
  exact mem_slice.mpr ⟨hq,link.symm.trans hd⟩

theorem slice_size (h : Affine F) (fr : ∀ p, Frame T (F p)) (χ : P → Bit) (p q : P) :
    (slice F χ p).card = (slice F χ q).card := by
  have le (x y : P) : (slice F χ x).card ≤ (slice F χ y).card := by
    have sub (t : P) : slice F χ t ⊆ F t := fun _ e => (mem_slice.mp e).1
    apply size_le (T := T)
    · exact ⟨fun a ha => (fr x).norm a (sub _ ha),
        fun a ha b hb => (fr x).sep _ (sub _ ha) _ (sub _ hb)⟩
    intro a ha z
    rw [← (fr y).resolve a z]
    apply sum_subset (sub _)
    intro b hb miss
    have e : T.g a b ≠ 1 :=
      fun hit => miss (subset_hits h fr ha y (mem_filter.mpr ⟨hb,hit⟩))
    rw [(show ∀ i : Bit, i ≠ 1 → i = 0 by decide) _ e, zero_mul]
  exact le_antisymm (le p q) (le q p)

theorem three_hits (fr : ∀ p, Frame T (F p)) (sep : Separated T)
    (hv : v ∈ slice F χ p) (diff : χ p ≠ χ q) : 3 ≤ (hitSet T v (F q)).card := by
  obtain ⟨hp,hd⟩ := mem_slice.mp hv
  have missing : v ∉ F q :=
    fun hq => disjoint_left.mp (disjoint_slice diff) hv (mem_slice.mpr ⟨hq,hd⟩)
  have unit := (fr p).norm _ hp
  have hits := (fr q).outside sep unit missing
  have large := hits.large
  by_contra! small
  obtain ⟨a,b,ne,e⟩ := card_eq_two.mp (show (hitSet T v (F q)).card = 2 by omega)
  have ha := hits.hit a (by simp [e])
  have hb := hits.hit b (by simp [e])
  have t := (fr q).sum_hits v v
  rw [e,sum_insert (by simp [ne]),sum_singleton,ha,hb,CharTwo.add_self_eq_zero,unit] at t
  exact zero_ne_one t

theorem min_four (h : Affine F) (fr : ∀ p, Frame T (F p)) (sep : Separated T)
    (hv : v ∈ slice F χ p) (diff : χ p ≠ χ q) : 4 ≤ (slice F χ q).card := by
  by_contra! small
  have all (w : ι) (hw : w ∈ slice F χ p) : hitSet T w (F q) = slice F χ q := by
    have three := three_hits fr sep hw diff
    exact eq_of_subset_of_card_le (subset_hits h fr hw q) (by omega)
  have three := three_hits fr sep hv diff
  rw [all v hv, ← slice_size h fr χ p q] at three
  obtain ⟨a,ha,b,hb,ne⟩ := one_lt_card.mp (show 1 < (slice F χ p).card by omega)
  apply ne
  apply sep
  intro y
  rw [← (fr q).sum_hits a y, ← (fr q).sum_hits b y, all a ha, all b hb]

/-- A mathematical selection for the support identity. No enumeration is
    needed for the identity. In finite generator coordinates each nonzero
    direction has a generator with value one. -/
noncomputable def flipAt (χ : P → Bit) : P := by
  classical exact if e : ∃ p, χ p = 1 then e.choose else 0

theorem flipAt_one (ne : χ ≠ 0) : χ (flipAt χ) = 1 := by
  have e : ∃ p, χ p = 1 := by
    by_contra! h
    apply ne
    funext p
    exact (show ∀ i : Bit, i ≠ 1 → i = 0 by decide) _ (h p)
  unfold flipAt
  rw [dite_eq_left e]
  exact e.choose_spec

theorem flip_generator (h : Affine F) (hg : Generates G) (ne : dir F v ≠ 0) :
    ∃ x ∈ G, dir F v x = 1 := by
  by_contra! bad
  apply ne
  funext p
  obtain ⟨S,hS,rfl⟩ := hg p
  rw [from_samples h]
  exact sum_eq_zero fun x hx =>
    (show ∀ i : Bit, i ≠ 1 → i = 0 by decide) _ (bad x (hS hx))

theorem support_card (h : Affine F) (fr : ∀ p, Frame T (F p))
    (all : ∀ a, a ∈ U ↔ Active F a) :
    U.card + (slice F 0 0).card = 2 * (F 0).card := by
  have cover (p : P) : F p ⊆ U := fun v hv => (all v).mpr ⟨p,hv⟩
  let S := splice F U flipAt
  have un : F 0 ∪ S = U := by
    ext a
    rw [mem_union,mem_splice cover, all]
    constructor
    · rintro (e|e)
      · exact ⟨_,e⟩
      · exact ⟨_,e⟩
    rintro ⟨p,hp⟩
    by_cases e : a ∈ F 0
    · exact Or.inl e
    have ne : dir F a ≠ 0 := by
      intro eq
      have ep := congrFun eq p
      rw [dir,present.mpr hp,absent.mpr e,add_zero,Pi.zero_apply] at ep
      exact one_ne_zero ep
    have flip := flipAt_one ne
    rw [dir,absent.mpr e,add_zero] at flip
    exact Or.inr (present.mp flip)
  have fixed : F 0 ∩ S = slice F 0 0 := by
    ext a
    rw [mem_inter,mem_splice cover,mem_slice]
    constructor
    · rintro ⟨ha,hb⟩
      refine ⟨ha,?_⟩
      by_contra ne
      have flip := flipAt_one ne
      rw [dir,present.mpr ha,present.mpr hb,CharTwo.add_self_eq_zero] at flip
      exact zero_ne_one flip
    rintro ⟨ha,hd⟩
    refine ⟨ha,present.mp ?_⟩
    have e := congrFun hd (flipAt (dir F a))
    rw [dir, present.mpr ha, Pi.zero_apply, CharTwo.add_eq_zero] at e
    exact e
  have size := card_union_add_card_inter (F 0) S
  have eq : S.card = (F 0).card := frame_size (splice_frame h fr cover flipAt) (fr _)
  rwa [un,fixed,eq,← two_mul] at size

variable {Q : Type} [AddCommMonoid Q]

def change (choose : Q → (P → Bit) → P) (χ : P → Bit) (x : Q) : Bit :=
  χ (choose x χ) + χ (choose 0 χ)

theorem splice_dir (cover : ∀ p, F p ⊆ U) (choose : Q → (P → Bit) → P) (v : ι) (x : Q) :
    dir (fun z => splice F U (choose z)) v x = change choose (dir F v) x := by
  unfold dir change indicator
  simp only [mem_splice cover]
  exact (show ∀ a b c : Bit, a + b = (a+c)+(b+c) by decide) _ _ _

/-- The branch function can be arbitrary. Exactly the realized changes of
    local presentation must compose additively, on every active direction. -/
theorem quartic_splice_iff (h : Affine F) (fr : ∀ p, Frame T (F p)) (sep : Separated T)
    (cover : ∀ p, F p ⊆ U) (choose : Q → (P → Bit) → P) :
    Quartic T (fun z => splice F U (choose z)) ↔
      ∀ v, Active F v → ∀ x y,
        change choose (dir F v) (x+y) = change choose (dir F v) x + change choose (dir F v) y := by
  rw [quartic_iff sep (fun z => splice_frame h fr cover (choose z))]
  unfold Affine
  simp only [splice_dir cover]
  constructor
  · exact fun law v _ => law v
  intro law v x y
  by_cases live : Active F v
  · exact law v live x y
  have off : dir F v = 0 := by
    funext p
    rw [dir, absent.mpr (fun hp => live ⟨p,hp⟩), absent.mpr (fun hz => live ⟨0,hz⟩), add_zero]
    rfl
  simp [off,change]

theorem sampled (h : Affine F) (hg : Generates G) (ha : Active F v) :
    ∃ s, (s = 0 ∨ s ∈ G) ∧ v ∈ F s := by
  obtain ⟨x,hx⟩ := ha
  rcases mem_union.mp (support h hg x hx) with h0|hs
  · exact ⟨0,Or.inl rfl,h0⟩
  obtain ⟨s,sg,hs⟩ := mem_biUnion.mp hs
  exact ⟨s,Or.inr sg,hs⟩

/-- Resolution at the base and generators plus consistency of directions
    along each nonorthogonal edge suffices to certify the full family. -/
theorem sampled_iff (h : Affine F) (hg : Generates G)
    (fr : ∀ x, x = 0 ∨ x ∈ G → Frame T (F x)) :
    (∀ x, Frame T (F x)) ↔
      ∀ a b, Active F a → Active F b → T.g a b ≠ 0 → dir F a = dir F b := by
  refine ⟨fun law _ _ => equal_dir h law, ?_⟩
  intro link p
  have matchAt {a : ι} (ha : Active F a) :
      ∃ s, (s = 0 ∨ s ∈ G) ∧ ∀ b, T.g a b ≠ 0 → (b ∈ F p ↔ b ∈ F s) := by
    have selected : ∃ s, (s = 0 ∨ s ∈ G) ∧ dir F a p = dir F a s := by
      by_cases hp : dir F a p = 0
      · exact ⟨0,Or.inl rfl,hp.trans (CharTwo.add_self_eq_zero _).symm⟩
      obtain ⟨s,sg,hs⟩ := flip_generator h hg
        (v := a) (fun eq => hp (congrFun eq p))
      exact ⟨s, Or.inr sg, ((show ∀ i : Bit, i ≠ 0 → i = 1 by decide) _ hp).trans hs.symm⟩
    obtain ⟨s,sg,hs⟩ := selected
    refine ⟨s,sg,?_⟩
    intro b hit
    by_cases hb : Active F b
    · have eq := hs
      rw [link _ _ ha hb hit, dir, dir, add_right_cancel_iff] at eq
      rw [← present, ← present, eq]
    exact ⟨fun e => (hb ⟨p,e⟩).elim,fun e => (hb ⟨s,e⟩).elim⟩
  apply local_resolution (fr 0 (Or.inl rfl))
  · constructor
    · intro a ha
      obtain ⟨x,hx,xa⟩ := sampled h hg ⟨p,ha⟩
      exact (fr x hx).norm _ xa
    intro a ha b hb ne
    by_contra hit
    obtain ⟨x,hx,xa⟩ := sampled h hg ⟨p,ha⟩
    obtain ⟨s,sg,hs⟩ := matchAt ⟨p,ha⟩
    have unit := (fr x hx).norm _ xa
    exact hit ((fr s sg).sep _ ((hs a (by rw [unit]; decide)).mp ha) _ ((hs b hit).mp hb) ne)
  intro a ha
  obtain ⟨s,sg,hs⟩ := matchAt ⟨0,ha⟩
  refine ⟨_,fr s sg,?_⟩
  ext b
  rw [hitSet,hitSet,mem_filter,mem_filter]
  by_cases hit : T.g a b = 1
  · rw [hs b (by rw [hit]; decide)]
  simp [hit]

/-- An equivalent obstruction has a witness at a sum of two distinct
    generators. Only orthogonality is tested there. -/
theorem pair_iff (h : Affine F) (hg : Generates G)
    (fr : ∀ x, x = 0 ∨ x ∈ G → Frame T (F x)) :
    (∀ x, Frame T (F x)) ↔ ∀ x ∈ G, ∀ y ∈ G, x ≠ y → Ortho T (F (x+y)) := by
  refine ⟨fun law _ _ _ _ _ => (law _).toOrtho, ?_⟩
  intro pair
  have ortho (s : P) (hs : s = 0 ∨ s ∈ G) (t : P) (ht : t ∈ G) :
      Ortho T (F (s+t)) := by
    rcases hs with rfl|sg
    · rw [zero_add]
      exact (fr _ (Or.inr ht)).toOrtho
    by_cases ne : s ≠ t
    · exact pair s sg t ht ne
    have e : F (s+t) = F 0 := by
      ext a
      have eq := h a s t
      rw [not_ne_iff.mp ne, CharTwo.add_self_eq_zero, dir, CharTwo.add_eq_zero] at eq
      rw [← present, ← present, not_ne_iff.mp ne, eq]
    rw [e]
    exact (fr _ (Or.inl rfl)).toOrtho
  apply (sampled_iff h hg fr).mpr
  intro a b ha hb hit
  obtain ⟨x,hx,xa⟩ := sampled h hg ha
  obtain ⟨y,hy,yb⟩ := sampled h hg hb
  funext z
  obtain ⟨S,hS,rfl⟩ := hg z
  rw [from_samples h,from_samples h]
  apply sum_congr rfl
  intro t ht
  exact local_step h xa yb hit t (fr x hx).toOrtho (fr y hy).toOrtho
    (ortho x hx t (hS ht)) (ortho y hy t (hS ht))

#print axioms quartic_iff
#print axioms shift
#print axioms present
#print axioms absent
#print axioms local_step
#print axioms equal_dir
#print axioms complementary
#print axioms orthogonal
#print axioms mem_slice
#print axioms same_slice
#print axioms disjoint_slice
#print axioms slice_span
#print axioms equal_span
#print axioms from_samples
#print axioms support
#print axioms determined
#print axioms mem_splice
#print axioms splice_ortho
#print axioms splice_hits
#print axioms local_resolution
#print axioms splice_frame
#print axioms transfer_left
#print axioms size_le
#print axioms frame_size
#print axioms subset_hits
#print axioms slice_size
#print axioms three_hits
#print axioms min_four
#print axioms flipAt_one
#print axioms flip_generator
#print axioms support_card
#print axioms splice_dir
#print axioms quartic_splice_iff
#print axioms sampled
#print axioms sampled_iff
#print axioms pair_iff

end Incidence
