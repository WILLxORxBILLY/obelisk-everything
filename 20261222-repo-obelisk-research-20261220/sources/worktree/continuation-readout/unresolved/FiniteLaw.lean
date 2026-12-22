import Obelisk
import Memory
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

namespace FiniteLaw
open Futures Weights Refinement RecursiveReader OrderMemory
noncomputable section
set_option autoImplicit false
local notation "A" => false
local notation "B" => true
local notation "E" => RecursiveReader.code

-- The shortest possible window for an output determines the entire
-- relative law on the sublanguage of mixed pairs.
def Scale (f : W) (c : ℕ → ℝ) :=
  ∀ w : Word, f (E w) = c w.length * f w

theorem shortest {f : W} (r : Reproduces f) :
    ∃ c : ℕ → ℝ, (∀ n, 0 < c n) ∧ Scale f c := by
  choose c pos eq using fun n => r n n le_rfl
  exact ⟨c,pos,fun w => (maximal f w).symm.trans (eq _ w rfl)⟩

theorem codeJoin (x y : Word) : E (x++y) = E x ++ E y := by
  induction x with
  | nil => rfl
  | cons a x ih => simp [RecursiveReader.code,ih]

-- A compressed-away pair has scalar action after nonempty histories.
def TieScalar (f : W) (t : ℝ) :=
  ∀ (h : Word), h ≠ [] → ∀ v : Word,
    f (h ++ A::A::v) + f (h ++ B::B::v) = t * f (h++v)

-- Centrality. The sum of the two mixed words commutes with a single
-- letter, and hence with any two-letter code block.
theorem slide {f : W} {t : ℝ} (q : TieScalar f t)
    (h : Word) (ne : h ≠ []) (b : Bool) (v : Word) :
    f (h ++ A::B::b::v) + f (h ++ B::A::b::v) =
    f (h ++ b::A::B::v) + f (h ++ b::B::A::v) := by
  have u := q h ne ((!b)::v)
  have w := q (h++[!b]) (by simp) v
  cases b <;> simp only [Bool.not_false,Bool.not_true,List.append_assoc,List.cons_append,
    List.nil_append] at u w <;> linarith only [u,w]

theorem slidePair {f : W} {t : ℝ} (q : TieScalar f t)
    (h : Word) (ne : h ≠ []) (a b : Bool) (v : Word) :
    f (h ++ A::B::a::b::v) + f (h ++ B::A::a::b::v) =
    f (h ++ a::b::A::B::v) + f (h ++ a::b::B::A::v) := by
  rw [slide q h ne a (b::v)]
  simpa only [List.append_assoc,List.cons_append,List.nil_append] using
    slide q (h++[a]) (by simp) b v

theorem nonemptyCode {h : Word} (ne : h ≠ []) : E h ≠ [] := by
  cases h with
  | nil => contradiction
  | cons _ _ => exact List.cons_ne_nil _ _

theorem decodeSwap {f : W} {t : ℝ} (q : TieScalar f t)
    {c : ℕ → ℝ} (pos : ∀ i, 0 < c i) (s : Scale f c)
    (h : Word) (ne : h ≠ []) (v : Word) :
    f (h ++ A::B::v) = f (h ++ B::A::v) := by
  have z : f (E (h ++ A::A::v)) + f (E (h ++ B::A::v)) =
      f (E (h ++ A::A::v)) + f (E (h ++ A::B::v)) := by
    simp only [codeJoin,RecursiveReader.code,Bool.not_true,Bool.not_false]
    exact slidePair q _ (nonemptyCode ne) A B (E v)
  unfold Scale at s
  simp only [s,List.length_append,List.length_cons,add_right_inj] at z
  exact (mul_left_cancel₀ (pos _).ne' z).symm

theorem afterFirst {f : W} {t : ℝ} (r : Reproduces f) (q : TieScalar f t)
    (h : Word) (ne : h ≠ []) (v : Word) :
    f (h ++ A::v) = f (h ++ B::v) := by
  obtain ⟨c,pos,s⟩ := shortest r
  have z : f (E (h ++ A::v)) = f (E (h ++ B::v)) := by
    rw [codeJoin,codeJoin]
    exact decodeSwap q pos s _ (nonemptyCode ne) (E v)
  unfold Scale at s
  simp only [s,List.length_append,List.length_cons] at z
  exact mul_left_cancel₀ (pos _).ne' z

theorem equalTails {f : W} {t : ℝ} (r : Reproduces f) (q : TieScalar f t)
    (a : Additive f) (h : Word) (ne : h ≠ []) (v : Word) :
    f (h++v) = f h * (1/2)^v.length := by
  induction v using List.reverseRecOn with
  | nil => simp
  | append_singleton v b ih =>
    have z := a (h++v)
    rw [afterFirst r q (h++v) (by simp [ne]) []] at z
    rw [← List.append_assoc,List.length_append,List.length_singleton,pow_succ]
    cases b
    · rw [afterFirst r q (h++v) (by simp [ne]) []]
      linarith only [z,ih]
    · linarith only [z,ih]

theorem additive {u : W} (l : Law u) : Additive (U u) := by
  intro w
  simpa only [U,packAppend,pack] using splitReturn l w

theorem scalarForcesFair {u : W} (l : Law u) (p : faithful u)
    (r : Reproduces (U u)) {t : ℝ} (q : TieScalar (U u) t) :
    u = fair ∧ Erases u ∧ Elapsed.calibrates u := by
  have h : forgets (U u) := by
    unfold forgets futureLaw
    funext v
    rw [equalTails r q (additive l) [A,B] (by decide),equalTails r q (additive l) [B,A] (by decide)]
    have ab := (positiveU p [A,B]).ne'
    have ba := (positiveU p [B,A]).ne'
    field_simp
  exact ⟨(rigid l p r).mp h,(erasure l p r).mp h,calibrate l p r h⟩

-- Exact-length columns on nonempty histories.
abbrev H := Bool × Word
abbrev Col := H → ℝ
def spelling (h : H) := h.1 :: h.2
def enc (h : H) : H := (h.1, (!h.1)::E h.2)
def col (f : W) (v : Word) : Col := fun h => f (spelling h ++ v)
def V (f : W) := Submodule.span ℝ (Set.range (col f))
def layer (f : W) (n : ℕ) :=
  Submodule.span ℝ (col f '' {v : Word | v.length = n})

theorem inV (f : W) (v : Word) : col f v ∈ V f :=
  Submodule.subset_span ⟨_,rfl⟩

theorem layerLe (f : W) (n : ℕ) : layer f n ≤ V f := by
  rw [layer,Submodule.span_le]
  rintro _ ⟨v,_,rfl⟩
  exact inV _ _

theorem fixedLength {f : W} (a : Additive f) (n : ℕ) (v : Word) (hv : v.length ≤ n) :
    col f v ∈ layer f n := by
  by_cases e : v.length = n
  · exact Submodule.subset_span ⟨v,e,rfl⟩
  have t : col f v = col f (v++[A]) + col f (v++[B]) := by
    funext h
    simpa only [col,Pi.add_apply,List.append_assoc] using a (spelling h++v)
  rw [t]
  exact Submodule.add_mem _ (fixedLength a n _ (by simp; omega))
    (fixedLength a n _ (by simp; omega))
termination_by n-v.length
decreasing_by all_goals simp; omega

theorem saturate {f : W} (a : Additive f) (fin : Module.Finite ℝ (V f)) :
    ∃ K : ℕ, ∀ n ≥ K, layer f n = V f := by
  classical
  obtain ⟨b,sub,e⟩ := (Submodule.fg_span_iff_fg_span_finset_subset (R:=ℝ)
    (Set.range (col f))).mp (Module.Finite.iff_fg.mp fin)
  have name (g : Col) : ∃ v, g ∈ b → col f v = g := by
    by_cases h : g ∈ b
    · obtain ⟨w,rfl⟩ := sub h
      exact ⟨w,fun _ => rfl⟩
    · exact ⟨[],fun t => False.elim (h t)⟩
  choose word h using name
  refine ⟨b.sup (fun g => (word g).length),fun n hn => le_antisymm (layerLe _ _) ?_⟩
  unfold V
  rw [e,Submodule.span_le]
  intro g hg
  rw [← h g hg]
  exact fixedLength a n _ ((Finset.le_sup (f:=fun g => (word g).length) hg).trans hn)

-- Pull back along the mixed sublanguage and divide by the common
-- weight for the total length. Exact-length spanning forces bijectivity.
def pull (f : W) (c : ℕ → ℝ) (k : ℕ) : V f →ₗ[ℝ] Col where
  toFun v h := v.val (enc h) / c ((spelling h).length+k)
  map_add' x y := by funext h; exact add_div _ _ _
  map_smul' r v := by funext h; exact mul_div_assoc _ _ _

theorem pullRange {f : W} {c : ℕ → ℝ} (s : Scale f c) (pos : ∀ i, 0 < c i)
    (k : ℕ) (sat : layer f k = V f) : V f ≤ LinearMap.range (pull f c k) := by
  have sub : layer f k ≤ LinearMap.range (pull f c k) := by
    rw [layer,Submodule.span_le]
    rintro _ ⟨v,hv,rfl⟩
    change v.length = k at hv
    refine ⟨⟨_,inV f (E v)⟩,?_⟩
    funext h
    change f (E (spelling h) ++ E v) / c ((spelling h).length+k) = f (spelling h++v)
    rw [← codeJoin,s,List.length_append,hv,mul_div_cancel_left₀ _ (pos _).ne']
  exact le_trans (le_of_eq sat.symm) sub

theorem pullAuto {f : W} {c : ℕ → ℝ} (s : Scale f c) (pos : ∀ i, 0 < c i)
    (fin : Module.Finite ℝ (V f)) (k : ℕ) (sat : layer f k = V f) :
    LinearMap.range (pull f c k) = V f ∧ Function.Injective (pull f c k) := by
  let D := pull f c k
  have incl := pullRange s pos k sat
  let I := Submodule.inclusion incl
  have inj : Function.Injective I := Submodule.inclusion_injective incl
  have le := LinearMap.finrank_range_le D
  have eq := le_antisymm le (LinearMap.finrank_le_finrank_of_injective inj)
  have sur : Function.Surjective I :=
    (LinearMap.injective_iff_surjective_of_finrank_eq_finrank eq.symm).mp inj
  have full : Function.Surjective D.rangeRestrict := LinearMap.range_rangeRestrict D |>
    LinearMap.range_eq_top.mp
  have uniq := (LinearMap.injective_iff_surjective_of_finrank_eq_finrank
    (f:=D.rangeRestrict) eq.symm).mpr full
  refine ⟨le_antisymm ?_ incl,fun x y e => uniq (Subtype.ext e)⟩
  intro v hv
  obtain ⟨u,hu⟩ := sur ⟨v,hv⟩
  exact (show u.val = v from congrArg Subtype.val hu) ▸ u.property

-- A nonzero tail column cannot vanish beyond a finite horizon.
theorem noTransient {f : W} {c : ℕ → ℝ} (s : Scale f c) (pos : ∀ i, 0 < c i)
    (fin : Module.Finite ℝ (V f)) (k : ℕ) (sat : layer f k = V f)
    (v : V f) (n : ℕ) (z : ∀ h, n ≤ (spelling h).length → v.val h = 0) : v = 0 := by
  obtain ⟨e,inj⟩ := pullAuto s pos fin k sat
  induction n generalizing v with
  | zero => exact Subtype.ext (funext fun h => z h (Nat.zero_le _))
  | succ n ih =>
    let w : V f := ⟨pull f c k v,(le_of_eq e) (LinearMap.mem_range_self _ v)⟩
    have sub : ∀ h, n ≤ (spelling h).length → w.val h = 0 := by
      intro h hn
      change v.val (enc h) / _ = 0
      have a : spelling (enc h) = E (spelling h) := rfl
      rw [z _ (by rw [a,codeLength]; simp only [spelling,List.length_cons] at hn ⊢; omega),zero_div]
    apply inj
    rw [map_zero]
    exact congrArg Subtype.val (ih w sub)

-- A finite posterior model (even with signed coefficients) gives a
-- finite-dimensional column space.
theorem finiteFromMixture {f : W} (p : ∀ w, 0 < f w) {S : Type} [Fintype S]
    (coeff : Word → S → ℝ) (basis : S → W)
    (model : ∀ h v, futureLaw f h v = ∑ i, coeff h i * basis i v) :
    Module.Finite ℝ (V f) := by
  let row (i : S) : Col := fun h => f (spelling h) * coeff (spelling h) i
  let R := Submodule.span ℝ (Set.range row)
  have : Module.Finite ℝ R :=
    Module.Finite.iff_fg.mpr (Submodule.fg_span (Set.finite_range row))
  have sub : V f ≤ R := by
    rw [V,Submodule.span_le]
    rintro _ ⟨v,rfl⟩
    have e : col f v = ∑ i, basis i v • row i := by
      funext h
      have t := (div_eq_iff (p _).ne').mp (model (spelling h) v)
      rw [Finset.sum_apply]
      unfold col
      refine t.trans ?_
      rw [Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro i _
      simp only [Pi.smul_apply,smul_eq_mul,row]
      ring
    rw [e]
    exact Submodule.sum_mem R (fun i _ => Submodule.smul_mem R _ (Submodule.subset_span ⟨i,rfl⟩))
  exact Module.Finite.of_injective (Submodule.inclusion sub)
    (Submodule.inclusion_injective sub)

-- Identical tie laws after every fixed-length test yield a scalar operator.
def drift (v : Col) : Col := fun h =>
  v (h.1,h.2++[A,A]) + v (h.1,h.2++[B,B])

theorem driftTest (f : W) (t : ℝ) (e : ∀ v ∈ V f, drift v = t • v) : TieScalar f t := by
  rintro (_|⟨a,w⟩) ne v
  · contradiction
  have y := congrFun (e _ (inV f v)) (a,w)
  simpa only [drift,spelling,col,List.append_assoc,List.cons_append,List.nil_append,
    Pi.smul_apply,smul_eq_mul] using y

-- Finite-dimensional rank squeeze. The limiting columns live in the
-- fixed subspace. A linear readout on them recovers each original column.
def fixedSpace (f : W) (t : ℝ) : Submodule ℝ (V f) :=
    { carrier := {v | drift v.val = t • v.val}
      zero_mem' := by funext h; simp [drift]
      add_mem' := by
        intro v w a b
        change drift v.val = _ at a
        change drift w.val = _ at b
        change drift (v.val + w.val) = t • (v.val + w.val)
        rw [smul_add,← a,← b]
        funext h
        simp only [drift,Pi.add_apply]
        ring
      smul_mem' := by
        intro r v a
        change drift v.val = _ at a
        change drift (r • v.val) = t • r • v.val
        rw [smul_comm t r,← a]
        funext h
        simp [drift,mul_add] }

theorem coversAll {X Y : Type} [AddCommGroup X] [Module ℝ X] [Module.Finite ℝ X]
    [AddCommGroup Y] [Module ℝ Y] (S : Submodule ℝ X) (T : Submodule ℝ Y)
    (read : X →ₗ[ℝ] Y) (sub : T ≤ LinearMap.range (read.comp S.subtype))
    (same : Module.finrank ℝ X = Module.finrank ℝ T) : S = ⊤ := by
  have dim : Module.finrank ℝ T ≤ Module.finrank ℝ S :=
    (LinearMap.finrank_le_finrank_of_injective
      (Submodule.inclusion_injective sub)).trans (LinearMap.finrank_range_le (read.comp S.subtype))
  exact Submodule.eq_top_of_finrank_eq (le_antisymm
    (LinearMap.finrank_le_finrank_of_injective S.subtype_injective) (same.le.trans dim))

theorem squeeze {f : W} {K : ℕ} (sat : layer f K = V f)
    (fin : Module.Finite ℝ (V f)) (t : ℝ)
    (read : V f →ₗ[ℝ] Col)
    (cover : ∀ y : Word, y.length = K →
      ∃ v : V f, drift v.val = t • v.val ∧ read v = col f y) :
    TieScalar f t := by
  let S := fixedSpace f t
  have sub : V f ≤ LinearMap.range (read.comp S.subtype) := by
    refine le_trans (le_of_eq sat.symm) ?_
    rw [layer,Submodule.span_le]
    rintro _ ⟨y,h,rfl⟩
    obtain ⟨v,a,b⟩ := cover y h
    exact ⟨⟨v,a⟩,b⟩
  have allS : S = ⊤ := coversAll S (V f) read sub rfl
  apply driftTest
  intro v hv
  have good : (⟨v,hv⟩ : V f) ∈ S := by rw [allS]; exact Submodule.mem_top
  exact good

theorem fromLimit {u : W} (l : Law u) (p : faithful u) (r : Reproduces (U u))
    (fin : Module.Finite ℝ (V (U u))) (K : ℕ) (sat : layer (U u) K = V (U u))
    (t : ℝ) (read : V (U u) →ₗ[ℝ] Col)
    (cover : ∀ y : Word, y.length = K →
      ∃ v : V (U u), drift v.val = t • v.val ∧ read v = col (U u) y) :
    u = fair ∧ Erases u ∧ Elapsed.calibrates u :=
  scalarForcesFair l p r (squeeze sat fin t read cover)

-- Structural support and finite rank alone still collide on the independent family.
-- A single observed rate suffices. Every adequate repair separates all rates.
theorem missingClosure :
    (∀ p : Parameter, Module.Finite ℝ (V (U (lawAt p)))) ∧
    (¬ Native.Rec Refinement.read lawAt) ∧
    (∀ (Z : Type) (tag : Parameter → Z),
      Native.Rec (fun p => (Refinement.read p,tag p)) lawAt ↔ Function.Injective tag) ∧
    Native.Rec (fun p => (Refinement.read p,p.val)) lawAt := by
  have inj : Function.Injective lawAt := fun _ _ z => Subtype.ext (of_not_not fun n => distinct n z)
  refine ⟨fun p => ?_,?_,fun Z tag => ?_,⟨fun z => run z.val.2 false,fun _ => rfl⟩⟩
  · have a : ∀ x, 0 < U (lawAt p) x :=
      fun x => (bounds p.property.1 p.property.2 _ _).2.mpr (returns x).1
    apply finiteFromMixture a (fun _ (_ : Unit) => 1) (fun _ => U (lawAt p))
    intro h v
    simp only [futureLaw,Fintype.sum_unique,one_mul]
    rw [div_eq_iff (a h).ne',mul_comm]
    unfold U
    rw [packAppend]
    exact reuseRun _ h (pack v)
  · intro h
    let p : Parameter := ⟨1/4,by norm_num,by norm_num⟩
    let q : Parameter := ⟨1/2,by norm_num,by norm_num⟩
    have bad := congrArg Subtype.val (inj
      ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h p q (sameRecord p q)))
    norm_num [p,q] at bad
  · unfold Native.Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    exact ⟨fun h p q z => inj (h _ _ (Prod.ext (sameRecord _ _) z)),
      fun j _ _ z => congrArg lawAt (j (Prod.mk.inj z).2)⟩

-- Finite dimension also constrains the scalar sequence of shortest-window
-- masses. Rule out an aperiodic hidden phase even for signed realizations.
def rate (c : ℕ → ℝ) (n : ℕ) := c (n+1) / c n
def multiple (f : W) (g : H → ℝ) :=
  ∀ v : V f, (fun h => g h * v.val h) ∈ V f

theorem multiplier {f : W} {c : ℕ → ℝ} (s : Scale f c) (pos : ∀ n, 0 < c n)
    (fin : Module.Finite ℝ (V f)) (k : ℕ) (sat : layer f k = V f)
    (nextSat : layer f (k+1) = V f) :
    multiple f (fun h => rate c ((spelling h).length + k)) := by
  intro v
  obtain ⟨w,e⟩ := (pullRange s pos _ nextSat) v.property
  have h : pull f c k w ∈ V f := (le_of_eq (pullAuto s pos fin k sat).1)
    (LinearMap.mem_range_self _ w)
  rw [← e]
  convert h using 1
  funext a
  change (c (_+1) / c _) * (w.val (enc a) / c ((spelling a).length+(k+1))) =
    w.val (enc a) / c _
  rw [← Nat.add_assoc]
  field_simp [(pos ((spelling a).length+k+1)).ne']

theorem sharpen {f : W} (g : H → ℝ) (mg : multiple f g) (a : ℝ) (v : V f) :
    (fun h => (g h - a) * v.val h) ∈ V f := by
  have z := (V f).sub_mem (mg v) ((V f).smul_mem a v.property)
  simpa only [sub_mul,Pi.sub_def,Pi.smul_def,smul_eq_mul] using z

theorem isolate {f : W} (p : ∀ w, 0 < f w) (h : H) (u : Finset H)
    (sep : ∀ i ∈ u, ∃ g, multiple f g ∧ g h ≠ g i) :
    ∃ v : V f, v.val h ≠ 0 ∧ ∀ i ∈ u, v.val i = 0 := by
  classical
  induction u using Finset.induction_on with
  | empty => exact ⟨⟨_,inV f []⟩,(p _).ne',by simp⟩
  | @insert i u _ ih =>
    obtain ⟨v,a,b⟩ := ih (fun j hj => sep _ (Finset.mem_insert_of_mem hj))
    obtain ⟨g,m,t⟩ := sep i (Finset.mem_insert_self ..)
    refine ⟨⟨_,sharpen g m (g i) v⟩,mul_ne_zero (sub_ne_zero.mpr t) a,?_⟩
    intro j hj
    change (g j - g i) * v.val j = 0
    rcases Finset.mem_insert.mp hj with rfl|z
    · rw [sub_self,zero_mul]
    · rw [b j z,mul_zero]

theorem classBound {f : W} (p : ∀ w, 0 < f w) (fin : Module.Finite ℝ (V f))
    {N : ℕ} (h : Fin N → H) (sep : ∀ i j, i ≠ j →
      ∃ g, multiple f g ∧ g (h i) ≠ g (h j)) : N ≤ Module.finrank ℝ (V f) := by
  classical
  have z (i : Fin N) : ∃ v : V f, v.val (h i) ≠ 0 ∧ ∀ j, i ≠ j → v.val (h j) = 0 := by
    let u := (Finset.univ.erase i).image h
    have dist (b : H) (hb : b ∈ u) : ∃ g, multiple f g ∧ g (h i) ≠ g b := by
      obtain ⟨j,m,rfl⟩ := Finset.mem_image.mp hb
      exact sep i j (Finset.mem_erase.mp m).1.symm
    obtain ⟨v,a,b⟩ := isolate p (h i) u dist
    exact ⟨v,a,fun j ne => b _ (Finset.mem_image.mpr ⟨j,by simp [ne.symm],rfl⟩)⟩
  choose v a b using z
  have li : LinearIndependent ℝ v := by
    rw [Fintype.linearIndependent_iff]
    intro d hd i
    have e := congrArg (fun x : V f => x.val (h i)) hd
    change (∑ j, d j • v j : V f).val (h i) = 0 at e
    rw [Submodule.coe_sum,Finset.sum_apply,Finset.sum_eq_single i] at e
    · exact (mul_eq_zero.mp (show d i * (v i).val (h i) = 0 from e)).resolve_right (a i)
    · intro j _ ji
      change d j * (v j).val (h i) = 0
      rw [b j i ji,mul_zero]
    · simp
  simpa only [Fintype.card_fin] using li.fintype_card_le_finrank

theorem periodic {f : W} (p : ∀ w, 0 < f w) (a : Additive f)
    (fin : Module.Finite ℝ (V f)) {c : ℕ → ℝ} (s : Scale f c) (pos : ∀ i, 0 < c i) :
    ∃ K m : ℕ, 0 < m ∧ ∀ n ≥ K, rate c (n+m) = rate c n := by
  obtain ⟨K,sat⟩ := saturate a fin
  let d := Module.finrank ℝ (V f)
  let h : Fin (d+1) → H := fun i => (A,List.replicate i.val A)
  have len (i : Fin (d+1)) : (spelling (h i)).length = i.val+1 := by
    simp [spelling,h]
  by_contra! bad
  have step (i j : Fin (d+1)) (e : i.val < j.val) :
      ∃ g, multiple f g ∧ g (h i) ≠ g (h j) := by
    obtain ⟨n,l,z⟩ := bad (K+i.val+1) (j.val-i.val) (by omega)
    let k := n - (i.val+1)
    have hk : k ≥ K := by unfold k; omega
    refine ⟨_,multiplier s pos fin k (sat k hk) (sat _ (by omega)),?_⟩
    rw [len,len,show i.val+1+k=n by unfold k; omega,
      show j.val+1+k=n+(j.val-i.val) by unfold k; omega]
    exact z.symm
  apply Nat.not_succ_le_self d
  apply classBound p fin h
  intro i j ne
  rcases lt_or_gt_of_ne ne with ij|ji
  · exact step i j ij
  · obtain ⟨g,m,t⟩ := step j i ji
    exact ⟨g,m,t.symm⟩

-- The analytic input to this lemma is stated pointwise. Window summation
-- constructs the maps R_n and columns b_n in the accompanying proof.
open Filter
open scoped Topology
theorem limitingRead {f : W} (R : ℕ → V f →ₗ[ℝ] Col)
    (converges : ∀ v h, ∃ x : ℝ, Tendsto (fun n => R n v h) atTop (𝓝 x)) :
    ∃ r : V f →ₗ[ℝ] Col, ∀ v h, Tendsto (fun n => R n v h) atTop (𝓝 (r v h)) := by
  choose r t using converges
  refine ⟨{ toFun := r, map_add' := ?_, map_smul' := ?_ },t⟩
  · intro v w
    funext h
    apply tendsto_nhds_unique (t (v+w) h)
    simpa only [map_add,Pi.add_apply] using (t v h).add (t w h)
  · intro a v
    funext h
    apply tendsto_nhds_unique (t (a • v) h)
    simpa only [map_smul,Pi.smul_apply,smul_eq_mul,RingHom.id_apply] using (t v h).const_mul a

theorem fromWindows {u : W} (l : Law u) (p : faithful u) (r : Reproduces (U u))
    (fin : Module.Finite ℝ (V (U u))) (K : ℕ) (sat : layer (U u) K = V (U u))
    (t : ℝ) (R : ℕ → V (U u) →ₗ[ℝ] Col)
    (converges : ∀ v h, ∃ x : ℝ, Tendsto (fun n => R n v h) atTop (𝓝 x))
    (tests : ∀ y : Word, y.length = K → ∃ (b : ℕ → V (U u)) (v : V (U u)),
      (∀ n, R n (b n) = col (U u) y) ∧
      (∀ h, Tendsto (fun n => (b n).val h) atTop (𝓝 (v.val h))) ∧
      (∀ h, Tendsto (fun n => drift (b n).val h) atTop (𝓝 (t*v.val h))) ∧
      (∀ h, Tendsto (fun n => R n (b n - v) h) atTop (𝓝 0))) :
    u = fair ∧ Erases u ∧ Elapsed.calibrates u := by
  obtain ⟨L,lim⟩ := limitingRead R converges
  apply fromLimit l p r fin K sat t L
  intro y hy
  obtain ⟨b,v,eq,colLim,tieLim,err⟩ := tests y hy
  refine ⟨v,?_,?_⟩
  · funext h
    exact tendsto_nhds_unique
      ((colLim (h.1,h.2++[A,A])).add (colLim (h.1,h.2++[B,B]))) (tieLim h)
  · funext h
    apply tendsto_nhds_unique (lim v h)
    have z := (tendsto_const_nhds (x:=col (U u) y h) (f:=atTop (α:=ℕ))).sub (err h)
    simpa only [map_sub,eq,Pi.sub_apply,sub_sub_cancel,sub_zero] using z

-- Concrete fair witness for the limiting column/readout conditions.
theorem fairDrift (v : Word) :
    drift (col (U fair) v) = (1/2 : ℝ) • col (U fair) v := by
  funext h
  simp only [drift,col,spelling,Pi.smul_apply,smul_eq_mul,fairWeight,
    List.length_append,List.length_cons,List.length_nil]
  rw [pow_add,pow_add]
  simp only [pow_succ,pow_zero]
  ring

theorem fairWitness : ∃ K : ℕ, layer (U fair) K = V (U fair) ∧
    Module.Finite ℝ (V (U fair)) ∧ Reproduces (U fair) ∧
    ∀ y : Word, y.length = K → ∃ v : V (U fair),
      drift v.val = (1/2 : ℝ) • v.val ∧ v.val = col (U fair) y := by
  have fin : Module.Finite ℝ (V (U fair)) :=
    missingClosure.1 ⟨1/2,by norm_num,by norm_num⟩
  obtain ⟨K,h⟩ := saturate (additive fairLaw.1) fin
  exact ⟨K,h _ le_rfl,fin,fairExample,fun y _ => ⟨⟨_,inV _ y⟩,fairDrift y,rfl⟩⟩

theorem legalMenus (x y : Word) :
    ObeliskSearch.SameFuture question (future (pack x)) (future (pack y)) := by
  have irr : ObeliskSearch.Irredundant question :=
    fun _ j n => ⟨j,rfl,fun e => n (Eq.symm e)⟩
  rw [ObeliskSearch.memory_iff irr]
  exact fun _ => by rw [show future (pack x) = future (pack y) from Elapsed.sameMenu _ _]
end
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms OrderMemory.rigid
#print axioms OrderMemory.erasure
#print axioms shortest
#print axioms codeJoin
#print axioms slide
#print axioms slidePair
#print axioms nonemptyCode
#print axioms decodeSwap
#print axioms afterFirst
#print axioms equalTails
#print axioms additive
#print axioms scalarForcesFair
#print axioms inV
#print axioms layerLe
#print axioms fixedLength
#print axioms saturate
#print axioms pullRange
#print axioms pullAuto
#print axioms noTransient
#print axioms finiteFromMixture
#print axioms driftTest
#print axioms coversAll
#print axioms squeeze
#print axioms fromLimit
#print axioms missingClosure
#print axioms multiplier
#print axioms sharpen
#print axioms isolate
#print axioms classBound
#print axioms periodic
#print axioms limitingRead
#print axioms fromWindows
#print axioms fairDrift
#print axioms fairWitness
#print axioms legalMenus
end FiniteLaw
