import Veil

namespace Vacancy
open BoundaryFoundation Relational FirstVisit Receiver
open CommonOnly (idx I aa bb abab)
open EncounterOrigin (Reads)
set_option autoImplicit false
set_option maxHeartbeats 2800000
set_option maxRecDepth 16000

abbrev rep := CommonOnly.rep
abbrev action := CommonOnly.step
def Same (u v : W) : Prop := ∀ f : W → Bool, Doubles f → f u=f v
theorem exactSame (u v : W) : Same u v ↔ idx u=idx v :=
  CommonOnly.binarySeparation u v

-- Possibility in the equational theory, without choosing a realization.
def Can (c : Bool) (w : W) : Prop := ∃ t : W, Same w (c::t)
def FreeWord (w : W) : Prop := ∀ v, Same w v → w=v
def bit (c : Bool) (i : I) :=
  decide (8 ≤ i.val) || (rep i).head? == some c
def origin (c : Bool) (w : W) := bit c (idx w)

theorem spelling (w : W) (h : (idx w).val < 8) : w=rep (idx w) := by
  have q : ∀ i : I, ∀ a : Bool, (action i a).val < 8 →
      i.val < 8 ∧ rep (action i a)=rep i++[a] := by decide +kernel
  induction w using List.reverseRecOn with
  | nil => rfl
  | append_singleton w c ih =>
    rw [CommonOnly.splits] at h ⊢
    have k := q (idx w) c h
    exact (congrArg (fun v : W => v++[c]) (ih k.1)).trans k.2.symm

def rest (i : I) (c : Bool) : W :=
  if i.val < 8 then (rep i).drop 1 else c :: (rep i).drop 2

theorem possible (c : Bool) (w : W) : Can c w ↔ origin c w=true := by
  constructor
  · rintro ⟨t,e⟩
    rw [origin,(exactSame _ _).mp e]
    by_cases h : (idx (c::t)).val < 8
    · have a := spelling (c::t) h
      unfold bit
      rw [← a]
      simp
    · simp [bit,Nat.le_of_not_lt h]
  · intro e
    have lift : ∀ i : I, ∀ b : Bool, bit b i=true → i=idx (b::rest i b) := by decide +kernel
    exact ⟨rest (idx w) c,(exactSame _ _).mpr (lift _ _ e)⟩

theorem uniqueSpelling (w : W) : FreeWord w ↔ (idx w).val < 8 := by
  constructor
  · intro u
    by_contra h
    have both (b : Bool) : Can b w := (possible _ _).mpr (by simp [origin,bit,Nat.le_of_not_lt h])
    obtain ⟨t,k⟩ := both false
    obtain ⟨v,j⟩ := both true
    have bad := (u _ k).symm.trans (u _ j)
    cases bad
  · intro h v e
    have a := (exactSame _ _).mp e
    exact (spelling w h).trans ((congrArg rep a).trans (spelling v (a ▸ h)).symm)

theorem originD (b : Bool) : Doubles (origin b) := by
  intro u
  exact ⟨funext (fun t => congrArg (bit b) (congrFun (CommonOnly.valid u).1 t)),
    funext (fun t => congrArg (bit b) (congrFun (CommonOnly.valid u).2 t))⟩

theorem canonical (w : W) : origin false w=expected w := by
  have k : ∀ i : I, bit false i=(Receiver.unit i).2 := by decide +kernel
  rw [origin,k,expected,Receiver.trace]

theorem exactVacancy (w : W) : ¬Can false w ↔ w=[] ∨ w=B ∨ w=BA ∨ w=BAB ∨ w=baba := by
  rw [possible,origin]
  constructor
  · intro h
    have k : ∀ i : I, bit false i≠true → i.val < 8 ∧
        (rep i=[] ∨ rep i=B ∨ rep i=BA ∨ rep i=BAB ∨ rep i=baba) := by decide +kernel
    have j := k _ h
    exact (spelling w j.1).symm ▸ j.2
  · rintro (rfl|rfl|rfl|rfl|rfl) <;> decide +kernel

-- The first actual coalescence with an A-history.
theorem overlap :
    Same BABAB (A++AB) ∧ FreeWord baba ∧ ¬Can false baba ∧
    Can false abab ∧ Can true abab ∧ Can true baba ∧
    C baba=C abab := by
  rw [exactSame,uniqueSpelling,possible,possible,possible,possible]
  decide +kernel

def Holds (m : M) := ∀ u t : W, m u=true → m (u++t)=true
def Seeded (m : M) := Doubles m ∧ Holds m ∧ m A=true
def Admissible (m : M) := Seeded m ∧ m []=false ∧ m B=false

theorem propagate (b : Bool) : Holds (origin b) := by
  have k : ∀ i : I, ∀ c a : Bool, bit c i=true → bit c (action i a)=true := by decide +kernel
  intro u t
  induction t using List.reverseRecOn with
  | nil => simp
  | append_singleton t a ih =>
    intro s
    rw [← List.append_assoc,origin,CommonOnly.splits]
    exact k _ _ _ (ih s)

theorem attained : Admissible (origin false) :=
  ⟨⟨originD _,propagate _,rfl⟩,rfl,rfl⟩
theorem compulsory {m : M} (h : Seeded m) {w : W} (a : Can false w) : m w=true := by
  obtain ⟨t,e⟩ := a
  exact (e m h.1).trans (h.2.1 A t h.2.2)

theorem intersection (w : W) :
    (∀ m : M, Seeded m → m w=true) ↔ Can false w :=
  ⟨fun h => (possible _ _).mpr (h _ attained.1),fun h _ k => compulsory k h⟩

-- The same result with only the native pair of comparators as witnesses.
theorem native (w : W) :
    (∀ alt : Bool, Charge.traceMark alt w=true) ↔ Can false w := by
  have t : Seeded Charge.mark := ⟨Charge.law,fun u v h => Charge.remains u h v,rfl⟩
  constructor
  · intro h
    rw [possible,canonical]
    exact h false
  · intro h b
    cases b
    · exact (canonical w).symm.trans ((possible _ _).mp h)
    · exact compulsory t h

end Vacancy
