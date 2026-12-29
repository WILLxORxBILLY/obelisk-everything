import Return

/-! Classify the generated part, so no equations are imposed on
unused readings. No bound on the number of answers is assumed. -/
namespace BareReturn
open TwoIsForced TwoIsForced.Reading
set_option autoImplicit false
variable (R : Reading)

def Generated := ∀ s : R.S, ∃ w : Th, Made w ∧ R.say w = s

def Normal := ∀ w, Made w → R.say w = val R (mean w) (rd w)

variable {R}
theorem normal (t : Table R) : Normal R := by
  intro w legal
  induction legal with
  | x => rfl
  | y => rfl
  | fire u v _ _ o a b =>
    simp only [Reading.say,mean,rd,a,b]
    exact t _ _ o _ _

theorem full (g : Generated R) (t : Table R) (s : R.S) :
    ∃ i b, s = val R i b := by
  obtain ⟨w,h,rfl⟩ := g s
  exact ⟨_,_,normal t w h⟩

theorem fourth (g : Generated R) (t : Table R) (s c : R.S) (o : R.m s ≠ R.m c) :
    Four R s c := by
  obtain ⟨i,a,rfl⟩ := full g t s
  obtain ⟨j,b,rfl⟩ := full g t c
  rw [m_val,m_val] at o
  have p := (third_ne o).2.1
  have k := (third_ne o).2.2.2.2.2
  unfold Four
  rw [t i j o,t _ _ p,k,t i j o,t _ _ p,k]
  cases i <;> cases j <;> first | exact absurd rfl o | (cases a <;> cases b <;> rfl)

theorem transport (g : Generated R) (t : Table R) : R.Carries ∧ R.CarriesFirst := by
  have right (i j : M) (a b : Bool) :
      R.turn (val R j b) (val R i a) =
      if i = j then val R i a else val R (third i j) ((a ^^ b) ^^ sign i j) := by
    rw [turn,m_val,m_val]
    split
    · rfl
    next n => exact t _ _ n a b
  have left (i j : M) (a b : Bool) :
      R.turnFirst (val R j b) (val R i a) =
      if i = j then val R i a else val R (third j i) ((b ^^ a) ^^ sign j i) := by
    rw [turnFirst,m_val,m_val]
    split
    · rfl
    next n => exact t _ _ (Ne.symm n) b a
  have both (c s u : R.S) (o : R.m s ≠ R.m u) :
      Origin.second R c s u ∧ Origin.first R c s u := by
    obtain ⟨i,a,rfl⟩ := full g t s
    obtain ⟨j,b,rfl⟩ := full g t u
    obtain ⟨k,d,rfl⟩ := full g t c
    rw [m_val,m_val] at o
    have pairs {m n : M} (a b : Bool) (ne : m ≠ n) := t m n ne a b
    unfold Origin.second Origin.first
    rw [t i j o]
    simp only [right,left]
    cases i <;> cases j <;> cases k <;> first | exact absurd rfl o |
      (simp only [third,↓reduceIte,reduceCtorEq]
       constructor <;> rw [pairs _ _ (by decide)] <;>
         cases a <;> cases b <;> cases d <;> rfl)
  exact ⟨fun c s u o => (both c s u o).1,fun c s u o => (both c s u o).2⟩

theorem probe_criterion (g : Generated R) (loss : R.KeepsSecond) :
    R.Carries ↔ Round R ∧ Probes R := by
  constructor
  · intro h
    have pow := fourth g (table h loss)
    have ne : R.m R.X ≠ R.m R.Y := by rw [R.mX,R.mY]; decide
    exact ⟨fun _ _ o => round h loss o,pow _ _ ne,pow _ _ ne.symm,
      pow _ _ (changes ne).symm,pow _ _ (changes ne.symm).symm⟩
  · rintro ⟨r,p⟩
    exact (transport g (close r p)).1

theorem four_iff (g : Generated R) (r : Round R) :
    Probes R ↔ R.Carries ∧ R.CarriesFirst := by
  have l : R.KeepsSecond := fun s t u i j => (recover r s t u i j).1
  exact ⟨fun p => transport g (close r p),fun h => ((probe_criterion g l).mp h.1).2⟩

theorem table_iff (g : Generated R) (l : R.KeepsSecond) :
    R.Carries ↔ Table R :=
  ⟨fun h => table h l,fun t => (transport g t).1⟩

#print axioms normal
#print axioms full
#print axioms fourth
#print axioms transport
#print axioms probe_criterion
#print axioms four_iff
#print axioms table_iff
end BareReturn
