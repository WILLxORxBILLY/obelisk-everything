import Sieve

namespace Receiver
open BoundaryFoundation EncounterOrigin OriginInterval Relational Catalog
open CommonOnly (aa bb abab e I idx)
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option autoImplicit false
set_option maxHeartbeats 4500000
set_option maxRecDepth 20000

def unit (i : I) : Point := atWord first (word i)
def twist (z : Point) : Point := (z.1,z.2 ^^ odd z.1)
theorem edges : ∀ i : I, ∀ c, move first (unit i) c=unit (CommonOnly.step i c) := by decide +kernel
theorem gauge : ∀ q b c, move second (twist (q,b)) c=twist (move first (q,b) c) :=
  by decide +kernel
theorem invert (p : Point) : twist (twist p)=p := by
  cases p with
  | mk q b => cases b <;> cases a : odd q <;> simp [twist,a]
theorem gaugeWords (w : W) : atWord second w=twist (atWord first w) := by
  induction w using List.reverseRecOn with
  | nil => rfl
  | append_singleton w c ih => rw [snoc,ih,snoc];exact gauge _ _ _

theorem trace (w : W) : atWord first w=unit (idx w) := by
  induction w using List.reverseRecOn with
  | nil => rfl
  | append_singleton w c ih => rw [snoc,ih,edges,CommonOnly.splits];rfl

theorem partition : ∀ i j, unit i=unit j ↔ canon 10 i=canon 10 j := by decide +kernel
theorem rel {r : Rule} (h : Class r) (u v : W) :
    atWord r u=atWord r v ↔ canon 10 (idx u)=canon 10 (idx v) := by
  have a : atWord first u=atWord first v ↔ canon 10 (idx u)=canon 10 (idx v) := by
    rw [trace,trace,partition]
  rcases h with rfl|rfl
  · exact a
  · rw [gaugeWords,gaugeWords,← a]
    refine ⟨fun t => ?_,congrArg twist⟩
    simpa only [invert] using congrArg twist t
theorem fits {r : Rule} (h : Class r) : Fits (atWord r) 10 :=
  fun u v => (predicts _ _ _).trans (rel h u v)
theorem regime {r : Rule} (h : Class r) : Regime (atWord r) := by
  have k:=fits h
  exact twentyEight.mpr ⟨10,k,fun _ z => uniquePattern z k⟩
theorem breaks {r : Rule} (h : Class r) : Break (atWord r) :=
  fun t => (by decide +kernel : canon 10 (idx abab) ≠ canon 10 (idx baba))
    ((fits h _ _).mp t)

theorem active {r : Rule} (h : Class r) : Active r := by
  rcases h with rfl|rfl <;>
    exact ⟨false,⟨[],rfl⟩,⟨baba,by decide +kernel⟩,by decide +kernel⟩
theorem square {r : Rule} (h : Class r) : Square r :=
  fun w => BoundaryFoundation.now (((regime h).1 w).1)
theorem characterize (r : Rule) :
    (Square r ∧ Active r) ↔ Class r :=
  ⟨fun x => rigidity r (tested r x.1) x.2,fun x => ⟨square x,active x⟩⟩

-- No unbounded hypothesis about squares is needed.
theorem finiteTest (r : Rule) :
    (tests r=true ∧ Active r) ↔ Class r :=
  ⟨fun x => rigidity r x.1 x.2,fun x => ⟨tested _ (square x),active x⟩⟩
theorem forced (r : Rule) (s : Square r) (a : Active r) :
    Regime (atWord r) ∧ Break (atWord r) ∧ Fits (atWord r) 10 :=
  let h := (characterize r).mp ⟨s,a⟩
  ⟨regime h,breaks h,fits h⟩

def inv13 (i : I) := TestLaw.slot (canon 10 i)
theorem decode13 : ∀ i j : I, inv13 i=inv13 j ↔ canon 10 i=canon 10 j := by decide +kernel
theorem minimum {X : Type} (f : W → X) (h : Fits f 10) :
    Reads (fun w => inv13 (idx w)) (Future f) ∧
    ∀ {Y : Type} (tag : W → Y), Reads tag (Future f) →
      ∃ samples : Fin 13 → W, Function.Injective (tag ∘ samples) := by
  constructor
  · rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
    exact fun _ _ t => (h _ _).mpr ((decode13 _ _).mp t)
  · intro Y tag k
    rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at k
    refine ⟨fun n => word (TestLaw.select 10 n),?_⟩
    intro a b eq
    apply TestLaw.many 10 (by decide +kernel)
    have t := (h _ _).mp (k (word (TestLaw.select 10 a)) (word (TestLaw.select 10 b)) eq)
    simpa only [word,CommonOnly.reps] using t

def plain : Rule := ⟨0,0,0,0,0,0⟩
def off : Rule := ⟨0,1,2,2,0,0⟩
theorem plainAt (w : W) : atWord plain w=(BoundaryFoundation.code w,false) := by
  refine Prod.ext (product plain _) ?_
  induction w using List.reverseRecOn with
  | nil => rfl
  | append_singleton w c ih =>
    rw [snoc]
    exact (by decide +kernel : ∀ q m b, response plain (q,m) b=false) _ _ _
theorem stripped :
    (Doubles (atWord plain) ∧ ¬Break (atWord plain)) ∧
    (Active off ∧ ¬Square off ∧ ¬Break (atWord off)) := by
  refine ⟨⟨?_,?_⟩,⟨false,⟨[],rfl⟩,⟨baba,by decide +kernel⟩,by decide +kernel⟩,
    fun k => (by decide +kernel : atWord off ([]++aa) ≠ atWord off ([]++bb)) (k []),
    fun b => b ((predicts _ _ _).mpr (by decide +kernel))⟩
  · intro w
    have y := (triangle.mp instance8).1 w
    constructor <;> rw [predicts,plainAt,plainAt]
    · exact Prod.ext (BoundaryFoundation.now y.1) rfl
    · exact Prod.ext (BoundaryFoundation.now y.2) rfl
  · exact fun b => b ((predicts _ _ _).mpr (by decide +kernel))

-- The two orientations must coalesce under either next encounter, regardless
-- of any classification or receiver-size assumption.
theorem collapse {X : Type} (f : W → X) (d : Doubles f) (c : Bool) :
    Future f (abab++[c])=Future f (baba++[c]) := by
  apply CommonOnly.same d
  cases c <;> decide +kernel
theorem repair {X Y : Type} (f : W → X) (d : Doubles f) (b : Break f)
    (c : Bool) (tag : Bool → Y) :
    let branch := fun e : Bool => if e then baba else abab
    Reads (fun e => (Future f (branch e++[c]),tag e)) (fun e => Future f (branch e))
      ↔ tag false ≠ tag true := by
  dsimp only
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro k j
    exact b (k false true (Prod.ext (collapse f d c) j))
  · intro sep i j t
    have a := (Prod.mk.inj t).2
    cases i <;> cases j
    · rfl
    · exact (sep a).elim
    · exact (sep a.symm).elim
    · rfl
end Receiver
