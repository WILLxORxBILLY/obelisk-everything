import JunctionDescent
import Mixed

/-! The input faces of the mixed product. The chosen orbit is the full
junction of two distinct quaternion graphs. Use exactly the registered
origins, generator, overlap and primitive. The shared label in the middle
of a product is a single variable. -/
namespace Junction
open ObeliskV6.Bridges.QuaternionFourClass
open ObeliskV6.Bridges.QuaternionClass (Q mul)
open ObeliskV6.Bridges.QuaternionBoundaries (emb)
open ObeliskV6.Bridges.CosetLoops (base gen8 origins axis power intersection
  gap primitive overlap Full full_iff)
open MixedSites (site)
set_option maxHeartbeats 24000000
set_option maxRecDepth 12000

abbrev Idx := Fin 4
def bulk (t : Fin 2) : Co4 := if t = 0 then fun _ _ _ _ _ => 0 else C76
theorem closedBulk (t : Fin 2) : Closed (bulk t) := by
  unfold bulk
  split
  · intro a b c d e f
    rfl
  · exact closed76

def psi (i : Idx) (t : Fin 2) (l : Fin 8) (a b c : Q) : Int :=
  4*(t.val : Int)*base i a b c + (l.val : Int)*gen8 a b c
def decor (i : Idx) (t : Fin 2) (l : Fin 8) : Co3 := fun a b c d =>
  psi i t l (pq (step a b)) (pq (step b c)) (pq (step c d))

private theorem gen_closed : ∀ a b c d : Q,
    ((gen8 b c d : Int) - gen8 (mul a b) c d + gen8 a (mul b c) d -
      gen8 a b (mul c d) + gen8 a b c) % 8 = 0 := by decide +kernel

private theorem scale (k : Fin 8) (x : Int) (h : x%8=0) : ((k.val : Int)*x)%8=0 := by
  rw [Int.mul_emod,h]
  simp

theorem cancels (i : Idx) (t : Fin 2) (k : Fin 8) (a b c d : Q) :
    (psi i t k b c d - psi i t k (mul a b) c d + psi i t k a (mul b c) d -
      psi i t k a b (mul c d) + psi i t k a b c -
      4*(t.val : Int)*om (emb i a) (emb i b) (emb i c) (emb i d)) % 8 = 0 := by
  have h := origins i a b c d
  have g := scale k _ (gen_closed a b c d)
  simp only [Int.mul_add,Int.mul_sub] at g
  unfold psi
  have u : t = 0 ∨ t = 1 := (by decide : ∀ t : Fin 2, t = 0 ∨ t = 1) t
  rcases u with rfl|rfl <;> simp only [show (0:Fin 2).val = 0 by rfl,
    show (1:Fin 2).val = 1 by rfl,Int.natCast_zero,Int.natCast_one] <;> omega

variable {X : Type}
def Fixed (i : Idx) (A : Col X) := ∀ x y, site i (A x) = site i (A y)
theorem inGraph : ∀ i a b, site i a = site i b → step a b = emb i (pq (step a b)) := by
  decide +kernel

theorem valid {A : Col X} {i : Idx} (h : Fixed i A) (t : Fin 2) (k : Fin 8) :
    boundary A (decor i t k) (bulk t) := by
  intro a b c d e
  have z := cancels i t k (pq (step (A a) (A b))) (pq (step (A b) (A c)))
    (pq (step (A c) (A d))) (pq (step (A d) (A e)))
  simp only [← pq_hom,span,← inGraph _ _ _ (h a b),← inGraph _ _ _ (h b c),
    ← inGraph _ _ _ (h c d),← inGraph _ _ _ (h d e)] at z
  simp only [d3,decor,bulk]
  split
  · rename_i e0
    rw [e0] at z ⊢
    simpa using z
  · rename_i e1
    have e0 : t.val = 1 := by omega
    rw [e0] at z
    simpa [C76] using z

def pin (i j : Idx) (a b : G) : G :=
  if site j a = site j b then a else
    if site j (gmul a (emb i 1)) = site j b then gmul a (emb i 1) else gmul a (emb i 2)

theorem pin_sites : ∀ i j, i ≠ j → ∀ a b,
    site i (pin i j a b) = site i a ∧ site j (pin i j a b) = site j b := by
  decide +kernel

def code (g : Q) : Fin 4 :=
  if g = 0 then 0 else if g = 4 then 2 else if g.val < 4 then 1 else 3

theorem on_axis : ∀ i j : Idx, i ≠ j → ∀ x y, site i x = site i y → site j x = site j y →
    power (axis i j) (code (pq (step x y))) = pq (step x y) := by decide +kernel

private theorem solve : ∀ i j : Idx, i ≠ j → ∀ (t : Fin 2) (k : Fin 8),
    k.val%4=2*t.val → ∀ a b c, gap (overlap i j t k) a b c % 8 = 0 := by decide +kernel

theorem wrap (a b : Fin 8) (v : Nat) :
    (((b-a).val : Int)*v - ((b.val : Int)*v - (a.val : Int)*v)) % 8 = 0 := by
  have e : ((b-a).val : Int) = b.val - (a.val : Int) ∨
      ((b-a).val : Int) = b.val - (a.val : Int) + 8 :=
    (by decide : ∀ a b : Fin 8, ((b-a).val : Int) = b.val - (a.val : Int) ∨
      ((b-a).val : Int) = b.val - (a.val : Int) + 8) a b
  rcases e with e|e <;> rw [e] <;> simp only [Int.add_mul,Int.sub_mul] <;> omega

theorem primitiveLaw {i j : Idx} (ne : i ≠ j) (t : Fin 2) (l r : Fin 8)
    (ok : Full (overlap i j t (r-l))) (a b c : Fin 4) :
    let f := primitive (overlap i j t (r-l))
    let p := power (axis i j)
    (f b c - f (a+b) c + f a (b+c) - f a b -
     psi j t r (p a) (p b) (p c) + psi i t l (p a) (p b) (p c)) % 8 = 0 := by
  have h := solve i j ne t _ ((full_iff _ _ ne _ _).mp ok) a b c
  have g := wrap l r (gen8 (power (axis i j) a) (power (axis i j) b) (power (axis i j) c))
  simp only [gap,overlap,psi,Int.mul_sub] at *
  omega
end Junction
#print axioms Junction.closedBulk
#print axioms Junction.cancels
#print axioms Junction.inGraph
#print axioms Junction.valid
#print axioms Junction.pin_sites
#print axioms Junction.on_axis
#print axioms Junction.wrap
#print axioms Junction.primitiveLaw
