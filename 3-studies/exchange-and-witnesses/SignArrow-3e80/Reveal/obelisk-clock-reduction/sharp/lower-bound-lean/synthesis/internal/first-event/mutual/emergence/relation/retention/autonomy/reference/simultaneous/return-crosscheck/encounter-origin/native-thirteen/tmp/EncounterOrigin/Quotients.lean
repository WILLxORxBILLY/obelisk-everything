namespace Catalog
open EncounterOrigin BoundaryFoundation Workshop OriginInterval
open CommonOnly (I idx step)
set_option autoImplicit false
set_option maxHeartbeats 2000000
variable {X Y : Type} {f : W → X}
abbrev word := CommonOnly.rep
def level (i : I) := idx9 (word i)
def row (f : W → X) (i : I) := Future f (word i)
def RightStable (p : I → Y) :=
  ∀ i j, p i=p j → ∀ c, p (step i c)=p (step j c)
def Refines (p : I → Y) := ∀ i j, p i=p j → level i=level j
def tableRead (p : I → Y) (u : W) := p (idx u)
theorem norm (h : Doubles f) (w : W) : Future f w = row f (idx w) :=
  CommonOnly.normal h w
theorem compatible (h : Regime f) : RightStable (row f) ∧ Refines (row f) := by
  refine ⟨?_,?_⟩
  · intro i j eq c
    have e := BoundaryFoundation.right (show Future f (word i)=Future f (word j) from eq) [c]
    rw [norm h.1,norm h.1,CommonOnly.splits,CommonOnly.splits,CommonOnly.reps,CommonOnly.reps] at e
    exact e
  · have k := late h
    rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at k
    exact fun i j h => k (word i) (word j) h

theorem stepwise {p : I → Y} (h : RightStable p) (s : W) {i j : I} (eq : p i=p j) :
    p (CommonOnly.run i s)=p (CommonOnly.run j s) := by
  induction s generalizing i j with
  | nil => exact eq
  | cons c w ih => exact ih (h _ _ eq c)

theorem kernel {p : I → Y} (h : RightStable p) (u v : W) :
    Future (tableRead p) u=Future (tableRead p) v ↔ p (idx u)=p (idx v) := by
  refine ⟨fun e => BoundaryFoundation.now e, fun eq => ?_⟩
  funext t
  simp only [Future,tableRead,CommonOnly.splits]
  exact stepwise h t eq

theorem smaller (w : W) : idx9 w=level (idx w) := by
  have k := late (realizes exampleSeed)
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at k
  exact k w (word (idx w)) (norm (realizes exampleSeed).1 w)

theorem allowed {p : I → Y} (h : RightStable p) (k : Refines p) : Regime (tableRead p) := by
  rw [interval]
  simp only [Reads,Obelisk.recovery_iff_constant_on_fibres,kernel h]
  refine ⟨fun _ _ eq => congrArg p eq,?_⟩
  intro u v e
  exact (smaller u).trans ((k _ _ e).trans (smaller v).symm)
end Catalog
