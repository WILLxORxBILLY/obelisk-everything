import JunctionGauge

/-! The actual two-site product on the identity grade. Its homogeneous
rows are indexed by the cyclic intersection of the outside graphs.
The half turn is simultaneous translation by the central quaternion sign. -/
namespace Junction
open ObeliskV6.Bridges.QuaternionFourClass
open ObeliskV6.Bridges.QuaternionBoundaries (emb)
open ObeliskV6.Bridges.CosetLoops (Full overlap axis power)
open MixedSites (site)
set_option maxHeartbeats 12000000
set_option maxRecDepth 10000
abbrev K4 := Fin 4
def turn (a : K4) := a+1
def halfTurn (a : K4) := a+2

def outside (i k : Idx) (a : K4) := emb i (power (axis i k) a)
def inside (i j k : Idx) (a : K4) :=
  let x := outside i k a
  if site j x = 0 then x else gmul x tt

theorem orbitSites : ∀ i j k : Idx, i ≠ j → j ≠ k → i ≠ k → ∀ a : K4,
    site i (outside i k a) = 0 ∧ site k (outside i k a) = 0 ∧
    site j (inside i j k a) = 0 ∧
    site j (step (outside i k a) (inside i j k a)) = Fin.ofNat 2 a.val ∧
    outside i k (halfTurn a) = gmul 4 (outside i k a) ∧
    inside i j k (halfTurn a) = gmul 4 (inside i j k a) := by decide +kernel

theorem increment : ∀ i k : Idx, i ≠ k → ∀ a b : K4,
    pq (step (outside i k a) (outside i k b)) = power (axis i k) (b-a) := by decide +kernel

private theorem pinShift : ∀ i j x y, pin i j (gmul 4 x) (gmul 4 y) = gmul 4 (pin i j x y) := by
  decide +kernel

private theorem shiftBulk (t : Fin 2) (a b c d e : G) :
    bulk t (gmul 4 a) (gmul 4 b) (gmul 4 c) (gmul 4 d) (gmul 4 e) = bulk t a b c d e := by
  unfold bulk
  split
  · rfl
  · simp only [C76,translate]

private theorem shiftLeaf (A B : Col K4) (ha : ∀ a, A (halfTurn a) = gmul 4 (A a))
    (hb : ∀ a, B (halfTurn a) = gmul 4 (B a)) (i j : Idx) (t : Fin 2) (l r : Fin 8) :
    invariant (leaf i j t l r A B) halfTurn := by
  intro a b c
  simp only [leaf,prism,expn,defect,decor,start,slot,common,ha,hb,pinShift,
    Bool.false_eq_true,ite_false,ite_true,translate,S13,shiftBulk]

def pairFace (i j k : Idx) (t : Fin 2) (l m r : Fin 8) : Face K4 :=
  let A := outside i k
  let B := inside i j k
  fuse (bulk t) A B A (leaf i j t l m A B) (leaf j k t m r B A)

variable {i j k : Idx} {t : Fin 2} {l m r : Fin 8}

theorem halfInvariant (ij : i ≠ j) (jk : j ≠ k) (ik : i ≠ k)
    (t : Fin 2) (l m r : Fin 8) : invariant (pairFace i j k t l m r) halfTurn := by
  have a := fun x => (orbitSites i j k ij jk ik x).2.2.2.2.1
  have b := fun x => (orbitSites i j k ij jk ik x).2.2.2.2.2
  intro x y z
  have u := shiftLeaf _ _ a b i j t l m x y z
  have v := shiftLeaf _ _ b a j k t m r x y z
  simp only [pairFace,fuse,u,v,a,b,S22,shiftBulk]

theorem exactOverlap (ij : i ≠ j) (jk : j ≠ k) (ik : i ≠ k)
    (u : Full (overlap i j t (m-l))) (v : Full (overlap j k t (r-m))) (a b c d : K4) :
    (df (pairFace i j k t l m r) a b c d - overlap i k t (r-l) (b-a) (c-b) (d-c)) % 8 = 0 := by
  have rows := orbitSites i j k ij jk ik
  have f : Fixed i (outside i k) := fun x y => (rows x).1.trans (rows y).1.symm
  have g : Fixed j (inside i j k) := fun x y => (rows x).2.2.1.trans (rows y).2.2.1.symm
  have h : Fixed k (outside i k) := fun x y => (rows x).2.1.trans (rows y).2.1.symm
  have w := pathOutput ij jk u v f g h a b c d
  have q := wrap l r (ObeliskV6.Bridges.CosetLoops.gen8
    (power (axis i k) (b-a)) (power (axis i k) (c-b)) (power (axis i k) (d-c)))
  simp only [pairFace,df,diagZero,decor,increment i k ik,psi,overlap,Int.mul_sub] at w ⊢
  omega
end Junction
#print axioms Junction.orbitSites
#print axioms Junction.increment
#print axioms Junction.halfInvariant
#print axioms Junction.exactOverlap
