import Support
open Continuation Continuation.Eight Endogenous Interference Support
namespace Contribution

-- u = B(actor,probe), v = B(target,probe).
theorem visible (u v : Bool) : (v != u) ≠ v ↔ u = true := by
  cases u <;> cases v <;> decide

-- Even when the population has no probe, the old target separates the charges.
theorem oldTarget {X : Type} (B : X → X → Bool) (add : X → X → X)
    (altB : ∀ x, B x x = false)
    (lin : ∀ x y z, B (add x y) z = (B x z != B y z))
    (a b : X) (h : B a b = true) : add a b ≠ b := by
  intro eq
  have t := lin a b b
  rw [eq, altB, h] at t
  contradiction

-- A bit selects the initial or updated row on any chosen set of probes.
def view {X : Type} (u v : X → Bool) (s : Bool) (i : X) :=
  if s then v i != u i else v i
theorem probeCriterion {X : Type} (u v : X → Bool) :
    Recovers (view u v) id ↔ ∃ i, u i = true := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    apply Classical.byContradiction
    intro hn
    have same : view u v true = view u v false := by
      funext i
      have hi : u i ≠ true := fun e => hn ⟨i,e⟩
      simp [view,hi]
    exact Bool.noConfusion (h true false same)
  · rintro ⟨i,hi⟩ p q e
    have t := congrFun e i
    cases p <;> cases q <;> simp_all [view]

def leaf : Graph := [2,5,10,20,40,80,160,64]
theorem silent : (Eight.proper ⟨leaf,0,1⟩ && exchange leaf 0 1 == leaf) = true := by
  native_decide

-- At a triangle joint an adjacent action uses either b→k or k→a.
-- The latter's own contact is untouched even though its triangle changes.
theorem joint (g : Table) (a b k : Nat) (ab : a ≠ b) (kb : k ≠ b)
    (ak : g a k = true) (bk : g b k = true) (ka : g k a = true) :
    change g a b b k = false ∧ change g a b k a = true := by
  simp [change,ab,kb,ak,bk,ka]

def mixed : List Edge := [(0,1),(1,2),(2,4),(4,6),(3,4),(1,3),(3,0),(7,3),
  (3,2),(2,6),(5,2),(4,5),(5,1),(1,6),(0,1),(2,0),(0,4),(6,0),(7,6),(6,3),
  (3,2),(2,4),(0,2),(2,5),(5,3),(3,7),(7,1),(1,0),(0,5),(5,4),(4,3),(3,6),
  (6,2),(2,0),(0,4),(4,1),(1,3),(3,7),(7,5),(5,0)]
def indices := List.range mixed.length
theorem closed : (ring seed.g mixed && mixed.length == 40 &&
    ((walk seed.g mixed).map Point.g).eraseDups.length == 40 &&
    vertices.all (fun i => mixed.any (fun e => e.1 == i) && mixed.any (fun e => e.2 == i)) &&
    (List.range 11).all (fun n => !returns mixed (n+1)) && returns mixed 12) = true := by
  native_decide

-- Test bare contact legality, with no triangle or closure check.
def firstFailure : Graph → List Edge → Nat
  | _, [] => 100
  | g, (a,b)::w => if bit g a b then 1 + firstFailure (exchange g a b) w else 1
def trial (i : Nat) :=
  let pre := mixed.take i
  let post := mixed.drop (i+1)
  let e := mixed.getD i (8,8)
  let g := update startState pre
  let h := exchange g e.1 e.2
  let w := post ++ pre
  (firstFailure g w, firstFailure h w.reverse)
def uncovered (i : Nat) :=
  let b := (mixed.getD i (8,8)).2
  let prev := mixed.getD ((i+39)%40) (8,8)
  let after := mixed.getD ((i+1)%40) (8,8)
  b != prev.1 && b != prev.2 && b != after.1 && b != after.2
def gaps := indices.filter uncovered
theorem necessary : (gaps == [3,6,9,13,16,21] &&
    gaps.map trial == [(6,11),(8,6),(4,6),(4,4),(14,5),(11,11)] &&
    indices.all (fun i =>
      let (l,r) := trial i
      decide (l ≤ 39 ∧ r ≤ 39) && ((l != 1 && r != 1) == uncovered i))) = true := by
  native_decide
-- T_a(x) = x + B(a,x)a. The two cross terms cancel in characteristic two.
theorem symmetry (xy ax ay : Bool) :
    ((xy != (ax && ay)) != (ay && ax)) = xy := by
  cases xy <;> cases ax <;> cases ay <;> decide

-- A complete comparison transcript for arbitrary externally proposed contacts.
def transcript : Graph → List Edge → List Graph
  | g, [] => [g]
  | g, (a,b)::w => g :: (if bit g a b then transcript (exchange g a b) w else [])
theorem future (w : List Edge) :
    transcript (exchange leaf 0 1) w = transcript leaf w := by
  rw [show exchange leaf 0 1 = leaf by native_decide]

-- Specific contact changes in the previously found 12-edge alternative.
def delta (p : Point) := vertices.filter fun i =>
  linked p p.b i != bit (exchange p.g p.a p.b) p.b i
theorem alternative : (delta (point alt) == [1,3,6,7] &&
    alt.take 4 == [(0,1),(1,2),(2,4),(6,2)]) = true := by native_decide
end Contribution
