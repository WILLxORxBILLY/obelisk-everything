import Pattern
open Pattern Absence
namespace Whole
variable {I T Y : Type}
-- One common renaming across probes, with an inverse.
def same (v w : T → I → Bool) :=
  ∃ f g : I → I, (∀ i, g (f i) = i) ∧ (∀ i, f (g i) = i) ∧
    ∀ t i j, rel (v t) i j = rel (w t) (f i) (f j)

theorem refl (v : T → I → Bool) : same v v :=
  ⟨id,id,fun _ => rfl,fun _ => rfl,fun _ _ _ => rfl⟩
theorem symm {v w : T → I → Bool} (h : same v w) : same w v := by
  obtain ⟨f,g,a,b,c⟩ := h
  refine ⟨g,f,b,a,fun t i j => ?_⟩
  simpa only [b] using (c t (g i) (g j)).symm
theorem trans {v w u : T → I → Bool} (h : same v w) (k : same w u) : same v u := by
  obtain ⟨f,g,a,b,c⟩ := h
  obtain ⟨p,q,d,e,r⟩ := k
  exact ⟨fun i => p (f i),fun j => g (q j),fun i => by simp only [d,a],
    fun j => by simp only [b,e],fun t i j => (c t i j).trans (r t (f i) (f j))⟩

theorem anonymous (target : (T → I → Bool) → Y) :
    Rec same target ↔ ∀ v w, same v w → target v = target w := by
  rw [Rec, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro k v w e
    exact k v w (funext fun u => propext ⟨trans (symm e),trans e⟩)
  · intro k v w e
    exact k v w (by rw [e];exact refl w)

-- Two columns, each balanced, on the four actual slots (false,false), ... .
abbrev Slot := Bool × Bool
def first (i : Slot) := i.1
def second (i : Slot) := i.2
def array (cross t : Bool) := if cross && t then second else first
def listOf (v : Slot → Bool) :=
  [v (false,false),v (false,true),v (true,false),v (true,true)]
def sizes (x : Bool) := (size (listOf (array x false)),size (listOf (array x true)))
def matchCuts (x : Bool) := rel (array x false) = rel (array x true)
def link (x : Bool) := rel (array x true) (false,false) (false,true)
theorem collision : ¬ Rec sizes matchCuts := by
  intro g
  have c := (Obelisk.recovery_iff_constant_on_fibres _ _).mp g false true rfl
  have bad : matchCuts true := c.mp rfl
  have k := congrFun (congrFun bad (false,false)) (false,true)
  contradiction
theorem one_bit : Rec (fun x => (sizes x,link x)) matchCuts := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y k
  have e := congrArg Prod.snd k
  cases x <;> cases y <;> first | rfl | contradiction
end Whole
#print axioms Whole.anonymous
#print axioms Whole.collision
#print axioms Whole.one_bit
