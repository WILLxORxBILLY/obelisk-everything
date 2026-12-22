import Division
namespace Moving
open Compatibility
open ObeliskV6.Bridges.QuaternionFourClass (G gmul)
open Obelisk.Readings.MixedWrites.Persistent (V xor)
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads)
set_option maxHeartbeats 450000

def mixed (b : Bool × Arrival) := allFuture (endAt b.1 b.2)
def origin (b : Bool × Arrival) := b.2.i
def leftExample : Bool × Arrival := (false,⟨true,2,3,by decide,[]⟩)
def rightExample : Bool × Arrival := (true,⟨false,1,3,by decide,[]⟩)

theorem unknown :
    ¬ Reads mixed origin ∧ Reads (fun b => (mixed b,b.1)) origin ∧
    ∀ (Z : Type) (tag : Bool × Arrival → Z), Reads (fun b => (mixed b,tag b)) origin →
      tag leftExample ≠ tag rightExample := by
  have init : endAt false leftExample.2 = endAt true rightExample.2 := by rfl
  have e : mixed leftExample = mixed rightExample := congrArg allFuture init
  have n : origin leftExample ≠ origin rightExample := by decide
  refine ⟨fun h => n ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ e),?_,?_⟩
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    rintro ⟨r,s⟩ ⟨r',t⟩ h
    have d : r = r' := congrArg Prod.snd h
    subst r'
    apply (Obelisk.recovery_iff_constant_on_fibres (fun e => total (endAt r e)) Arrival.i).mp (free r) s t
    have z := congrArg Prod.fst h
    have m := congrArg total (congrFun z [])
    exact m
  · intro Z tag h b
    exact n ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ (Prod.ext e b))

def face (s : T) := (axis s.x,axis s.y,axis s.z)
def visible (s : T) := fun w => face (shift s w)
theorem stays {s t : T} (e : face s = face t) : visible s = visible t := by
  have h : ∀ u v, axis (gmul u v) = xor (axis u) (axis v) := by decide +kernel
  have g : ∀ v, axis (gen v) = axis v := by decide
  funext w
  induction w generalizing s t with
  | nil => exact e
  | cons k w ih =>
    apply ih (s := slide s k) (t := slide t k)
    simp only [face,Prod.mk.injEq] at e
    by_cases a : k = 0
    · simp only [face,slide,a,ite_true,minus,h,g,e.1,e.2.1,e.2.2]
    · by_cases b : k = 1 <;> simp [face,slide,a,b,minus,h,g,e.1,e.2.1,e.2.2]

def seen (e : Arrival) := visible (endAt false e)
def first : Arrival := ⟨true,2,3,by decide,[]⟩
def second : Arrival := ⟨false,5,3,by decide,[]⟩
theorem visibleCost :
    ¬ Reads seen Arrival.i ∧ Reads (fun e => (seen e,yes (endAt false e))) Arrival.i ∧
    ∀ (Z : Type) (tag : Arrival → Z), Reads (fun e => (seen e,tag e)) Arrival.i →
      tag first ≠ tag second := by
  have e : seen first = seen second := stays (s := endAt false first) (t := endAt false second) rfl
  have n : first.i ≠ second.i := by decide
  refine ⟨fun h => n ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ e),?_,?_⟩
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j u
    have d (l : Arrival) : read false (endAt false l) = l.i := address _ _ _ _ l.live _
    rw [← d i,← d j]
    have e2 := congrArg Prod.snd u
    exact congrArg (fun z => z ^^ false) e2
  · intro Z tag h b
    exact n ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ (Prod.ext e b))

-- The old visible generator write cannot be helped by looking at the
-- full family of division moves after forming.
theorem oldCost :
    let obs := fun i => allFuture (pack (Succession.fire Succession.regular i (seed i)))
    ¬ Reads obs id ∧ Reads (fun i => (obs i,i)) id ∧
    ∀ (Z : Type) (tag : Bool → Z), Reads (fun i => (obs i,tag i)) id →
      tag true ≠ tag false := by
  intro obs
  have e : obs true = obs false := by simp only [obs,(incoming _).2.2]
  have n : id true ≠ id false := by decide
  refine ⟨fun h => n ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ e),?_,?_⟩
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j v;exact congrArg Prod.snd v
  · intro Z tag h b
    exact n ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ (Prod.ext e b))
