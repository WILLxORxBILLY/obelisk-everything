import Motif
import Control
namespace Native
open Obelisk.Readings.MixedWrites.Persistent
open Encounter Pulse SelfRoute Receiver BoundaryFoundation Relational OriginInterval
open EncounterOrigin (Reads)
open CommonOnly (aa bb abab)
open Internal (live advance)
set_option autoImplicit false
set_option maxHeartbeats 1400000
set_option maxRecDepth 22000

theorem eightInside {X : Type} (f : X → X) (t : Fin 8 → X)
    (h : ∀ i : Fin 8, i≠7 → f (t i)=t (i+1)) (i : Fin 8) :
    run f i.val (t 0)=t i := by
  have h0 : f (t 0)=t 1 := h 0 (by decide)
  have h1 : f (t 1)=t 2 := h 1 (by decide)
  have h2 : f (t 2)=t 3 := h 2 (by decide)
  have h3 : f (t 3)=t 4 := h 3 (by decide)
  have h4 : f (t 4)=t 5 := h 4 (by decide)
  have h5 : f (t 5)=t 6 := h 5 (by decide)
  have h6 : f (t 6)=t 7 := h 6 (by decide)
  have a : ∀ j : Fin 8, j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 ∨ j=6 ∨ j=7 := by decide
  rcases a i with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
    simp only [Encounter.run,h0,h1,h2,h3,h4,h5,h6]

def actual (s : Seed) (z : Box) := (Native.probes s.x s.y none z).2.1
def routed (s : Seed) (n : Nat) := actual s (closed s n)
theorem phase (s : Seed) (n : Nat) (i : Fin 8) :
    let z := run (freeStep s) (n*8+i.val) (startBox s)
    pause z.1=(i==0) ∧ actual s z=Native.next (live first n) := by
  let p := live first n
  let b := Native.next p
  let t := tracePoint s.x.1 s.y.1 p b
  let a := fun j => packAt s (t j)
  have g (j : Fin 8) : control s.x.1 s.y.1 none (t j) =
      control s.x.1 s.y.1 (if j=0 then some b else none) (t j) := by
    by_cases h : j=0
    · subst j
      unfold t
      rw [(oriented s p b).1,ite_eq_left rfl]
      exact (oriented s p b).2
    · rw [ite_eq_right h]
  have h : ∀ j : Fin 8, j≠7 → freeStep s (a j)=a (j+1) := by
    intro j ne
    have k : freeStep s (a j)=Native.tick s.x s.y (if j=0 then some b else none) (a j) := by
      change Native.tick s.x s.y none (packAt s (t j))=_
      unfold a
      rw [commutes,commutes]
      simp only [model,g j]
    rw [k]
    have d := stage s p b j
    rw [ite_eq_right ne] at d
    exact d
  have st : closed s n=a 0 := by
    rw [orbit,← Internal.positions]
    exact congrArg (packAt s) (oriented s p b).1.symm
  have ready : run (freeStep s) (n*8+i.val) (startBox s)=a i := by
    rw [Encounter.add]
    change run (freeStep s) i.val (closed s n)=_
    rw [st,eightInside _ _ h]
  dsimp only
  rw [ready]
  constructor
  · exact boundary _ _ s.lit.1 s.lit.2.1 s.lit.2.2 p.1 p.2 b i
  · unfold actual a packAt
    rw [probeLaw _ _ _ s.lit s.free]
    change (control s.x.1 s.y.1 none (t i)).1=_
    rw [g]
    exact (Native.edges _ _ s.lit.1 s.lit.2.1 s.lit.2.2 p.1 p.2 b i).1

theorem selection (s : Seed) (n : Nat) :
    routed s n=Native.next (live first n) := (phase s n 0).2
theorem event (s : Seed) (n : Nat) :
    (routed s n≠routed s (n+1) ∧ routed s (n+1)≠routed s (n+2) ∧
      routed s (n+2)=routed s (n+3) ↔ n=2) ∧
    (routed s n=false ∧ routed s (n+1)=true ∧ routed s (n+2)=true ↔ n=3) := by
  simp only [selection]
  constructor
  · exact (Internal.uniqueOccurrence n).1
  · have h : ∀ a b c : Bool, (a=false ∧ b=true ∧ c=true) ↔
        (a,b,c)=(false,true,true) := by decide
    rw [h]
    exact (Internal.uniqueOccurrence n).2

def mark (s : Seed) (w : W) := (device s w).1.e.1 != 0
theorem marks (s : Seed) (w : W) : mark s w=(atWord first w).2 := by
  have h : ∀ x y : V, x≠0 → y≠0 → x≠y →
    ∀ q b, ((picture x y (q,b)).e.1 != 0)=b := by decide +kernel
  rw [mark,interaction]
  exact h _ _ s.lit.1 s.lit.2.1 s.lit.2.2 _ _
theorem repairAll (s : Seed) :
    Reads (fun w => (controlBox s w,mark s w)) (Future (answer s)) ∧
    ∀ {Y : Type} (tag : W → Y), Reads (fun w => (controlBox s w,tag w)) (Future (answer s)) →
    tag abab ≠ tag baba := by
  constructor
  · rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
    intro u v h
    simp only [greyWord,marks,Prod.mk.injEq] at h
    rw [full,interaction,interaction]
    apply congrArg (embed s)
    exact Prod.ext (by rw [product,product]; exact (Prod.mk.inj (faithful s h.1)).1) h.2
  · intro Y tag t
    rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at t
    intro e
    have k : controlBox s abab=controlBox s baba := by
      rw [greyWord,greyWord,show BoundaryFoundation.code abab=BoundaryFoundation.code baba by decide +kernel]
    exact (observer s).2.1 (t abab baba (Prod.ext k e))

theorem classification (r : Rule) (s : Seed) (sq : Square r) (j : Internal.longer r) :
    (∀ w, device s w=embed s (atWord r w)) ∧
    (∀ n, closed s n=embed s (live r n)) ∧
    Regime (answer s) ∧ Break (answer s) ∧ Turn (answer s) ∧
    Reads (fun w => watch s (device s w)) (Future (answer s)) ∧
    ∀ (b : W → Fin 3 → Bool), ¬ Reads b (Future (answer s)) := by
  obtain rfl := (Internal.anonymity _ sq).mp j
  exact ⟨interaction s,fun n => by rw [orbit,Internal.positions],
    (observer s).1,(observer s).2.1,(observer s).2.2.1,(sharp s).1,(sharp s).2.1⟩
end Native
