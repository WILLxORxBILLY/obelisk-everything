import CarryAlarm

/-! A history can leave any of several messages. Subsequent composition receives the message and an independently chosen two-write partner. Exactness is required only for a single final question. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 16000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {k : Bool} {u v w : Path} {f : Depth} {Y : Type}

variable {B : Type} {a : Path → B} {R : Path → Y → Prop}

/-- R allows several records of a history. A second device receives that record
and a two-write partner. Nonblocking and equality of the composed relation are
the only requirements. Neither component has a prescribed state update. -/
def delivers (R : Path → Y → Prop) (a : Path → B) :=
  ∃ answer : Y → Fin 7 → B → Prop,
    (∀ u y, R u y → ∀ i, ∃ b, answer y i b) ∧
    ∀ u i b, (∃ y, R u y ∧ answer y i b) ↔ panel a u i = b

def keeps (R : Path → Y → Prop) (g : Path → B) :=
  ∃ read : Y → B, ∀ u y, R u y → read y = g u

def total (R : Path → Y → Prop) := ∀ u, ∃ y, R u y

theorem decoder {g : Path → B} :
    keeps R g ↔ ∀ u v y, R u y → R v y → g u = g v := by
  constructor
  · rintro ⟨read,p⟩ u v y e d; exact (p u y e).symm.trans (p v y d)
  · intro h
    classical
    refine ⟨fun y => if t : ∃ u, R u y then g (Classical.choose t) else g [],?_⟩
    intro u y e
    simp only [dite_eq_left (show ∃ u, R u y from ⟨u,e⟩)]
    exact h _ u y (Classical.choose_spec (show ∃ t, R t y from ⟨u,e⟩)) e

theorem factor : delivers R a ↔ total R ∧ keeps R (panel a) := by
  constructor
  · rintro ⟨answer,ready,spec⟩
    refine ⟨fun u => ?_,decoder.mpr ?_⟩
    · obtain ⟨y,e,_⟩ := (spec u 0 _).mpr rfl
      exact ⟨y,e⟩
    · intro u v y e d
      funext i
      obtain ⟨b,p⟩ := ready u y e i
      exact ((spec u i b).mp ⟨y,e,p⟩).trans ((spec v i b).mp ⟨y,d,p⟩).symm
  · rintro ⟨t,read,h⟩
    refine ⟨fun y i b => read y i = b,fun _ _ _ _ => ⟨_,rfl⟩,fun u i b => ?_⟩
    constructor
    · rintro ⟨y,e,d⟩
      exact (congrFun (h _ _ e) i).symm.trans d
    · intro e
      obtain ⟨y,p⟩ := t u
      exact ⟨y,p,(congrFun (h _ _ p) i).trans e⟩

theorem retain (h : observes k a) :
    delivers R a ↔ total R ∧ keeps R (output k) := by
  rw [factor,decoder,decoder]
  exact and_congr_right fun _ =>
    ⟨fun p u v y s t => (panel_iff h).mp (p _ _ y s t),
     fun p u v y s t => (panel_iff h).mpr (p _ _ y s t)⟩

theorem all_contexts (h : Reads k f) (o : observes k a) :
    delivers R a ↔ total R ∧ ∀ l r : Path, keeps R (fun u => f (l++u++r)) := by
  rw [retain o]
  apply and_congr_right
  intro _
  constructor
  · intro c l r
    apply decoder.mpr
    intro u v y t s
    exact h.via _ _ (by simp only [multiply,
      decoder.mp c _ _ y t s])
  · intro c
    apply decoder.mpr
    intro u v y t s
    apply (context_exact h u v).mp
    intro l
    simpa only [List.append_nil] using decoder.mp (c l []) _ _ y t s

def wire (r : Path → Y) := fun u y => r u = y

theorem wired_iff {r : Path → Y} :
    delivers (wire r) a ↔ Recovers r (panel a) := by
  rw [factor,decoder,criterion]
  exact ⟨fun e u v p => e.2 u v _ p rfl,
    fun e => ⟨fun _ => ⟨_,rfl⟩, fun u v _ p q => e u v (Eq.trans p (Eq.symm q))⟩⟩

theorem can_deliver (o : observes k a) : delivers (wire (output k)) a :=
  (retain o).mpr ⟨fun _ => ⟨_,rfl⟩,id,fun _ _ e => Eq.symm e⟩

theorem lower_bound (o : observes k a) (d : delivers R a) :
    ∃ pick : E → Y, (∀ x, R (rep x) (pick x)) ∧ ∀ x y, pick x = pick y → x = y := by
  obtain ⟨t,h⟩ := (retain o).mp d
  let pick := fun x => Classical.choose (t (rep x))
  have p (x) : R (rep x) (pick x) := Classical.choose_spec (t (rep x))
  refine ⟨pick,p,fun x y e => ?_⟩
  have b := decoder.mp h _ _ _ (p x) (by rw [e]; exact p y : R (rep y) (pick x))
  rwa [represented,represented] at b

#print axioms decoder
#print axioms factor
#print axioms retain
#print axioms all_contexts
#print axioms wired_iff
#print axioms can_deliver
#print axioms lower_bound
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry
