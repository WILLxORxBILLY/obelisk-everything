import Backup
import Mathlib.Data.Fintype.BigOperators

/-! A single label must suffice at every requested horizon.
A separate decoder may be chosen for each horizon and label. -/
set_option autoImplicit false
namespace ExchangeMemory.Persistent
open Finset
variable {X R P T : Type*} (A : Finset X) (record : T → X → R)
  (run : P → R → X) (H : Set T) (k : ℕ)

/-- The encoder is selected once. A program is selected for each time
    and each available value of the label. -/
def Admits : Prop :=
  ∃ label : ↥A → Fin k, ∀ t ∈ H, ∃ bank : Fin k → P,
    ∀ x : ↥A, run (bank (label x)) (record t x) = x

theorem cover :
    Admits A record run H k ↔
      ∃ scheme : Fin k → ↥H → P, ∀ x ∈ A, ∃ i, ∀ t : ↥H,
        run (scheme i t) (record t x) = x := by
  constructor
  · rintro ⟨label, bank⟩
    refine ⟨fun i t => Classical.choose (bank t t.2) i, ?_⟩
    intro x hx
    exact ⟨label ⟨x,hx⟩, fun t => Classical.choose_spec (bank t t.2) ⟨x,hx⟩⟩
  · rintro ⟨scheme, hit⟩
    refine ⟨fun x => Classical.choose (hit x x.2), ?_⟩
    intro t ht
    exact ⟨fun i => scheme i ⟨t,ht⟩, fun x => Classical.choose_spec (hit x x.2) ⟨t,ht⟩⟩

section Intersections
variable [DecidableEq X]

/-- Intersection of the success sets, taken relative to A, even for H empty. -/
noncomputable def common (p : ↥H → P) : Finset X := by
  classical
  exact A.filter fun x => ∀ t : ↥H, x ∈ wins A (record t) run (p t)

theorem mem_common (p : ↥H → P) (x : X) :
    x ∈ common A record run H p ↔
    x ∈ A ∧ ∀ t : ↥H, run (p t) (record t x) = x := by
  classical
  unfold common
  rw [mem_filter]
  exact ⟨fun h => ⟨h.1, fun t => (mem_filter.mp (h.2 t)).2⟩,
    fun h => ⟨h.1, fun t => mem_filter.mpr ⟨h.1,h.2 t⟩⟩⟩

theorem intersection_cover :
    Admits A record run H k ↔
    ∃ scheme : Fin k → ↥H → P,
      A = univ.biUnion (fun i => common A record run H (scheme i)) := by
  rw [cover]
  constructor
  · rintro ⟨s, h⟩
    refine ⟨s, Subset.antisymm ?_ ?_⟩
    · intro x hx
      obtain ⟨i, yes⟩ := h x hx
      exact mem_biUnion.mpr ⟨i, mem_univ _, (mem_common _ _ _ _ _ _).mpr ⟨hx,yes⟩⟩
    · intro x hx
      obtain ⟨_, _, yes⟩ := mem_biUnion.mp hx
      exact ((mem_common _ _ _ _ _ _).mp yes).1
  · rintro ⟨s, eq⟩
    refine ⟨s, ?_⟩
    intro x hx
    have q : x ∈ univ.biUnion (fun i => common A record run H (s i)) := by rwa [← eq]
    obtain ⟨i, _, yes⟩ := mem_biUnion.mp q
    exact ⟨i, ((mem_common _ _ _ _ _ _).mp yes).2⟩
end Intersections

variable {A record run H k}
theorem Admits.restrict {J : Set T} (ok : Admits A record run H k)
    (sub : J ⊆ H) : Admits A record run J k := by
  obtain ⟨label, bank⟩ := ok
  exact ⟨label, fun t ht => bank t (sub ht)⟩

theorem Admits.single (ok : Admits A record run H k) {t : T} (ht : t ∈ H) :
    Feasible A (record t) run k := by
  obtain ⟨label, bank⟩ := ok
  obtain ⟨b, good⟩ := bank t ht
  exact ⟨b,label,good⟩

theorem Admits.widen [Nonempty P] (ok : Admits A record run H k)
    {m : ℕ} (le : k ≤ m) : Admits A record run H m := by
  obtain ⟨label, banks⟩ := ok
  refine ⟨fun x => Fin.castLE le (label x), ?_⟩
  intro t ht
  obtain ⟨bank, valid⟩ := banks t ht
  refine ⟨Function.extend (Fin.castLE le) bank (fun _ => Classical.arbitrary P), ?_⟩
  intro x
  rw [(Fin.castLE_injective le).extend_apply]
  exact valid x

theorem one_iff :
    Admits A record run H 1 ↔ ∀ t ∈ H, Feasible A (record t) run 1 := by
  constructor
  · exact fun ok _ ht => ok.single ht
  · intro localOK
    refine ⟨fun _ => 0, ?_⟩
    intro t ht
    obtain ⟨bank, label, good⟩ := localOK t ht
    refine ⟨bank, ?_⟩
    intro x
    have e := good x
    rw [Subsingleton.elim (label x) (0 : Fin 1)] at e
    exact e

/-- Infeasibility, even on infinitely many horizons, has a finite witness.
    One failing horizon per possible label assignment suffices. -/
theorem finite_witness (bad : ¬ Admits A record run H k) :
    ∃ J : Finset T, ↑J ⊆ H ∧ J.card ≤ k ^ A.card ∧ ¬ Admits A record run (↑J) k := by
  classical
  let fails (label : ↥A → Fin k) (t : T) :=
    t ∈ H ∧ ¬ ∃ bank : Fin k → P, ∀ x : ↥A, run (bank (label x)) (record t x) = x
  have miss (label : ↥A → Fin k) : ∃ t, fails label t := by
    by_contra no
    apply bad
    refine ⟨label, ?_⟩
    intro t ht
    by_contra noBank
    exact no ⟨t,ht,noBank⟩
  let f (label : ↥A → Fin k) := Classical.choose (miss label)
  have misses (label : ↥A → Fin k) : fails label (f label) := Classical.choose_spec (miss label)
  refine ⟨univ.image f, ?_, ?_, ?_⟩
  · intro t ht
    obtain ⟨label, _, rfl⟩ := mem_image.mp ht
    exact (misses label).1
  · exact card_image_le.trans (by simp [Fintype.card_pi])
  · rintro ⟨label, good⟩
    exact (misses label).2 (good _ (mem_image_of_mem f (mem_univ label)))

end ExchangeMemory.Persistent
#print axioms ExchangeMemory.Persistent.intersection_cover
#print axioms ExchangeMemory.Persistent.Admits.restrict
#print axioms ExchangeMemory.Persistent.Admits.single
#print axioms ExchangeMemory.Persistent.Admits.widen
#print axioms ExchangeMemory.Persistent.one_iff
#print axioms ExchangeMemory.Persistent.finite_witness

namespace ExchangeMemory.Persistent
open Finset

section OneBit
variable {X : Type*} {A H : Finset X} {obs : X → X → Record X}
  (S : X → X → X → X)

/-- At horizon i all starts except i can read themselves off the same
    observed wire. No wire contains i on the exceptional start itself. -/
def IsException (A : Finset X) (obs : X → X → Record X) (i : X) : Prop :=
  (∀ j, obs i i j ≠ i) ∧ ∃ j, ∀ x ∈ A, x ≠ i → obs i x j = x

abbrev Readable (S : X → X → X → X) (A : Finset X) (obs : X → X → Record X)
    (H : Finset X) (k : ℕ) :=
  Admits A obs (Program.run S (L := 0)) (↑H) k

theorem forced_constant {i : X} (h : IsException A obs i)
    (p : Program X 0) (hit : p.run S (obs i i) = i) (r : Record X) :
    p.run S r = i := by
  rcases p with ⟨n, hn, sched, out⟩
  obtain rfl : n = 0 := by omega
  cases out with
  | literal _ => exact hit
  | input j => exact False.elim (h.1 j hit)
  | gate idx => exact Fin.elim0 idx

/-- Any pair of starts containing an exception needs different labels. -/
theorem separate {k : ℕ} (ok : Readable S A obs H k)
    (holes : ∀ t ∈ H, IsException A obs t)
    {C : Finset X} (sub : C ⊆ A)
    (sep : ∀ x ∈ C, ∀ y ∈ C, x ≠ y → x ∈ H ∨ y ∈ H) : C.card ≤ k := by
  obtain ⟨label, banks⟩ := ok
  let code (x : ↥C) := label ⟨x, sub x.2⟩
  have key (x y : ↥C) (hx : (x : X) ∈ H) (eq : code x = code y) : x = y := by
    obtain ⟨bank, correct⟩ := banks x hx
    have const := forced_constant S (holes x hx) (bank (code x))
      (correct ⟨x,sub x.2⟩) (obs x y)
    rw [eq] at const
    exact Subtype.ext (const.symm.trans (correct ⟨y,sub y.2⟩))
  have inj : Function.Injective code := by
    intro x y eq
    by_contra diff
    rcases sep x x.2 y y.2 (fun h => diff (Subtype.ext h)) with hx|hy
    · exact diff (key x y hx eq)
    · exact diff (key y x hy eq.symm).symm
  simpa using Fintype.card_le_of_injective code inj

theorem assigned [DecidableEq X] (holes : ∀ t ∈ H, IsException A obs t)
    {C : Finset X} (sub : H ⊆ C) (rep : ∀ x ∈ A, x ∉ H → ∃ y ∈ C, y ∉ H) :
    Readable S A obs H C.card := by
  let e := Fintype.equivFinOfCardEq (Fintype.card_coe C)
  let proj (t : ↥H) : Program X 0 :=
    ⟨0, le_rfl, .empty, .input (Classical.choose (holes t t.2).2)⟩
  let make (y : ↥C) (t : ↥H) : Program X 0 :=
    if y.val ∈ H then constant 0 y.val else proj t
  apply (cover _ _ _ _ _).mpr
  refine ⟨fun i t => make (e.symm i) t, ?_⟩
  intro x hx
  by_cases exc : x ∈ H
  · refine ⟨e ⟨x,sub exc⟩, ?_⟩
    intro t
    simp only [e.symm_apply_apply,make,ite_eq_left exc]
    rfl
  · obtain ⟨y, hy, good⟩ := rep x hx exc
    refine ⟨e ⟨y,hy⟩, ?_⟩
    intro t
    simp only [e.symm_apply_apply,make,ite_eq_right good]
    exact Classical.choose_spec (holes t t.2).2 x hx (fun eq => exc (eq.symm ▸ t.2))

/-- One label per requested exception, plus one common label exactly
    when at least one start is never exceptional. -/
theorem subset_labels [DecidableEq X] [Nonempty X] (sub : H ⊆ A)
    (holes : ∀ t ∈ H, IsException A obs t) (k : ℕ) :
    Readable S A obs H k ↔ H.card + (if H = A then 0 else 1) ≤ k := by
  by_cases all : H = A
  · subst H
    rw [ite_eq_left rfl, Nat.add_zero]
    constructor
    · intro ok
      exact separate S ok holes (Subset.refl A) (fun _ hx _ _ _ => .inl hx)
    · intro le
      exact (assigned S holes (Subset.refl A) (fun _ hx ne => False.elim (ne hx))).widen le
  · rw [ite_eq_right all]
    have ex : ∃ x ∈ A, x ∉ H := by
      by_contra no
      apply all
      exact Subset.antisymm sub (fun x hx => by_contra fun h => no ⟨x,hx,h⟩)
    obtain ⟨u,hu,out⟩ := ex
    have inside : insert u H ⊆ A := insert_subset_iff.mpr ⟨hu,sub⟩
    rw [← card_insert_of_notMem out]
    constructor
    · intro ok
      apply separate S ok holes inside
      intro x hx y hy ne
      rcases mem_insert.mp hx with rfl|hit
      · rcases mem_insert.mp hy with rfl|hit
        · exact False.elim (ne rfl)
        · exact .inr hit
      · exact .inl hit
    · intro le
      exact (assigned S holes (subset_insert u H)
        (fun _ _ _ => ⟨u,mem_insert_self _ _,out⟩)).widen le
end OneBit
end ExchangeMemory.Persistent

namespace ExchangeMemory.Persistent
open Finset

/-- The One-Bit Horizons Theorem. Individual encoders take two labels,
    while a common encoder needs as many labels as starts. -/
theorem one_bit_horizons {X : Type*} [DecidableEq X] [Nonempty X]
    {A : Finset X} {obs : X → X → Record X} (S : X → X → X → X)
    (atLeastTwo : 2 ≤ A.card) (holes : ∀ i ∈ A, IsException A obs i) :
    (∀ i ∈ A, ∀ k, Feasible A (obs i) (Program.run S (L := 0)) k ↔ 2 ≤ k) ∧
    (∀ k, Readable S A obs A k ↔ A.card ≤ k) := by
  constructor
  · intro i hi k
    have sub : ({i} : Finset X) ⊆ A := singleton_subset_iff.mpr hi
    have miss : ({i} : Finset X) ≠ A := by
      intro eq
      rw [← eq, card_singleton] at atLeastTwo
      omega
    have cnt := subset_labels S sub (fun t ht => holes t (sub ht)) k
    rw [ite_eq_right miss,card_singleton] at cnt
    rw [← cnt]
    constructor
    · rintro ⟨bank, lab, good⟩
      refine ⟨lab, ?_⟩
      intro t ht
      obtain rfl := mem_singleton.mp ht
      exact ⟨bank,good⟩
    · exact fun ok => ok.single (mem_singleton_self _)
  · intro k
    simpa using subset_labels S (Subset.refl A) holes k

namespace Crossed

/-- false lists 01,12,23. true lists 02,13,02. Repetition keeps the
    same type for both horizons. Every singleton lies in a listed pair. -/
def edge (t : Bool) (m : Fin 3) (i : Fin 4) : Prop :=
  if t then i.val % 2 = m.val % 2 else i.val = m.val ∨ i.val = m.val + 1

instance (t m i) : Decidable (edge t m i) := by unfold edge; infer_instance

theorem small : ∀ m n i j, edge false m i → edge false m j →
    edge true n i → edge true n j → i = j := by decide +kernel

theorem apart : ∀ t m, edge t m 0 → edge t m 3 → False := by decide +kernel

def pick (t : Bool) (b : Fin 2) : Fin 3 := if b = 0 then 0 else if t then 1 else 2

theorem two_cover : ∀ t i, ∃ b, edge t (pick t b) i := by decide +kernel

variable {X R P : Type*} [DecidableEq X] (a : Fin 4 → X)
  (obs : Bool → X → R) (run : P → R → X)

/-- Independent hypotheses about actual programs. We need only two
    attainable pairs per horizon and containment for every program. -/
structure Masks : Prop where
  contained : ∀ t p, ∃ m, ∀ i, run p (obs t (a i)) = a i → edge t m i
  attained : ∀ t b, ∃ p, ∀ i, edge t (pick t b) i → run p (obs t (a i)) = a i

variable {a obs run}

theorem individual (h : Masks a obs run)
    (t : Bool) (k : ℕ) :
    Feasible (univ.image a) (obs t) run k ↔ 2 ≤ k := by
  constructor
  · rintro ⟨bank, label, good⟩
    let x (i : Fin 4) : ↥(univ.image a) := ⟨a i,mem_image_of_mem a (mem_univ i)⟩
    have ne : label (x 0) ≠ label (x 3) := by
      intro same
      obtain ⟨m,hit⟩ := h.contained t (bank (label (x 3)))
      have eq := good (x 0)
      rw [same] at eq
      exact apart t m (hit 0 eq) (hit 3 (good (x 3)))
    have diff : (label (x 0)).val ≠ (label (x 3)).val := fun eq => ne (Fin.ext eq)
    omega
  · intro le
    obtain ⟨p,_⟩ := h.attained t 0
    let : Nonempty P := ⟨p⟩
    apply Feasible.mono _ le
    apply (feasible_iff_cover _ _ _ _).mpr
    refine ⟨fun b => Classical.choose (h.attained t b), ?_⟩
    intro x hx
    obtain ⟨i,_,rfl⟩ := mem_image.mp hx
    obtain ⟨b,e⟩ := two_cover t i
    exact ⟨b,Classical.choose_spec (h.attained t b) i e⟩

theorem joint (h : Masks a obs run) (k : ℕ) :
    Admits (univ.image a) obs run Set.univ k ↔ 4 ≤ k := by
  constructor
  · rintro ⟨lab, banks⟩
    let x (i : Fin 4) : ↥(univ.image a) := ⟨a i,mem_image_of_mem a (mem_univ i)⟩
    let code (i : Fin 4) := lab (x i)
    have inj : Function.Injective code := by
      intro i j same
      have shared (t : Bool) : ∃ m, edge t m i ∧ edge t m j := by
        obtain ⟨bank, correct⟩ := banks t (Set.mem_univ _)
        obtain ⟨m, hit⟩ := h.contained t (bank (code j))
        have eq : run (bank (code i)) (obs t (a i)) = a i := correct (x i)
        rw [same] at eq
        exact ⟨m,hit i eq,hit j (correct (x j))⟩
      obtain ⟨m,u,v⟩ := shared false
      obtain ⟨n,w,z⟩ := shared true
      exact small m n i j u v w z
    simpa using Fintype.card_le_of_injective code inj
  · intro le
    obtain ⟨p,_⟩ := h.attained false 0
    let : Nonempty P := ⟨p⟩
    apply Admits.widen _ le
    apply (cover _ _ _ _ _).mpr
    let b (i : Fin 4) (t : Bool) := Classical.choose (two_cover t i)
    refine ⟨fun i t => Classical.choose (h.attained t (b i t)), ?_⟩
    intro x hx
    obtain ⟨i,_,rfl⟩ := mem_image.mp hx
    exact ⟨i,fun t => Classical.choose_spec (h.attained t (b i t)) i
      (Classical.choose_spec (two_cover t i))⟩

/-- The Crossed Pairings Theorem. -/
theorem crossed_pairings (h : Masks a obs run) :
    (∀ t k, Feasible (univ.image a) (obs t) run k ↔ 2 ≤ k) ∧
    (∀ k, Admits (univ.image a) obs run Set.univ k ↔ 4 ≤ k) :=
  ⟨individual h, joint h⟩
end Crossed
end ExchangeMemory.Persistent
#print axioms ExchangeMemory.Persistent.subset_labels
#print axioms ExchangeMemory.Persistent.one_bit_horizons
#print axioms ExchangeMemory.Persistent.Crossed.small
#print axioms ExchangeMemory.Persistent.Crossed.two_cover
#print axioms ExchangeMemory.Persistent.Crossed.crossed_pairings

namespace ExchangeMemory.Persistent
open Finset
section Minimum
variable {X T : Type*} (S : X → X → X → X) (A : Finset X) (obs : T → X → Record X)
    (L : ℕ) (H : Set T)

theorem some_bank : ∃ k, Admits A obs (Program.run S (L := L)) H k := by
  let e := Fintype.equivFinOfCardEq (Fintype.card_coe A)
  refine ⟨A.card,e,?_⟩
  intro t _
  refine ⟨fun i => constant L (e.symm i).val, ?_⟩
  intro x
  change (e.symm (e x)).val = x
  rw [e.symm_apply_apply]

noncomputable def minimum : ℕ := by
  classical
  exact Nat.find (some_bank S A obs L H)

theorem minimum_iff [Nonempty X] (k : ℕ) :
    Admits A obs (Program.run S (L := L)) H k ↔ minimum S A obs L H ≤ k := by
  classical
  exact ⟨Nat.find_min' (some_bank S A obs L H),
    fun le => (Nat.find_spec (some_bank S A obs L H)).widen le⟩

theorem horizon_mono [Nonempty X] {J : Set T} (sub : J ⊆ H) :
    minimum S A obs L J ≤ minimum S A obs L H := by
  apply (minimum_iff S A obs L J _).mp
  exact ((minimum_iff S A obs L H _).mpr (le_refl _)).restrict sub
end Minimum

section Tens
open ExchangeMemory.Ten
variable (S : Z → Z → Z → Z)

theorem static_nine (H : Set ℕ) :
    Admits univ after (Program.run S (L := 0)) H 9 := by
  apply (cover _ _ _ _ _).mpr
  refine ⟨fun i _ => nine i, ?_⟩
  intro x _
  obtain ⟨i, good⟩ := covered S x
  refine ⟨i, ?_⟩
  intro n
  change (nine i).run S (after n x) = x
  unfold nine at good ⊢
  by_cases z : i = 0
  · rw [ite_eq_left z] at good ⊢
    change step x = x at good
    exact Function.iterate_fixed good n.val
  · rw [ite_eq_right z] at good ⊢
    exact good

theorem ten_slots (partner : ∀ u, S u (u+5) (-u) = 3*u) (H : Set ℕ) (L k : ℕ) :
    Admits univ after (Program.run S (L := L)) H k ↔
      1 ≤ k ∧ ((∃ t ∈ H, t % 2 = 1) ∧ L = 0 → 9 ≤ k) := by
  constructor
  · intro ok
    constructor
    · obtain ⟨lab,_⟩ := ok
      have lt := (lab ⟨0, mem_univ _⟩).isLt
      omega
    · rintro ⟨⟨t, ht, odd⟩, rfl⟩
      have bound := (solves_iff S univ (after t) 0 k).mp (ok.single ht)
      rw [all_rounds S partner, ite_eq_left ⟨odd,rfl⟩] at bound
      exact bound
  · rintro ⟨pos, budget⟩
    by_cases hard : (∃ t ∈ H, t % 2 = 1) ∧ L = 0
    · obtain rfl := hard.2
      exact (static_nine S H).widen (budget hard)
    · apply Admits.widen _ pos
      apply one_iff.mpr
      intro t ht
      apply (solves_iff S univ (after t) L 1).mpr
      have free : ¬(t%2 = 1 ∧ L=0) := fun eq => hard ⟨⟨t,ht,eq.1⟩,eq.2⟩
      rw [all_rounds S partner,ite_eq_right free]

theorem ten_directions (partner : ∀ u, S u (u+5) (-u) = 3*u) (H : Set ℕ) (L b : ℕ) :
    Admits univ after (Program.run S (L := L)) H (2^b) ↔
      ((∃ t ∈ H, t % 2 = 1) ∧ L = 0 → 4 ≤ b) := by
  rw [ten_slots S partner]
  constructor
  · intro ok hard
    have nineLe := ok.2 hard
    by_contra small
    have e : 2^b ≤ (2:ℕ)^3 := Nat.pow_le_pow_right (by decide) (by omega)
    omega
  · intro sufficient
    exact ⟨Nat.one_le_pow b 2 (by decide), fun hard =>
      (show 9 ≤ (2:ℕ)^4 by decide).trans (Nat.pow_le_pow_right (by decide) (sufficient hard))⟩
end Tens
end ExchangeMemory.Persistent

#print axioms ExchangeMemory.Persistent.minimum_iff
#print axioms ExchangeMemory.Persistent.horizon_mono
#print axioms ExchangeMemory.Persistent.static_nine
#print axioms ExchangeMemory.Persistent.ten_slots
#print axioms ExchangeMemory.Persistent.ten_directions

namespace ExchangeMemory.Persistent
open Finset
namespace Divisor
variable {X : Type*} (F : X → X) (G : Fin 4 → X → X) (S : X → X → X → X)

structure Laws : Prop where
  identity : ∃ i, ∀ x, G i x = x
  compose : ∀ i j, ∃ k, ∀ x, G k x = G i (G j x)
  inverse : ∀ j, Function.Involutive (G j)
  commute : ∀ j, Function.Commute (G j) F

def wires (n : ℕ) (x : X) : Record X := fun i => G i (F^[n] x)

def works {A : Finset X} {k : ℕ} (label : ↥A → Fin k) (n : ℕ) : Prop :=
  ∃ bank : Fin k → Program X 0, ∀ x : ↥A,
    (bank (label x)).run S (wires F G n x) = x

def project (i : Fin 4) : Program X 0 := ⟨0, le_rfl,.empty,.input i⟩

variable {F G} (law : Laws F G)
include law

/-- A constant program remains correct on its own successful starts forever.
    Two projections can be combined into a *single* projection. -/
theorem combine (p q : Program X 0) (a b : ℕ) :
    ∃ z : Program X 0, ∀ x,
      p.run S (wires F G a x) = x → q.run S (wires F G b x) = x →
      z.run S (wires F G (a+b) x) = x ∧
      (b ≤ a → z.run S (wires F G (a-b) x) = x) := by
  rcases p with ⟨n, hn, ps, pout⟩
  obtain rfl : n = 0 := by omega
  rcases q with ⟨m, hm, qs, qout⟩
  obtain rfl : m = 0 := by omega
  cases pout with
  | gate i => exact Fin.elim0 i
  | literal u => exact ⟨constant 0 u, fun _ h _ => ⟨h,fun _ => h⟩⟩
  | input i =>
    cases qout with
    | gate j => exact Fin.elim0 j
    | literal v => exact ⟨constant 0 v, fun _ _ h => ⟨h,fun _ => h⟩⟩
    | input j =>
      obtain ⟨r, hr⟩ := law.compose i j
      refine ⟨project r, ?_⟩
      intro x first last
      change G i (F^[a] x) = x at first
      change G j (F^[b] x) = x at last
      constructor
      · change G r (F^[a+b] x) = x
        rw [hr, Function.iterate_add_apply, (law.commute j).iterate_right a _, last, first]
      · intro le
        change G r (F^[a-b] x) = x
        have eq : G j x = F^[b] x := by
          simpa only [law.inverse j _] using (congrArg (G j) last).symm
        rw [hr, (law.commute j).iterate_right (a-b) _, eq,
          ← Function.iterate_add_apply, Nat.sub_add_cancel le, first]

variable {A : Finset X} {k : ℕ} (label : ↥A → Fin k)

theorem merge {a b : ℕ} (pa : works F G S label a) (pb : works F G S label b) :
    works F G S label (a+b) ∧ works F G S label (a-b) := by
  obtain ⟨p,hp⟩ := pa
  obtain ⟨q,hq⟩ := pb
  have choice (i : Fin k) := combine S law (p i) (q i) a b
  let bank (i : Fin k) := Classical.choose (choice i)
  have good (x : ↥A) := Classical.choose_spec (choice (label x)) x.val (hp x) (hq x)
  refine ⟨⟨bank, fun x => (good x).1⟩, ?_⟩
  by_cases le : b ≤ a
  · exact ⟨bank, fun x => (good x).2 le⟩
  · obtain ⟨i, hi⟩ := law.identity
    rw [Nat.sub_eq_zero_of_le (by omega : a ≤ b)]
    exact ⟨fun _ => project i, fun x => hi x⟩

theorem multiple {n m : ℕ} (hn : works F G S label n) (div : n ∣ m) :
    works F G S label m := by
  obtain ⟨d,rfl⟩ := div
  induction d with
  | zero =>
    obtain ⟨i,hi⟩ := law.identity
    rw [Nat.mul_zero]
    exact ⟨fun _ => project i, fun x => hi x⟩
  | succ d ih =>
    rw [Nat.mul_succ]
    exact (merge S law label ih hn).1

theorem fixed_label (a b : ℕ) :
    works F G S label a ∧ works F G S label b ↔ works F G S label (Nat.gcd a b) := by
  constructor
  · induction a,b using Nat.gcd.induction with
    | H0 b => rw [Nat.gcd_zero_left]; exact And.right
    | H1 a b _ ih =>
      rintro ⟨ha,hb⟩
      rw [Nat.gcd_rec]
      apply ih
      rw [Nat.mod_eq_sub_mul_div]
      exact ⟨(merge S law label hb (multiple S law label ha (dvd_mul_right a (b/a)))).2,ha⟩
  · intro ok
    exact ⟨multiple S law label ok (Nat.gcd_dvd_left _ _),
      multiple S law label ok (Nat.gcd_dvd_right _ _)⟩

/-- The Common Divisor Theorem. The encoder is identical on both sides. -/
theorem common_divisor (a b : ℕ) :
    Admits A (wires F G) (Program.run S (L := 0)) {a,b} k ↔
      Feasible A (wires F G (Nat.gcd a b)) (Program.run S (L := 0)) k := by
  constructor
  · rintro ⟨code, good⟩
    have both : works F G S code a ∧ works F G S code b :=
      ⟨good a (by simp), good b (by simp)⟩
    obtain ⟨bank,h⟩ := (fixed_label S law code a b).mp both
    exact ⟨bank,code,h⟩
  · rintro ⟨bank,code,h⟩
    have both := (fixed_label S law code a b).mpr ⟨bank,h⟩
    refine ⟨code, ?_⟩
    intro t ht
    rcases Set.mem_insert_iff.mp ht with rfl|right
    · exact both.1
    · have eq : t = b := right
      rw [eq]
      exact both.2
end Divisor
end ExchangeMemory.Persistent
#print axioms ExchangeMemory.Persistent.Divisor.combine
#print axioms ExchangeMemory.Persistent.Divisor.fixed_label
#print axioms ExchangeMemory.Persistent.Divisor.common_divisor

namespace ExchangeMemory.Persistent.Divisor
open Finset
variable {X : Type*} {A : Finset X} {k : ℕ} {F : X → X} {G : Fin 4 → X → X}
  (S : X → X → X → X) (law : Laws F G)
include law

/-- Every fixed encoder has a single divisibility criterion. The value
    d=0 means only horizon zero works. -/
theorem successful_times (label : ↥A → Fin k) :
    ∃ d : ℕ, ∀ n, works F G S label n ↔ d ∣ n := by
  classical
  have zero : works F G S label 0 := by
    obtain ⟨i,h⟩ := law.identity
    exact ⟨fun _ => project i, fun x => h x⟩
  by_cases pos : ∃ n, 0 < n ∧ works F G S label n
  · let d := Nat.find pos
    have h : 0 < d ∧ works F G S label d := Nat.find_spec pos
    refine ⟨d, ?_⟩
    intro n
    constructor
    · intro good
      have remainder : works F G S label (n%d) := by
        rw [Nat.mod_eq_sub_mul_div]
        exact (merge S law label good (multiple S law label h.2 (dvd_mul_right d (n/d)))).2
      have eq : n%d = 0 := by
        by_contra ne
        have le : d ≤ n%d := Nat.find_min' pos ⟨Nat.pos_of_ne_zero ne,remainder⟩
        exact Nat.not_le_of_lt (Nat.mod_lt n h.1) le
      exact Nat.dvd_of_mod_eq_zero eq
    · exact multiple S law label h.2
  · refine ⟨0, ?_⟩
    intro n
    rw [Nat.zero_dvd]
    exact ⟨fun good => by_contra fun ne => pos ⟨n,Nat.pos_of_ne_zero ne,good⟩,
      fun eq => eq.symm ▸ zero⟩

/-- H may be infinite. The defining common-divisor property is supplied
    for g, with g=0 allowed for empty H or H contained in {0}. -/
theorem all_horizons {H : Set ℕ} {g : ℕ}
    (isGcd : ∀ d, (∀ t ∈ H, d ∣ t) ↔ d ∣ g) :
    Admits A (wires F G) (Program.run S (L := 0)) H k ↔
      Feasible A (wires F G g) (Program.run S (L := 0)) k := by
  constructor
  · rintro ⟨label, valid⟩
    obtain ⟨d, criterion⟩ := successful_times S law label
    have div := (isGcd d).mp (fun t ht => (criterion t).mp (valid t ht))
    obtain ⟨bank,h⟩ := (criterion g).mpr div
    exact ⟨bank,label,h⟩
  · rintro ⟨bank,label,valid⟩
    obtain ⟨d,criterion⟩ := successful_times S law label
    have div := (isGcd d).mpr ((criterion g).mp ⟨bank,valid⟩)
    exact ⟨label, fun t ht => (criterion t).mpr (div t ht)⟩

end ExchangeMemory.Persistent.Divisor
#print axioms ExchangeMemory.Persistent.Divisor.successful_times
#print axioms ExchangeMemory.Persistent.Divisor.all_horizons
