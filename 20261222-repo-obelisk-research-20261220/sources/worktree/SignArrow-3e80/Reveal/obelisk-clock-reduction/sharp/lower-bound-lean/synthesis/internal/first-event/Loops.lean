import Internal
import ObeliskV6.Bridges.PairingLoopSemantics
import Obelisk.Readings.Seed
open ObeliskV6.Bridges.PairingLoopSemantics ConfinementClock ConfinementClock.ClockDevice Seven
namespace Return
def pairing (b : Bool) : PerfectMatching 6 where
  mate i := step i b
  involutive i := back i b
  noFixed i := (by decide +kernel : ∀ i b, step i b ≠ i) i b
theorem distinct : (pairing false).mate ≠ (pairing true).mate := by
  intro h
  exact (by decide +kernel : step 0 false ≠ step 0 true) (congrFun h 0)
-- The registered port sentence itself admits both actions on two ports.
theorem seedCases : (∀ i, Obelisk.One.Axiom (Seed.rule i)) ∧
    (∀ x, Obelisk.One.s (Seed.rule false) false true x = x) ∧
    (∀ x, Obelisk.One.s (Seed.rule true) false true x ≠ x) := by
  refine ⟨Seed.both,?_,?_⟩
  · intro x;simp [Obelisk.One.s,Seed.rule]
  · intro x;simp [Obelisk.One.s,Seed.rule]
def loops : Q → List Bool :=
  ![[],[false,false,false,false,false,false],[true,true,true,true,true,true],
    [true,false,false,false,false,true],[false,false,false,true,true,false],
    [false,false,true,false,false,true],[false,false,false,false,true,true]]
theorem allStates : ∀ i, live (loops i) = i := by decide +kernel
theorem sameAge : ∀ i : Fin 6, (loops i.succ).length = 6 := by decide +kernel
theorem recovers : ∀ i j, Centers.record (loops i) = Centers.record (loops j) → i = j := by
  intro i j
  rw [Centers.predict,Centers.predict,allStates,allStates]
  exact (by decide +kernel : ∀ i j, Centers.view i = Centers.view j → i = j) i j
variable {X : Type}
def action (F : Bool → X → X) (w : List Bool) : X → X :=
  fun x => w.foldl (fun y b => F b y) x
def involutions (F : Bool → X → X) := ∀ b, Function.Involutive (F b)
theorem cancel (F : Bool → X → X) (h : involutions F) (i : Q) :
    action F (loops i) = id := by
  funext x
  fin_cases i <;> simp [action,loops,h false _,h true _]
theorem anyPair {n : ℕ} (F : Bool → PerfectMatching n) (i : Q) :
    action (fun b => (F b).mate) (loops i) = id :=
  cancel _ (fun b => (F b).involutive) i
def solve {A B C : Type} (r : A → B) (t : A → C) :=
  ∃ decode : {z // ∃ a, r a = z} → C, ∀ a, decode ⟨r a,a,rfl⟩ = t a
theorem allLost (F : Bool → X → X) (h : involutions F) {Y : Type} (r : Q → Y) :
    solve (fun i => (action F (loops i),r i)) (fun i => Live.demand (loops i)) ↔
    Function.Injective r := by
  unfold solve
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro t i j e
    apply recovers
    apply (Centers.repair Live.demand).mp
    · exact ⟨fun z => z.val,fun _ => rfl⟩
    · exact t i j (Prod.ext ((cancel F h i).trans (cancel F h j).symm) e)
  · intro inj i j e;exact congrArg (fun k => Live.demand (loops k)) (inj (congrArg Prod.snd e))
theorem sameTime (F : Bool → X → X) (h : involutions F) {Y : Type} (r : Fin 6 → Y) :
    solve (fun i => (action F (loops i.succ),(loops i.succ).length,r i))
      (fun i => Live.demand (loops i.succ)) ↔ Function.Injective r := by
  unfold solve
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro t i j e
    apply Fin.succ_injective
    apply recovers
    apply (Centers.repair Live.demand).mp
    · exact ⟨fun z => z.val,fun _ => rfl⟩
    · exact t i j (by simp only [cancel F h,sameAge,e])
  · intro inj i j e;exact congrArg (fun k => Live.demand (loops k.succ))
      (inj (congrArg (fun p => p.2.2) e))
theorem minimum (F : Bool → X → X) (h : involutions F) {Y : Type} [Fintype Y]
    (r : List Bool → Y) (ok : solve (fun l => (action F l,r l)) Live.demand) :
    7 ≤ Fintype.card Y := by
  have k := (allLost F h (fun i => r (loops i))).mp
  obtain ⟨g,hg⟩ := ok
  have inj := k ⟨fun z => g ⟨z.val,by obtain ⟨i,hi⟩ := z.property;exact ⟨loops i,hi⟩⟩,
    fun i => hg (loops i)⟩
  have z : Fintype.card (Fin 7) ≤ Fintype.card Y := Fintype.card_le_of_injective _ inj
  rwa [Fintype.card_fin] at z
theorem attained (F : Bool → X → X) :
    solve (fun l => (action F l,live l)) Live.demand := by
  unfold solve
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro u v e
  have k : live u = live v := congrArg Prod.snd e
  funext t
  unfold Live.demand live
  rw [List.foldl_append,List.foldl_append]
  unfold live at k
  rw [k]
theorem noProjection (F : Bool → X → X) (h : involutions F)
    (r : X → Centers.Triple) (law : ∀ b x, r (F b x) = Centers.update (r x) b)
    (x : X) : r x = (false,false,false) := by
  let L : List Bool := [false,true,false,false,true,false]
  have loop : action F L x = x := by simp [L,action,h false _,h true _]
  have k : r (action F L x) = (false,false,false) := by
    simp only [L,action,List.foldl_cons,List.foldl_nil,law]
    rfl
  rwa [loop] at k
theorem short (n : ℕ) (lt : n < 6) (w : Fin n → Bool)
    (same : action (fun b => (pairing b).mate) (List.ofFn w) 0 = 0) :
    read7 (live (List.ofFn w)) = true := by
  revert w
  interval_cases n <;> decide +kernel
-- audit lines
#print axioms distinct
#print axioms seedCases
#print axioms allStates
#print axioms sameAge
#print axioms recovers
#print axioms cancel
#print axioms anyPair
#print axioms allLost
#print axioms sameTime
#print axioms minimum
#print axioms attained
#print axioms noProjection
#print axioms short
