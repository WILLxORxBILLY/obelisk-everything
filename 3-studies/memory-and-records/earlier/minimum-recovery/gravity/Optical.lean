import Asymptotic
import Bridge

/-! Exact local optical algebra and the paired-record consequence.
The Jacobi equation, metric calibration and machine model are external.
The screen variables are the components of r² K in a parallel basis. -/
namespace Optical
open GravityCover GravityEarly GravityBridge Asymptotic Perp LogicOfSigns
noncomputable section

structure Screen where
  a : ℝ
  b : ℝ
  c : ℝ

/-- Second derivative of the cosine for initially orthogonal, parallel
unit separation vectors (x,y),(z,w), using the Jacobi equation. -/
def change (K : Screen) (x y z w : ℝ) :=
  -2 * (x*(K.a*z+K.b*w)+y*(K.b*z+K.c*w))

def axis (K : Screen) := change K 1 0 0 1
def diagonalPair (K : Screen) := change K 1 1 1 (-1) / 2
def trace (K : Screen) := K.a+K.c

theorem read (K : Screen) :
    axis K = -2*K.b ∧ diagonalPair K = K.c-K.a := by
  unfold axis diagonalPair change
  constructor <;> ring

theorem invisible (K L : Screen) : axis K = axis L ∧ diagonalPair K = diagonalPair L ↔
    ∃ t : ℝ, L.a = K.a+t ∧ L.b = K.b ∧ L.c = K.c+t := by
  rw [(read K).1,(read L).1,(read K).2,(read L).2]
  constructor
  · rintro ⟨u,v⟩
    exact ⟨L.a-K.a,by ring,by linarith,by linarith⟩
  · rintro ⟨t,u,v,w⟩
    constructor <;> linarith

theorem complete (K L : Screen) :
    axis K = axis L → diagonalPair K = diagonalPair L → trace K = trace L → K = L := by
  intro h j u
  obtain ⟨t,a,b,c⟩ := (invisible K L).mp ⟨h,j⟩
  unfold trace at u
  cases K
  cases L
  simp only [Screen.mk.injEq] at *
  exact ⟨by linarith, by linarith, by linarith⟩

/-- Spherical static tangential optical input. u = 2M/r. -/
def vacuum (u : ℝ) : Screen := ⟨-3*u/2,0,3*u/2⟩

theorem calibration (u : ℝ) :
    trace (vacuum u) = 0 ∧ diagonalPair (vacuum u) = 3*u ∧
    12*u^2 = (4/3)*(diagonalPair (vacuum u))^2 := by
  rw [(read _).2]
  simp only [trace,vacuum]
  exact ⟨by ring, by ring, by ring⟩

structure Record where
  q : ℕ
  size : ℕ
  C : Family (3*q) size
  pos : 0 < q
  valid : triples C

def possible (R : Record) (z : ℝ) : Prop :=
  ∃ k, attainable R.C k ∧ diagonalPair (vacuum ((k:ℝ)/(6*R.q))) = z

theorem angles (R : Record) (z : ℝ) :
    possible R z ↔ z = 2 ∨ (z = 0 ∧ ∃ S, exactCover R.C S) := by
  have hn : (R.q:ℝ) ≠ 0 := Nat.cast_ne_zero.mpr R.pos.ne'
  have hi : diagonalPair (vacuum (((4*R.q:ℕ):ℝ)/(6*R.q))) = 2 := by
    rw [(calibration _).2.1]
    push_cast
    field_simp
    ring
  have lo : diagonalPair (vacuum (((0:ℕ):ℝ)/(6*R.q))) = 0 := by
    rw [(calibration _).2.1]
    simp
  constructor
  · rintro ⟨k,h,rfl⟩
    rcases (GravityEarly.spectrum R.pos R.valid k).mp h with rfl | ⟨rfl,t⟩
    · exact .inl hi
    · exact .inr ⟨lo,t⟩
  · rintro (rfl | ⟨rfl,t⟩)
    · exact ⟨_,(GravityEarly.spectrum R.pos R.valid _).mpr (.inl rfl),hi⟩
    · exact ⟨_,(GravityEarly.spectrum R.pos R.valid _).mpr (.inr ⟨rfl,t⟩),lo⟩

theorem flat (R : Record) : possible R 0 ↔ possibleReading R.C 0 := by
  rw [angles, invariant_spectrum R.pos R.valid]
  norm_num

def bit (R : Record) : Bool := by
  classical
  exact decide (possible R 0)

theorem split (A B : Record) : bit A ≠ bit B ↔
    (possible A 0 ∧ ¬possible B 0) ∨ (possible B 0 ∧ ¬possible A 0) := by
  classical
  by_cases ha : possible A 0 <;> by_cases hb : possible B 0 <;> simp [bit,ha,hb]

theorem separation {S : Set (Question Record)} {panel : ℕ → List S} (he : Exhausts panel)
    (closed : ∀ b, Derives S b → b ∈ S) :
    bit ∉ S ↔ ∃ d ∈ annihilator S, ∀ n,
      (possible (d n).1 0 ∧ ¬possible (d n).2 0) ∨
      (possible (d n).2 0 ∧ ¬possible (d n).1 0) := by
  have mem : bit ∈ S ↔ Derives S bit :=
    ⟨fun h => ⟨.read ⟨bit,h⟩,rfl⟩,closed bit⟩
  simp only [mem, escape he bit, split]
end
end Optical
#print axioms Optical.read
#print axioms Optical.invisible
#print axioms Optical.complete
#print axioms Optical.calibration
#print axioms Optical.angles
#print axioms Optical.flat
#print axioms Optical.separation
