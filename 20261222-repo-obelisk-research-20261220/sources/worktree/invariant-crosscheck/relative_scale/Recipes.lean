import Obelisk
import Ratio

namespace Ratio
open Obelisk.One PortPairs PortChoice Second Blind FixedTests Classical Anonymous PortGap
noncomputable section
variable {P : Type} {H : Op P} {a b c d : P}

-- A family of finite terms. No arithmetic on P.
def walk (H : Op P) (a b c : P) : ℕ → P
  | 0 => b
  | 1 => c
  | n+2 => s H a (walk H a b c (n+1)) (walk H a b c n)

def part (H : Op P) (a b c : P) (p q : ℕ) :=
  walk H a b (s H c (s H a b c) (walk H a b c q)) p

theorem walk_index (r : Rail H a) (i n : ℕ) :
    walk H a (r.u 0) (r.u i) n = r.u (i*n) := by
  induction n using Nat.twoStepInduction with
  | zero => rw [walk,Nat.mul_zero]
  | one => rw [walk,Nat.mul_one]
  | more n hn hs =>
    rw [walk,hs,hn]
    simp only [Nat.mul_succ]
    exact r.step _ _

theorem part_index (r : Rail H a) (i p q : ℕ) (pi : 0 < i) (pq : 0 < q) :
    part H a (r.u 0) (r.u (i*q)) p q = r.u (i*p) := by
  have T := r.mul 0 (i*q*q) i (i*q) (by positivity) pi (by positivity) (by ac_rfl)
  simp only [Nat.zero_add] at T
  rw [part,walk_index,T,walk_index]

theorem carry_walk {g : P → P}
    (f : ∀ x y z, g (s H x y z) = s H (g x) (g y) (g z)) (n : ℕ) :
    g (walk H a b c n) = walk H (g a) (g b) (g c) n := by
  induction n using Nat.twoStepInduction with
  | zero => rfl
  | one => rfl
  | more n hn hs => rw [walk,walk H (g a),f,hn,hs]

theorem carry_part {g : P → P}
    (f : ∀ x y z, g (s H x y z) = s H (g x) (g y) (g z)) (p q : ℕ) :
    g (part H a b c p q) = part H (g a) (g b) (g c) p q := by
  rw [part,carry_walk f,f,f,carry_walk f]
  rfl

variable (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
include h ab ac bc

theorem source (q : ℕ) (pq : 0 < q) :
    ∃ r : Rail H a, r.u 0 = b ∧ r.u q = c := by
  obtain ⟨u,inj,e0,ec,out,step,mul⟩ := grid h ab ac bc q pq
  exact ⟨⟨u,inj,out,step,mul⟩,e0,ec⟩

theorem fractions {p q i j : ℕ} (pq : 0 < q) (pj : 0 < j) :
    part H a b c p q = part H a b c i j ↔ p*j = i*q := by
  obtain ⟨r,e0,ec⟩ := source h ab ac bc (j*q) (by positivity)
  rw [← e0,← ec,part_index r j p q pj pq, Nat.mul_comm j q,part_index r q i j pq pj,
      r.inj.eq_iff,Nat.mul_comm j p,Nat.mul_comm q i]

theorem unit_part {q : ℕ} (pq : 0 < q) : part H a b c q q = c := by
  obtain ⟨r,e0,ec⟩ := source h ab ac bc (1*q) (by positivity)
  rw [← e0,← ec,part_index r 1 q q (by decide) pq]

theorem multiply {p q i j : ℕ} (pp : 0 < p) (pq : 0 < q) (pj : 0 < j) :
    part H a b (part H a b c p q) i j = part H a b c (p*i) (q*j) := by
  obtain ⟨r,e0,ec⟩ := source h ab ac bc (j*q) (by positivity)
  rw [← e0,← ec,part_index r j p q pj pq, Nat.mul_comm j p,part_index r p i j pp pj,
      Nat.mul_comm j q]
  simpa only [Nat.one_mul] using
    (part_index r 1 (p*i) (q*j) (by decide) (by positivity)).symm

theorem independent (ad : a ≠ d) (bd : b ≠ d) {p q i j : ℕ} (pq : 0 < q) (pj : 0 < j) :
    part H a b c p q = part H a b c i j ↔ part H a b d p q = part H a b d i j :=
  (fractions h ab ac bc pq pj).trans (fractions h ab ad bd pq pj).symm

def corresponding (H : Op P) (a b c d u v : P) :=
  ∃ p q : ℕ, 0 < q ∧ part H a b c p q = u ∧ part H a b d p q = v

theorem unique_match (ad : a ≠ d) (bd : b ≠ d) {p q : ℕ} (pq : 0 < q) :
    ∃! v, corresponding H a b c d (part H a b c p q) v := by
  refine ⟨part H a b d p q,⟨p,q,pq,rfl,rfl⟩,?_⟩
  rintro _ ⟨i,j,pj,eq,rfl⟩
  exact (independent h ab ac bc ad bd pj pq).mp eq

theorem overlap (ad : a ≠ d) (bd : b ≠ d) {p q i j : ℕ}
    (pp : 0 < p) (pq : 0 < q) (pi : 0 < i) (pj : 0 < j) :
    part H a b c p q = part H a b d i j ↔ d = part H a b c (p*j) (q*i) := by
  constructor
  · intro eq
    rw [← multiply h ab ac bc pp pq pi,eq,multiply h ab ad bd pi pj pi,Nat.mul_comm j i]
    exact (unit_part h ab ad bd (by positivity)).symm
  intro eq
  rw [eq,multiply h ab ac bc (by positivity) (by positivity) pj]
  exact (fractions h ab ac bc pq (by positivity)).mpr (by ac_rfl)
end
end Ratio
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms Ratio.walk_index
#print axioms Ratio.part_index
#print axioms Ratio.carry_walk
#print axioms Ratio.carry_part
#print axioms Ratio.source
#print axioms Ratio.fractions
#print axioms Ratio.unit_part
#print axioms Ratio.multiply
#print axioms Ratio.independent
#print axioms Ratio.unique_match
#print axioms Ratio.overlap
