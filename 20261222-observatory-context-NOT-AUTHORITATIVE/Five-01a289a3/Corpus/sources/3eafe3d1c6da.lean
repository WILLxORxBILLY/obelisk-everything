import ObeliskV6.Analysis.Games.TensorDevice
import ObeliskV6.Analysis.Games.CalibratedBound
open Obelisk.Readings.CalibratedPowers Obelisk.Readings.AnchorExchange
open Matrix ObeliskV6.Analysis.DetectorTransfer
open ObeliskV6.Analysis.DetectorTransfer.Devices
namespace Poly
noncomputable section
set_option maxHeartbeats 4000000
set_option maxRecDepth 16000
variable {k n : ℕ}

-- A positive/negative triple on reflections. The two orders enforce commutation.
def Row3 (A B C : Op n) (p : Bool := false) :=
  A * B = signed p C ∧ B * A = signed p C

def Grid (A B C D : Op n) :=
  ∃ E F G H J : Op n, Row3 A B E ∧ Row3 C D F ∧ Row3 G H J ∧
    Row3 A C G ∧ Row3 B D H ∧ Row3 E F J true

theorem forced {A B C D : Op n} (aa : A*A = 1) (dd : D*D = 1)
    (g : Grid A B C D) : C*B = -(B*C) := by
  obtain ⟨E,F,G,H,J,ab,cd,gh,ac,bd,ef⟩ := g
  have h : A*B*(C*D) = -(A*C*(B*D)) := by
    rw [ab.1,cd.1,ac.1,bd.1]
    exact ef.1.trans (congrArg Neg.neg gh.1.symm)
  have t := congrArg (fun X => A*X*D) h
  simp only [Matrix.mul_neg,Matrix.neg_mul,← Matrix.mul_assoc,aa,Matrix.one_mul] at t
  rw [Matrix.mul_assoc _ D D,dd,Matrix.mul_one,Matrix.mul_assoc _ D D,dd,Matrix.mul_one] at t
  exact (neg_eq_iff_eq_neg.mpr t).symm

theorem grid {A B C D : Op n} (ab : A*B=B*A) (cd : C*D=D*C)
    (ac : A*C=C*A) (bd : B*D=D*B) (ad : A*D= -(D*A)) (cb : C*B= -(B*C)) :
    Grid A B C D := by
  have h : A*C*(B*D) = -(A*B*(C*D)) := by
    rw [Matrix.mul_assoc,← Matrix.mul_assoc C,cb,Matrix.neg_mul,Matrix.mul_neg,
        Matrix.mul_assoc B,Matrix.mul_assoc]
  have t : B*D*(A*C) = -(A*B*(C*D)) := by
    rw [Matrix.mul_assoc,← Matrix.mul_assoc D,show D*A = -(A*D) by rw [ad,neg_neg],
        Matrix.neg_mul,Matrix.mul_neg,Matrix.mul_assoc A,← cd,← Matrix.mul_assoc,← ab]
  have u : C*D*(A*B) = -(A*C*(B*D)) := by
    rw [Matrix.mul_assoc,← Matrix.mul_assoc D,show D*A = -(A*D) by rw [ad,neg_neg],
        Matrix.neg_mul,Matrix.mul_neg,Matrix.mul_assoc A,← bd,← Matrix.mul_assoc,← ac]
  exact ⟨A*B,C*D,A*C,B*D,A*C*(B*D),⟨rfl,ab.symm⟩,⟨rfl,cd.symm⟩,⟨rfl,t.trans h.symm⟩,
    ⟨rfl,ac.symm⟩,⟨rfl,bd.symm⟩,⟨by change _ = -_; rw [h,neg_neg],u⟩⟩

abbrev Box := Digit × Digit × Digit × Digit
def boxes : List Box := [
  (1, 4, 16, 2),
  (1, 4, 17, 8),
  (1, 4, 17, 32),
  (1, 5, 17, 128),
  (1, 4, 17, 256),
  (2, 4, 18, 8),
  (2, 6, 18, 128),
  (2, 4, 18, 512),
  (2, 4, 18, 362),
  (2, 6, 16, 134),
  (4, 1, 2, 16),
  (4, 3, 5, 128),
  (4, 1, 6, 134),
  (8, 3, 17, 16),
  (8, 4, 17, 256),
  (8, 7, 32, 134),
  (16, 2, 12, 32),
  (16, 3, 13, 128),
  (16, 2, 17, 256),
  (16, 1, 12, 512),
  (16, 1, 12, 362),
  (32, 4, 19, 512),
  (64, 1, 8, 512),
  (128, 6, 131, 256),
  (256, 4, 19, 362),
  (256, 6, 129, 134),
  (512, 1, 8, 362),
  (512, 1, 12, 134)]
def pairs : List (Digit × Digit) := [
  (1, 4),
  (1, 16),
  (1, 64),
  (1, 512),
  (1, 362),
  (1, 134),
  (2, 4),
  (2, 16),
  (2, 32),
  (2, 64),
  (2, 256),
  (4, 8),
  (4, 32),
  (4, 64),
  (4, 256),
  (4, 512),
  (4, 362),
  (8, 32),
  (8, 64),
  (8, 128),
  (8, 512),
  (8, 362),
  (16, 64),
  (16, 134),
  (32, 64),
  (32, 128),
  (32, 256),
  (32, 362),
  (32, 134),
  (64, 128),
  (64, 256),
  (64, 362),
  (64, 134),
  (128, 512),
  (128, 362),
  (128, 134),
  (256, 512),
  (362, 134)]
abbrev Lab (k : ℕ) := Fin k × Digit
structure Core (a : Lab k → Op n) : Prop where
  zero : ∀ i, a (i,0) = 1
  inv : ∀ x, a x * a x = 1
  rows : ∀ i x y z, (x,y,z) ∈ seed → Row3 (a (i,x)) (a (i,y)) (a (i,z))
  cross : ∀ i j, i ≠ j → ∀ x y, a (i,x)*a (j,y) = a (j,y)*a (i,x)
  anti : ∀ i, a (i,16)*a (i,4) = -(a (i,4)*a (i,16))

structure Sol (a : Lab k → Op n) : Prop where
  zero : ∀ i, a (i,0) = 1
  herm : ∀ x, (a x)ᴴ = a x
  inv : ∀ x, a x * a x = 1
  rows : ∀ i x y z, (x,y,z) ∈ seed → Row3 (a (i,x)) (a (i,y)) (a (i,z))
  cross : ∀ i j, i ≠ j → ∀ x y, a (i,x)*a (j,y) = a (j,y)*a (i,x)
  triples : ∀ i x y, (x,y) ∈ pairs → ∃ E, Row3 (a (i,x)) (a (i,y)) E
  squares : ∀ i x y z w, (x,y,z,w) ∈ boxes → Grid (a (i,x)) (a (i,y)) (a (i,z)) (a (i,w))

theorem Sol.core {a : Lab k → Op n} (s : Sol a) : Core a :=
  ⟨s.zero,s.inv,s.rows,s.cross,fun i => forced (s.inv (i,1)) (s.inv (i,2))
    (s.squares i 1 4 16 2 (by exact List.mem_cons_self))⟩

#print axioms forced
#print axioms grid
#print axioms Sol.core
end
end Poly
