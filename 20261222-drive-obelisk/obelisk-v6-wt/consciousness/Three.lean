import Obelisk.Recovery

/-!
For three ports in the binary model the internal comparison matrix is
alternating. Its off-diagonal entries are stored in order 23, 31, 12.
All truth tables below are finite kernel reductions.
-/
set_option autoImplicit false
namespace Three
abbrev Bits := Bool × Bool × Bool
def O : Bits := (false,false,false)
def A : Bits := (true,false,false)
def B : Bits := (false,true,false)
def C : Bits := (false,false,true)
def plus (u v : Bits) : Bits := (xor u.1 v.1, xor u.2.1 v.2.1, xor u.2.2 v.2.2)
def dot (u v : Bits) : Bool :=
  xor (xor (u.1 && v.1) (u.2.1 && v.2.1)) (u.2.2 && v.2.2)
def cross (g q : Bits) : Bits :=
  (xor (g.2.1 && q.2.2) (g.2.2 && q.2.1),
   xor (g.2.2 && q.1) (g.1 && q.2.2),
   xor (g.1 && q.2.1) (g.2.1 && q.1))

/-- These are exactly the responses to the eight internal combinations.
The formula g dot r is a derived criterion, not the definition. -/
def generated (g r : Bits) : Bool :=
  [O,A,B,C,plus A B,plus A C,plus B C,plus A (plus B C)].any
    (fun q => decide (cross g q = r))

theorem complete (g r : Bits) : generated g r = true ↔ ∃ q, cross g q = r := by
  rw [generated,List.any_eq_true]
  simp only [decide_eq_true_eq]
  constructor
  · rintro ⟨q,_,e⟩
    exact ⟨q,e⟩
  · rintro ⟨⟨i,j,k⟩,e⟩
    refine ⟨(i,j,k),?_,e⟩
    cases i <;> cases j <;> cases k <;> decide

theorem classification : ∀ a b c d e f : Bool,
    (a,b,c) ≠ O → (generated (a,b,c) (d,e,f) = true ↔
      dot (a,b,c) (d,e,f) = false) := by decide +kernel

theorem radical : ∀ a b c d e f : Bool, (a,b,c) ≠ O →
    (cross (a,b,c) (d,e,f) = O ↔ (d,e,f) = O ∨ (d,e,f) = (a,b,c)) := by
  decide +kernel

def turn (g r q : Bits) : Bits := if dot q r then plus r (cross g q) else r
def run (g : Bits) (w : List Bits) (r : Bits) := w.foldl (turn g) r
def program := [A,B,A,plus A B,C,B,plus B C,plus A B,A,plus A B,
                plus A (plus B C),B,plus A C]

theorem length : program.length = 13 := rfl

theorem movement : ∀ a b c d e f : Bool, (a,b,c) ≠ O →
    (run (a,b,c) program (d,e,f) = (d,e,f) ↔ generated (a,b,c) (d,e,f) = true) := by
  decide +kernel

theorem repeated : ∀ a b c d e f : Bool,
    run (a,b,c) program (run (a,b,c) program (d,e,f)) = (d,e,f) := by
  decide +kernel

theorem twins :
    let g := (true,true,true)
    let h := (false,true,true)
    generated g A = false ∧ generated h A = true ∧
    run g program A = C ∧ run h program A = A := by decide +kernel

theorem no_raw_decoder :
    ¬ ∃ d : Bits → Bool, ∀ g r, g ≠ O → d r = generated g r := by
  rintro ⟨d,h⟩
  have e := (h (true,true,true) A (by decide)).symm.trans (h (false,true,true) A (by decide))
  exact (by decide : generated (true,true,true) A ≠ generated (false,true,true) A) e

/-- A summary of the internal table prepared before the question must
distinguish all seven nonzero masks if it is the only table information. -/
theorem summary {M : Type} (encode : Bits → M) (decode : M → Bits → Bool)
    (works : ∀ g r, g ≠ O → decode (encode g) r = generated g r)
    (g h : Bits) (hg : g ≠ O) (hh : h ≠ O) (e : encode g = encode h) : g = h := by
  have same (r : Bits) : dot g r = dot h r := by
    have c : generated g r = generated h r := by
      rw [← works _ _ hg, ← works _ _ hh,e]
    obtain ⟨a,b,c'⟩ := g
    obtain ⟨i,j,k⟩ := h
    obtain ⟨d,f,l⟩ := r
    have z := (classification a b c' d f l hg).symm.trans
      ((iff_of_eq (congrArg (fun t => t = true) c)).trans (classification i j k d f l hh))
    revert z
    cases dot (a,b,c') (d,f,l) <;> cases dot (i,j,k) (d,f,l) <;> decide
  exact Prod.ext (by simpa [dot,A] using same A)
    (Prod.ext (by simpa [dot,B] using same B) (by simpa [dot,C] using same C))

#print axioms complete
#print axioms classification
#print axioms radical
#print axioms length
#print axioms movement
#print axioms repeated
#print axioms twins
#print axioms no_raw_decoder
#print axioms summary
end Three

namespace Three

/-- Delta has zero middle coordinate. Its other two coordinates
jointly suffice, without knowing the comparison table. -/
def delta (g : Bits) : Bits :=
  (g.2.2,false,(!g.2.2 || g.1))

theorem displacement : ∀ a b c d e f : Bool,
    let g := (a,b,c)
    let r := (d,e,f)
    run g program r = if dot g r then plus r (delta g) else r := by
  decide +kernel

theorem conserved : ∀ a b c d e f i j k : Bool,
    dot (a,b,c) (turn (a,b,c) (d,e,f) (i,j,k)) = dot (a,b,c) (d,e,f) := by
  decide +kernel

theorem invariant (g : Bits) (w : List Bits) (r : Bits) :
    dot g (run g w r) = dot g r := by
  induction w generalizing r with
  | nil => rfl
  | cons q w ih =>
    change dot g (run g w (turn g r q)) = _
    rw [ih]
    obtain ⟨a,b,c⟩ := g
    obtain ⟨d,e,f⟩ := r
    obtain ⟨i,j,k⟩ := q
    exact conserved a b c d e f i j k

#print axioms displacement
#print axioms conserved
#print axioms invariant
end Three

namespace Three
/-- Add a blank orthogonal register. Each local axis may also
contain d, its write direction. The read coordinate is B(e,y).
The coordinate B(d,y) stays zero throughout the writing stage. -/
def writeStep (g : Bits) (s : Bits × Bool) (w : Bits × Bool) : Bits × Bool :=
  (turn g s.1 w.1, xor s.2 (w.2 && dot w.1 s.1))

def writer : List (Bits × Bool) :=
  [(A,true),(B,false),(C,true),(A,false),(B,true),(C,false),
   (plus (plus A B) C,true),(plus A C,true),(plus B C,false),(A,true)]

theorem writes : ∀ a b c d e f : Bool, (a,b,c) ≠ O →
    let g := (a,b,c)
    let r := (d,e,f)
    (writer.foldl (writeStep g) (r,false)).2 = dot g r := by decide +kernel

theorem restore : ∀ a b c d e f : Bool, (a,b,c) ≠ O →
    let g := (a,b,c)
    let r := (d,e,f)
    let written := writer.foldl (writeStep g) (r,false)
    (run g (writer.map Prod.fst).reverse written.1, written.2) = (r, dot g r) := by
  decide +kernel

#print axioms writes
#print axioms restore
end Three
