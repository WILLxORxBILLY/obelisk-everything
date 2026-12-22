import EssentialHistory

/-! At transport, try to reproduce a target endpoint using just one
command repeated as many times as desired. -/
namespace TwistStudy.Memory.Privilege
open Joint Return Auxiliary
set_option maxHeartbeats 50000000
set_option maxRecDepth 10000
set_option synthInstance.maxSize 4096
variable {c : Kit} {s : Send} {t : Bool}

def Solo (c : Kit) := ∀ w, ∃ (i : Key) (n : Nat), Equivalent c w (List.replicate n i)
def powers (t : Bool) (r y : E) :=
  y = 0 ∨ y = r ∨ y = prod t r r ∨ y = prod t r (prod t r r)
def covers (t : Bool) (s : Send) := ∀ y, ∃ i, powers t (s i) y

theorem generated_one (t : Bool) (s : Send) (y : E) (i : Key) :
    powers t (s i) y ↔ ∃ n, y = away t s (List.replicate n i) := by
  constructor
  · rintro (rfl|rfl|rfl|rfl)
    · exact ⟨0,rfl⟩
    · exact ⟨1,(unitE t _).2.1.symm⟩
    · exact ⟨2,congrArg _ (unitE t (s i)).2.1.symm⟩
    · exact ⟨3,congrArg (prod t (s i)) (congrArg _ (unitE t (s i)).2.1.symm)⟩
  · rintro ⟨n,rfl⟩
    induction n with
    | zero => exact Or.inl rfl
    | succ n ih =>
      rw [List.replicate_succ,away]
      exact (by unfold powers; decide +kernel :
        ∀ t x y, powers t x y → powers t x (prod t x y)) _ _ _ ih

theorem coverage : ∀ t x y z,
    covers t (triple x y z) ↔ number t (triple x y z) = 7 := by
  unfold covers powers
  decide +kernel

theorem solo_iff (p : Models c t s) (a : Sensitive c) : Solo c ↔ SameLaw c := by
  have h : covers t s ↔ SameLaw c := by
    rw [← seven_iff p,observed p,tab s]
    exact coverage _ _ _ _
  rw [← h]
  constructor
  · intro single y
    obtain ⟨_,w,_,rfl⟩ := (system ((sensitive p).mp a)).right y
    obtain ⟨i,n,e⟩ := single w
    exact ⟨i,(generated_one _ _ _ _).mpr ⟨n,(p _ _).mp e⟩⟩
  · intro h w
    obtain ⟨i,q⟩ := h (away t s w)
    obtain ⟨n,e⟩ := (generated_one _ _ _ _).mp q
    exact ⟨i,n,(p _ _).mpr e⟩

theorem detects (a : allOrders c) : Sensitive c := ⟨[0],[1],a.1⟩
def LoneRepeat (c : Kit) := One (persists c 0) (persists c 1) (persists c 2)
def EveryRepeat (c : Kit) := persists c 0 ∧ persists c 1 ∧ persists c 2

theorem dichotomy (p : Models c t s) (a : allOrders c) :
    (EveryRepeat c ↔ SameLaw c) ∧ (LoneRepeat c ↔ ¬ SameLaw c) ∧
    (Solo c ↔ EveryRepeat c) := by
  have casesR := (readout p).2.2.2 a
  have h := (readout p).1
  have e : EveryRepeat c ↔ SameLaw c := by
    rw [h,and_iff_right a]
    unfold EveryRepeat twoLive
    grind
  refine ⟨e,?_,(solo_iff p (detects a)).trans e.symm⟩
  rw [← e]
  unfold LoneRepeat One EveryRepeat
  grind

#print axioms generated_one
#print axioms coverage
#print axioms solo_iff
#print axioms dichotomy
end TwistStudy.Memory.Privilege
