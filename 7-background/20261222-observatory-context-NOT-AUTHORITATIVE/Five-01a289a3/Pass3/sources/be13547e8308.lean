import Obelisk
import Mathlib.Data.Fintype.Card
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff

namespace Trace
variable {V X Y Z : Type}
abbrev Net (V : Type) := V → V → Prop
def Legal (D : Net V) : Prop :=
  (∀ i, ¬ D i i) ∧ (∀ i j, D i j → D j i)
def cl (D : Net V) (i j : V) := i = j ∨ D i j
def step (D : Net V) (i j : V) := D i j ∧ cl D i ≠ cl D j
def Reads (r : X → Y) (q : X → Z) : Prop :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x,x,rfl⟩ = q x

theorem lawful (D : Net V) (h : Legal D) : Legal (step D) :=
  ⟨fun i e => h.1 i e.1, fun i j e => ⟨h.2 i j e.1,Ne.symm e.2⟩⟩

theorem noBirth (D : Net V) (i j : V) : step D i j → D i j := And.left

theorem anonymous (D : Net V) (p : V → V)
    (inj : ∀ i j, p i = p j → i = j) (onto : ∀ j, ∃ i, p i = j)
    (i j : V) :
    step (fun a b => D (p a) (p b)) i j ↔ step D (p i) (p j) := by
  let E : Net V := fun a b => D (p a) (p b)
  have aux (a b : V) : cl E a b ↔ cl D (p a) (p b) :=
    or_congr ⟨congrArg p, inj a b⟩ Iff.rfl
  have hz : cl E i = cl E j ↔ cl D (p i) = cl D (p j) := by
    constructor
    · intro h
      funext b
      obtain ⟨c,rfl⟩ := onto b
      exact propext ((aux i c).symm.trans ((iff_of_eq (congrFun h c)).trans (aux j c)))
    · intro h
      funext b
      exact propext ((aux i b).trans ((iff_of_eq (congrFun h (p b))).trans (aux j b).symm))
  exact and_congr Iff.rfl (not_congr hz)

theorem wedge (D : Net V) {i j k : V}
    (a : D i j) (b : D i k) (n : ¬ D j k) (jk : j ≠ k) :
    step D i j := by
  refine ⟨a, fun h => ?_⟩
  have e : cl D i k := .inr b
  rw [h] at e
  exact e.elim jk n

theorem stepCriterion (D : Net V) (g : Legal D) (i j : V) :
    step D i j ↔ D i j ∧ ∃ k, k ≠ i ∧ k ≠ j ∧ ¬ (D i k ↔ D j k) := by
  classical
  constructor
  · rintro ⟨a,h⟩
    refine ⟨a, Classical.byContradiction fun no => h ?_⟩
    funext k
    apply propext
    by_cases ki : k = i
    · subst k
      exact iff_of_true (.inl rfl) (.inr (g.2 i j a))
    by_cases kj : k = j
    · subst k
      exact iff_of_true (.inr a) (.inl rfl)
    have m : D i k ↔ D j k := Classical.byContradiction fun c => no ⟨k,ki,kj,c⟩
    simp only [cl, Ne.symm ki, Ne.symm kj, false_or, m]
  · rintro ⟨a,k,ki,kj,n⟩
    refine ⟨a,fun e => n ?_⟩
    have u := iff_of_eq (congrFun e k)
    simpa only [cl, Ne.symm ki, Ne.symm kj, false_or] using u

theorem preservesWitness (D : Net V) (g : Legal D) {i j k : V}
    (a : D i j) (ki : k ≠ i) (kj : k ≠ j)
    (d : ¬ (D i k ↔ D j k)) : ¬ (step D i k ↔ step D j k) := by
  intro eq
  apply d
  constructor
  · intro b
    by_cases n : D j k
    · exact n
    exact (eq.mp (wedge D b a (fun h => n (g.2 k j h)) kj)).1
  · intro b
    by_cases n : D i k
    · exact n
    exact (eq.mpr (wedge D b (g.2 i j a) (fun h => n (g.2 k i h)) ki)).1

theorem settled (D : Net V) (g : Legal D) : step (step D) = step D := by
  funext i j
  apply propext
  refine ⟨And.left, fun e => ?_⟩
  obtain ⟨a,k,ki,kj,n⟩ := (stepCriterion D g i j).mp e
  exact (stepCriterion _ (lawful D g) i j).mpr ⟨e,k,ki,kj,preservesWitness D g a ki kj n⟩

theorem erasedRows (D : Net V) {i j : V}
    (a : D i j) (n : ¬ step D i j) : step D i = step D j := by
  have h : cl D i = cl D j := Classical.byContradiction fun e => n ⟨a,e⟩
  have one (x y z : V) (e : cl D x = cl D y) (b : step D x z) : step D y z := by
    have t : cl D x z := .inr b.1
    rw [e] at t
    have m : cl D y ≠ cl D z := by rw [← e]; exact b.2
    exact ⟨t.resolve_left (fun u => m (congrArg (cl D) u)),m⟩
  funext k
  exact propext ⟨one i j k h,one j i k h.symm⟩

theorem noNewRows (D : Net V) (g : Legal D) {i j : V}
    (r : D i = D j) : step D i = step D j := by
  by_cases ij : i = j
  · rw [ij]
  have each (x y : V) (xy : x ≠ y) (e : D x = D y) (k : V) (a : D x k) :
      step D x k := by
    have q : D y k := e ▸ a
    have nx : ¬ D x y := by rw [e];exact g.1 y
    refine ⟨a,fun b => ?_⟩
    have t : cl D k y := .inr (g.2 y k q)
    rw [← b] at t
    exact t.elim xy nx
  funext k
  apply propext
  exact ⟨fun h => each j i (Ne.symm ij) r.symm k (r ▸ h.1),
    fun h => each i j ij r k (r.symm ▸ h.1)⟩

-- A second comparison tests whether two answers at one participant differ.
def Quiet (D E : Net V) := ∀ i j k, (D i j ↔ D i k) → (E i j ↔ E i k)
def Live (E : Net V) (i : V) := ∃ j, E i j
def Connected (D : Net V) := ∀ p : V → Prop,
    (∀ i j, D i j → p i → p j) → ∀ i, p i → ∀ j, p j

theorem quietRows (D E : Net V) (g : Legal D) (h : Legal E) :
    Quiet D E ↔ ∀ i j, E i j ↔ D i j ∧ Live E i := by
  constructor
  · intro q i j
    have sub (k : V) (e : E i k) : D i k := by
      apply Classical.byContradiction
      intro n
      exact h.1 i ((q i k i (iff_of_false n (g.1 i))).mp e)
    constructor
    · intro e
      exact ⟨sub j e,j,e⟩
    · rintro ⟨a,k,e⟩
      exact (q i k j (iff_of_true (sub k e) a)).mp e
  · intro hq i j k eq
    rw [hq i j,hq i k,eq]

theorem quietComponent (D E : Net V) (g : Legal D) (h : Legal E)
    (q : Quiet D E) (i j : V) (a : D i j) (b : Live E i) : Live E j :=
  ⟨i,h.2 i j (((quietRows D E g h).mp q i j).mpr ⟨a,b⟩)⟩

theorem rigidity (D E : Net V) (g : Legal D) (h : Legal E) (c : Connected D)
    (survive : ∃ i j, E i j) (q : Quiet D E) : E = D := by
  obtain ⟨u,v,a⟩ := survive
  have allLive := c (Live E) (quietComponent D E g h q) u ⟨v,a⟩
  funext i j
  exact propext (((quietRows D E g h).mp q i j).trans
    ⟨And.left,fun d => ⟨d,allLive i⟩⟩)

-- No diagonal or absent-edge comparison is needed for a pure deletion.
theorem newContrast (D E : Net V) (g : Legal D) (h : Legal E) (c : Connected D)
    (sub : ∀ i j, E i j → D i j) (survive : ∃ i j, E i j) (change : E ≠ D) :
    ∃ i j k, D i j ∧ D i k ∧ ¬ E i j ∧ E i k ∧ i ≠ j ∧ i ≠ k ∧ j ≠ k := by
  classical
  by_contra bad
  apply change
  apply rigidity D E g h c survive
  have one (i j k : V) (eq : D i j ↔ D i k) (e : E i k) : E i j := by
    by_contra n
    have d := sub i k e
    have a := eq.mpr d
    exact bad ⟨i,j,k,a,d,n,e,fun t => g.1 j (t ▸ a),fun t => g.1 k (t ▸ d),
      fun t => n (t.symm ▸ e)⟩
  exact fun i j k eq => ⟨one i k j eq.symm,one i j k eq⟩

theorem noOrigin (f : X → X) [Finite X] :
    Reads f id ↔ ∀ y, ∃ x, f x = y := by
  unfold Reads
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact Finite.injective_iff_surjective (f := f)

theorem shapePredecessors (f : X → X) [Finite X]
    (h : ∀ y, ∃ (p : X → X) (x : X), (∀ a, p (f a) = f (p a)) ∧ p (f x) = y) :
    Reads f id := by
  apply (noOrigin f).mpr
  intro y
  obtain ⟨p,x,e,q⟩ := h y
  exact ⟨p x,(e x).symm.trans q⟩

theorem silentTrace (r : X → Y) (q : X → Z) (x y : X)
    (eq : r x = r y) (ne : q x ≠ q y) : ¬ Reads r q :=
  fun h => ne ((Obelisk.recovery_iff_constant_on_fibres r q).mp h x y eq)

theorem supplement (r : X → Y) (m : X → Z) :
    Reads (fun x => (r x,m x)) id ↔
    ∀ x y, r x = r y → x ≠ y → m x ≠ m y := by
  unfold Reads
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h x y he hn e => hn (h x y (Prod.ext he e))
  · exact fun h x y e => Classical.byContradiction fun n =>
      h x y (congrArg Prod.fst e) n (congrArg Prod.snd e)

abbrev S := Fin 5
abbrev I := Fin 4
abbrev left (i : S) := i.val < 2
abbrev base (i j : S) := ¬ (left i ↔ left j)
def pair (i : I) : S × S := if i = 0 then (0,1) else if i = 1 then (2,3) else if i = 2 then (2,4) else (3,4)
abbrev extra (s : I) (i j : S) := pair s = (i,j) ∨ pair s = (j,i)
abbrev start (s : I) (i j : S) := base i j ∨ extra s i j
def lastNet (s : I) := step (start s)

set_option maxRecDepth 4096
set_option maxHeartbeats 1600000

theorem baseLaw : Legal base := by unfold Legal base left; decide
theorem inputs : ∀ s : I, Legal (start s) := by
  unfold Legal start base left extra
  decide

theorem startConnected (s : I) : Connected (start s) := by
  have h : ∀ i j : S, start s i j ∨ ∃ k, start s i k ∧ start s k j := by
    have e : ∀ i j : S, base i j ∨ ∃ k, base i k ∧ base k j := by
      unfold base left
      decide
    intro i j
    rcases e i j with d | ⟨k,a,b⟩
    · exact .inl (.inl d)
    · exact .inr ⟨k,.inl a,.inl b⟩
  intro p move i pi j
  rcases h i j with d | ⟨k,a,b⟩
  · exact move i j d pi
  · exact move k j b (move i k a pi)

theorem commonEnd : ∀ s : I, lastNet s = base := by
  have e : ∀ s : I, ∀ i j : S, (start s i j ∧ ∃ k, k ≠ i ∧ k ≠ j ∧
      ¬ (start s i k ↔ start s j k)) ↔ base i j := by
    unfold start base left extra
    decide
  intro s
  funext i j
  exact propext ((stepCriterion _ (inputs s) i j).trans (e s i j))

theorem oneLost (s : I) (i j : S) :
    (start s i j ∧ ¬ lastNet s i j) ↔ extra s i j := by
  rw [commonEnd]
  have h : ∀ t : I, ∀ u v : S, (start t u v ∧ ¬ base u v) ↔ extra t u v := by
    unfold start extra base left
    decide
  exact h s i j

theorem genuine (s : I) : ∃ i j, start s i j ∧ start s i ≠ start s j ∧
    ¬ lastNet s i j ∧ lastNet s i = lastNet s j := by
  obtain ⟨a,b⟩ := (oneLost s (pair s).1 (pair s).2).mpr (.inl rfl)
  exact ⟨_,_,a,fun h => (inputs s).1 _ (h ▸ a),b,erasedRows _ a b⟩

theorem withinRun (s : I) :
    ∃ i j k, start s i j ∧ start s i k ∧ ¬ lastNet s i j ∧ lastNet s i k ∧
      i ≠ j ∧ i ≠ k ∧ j ≠ k := by
  apply newContrast _ _ (inputs s) (lawful _ (inputs s)) (startConnected s)
    (noBirth _)
  · change ∃ i j, lastNet s i j
    rw [commonEnd]
    exact ⟨0,2,by decide⟩
  · obtain ⟨i,j,a,_,b,_⟩ := genuine s
    intro h
    apply b
    change step (start s) i j
    rw [h]
    exact a

-- The two predecessor shapes are distinguished without labels.
abbrev hub (G : Net S) := ∃ i, ∀ j, i ≠ j → G i j
theorem shape : ∀ s : I, hub (start s) ↔ s = 0 := by
  unfold hub start base extra left
  decide

theorem incompatible : ¬ Reads lastNet (fun s => hub (start s)) := by
  apply silentTrace _ _ 0 1 ((commonEnd 0).trans (commonEnd 1).symm)
  rw [propext (shape 0),propext (shape 1)]
  decide

theorem bitAttains : Reads (fun s => (lastNet s,decide (s = 0))) (fun s => hub (start s)) := by
  unfold Reads
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y eq
  have e : decide (x = 0) = decide (y = 0) := congrArg Prod.snd eq
  apply propext
  rw [shape, shape]
  exact of_decide_eq_true (by revert e; clear eq; revert y x; decide)

theorem repairLaw (m : I → Z) :
    Reads (fun s => (lastNet s,m s)) id ↔ Function.Injective m := by
  unfold Reads
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h x y e => h x y (Prod.ext ((commonEnd x).trans (commonEnd y).symm) e),
    fun h _ _ e => h (congrArg Prod.snd e)⟩

theorem cannotCompress (m : I → Bool) : ¬ Reads (fun s => (lastNet s,m s)) id := by
  intro h
  have le := Fintype.card_le_of_injective m ((repairLaw m).mp h)
  exact (by decide : ¬ Fintype.card I ≤ Fintype.card Bool) le

def code (s : I) := (decide (s.val ≥ 2),decide (s.val % 2 = 1))
theorem twoBits : Reads (fun s => (lastNet s,code s)) id := by
  apply (repairLaw code).mpr
  exact (show ∀ x y : I, code x = code y → x = y by decide)

theorem noPost (f : Net S → Y) (x y : I) : f (lastNet x) = f (lastNet y) := by
  rw [commonEnd,commonEnd]

-- In eventual completion of a raw panel, every missing candidate pair
-- can be isolated by adjoining its complement.

theorem panelLaw (P : I → Prop) :
    Reads (fun s => (lastNet s, fun i : I => P i ∧ i = s)) id ↔
      ∀ x y : I, x ≠ y → P x ∨ P y := by
  rw [repairLaw]
  constructor
  · intro h x y ne
    apply Classical.byContradiction
    intro n
    apply ne
    apply h
    funext i
    apply propext
    exact iff_of_false (fun u => n (.inl (u.2 ▸ u.1))) (fun u => n (.inr (u.2 ▸ u.1)))
  · intro h x y e
    apply Classical.byContradiction
    intro ne
    rcases h x y ne with a | b
    · have q := (iff_of_eq (congrFun e x)).mp ⟨a,rfl⟩
      exact ne q.2
    · have q := (iff_of_eq (congrFun e y)).mpr ⟨b,rfl⟩
      exact ne q.2.symm

abbrev PairIndex := {a : I × I // a.1 < a.2}
def needs (a : PairIndex) (i : I) := i = a.val.1 ∨ i = a.val.2

theorem antichain : ObeliskSearch.Irredundant needs := by
  have aux : ∀ x y u v : I, x < y → u < v → (x,y) ≠ (u,v) →
      ∃ p : I, (p = u ∨ p = v) ∧ ¬ (p = x ∨ p = y) := by decide
  rintro ⟨⟨x,y⟩,xy⟩ ⟨⟨u,v⟩,uv⟩ ne
  exact aux x y u v xy uv (fun e => ne (Subtype.ext e))

theorem futurePanels (P Q : I → Prop) :
    ObeliskSearch.SameFuture needs P Q ↔
      ∀ a : PairIndex, (P a.val.1 ∨ P a.val.2) ↔ (Q a.val.1 ∨ Q a.val.2) := by
  rw [ObeliskSearch.memory_iff antichain]
  have hit (a : PairIndex) (R : I → Prop) :
      ObeliskSearch.Hit (needs a) R ↔ (R a.val.1 ∨ R a.val.2) := by
    constructor
    · rintro ⟨i,h,r⟩
      rcases h with rfl | rfl
      · exact .inl r
      · exact .inr r
    · rintro (h | h)
      · exact ⟨_,.inl rfl,h⟩
      · exact ⟨_,.inr rfl,h⟩
  exact forall_congr' fun a => by rw [hit,hit]

-- Equality among arbitrary answer pairs is a stronger notion than Quiet.
theorem globalContrast (D E : Net V) (sub : ∀ i j, E i j → D i j)
    (survive : ∃ i j, E i j) (loss : ∃ i j, D i j ∧ ¬ E i j) :
    ∃ a b c d, D a b ∧ D c d ∧ ¬ E a b ∧ E c d := by
  obtain ⟨c,d,e⟩ := survive
  obtain ⟨a,b,t,n⟩ := loss
  exact ⟨a,b,c,d,t,sub c d e,n,e⟩

-- An autonomous rule can merge two genuinely changing disconnected worlds
-- without splitting equal answers at any single participant.
abbrev U := Fin 6
abbrev remnant (i j : U) := (i = 0 ∧ (j = 1 ∨ j = 2)) ∨ (j = 0 ∧ (i = 1 ∨ i = 2))
abbrev cold (b : Bool) (i j : U) := remnant i j ∨
    (i ≠ j ∧ 3 ≤ i.val ∧ 3 ≤ j.val ∧ (b = true ∨ (i.val < 5 ∧ j.val < 5)))
theorem coldLaw : ∀ b, Legal (cold b) := by unfold Legal cold remnant; intro b; cases b <;> decide
theorem coldOutput : ∀ b, step (cold b) = remnant := by
  have e : ∀ b, ∀ i j : U, (cold b i j ∧ ∃ k, k ≠ i ∧ k ≠ j ∧
      ¬ (cold b i k ↔ cold b j k)) ↔ remnant i j := by
    unfold cold remnant
    intro b; cases b <;> decide
  intro b
  funext i j
  exact propext ((stepCriterion _ (coldLaw b) i j).trans (e b i j))

theorem disconnected :
    (∀ b, Quiet (cold b) (step (cold b)) ∧ cold b 3 4 ∧ ¬ step (cold b) 3 4 ∧
      step (cold b) 0 1) ∧ ¬ Reads (fun b => step (cold b)) id := by
  constructor
  · have h : ∀ b, Quiet (cold b) remnant ∧ cold b 3 4 ∧ ¬ remnant 3 4 ∧ remnant 0 1 := by
      intro b
      constructor
      · intro i j k same
        by_cases active : 3 ≤ i.val
        · have silent (x : U) : ¬ remnant i x := by
            unfold remnant
            have p : i ≠ 0 := by intro t; rw [t] at active; exact (by decide : ¬ 3 ≤ (0 : U).val) active
            have q : i ≠ 1 := by intro t; rw [t] at active; exact (by decide : ¬ 3 ≤ (1 : U).val) active
            have r : i ≠ 2 := by intro t; rw [t] at active; exact (by decide : ¬ 3 ≤ (2 : U).val) active
            exact fun t => t.elim (fun z => p z.1) (fun z => z.2.elim q r)
          exact iff_of_false (silent j) (silent k)
        · simpa only [cold, active, false_and, and_false, or_false] using same
      · unfold cold remnant
        cases b <;> decide
    intro b
    rw [coldOutput]
    exact h b
  · exact silentTrace _ _ true false ((coldOutput true).trans (coldOutput false).symm)
      (by decide)

theorem allGone (D : Net V) (h : ∀ i j, i ≠ j → D i j) :
    step D = (fun _ _ => False) ∧ Quiet D (step D) := by
  have clAll (i : V) : cl D i = fun _ => True := by
    funext j
    apply propext
    apply iff_true_intro
    by_cases e : i = j
    · exact .inl e
    · exact .inr (h i j e)
  have e : step D = (fun _ _ => False) := by
    funext i j
    exact propext (iff_false_intro (fun t => t.2 ((clAll i).trans (clAll j).symm)))
  rw [e]
  exact ⟨rfl,fun _ _ _ _ => Iff.rfl⟩

-- No registered original distinctions have to be lost if no start is excluded.
theorem pastGap (f : X → X) [Finite X] {x y : X} (eq : f x = f y) (ne : x ≠ y) :
    ∃ z, ∀ a, f a ≠ z := by
  classical
  by_contra bad
  have surj : ∀ z, ∃ a, f a = z := by
    intro z
    by_contra h
    exact bad ⟨z,fun a e => h ⟨a,e⟩⟩
  exact silentTrace f id x y eq ne ((noOrigin f).mpr surj)

-- Exact location of the record in a reversible extension is not required.
theorem liftSeparation (F : X → Y) (init : I → X) (showNet : Y → Net S)
    (visible : ∀ i, showNet (F (init i)) = lastNet i) (undo : Reads F id)
    (faithful : Function.Injective init) {x y : I} (diff : x ≠ y) :
    showNet (F (init x)) = showNet (F (init y)) ∧ F (init x) ≠ F (init y) := by
  refine ⟨by rw [visible,visible,commonEnd,commonEnd], fun e => ?_⟩
  exact diff (faithful ((Obelisk.recovery_iff_constant_on_fibres F id).mp undo _ _ e))

-- A concrete reversible implementation through one update, including its display.
def flipPhase (x : I × Bool) := (x.1,!x.2)
def display (x : I × Bool) := if x.2 then lastNet x.1 else start x.1

theorem inhabitedLift :
    (∀ x, flipPhase (flipPhase x) = x) ∧ Reads flipPhase id ∧
    ∀ i, display (i,false) = start i ∧ display (flipPhase (i,false)) = base := by
  have h : ∀ x, flipPhase (flipPhase x) = x := by
    rintro ⟨i,b⟩
    cases b <;> rfl
  refine ⟨h, (Obelisk.recovery_iff_constant_on_fibres _ _).mpr ?_,fun i => ⟨rfl,commonEnd i⟩⟩
  intro x y eq
  exact (h x).symm.trans ((congrArg flipPhase eq).trans (h y))

theorem noPredecessor (D : Net V) (change : step D ≠ D) :
    ∀ E : Net V, Legal E → step E ≠ D := by
  intro E h eq
  exact change (by rw [← eq, settled E h])

theorem cannotRestore (s : I) : ∀ E : Net S, Legal E → step E ≠ start s := by
  apply noPredecessor
  obtain ⟨i,j,a,_,b,_⟩ := genuine s
  intro eq
  apply b
  change step (start s) i j
  rw [eq]
  exact a

-- Counting original edge questions for the one-deletion family.
theorem threeDirect :
    (∀ p q : I, ¬ Reads (fun s => (lastNet s,fun i => (i = p ∨ i = q) ∧ i = s)) id) ∧
    Reads (fun s => (lastNet s,fun i => i ≠ (3 : I) ∧ i = s)) id := by
  constructor
  · intro p q r
    have missing : ∀ a b : I, ∃ x y : I, x ≠ y ∧ ¬ ((x = a ∨ x = b) ∨ (y = a ∨ y = b)) := by decide
    obtain ⟨x,y,n,e⟩ := missing p q
    exact e ((panelLaw (fun i => i = p ∨ i = q)).mp r x y n)
  · exact (panelLaw (fun i => i ≠ (3 : I))).mpr (by decide)

-- AXIOM REPORT
#print axioms lawful
#print axioms noBirth
#print axioms anonymous
#print axioms wedge
#print axioms stepCriterion
#print axioms preservesWitness
#print axioms settled
#print axioms erasedRows
#print axioms noNewRows
#print axioms quietRows
#print axioms quietComponent
#print axioms rigidity
#print axioms newContrast
#print axioms noOrigin
#print axioms shapePredecessors
#print axioms silentTrace
#print axioms supplement
#print axioms baseLaw
#print axioms inputs
#print axioms startConnected
#print axioms commonEnd
#print axioms oneLost
#print axioms genuine
#print axioms withinRun
#print axioms shape
#print axioms incompatible
#print axioms bitAttains
#print axioms repairLaw
#print axioms cannotCompress
#print axioms twoBits
#print axioms noPost
#print axioms panelLaw
#print axioms antichain
#print axioms futurePanels
#print axioms globalContrast
#print axioms coldLaw
#print axioms coldOutput
#print axioms disconnected
#print axioms allGone
#print axioms pastGap
#print axioms liftSeparation
#print axioms inhabitedLift
#print axioms noPredecessor
#print axioms cannotRestore
#print axioms threeDirect
end Trace
