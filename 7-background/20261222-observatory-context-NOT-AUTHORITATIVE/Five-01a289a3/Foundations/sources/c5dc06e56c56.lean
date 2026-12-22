import Obelisk
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Finset.Card

namespace ThreeCosts
open scoped Classical
variable {X I R T C Q : Type}
def Recover (read : X → R) (goal : X → T) :=
  ∃ d : {r // ∃ x, read x = r} → T, ∀ x, d ⟨read x,x,rfl⟩ = goal x

def Bad (r : I → X → R) (t : X → T) (x y : X) :=
  (∃ i, r i x = r i y) ∧ t x ≠ t y
def Proper (r : I → X → R) (t : X → T) (code : X → C) :=
  ∀ x y, Bad r t x y → code x ≠ code y
def Works (r : I → X → R) (t : X → T) (c : X → C) :=
  ∀ i, Recover (fun x => (r i x,c x)) t

theorem shared_rule (r : I → X → R) (t : X → T) (c : X → C) :
    Works r t c ↔ Proper r t c := by
  unfold Works Recover
  simp only [Obelisk.recovery_iff_constant_on_fibres,Prod.mk.injEq]
  constructor
  · rintro f x y ⟨⟨i,g⟩,h⟩ eq
    exact h (f i x y ⟨g,eq⟩)
  · rintro f i x y ⟨e,k⟩
    exact Classical.byContradiction fun h => f x y ⟨⟨i,e⟩,h⟩ k

abbrev Values (r : X → R) (t : X → T) (v : R) :=
  {z : T // ∃ x, r x = v ∧ t x = z}
theorem local_rule (r : X → R) (t : X → T) :
    (∃ c : X → C, Recover (fun x => (r x,c x)) t) ↔
      (∀ v, ∃ g : Values r t v → C, Function.Injective g) := by
  unfold Recover
  simp only [Obelisk.recovery_iff_constant_on_fibres,Prod.mk.injEq]
  constructor
  · rintro ⟨c,h⟩ v
    let s : Values r t v → X := fun z => Classical.choose z.property
    have hs (z : Values r t v) : r (s z) = v ∧ t (s z) = z.val :=
      Classical.choose_spec z.property
    refine ⟨fun z => c (s z),?_⟩
    intro a b eq
    apply Subtype.ext
    exact (hs a).2.symm.trans ((h (s a) (s b) ⟨(hs a).1.trans (hs b).1.symm,eq⟩).trans (hs b).2)
  · intro h
    choose g hg using h
    let enc (v : R) (x : X) (hx : r x = v) := g v ⟨t x,x,hx,rfl⟩
    refine ⟨fun x => enc (r x) x rfl,?_⟩
    rintro x y ⟨e,he⟩
    have ht (a b : R) (ha : r x = a) (hb : r y = b) (e' : a = b)
        (k : enc a x ha = enc b y hb) : t x = t y := by
      cases e'
      exact congrArg Subtype.val (hg a k)
    exact ht _ _ rfl rfl e he

def reads (q : Q → X → Bool) (s : Finset Q) (x : X) (i : {j // j ∈ s}) := q i.val x
def Hit (q : Q → X → Bool) (s : Finset Q) (x y : X) :=
  ∃ j ∈ s, q j x ≠ q j y

theorem reads_rule (q : Q → X → Bool) (s : Finset Q) (x y : X) :
    reads q s x ≠ reads q s y ↔ Hit q s x y := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro no
    apply h
    funext j
    exact Classical.byContradiction fun e => no ⟨j.val,j.property,e⟩
  · rintro ⟨j,m,n⟩ same
    exact n (congrFun same ⟨j,m⟩)

theorem literal_rule (r : I → X → R) (t : X → T) (q : Q → X → Bool) (s : Finset Q) :
    Works r t (reads q s) ↔ ∀ x y, Bad r t x y → Hit q s x y := by
  rw [shared_rule]
  simp only [Proper,reads_rule]

theorem shared_implies_local (r : I → X → R) (t : X → T) (c : X → C)
    (h : Works r t c) (i : I) (v : R) :
    ∃ g : Values (r i) t v → C, Function.Injective g :=
  (local_rule _ _).mp ⟨c,h i⟩ v

theorem impossible (r : I → X → R) (t : X → T) (q : Q → X → Bool) (x y : X)
    (e : Bad r t x y) (u : ∀ j, q j x = q j y) :
    ¬∃ s, Works r t (reads q s) := by
  rintro ⟨s,k⟩
  obtain ⟨j,_,h⟩ := (literal_rule _ _ _ _).mp k x y e
  exact h (u j)

-- A constructive bound for any set of required pair separations.
theorem split_bound (d : X → X → Prop) (q : Q → X → Bool)
    (h : ∀ x y, d x y → ∃ j, q j x ≠ q j y) (u : Finset X) :
    ∃ s : Finset Q, s.card ≤ u.card - 1 ∧ ∀ x ∈ u, ∀ y ∈ u, d x y → Hit q s x y := by
  classical
  induction u using Finset.strongInductionOn with
  | _ u ih =>
    by_cases has : ∃ x ∈ u, ∃ y ∈ u, d x y
    · obtain ⟨x,hx,y,hy,e⟩ := has
      obtain ⟨j,b⟩ := h x y e
      let P : X → Prop := fun z => q j z = q j x
      let a := u.filter P
      let c := u.filter (fun z => ¬ P z)
      have m : a.card + c.card = u.card := Finset.card_filter_add_card_filter_not P
      have hp : 0 < a.card := Finset.card_pos.mpr ⟨x,Finset.mem_filter.mpr ⟨hx,rfl⟩⟩
      have hq : 0 < c.card := Finset.card_pos.mpr ⟨y,Finset.mem_filter.mpr ⟨hy,Ne.symm b⟩⟩
      have ha : a ⊂ u := ⟨Finset.filter_subset _ _,fun k => by
        have w := Finset.card_le_card k
        omega⟩
      have hc : c ⊂ u := ⟨Finset.filter_subset _ _,fun k => by
        have w := Finset.card_le_card k
        omega⟩
      obtain ⟨s,hs,gs⟩ := ih a ha
      obtain ⟨z,hz,gz⟩ := ih c hc
      refine ⟨insert j (s ∪ z),?_,?_⟩
      · have h1 := Finset.card_union_le s z
        have h2 := Finset.card_insert_le j (s ∪ z)
        omega
      intro l hl r hr w
      by_cases same : q j l = q j r
      · by_cases p : P l
        · have p' : P r := same.symm.trans p
          obtain ⟨k,hk,kd⟩ := gs l (Finset.mem_filter.mpr ⟨hl,p⟩) r (Finset.mem_filter.mpr ⟨hr,p'⟩) w
          exact ⟨k,Finset.mem_insert_of_mem (Finset.mem_union_left _ hk),kd⟩
        · have p' : ¬P r := fun t => p (same.trans t)
          obtain ⟨k,hk,kd⟩ := gz l (Finset.mem_filter.mpr ⟨hl,p⟩) r (Finset.mem_filter.mpr ⟨hr,p'⟩) w
          exact ⟨k,Finset.mem_insert_of_mem (Finset.mem_union_right _ hk),kd⟩
      · exact ⟨j,Finset.mem_insert_self _ _,same⟩
    · exact ⟨∅,by simp,fun x hx y hy e => (has ⟨x,hx,y,hy,e⟩).elim⟩

theorem finite_rule [Fintype X] (r : I → X → R) (t : X → T) (q : Q → X → Bool) :
    (∃ s : Finset Q, s.card ≤ Fintype.card X - 1 ∧ Works r t (reads q s)) ↔
      ∀ x y, Bad r t x y → ∃ j, q j x ≠ q j y := by
  constructor
  · rintro ⟨s,_,e⟩ x y h
    obtain ⟨j,_,k⟩ := (literal_rule _ _ _ _).mp e _ _ h
    exact ⟨j,k⟩
  · intro h
    obtain ⟨s,l,g⟩ := split_bound _ _ h Finset.univ
    exact ⟨s,l,(literal_rule _ _ _ _).mpr fun x y e =>
      g x (Finset.mem_univ _) y (Finset.mem_univ _) e⟩

-- One common library supplies both the input panels and all permitted repairs.
section Atomic
variable {V : Type}
noncomputable def atom (u v : V) : Bool := decide (u = v)
noncomputable def initial (p : V × V) (x : V) : Option V :=
  if x = p.1 ∨ x = p.2 then none else some x

theorem input_is_literal [Fintype V] (p : V × V) (x y : V) :
    initial p x = initial p y ↔
    reads atom ((Finset.univ.erase p.1).erase p.2) x =
      reads atom ((Finset.univ.erase p.1).erase p.2) y := by
  classical
  constructor
  · intro g
    funext t
    have k := t.property
    simp only [Finset.mem_erase, Finset.mem_univ, and_true] at k
    simp only [initial] at g
    unfold reads atom
    split at g <;> split at g <;> simp_all; grind
  · intro h
    by_cases d : x = y
    · rw [d]
    have m := fun a b (ne : a ≠ b) (e : reads atom ((Finset.univ.erase p.1).erase p.2) a =
        reads atom ((Finset.univ.erase p.1).erase p.2) b) => show a = p.1 ∨ a = p.2 from by
          apply Classical.byContradiction
          intro g
          have ht : a ∈ ((Finset.univ.erase p.1).erase p.2) := by simp; grind
          have z := congrFun e ⟨a,ht⟩
          simp [reads,atom,ne] at z
    simp [initial,m x y d h,m y x (Ne.symm d) h.symm]

theorem all_clash (x y : V) (d : x ≠ y) : Bad initial id x y :=
  ⟨⟨(x,y), by simp [initial]⟩,d⟩

theorem one_local (p : V × V) : Recover (fun x => (initial p x,atom p.1 x)) id := by
  unfold Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y eq
  simp only [Prod.mk.injEq,initial,atom,decide_eq_decide] at eq
  grind

theorem common_iff (c : V → C) : Works initial id c ↔ Function.Injective c := by
  rw [shared_rule]
  exact ⟨fun h x y g => Classical.byContradiction fun e => h x y (all_clash x y e) g,
    fun h _ _ e k => e.2 (h k)⟩

theorem common_size [Fintype V] [Fintype C] (c : V → C) (ok : Works initial id c) :
    Fintype.card V ≤ Fintype.card C := Fintype.card_le_of_injective c ((common_iff c).mp ok)

theorem atoms_iff [Fintype V] (s : Finset V) :
    Works initial id (reads atom s) ↔ Fintype.card V ≤ s.card + 1 := by
  classical
  rw [literal_rule]
  have m : (Finset.univ \ s).card = Fintype.card V - s.card :=
    Finset.card_sdiff_of_subset (Finset.subset_univ _)
  constructor
  · intro h
    have b : (Finset.univ \ s).card ≤ 1 := by
      apply Finset.card_le_one.mpr
      intro x hx y hy
      apply Classical.byContradiction
      intro e
      obtain ⟨i,hi,k⟩ := h _ _ (all_clash x y e)
      simp only [Finset.mem_sdiff] at hx hy
      by_cases a : i = x
      · exact (hx.2 (a ▸ hi)).elim
      by_cases b : i = y
      · exact (hy.2 (b ▸ hi)).elim
      simp [atom,a,b] at k
    omega
  intro h x y e
  have ne : x ≠ y := e.2
  by_cases a : x ∈ s
  · exact ⟨x,a,by simp [atom,ne]⟩
  by_cases b : y ∈ s
  · exact ⟨y,b,by simp [atom,Ne.symm ne]⟩
  have z : (Finset.univ \ s).card ≤ 1 := by omega
  exact (ne (Finset.card_le_one.mp z x (by simp [a]) y (by simp [b]))).elim
end Atomic

theorem need_local {V : Type} (x y : V) (ne : x ≠ y) :
    ¬ Recover (initial (x,y)) id := by
  unfold Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => ne (h x y (by simp [initial]))

theorem attain [Fintype V] (v : V) :
    ∃ s : Finset V, s.card = Fintype.card V - 1 ∧ Works initial id (reads atom s) := by
  classical
  refine ⟨Finset.univ.erase v, Finset.card_erase_of_mem (Finset.mem_univ _),?_⟩
  rw [atoms_iff,Finset.card_erase_of_mem (Finset.mem_univ _),Finset.card_univ]
  omega

theorem four_states :
    (∀ p : Fin 4 × Fin 4, Recover (fun x => (initial p x,atom p.1 x)) id) ∧
    ¬ Recover (initial ((0,1) : Fin 4 × Fin 4)) id ∧
    Works initial id (@id (Fin 4)) ∧
    (∀ c : Fin 4 → Fin 3, ¬ Works initial id c) ∧
    (∀ s : Finset (Fin 4), Works initial id (reads atom s) ↔ 3 ≤ s.card) := by
  refine ⟨one_local,need_local _ _ (by decide),(common_iff _).mpr Function.injective_id,?_,?_⟩
  · intro c h
    have m := common_size c h
    simp at m
  · intro s
    rw [atoms_iff,Fintype.card_fin]
    omega
theorem strict_size [Fintype X] (r : I → X → R) (t : X → T) (q : Q → X → Bool)
    (ok : ∃ s, Works r t (reads q s))
    (lb : ∀ s, Works r t (reads q s) → 3 ≤ s.card) : 4 ≤ Fintype.card X := by
  obtain ⟨s,h⟩ := ok
  obtain ⟨z,k,b⟩ := (finite_rule r t q).mpr (fun x y e => by
    obtain ⟨j,_,d⟩ := (literal_rule r t q s).mp h x y e
    exact ⟨j,d⟩)
  have x := lb z b
  omega

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms shared_rule
#print axioms local_rule
#print axioms reads_rule
#print axioms literal_rule
#print axioms shared_implies_local
#print axioms impossible
#print axioms split_bound
#print axioms finite_rule
#print axioms input_is_literal
#print axioms all_clash
#print axioms one_local
#print axioms common_iff
#print axioms common_size
#print axioms atoms_iff
#print axioms need_local
#print axioms attain
#print axioms four_states
#print axioms strict_size
end ThreeCosts
