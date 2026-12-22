import Incidence
import Selector
import ObeliskV6.Bridges.SignedWords

/-!
# Combinatorial adapter to the existing signed words

An edge has two orderings. Each ordering has two marks. Once we call one
endpoint the winner, the first bit says whether the loser is first, the
second whether the loser is marked. No scalar operation occurs in this action.
-/
namespace AxiomBackend.Flags
open ObeliskV6.Forms.HarmonicQuadruple (Word wX wZ wXZ)
open ObeliskChoice (Law Before Flag Valid X Z N)
variable {B : Type} (m : B → B → B)

theorem law_iff : Law m ↔ Selector.Laws m := by
  constructor
  · intro h
    refine ⟨fun x y => (ObeliskChoice.pair m h x y).imp And.left And.left,
      ObeliskChoice.symm m h, ?_⟩
    have hs : Selector.Selects m := fun x y =>
      (ObeliskChoice.pair m h x y).imp And.left And.left
    have hc := ObeliskChoice.symm m h
    apply (Selector.trans_iff m hs hc).mp
    simp only [Selector.observed_iff m hs hc]
    exact fun _ _ _ => ObeliskChoice.trans m h
  · intro h
    have o := Selector.recovered_order m h
    exact (ObeliskChoice.iff_chain m).mpr
      ⟨o.le_refl, o.le_total, o.le_antisymm, o.le_trans, h.2.1⟩

/-- The alignment of the front-end and back-end cell tests is definitional
    up to rearranging the lower test. -/
theorem comparison (lo hi x y : B) :
    ObeliskChoice.Cell m lo hi x y ↔
    Selector.le m lo x ∧ lo ≠ x ∧ Selector.le m x y ∧ Selector.le m y hi := by
  unfold ObeliskChoice.Cell Before Selector.le
  grind

abbrev Edge := Bool × Bool
def flip (p : Edge) : Edge := (p.1, !p.2)
def act (w : Word) (p : Edge) : Edge :=
  (xor w.i p.1, xor w.s (xor p.2 (w.j && !p.1)))

/-- Here the word product is exactly the one locked in the project. -/
theorem product (u v : Word) (p : Edge) :
    act (u.mul v) p = act u (act v p) := by
  obtain ⟨_|_, _|_, _|_⟩ := u <;> obtain ⟨_|_, _|_, _|_⟩ := v <;>
    obtain ⟨_|_, _|_⟩ := p <;> rfl

theorem centre (p : Edge) : act (wXZ.mul wXZ) p = flip p ∧ flip p ≠ p := by
  obtain ⟨_|_, _|_⟩ := p <;> decide

def recover (a b : Edge) : Word := ⟨b.2, a.1, xor a.2 b.2⟩

theorem decoded (w : Word) :
    recover (act w (false,false)) (act w (true,false)) = w := by
  obtain ⟨_|_, _|_, _|_⟩ := w <;> rfl

theorem faithful {u v : Word} (h : ∀ p, act u p = act v p) : u = v :=
  (decoded u).symm.trans (by rw [h, h, decoded])

/-- Preserve the distinction between flags and commute with changing a mark. -/
def Admissible (f : Edge → Edge) :=
  (∀ p q, f p = f q → p = q) ∧ (∀ p, f (flip p) = flip (f p))

theorem acts (w : Word) : Admissible (act w) := by
  constructor
  · intro p q e
    have h := congrArg (act w.inv) e
    rw [← product, ← product,
        (ObeliskV6.Forms.HarmonicQuadruple.word_group.2.2 w).2] at h
    have idw : ∀ t, act Word.one t = t := by
      rintro ⟨_|_, _|_⟩ <;> rfl
    rwa [idw, idw] at h
  · rintro ⟨_|_, _|_⟩ <;> obtain ⟨_|_, _|_, _|_⟩ := w <;> rfl

/-- All and only the eight words. Observing two flags suffices to identify one. -/
theorem all_eight (f : Edge → Edge) :
    Admissible f ↔ ∃ w : Word, (∀ p, f p = act w p) ∧
      ∀ v, (∀ p, f p = act v p) → v = w := by
  constructor
  · rintro ⟨i,n⟩
    let a := f (false,false)
    let b := f (true,false)
    have ne : a ≠ b := fun h => absurd (i _ _ h) (by decide)
    have ne' : flip a ≠ b := by
      unfold a b
      rw [← n]
      exact fun h => absurd (i _ _ h) (by decide)
    have base : ∀ e, f (e,false) = act (recover a b) (e,false) := by
      have key : ∀ c d : Edge, c ≠ d → flip c ≠ d →
          c = act (recover c d) (false,false) ∧ d = act (recover c d) (true,false) := by
        rintro ⟨_|_, _|_⟩ ⟨_|_, _|_⟩ <;> decide
      rintro (_|_)
      · exact (key a b ne ne').1
      · exact (key a b ne ne').2
    have e : ∀ p, f p = act (recover a b) p := by
      rintro ⟨u,_|_⟩
      · exact base u
      · exact (n (u,false)).trans ((congrArg flip (base u)).trans
          ((acts (recover a b)).2 (u,false)).symm)
    exact ⟨recover a b, e, fun _ t => faithful fun p => (t p).symm.trans (e p)⟩
  · rintro ⟨w,e,_⟩
    exact ⟨fun a b h => (acts w).1 _ _ ((e a).symm.trans (h.trans (e b))),
      fun p => (e (flip p)).trans (((acts w).2 p).trans (congrArg flip (e p).symm))⟩

theorem one_flag_insufficient (p : Edge) :
    ∃ u v : Word, u ≠ v ∧ act u p = act v p := by
  obtain ⟨_|_, _|_⟩ := p
  · exact ⟨Word.one, ⟨true,false,true⟩, by decide⟩
  · exact ⟨Word.one, ⟨true,false,true⟩, by decide⟩
  · exact ⟨Word.one, wZ, by decide⟩
  · exact ⟨Word.one, wZ, by decide⟩

def put (x y : B) (p : Edge) : Flag B :=
  (if p.1 then y else x, if p.1 then x else y, if p.2 then y else x)

/-- Only a single winning edge enters here. No law on triples is used. -/
theorem generators (x y : B) (ne : x ≠ y) (a : m x y = x) (b : m y x = x) (p : Edge) :
    Valid (put x y p) ∧ X (put x y p) = put x y (act wX p) ∧
    Z m (put x y p) = put x y (act wZ p) ∧ N (put x y p) = put x y (flip p) := by
  obtain ⟨_|_, _|_⟩ := p <;>
    simp [Valid, X, Z, N, put, act, flip, wX, wZ, ne, Ne.symm ne, a, b]

theorem distinct (x y : B) (ne : x ≠ y) (p q : Edge) :
    put x y p = put x y q ↔ p = q := by
  obtain ⟨_|_, _|_⟩ := p <;> obtain ⟨_|_, _|_⟩ := q <;>
    simp [put, ne, Ne.symm ne]

/-- The four flags exhaust exactly the valid flags on this edge. -/
theorem onto (x y : B) (p : Flag B) (v : Valid p)
    (edge : (p.1 = x ∧ p.2.1 = y) ∨ (p.1 = y ∧ p.2.1 = x)) :
    ∃ e : Edge, put x y e = p := by
  obtain ⟨u,w,t⟩ := p
  simp only [Valid] at v
  simp only at edge
  rcases edge with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> rcases v.2 with rfl | rfl <;>
    first | exact ⟨(false,false), rfl⟩ | exact ⟨(false,true), rfl⟩
          | exact ⟨(true,false),rfl⟩ | exact ⟨(true,true),rfl⟩

/- The cocycle sign in C25 toggles the mark. -/
open ObeliskV6.Bridges.SignedWords in
theorem cocycle (a b : ObeliskV6.Cocycles.Z2xZ2.G) (p : Edge) :
    act (W a) (act (W b) p) =
    (if toBool (omega a b) then flip else id)
      (act (W (ObeliskV6.Cocycles.Z2xZ2.add a b)) p) := by
  rw [← product, lift_mul]
  generalize toBool (omega a b) = k
  generalize ObeliskV6.Cocycles.Z2xZ2.add a b = d
  cases k <;> obtain ⟨_|_, _|_⟩ := d <;> obtain ⟨_|_, _|_⟩ := p <;> rfl

#print axioms law_iff
#print axioms comparison
#print axioms product
#print axioms centre
#print axioms decoded
#print axioms faithful
#print axioms all_eight
#print axioms one_flag_insufficient
#print axioms generators
#print axioms distinct
#print axioms onto
#print axioms cocycle
end AxiomBackend.Flags
