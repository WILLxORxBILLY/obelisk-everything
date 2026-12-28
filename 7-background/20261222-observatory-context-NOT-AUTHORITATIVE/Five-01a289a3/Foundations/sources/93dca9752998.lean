import JunctionSquare

/-!
Whisker an exchange by a third junction. Work in sixteenths on lines
and eighths on faces. A fixed grade-one pair has equal outside columns.
The third factor is carried along unchanged under simultaneous translation
of its potentials. The return through the two reassociations cancels both
comparison phases exactly.
-/
namespace Junction
open ObeliskV6.Bridges.QuaternionFourClass
open ObeliskV6.Bridges.QuaternionBoundaries (emb)
open ObeliskV6.Bridges.CosetLoops (power axis Full overlap)
set_option maxHeartbeats 6000000
abbrev Obj := Face K4
abbrev Arrow := Line K4
abbrev Vertex := Col K4

def ArrowLaw (F G : Obj) (p : Arrow) :=
  ∀ a b c, (p b c - p a c + p a b - 2*(G a b c - F a b c)) % 16 = 0
def transport (a b p : Arrow) : Arrow := fun x y => p x y + 2*(b x y - a x y)

theorem along {F G F' G' : Obj} {p a b : Arrow}
    (f : MapLaw F F' a) (g : MapLaw G G' b) (m : ArrowLaw F G p) :
    ArrowLaw F' G' (transport a b p) ∧
    ∀ x y, 2*a x y + transport a b p x y = p x y + 2*b x y := by
  constructor
  · intro x y z
    have q := f x y z
    have r := g x y z
    have s := m x y z
    unfold transport
    omega
  · intro x y
    unfold transport
    omega

theorem undo {F G : Obj} {a : Arrow} (f : MapLaw F G a) :
    MapLaw G F (fun x y => -a x y) := (inverse f).1

def moved (h : G) (A : Vertex) : Vertex := fun x => gmul h (A x)
def rot (A : Vertex) : Vertex := fun x => A (turn x)
theorem rotates : ∀ i k : Idx, i ≠ k →
    rot (outside i k) = moved (emb i (axis i k)) (outside i k) := by
  intro i k e
  funext x
  revert i k x
  decide +kernel

private theorem unchanged (t : Fin 2) (h a b c d e : G) :
    bulk t (gmul h a) (gmul h b) (gmul h c) (gmul h d) (gmul h e) = bulk t a b c d e := by
  unfold bulk
  split
  · rfl
  · simp only [C76,translate]

theorem whisker (t : Fin 2) (h : G) (A D : Vertex) (P H : Obj) (p : Arrow)
    (e : Exchanges P p) :
    ArrowLaw (fuse (bulk t) A A D P H)
      (fuse (bulk t) (moved h A) (moved h A) (moved h D) (pull P turn) H) p ∧
    ArrowLaw (fuse (bulk t) D A A H P)
      (fuse (bulk t) (moved h D) (moved h A) (moved h A) H (pull P turn)) p := by
  constructor <;> intro a b c <;> have q := e.1 a b c <;>
    simp only [fuse,moved,pull,S22,unchanged] <;> omega

theorem faceRot (w : Co4) (A B : Vertex) (F G : Obj) :
    pull (fuse w A B A F G) turn =
    fuse w (rot A) (rot B) (rot A) (pull F turn) (pull G turn) := rfl

def alternateL (w : Co4) (A B D : Vertex) (F G H : Obj) :=
  fuse w A B D F (fuse w B A D G H)
def alternateR (w : Co4) (A B D : Vertex) (F G H : Obj) :=
  fuse w D B A (fuse w D A B H F) G

theorem bothSides (t : Fin 2) (h : G) (A B D : Vertex) (F G H : Obj) (p : Arrow)
    (stepA : rot A = moved h A) (e : Exchanges (fuse (bulk t) A B A F G) p) :
    let w := bulk t
    let d := moved h D
    let q := transport (alpha w A B A D) (alpha w (rot A) (rot B) (rot A) d) p
    let r := transport (fun x y => -alpha w D A B A x y)
      (fun x y => -alpha w d (rot A) (rot B) (rot A) x y) p
    ArrowLaw (alternateL w A B D F G H)
      (alternateL w (rot A) (rot B) d (pull F turn) (pull G turn) H) q ∧
    ArrowLaw (alternateR w A B D F G H)
      (alternateR w (rot A) (rot B) d (pull F turn) (pull G turn) H) r := by
  have k := whisker t h A D _ H p e
  rw [← stepA,faceRot] at k
  have a := reassociate (closedBulk t) A B A D F G H
  have b := reassociate (closedBulk t) (rot A) (rot B) (rot A) (moved h D)
    (pull F turn) (pull G turn) H
  have c := undo (reassociate (closedBulk t) D A B A H F G)
  have d := undo (reassociate (closedBulk t) (moved h D) (rot A) (rot B) (rot A)
    H (pull F turn) (pull G turn))
  exact ⟨(along a b k.1).1,(along c d k.2).1⟩

theorem returnMap {P : Obj} {p : Arrow} (e : Exchanges P p) (z : invariant P halfTurn) :
    ArrowLaw (pull P turn) P (restrictLine p turn) := by
  intro a b c
  have x := e.1 (turn a) (turn b) (turn c)
  have u : ∀ x, turn (turn x) = halfTurn x := by decide
  simp only [u,z _ _ _] at x
  exact x

theorem preserveSquare {i j k : Idx} {t : Fin 2} {l m r : Fin 8}
    (ij : i ≠ j) (jk : j ≠ k) (ik : i ≠ k)
    (u : Full (overlap i j t (m-l))) (v : Full (overlap j k t (r-m)))
    (p : Arrow) (e : Exchanges (pairFace i j k t l m r) p) (a b : Arrow) :
    (transport a b p 0 2 + transport b a (restrictLine p turn) 0 2) % 16 = 8*(t.val : Int) := by
  have q := (productExchange ij jk ik u v).2 p e
  change (p 0 2 + 2*(b 0 2-a 0 2) + (p 1 3 + 2*(a 0 2-b 0 2))) % 16 = _
  unfold readSquare at q
  omega

end Junction
#print axioms Junction.along
#print axioms Junction.undo
#print axioms Junction.rotates
#print axioms Junction.whisker
#print axioms Junction.faceRot
#print axioms Junction.bothSides
#print axioms Junction.returnMap
#print axioms Junction.preserveSquare
