import JunctionLines

/-!
Two routes with common source and target. The comparison is an invertible
cell between the composite lines. The concrete rows below also test removal
of the comparison while all junctions stay admissible.
-/
namespace Junction
open ObeliskV6.Bridges.QuaternionFourClass
open ObeliskV6.Bridges.CosetLoops (Full overlap full_iff)
set_option maxHeartbeats 7000000
variable {X : Type} {w : Co4} {A B C D E : Col X} {F H K L : Face X}
  {p : Line X}

theorem before (w : Co4) (A B C : Col X) (F : Face X) (h : MapLaw H K p) :
    MapLaw (fuse w A B C F H) (fuse w A B C F K) p := by
  intro a b c
  have e := h a b c
  unfold fuse
  omega

theorem after (w : Co4) (A B C : Col X) (F : Face X) (h : MapLaw H K p) :
    MapLaw (fuse w A B C H F) (fuse w A B C K F) p := by
  intro a b c
  have e := h a b c
  unfold fuse
  omega

def leftTree (w : Co4) (A B C D E : Col X) (F H K L : Face X) :=
  fuse w A D E (fuse w A C D (fuse w A B C F H) K) L
def rightTree (w : Co4) (A B C D E : Col X) (F H K L : Face X) :=
  fuse w A B E F (fuse w B C E H (fuse w C D E K L))

def Diagram (w : Co4) (A B C D E : Col X) (F H K L : Face X) :=
  let P := leftTree w A B C D E F H K L
  let Q := rightTree w A B C D E F H K L
  let u := short w A B C D E
  let v := long w A B C D E
  let m := piCell w A B C D E
  MapLaw P Q u ∧ MapLaw P Q v ∧ CellLaw u v m ∧ CellLaw v u (fun x => -m x)

theorem pentagon (hw : Closed w) (A B C D E : Col X) (F H K L : Face X) :
    Diagram w A B C D E F H K L := by
  have a := reassociate hw A B C D F H K
  have b := reassociate hw A B D E F (fuse w B C D H K) L
  have c := reassociate hw B C D E H K L
  have x := reassociate hw A C D E (fuse w A B C F H) K L
  have y := reassociate hw A B C E F H (fuse w C D E K L)
  have m := pentagonator hw A B C D E
  exact ⟨compose x y,compose (compose (after w A D E L a) b) (before w A B E F c),
    m,(invertCell m).1⟩

theorem loop {i j k n : Idx} {t : Fin 2} {a b c d : Fin 8}
    (ij : i ≠ j) (jk : j ≠ k) (kn : k ≠ n) (in' : i ≠ n)
    (x : Full (overlap i j t (b-a))) (y : Full (overlap j k t (c-b)))
    (z : Full (overlap k n t (d-c))) (ha : Fixed i A) (hb : Fixed j B)
    (hc : Fixed k C) (hd : Fixed n D) (he : Fixed i E) :
    let f := leaf i j t a b A B
    let h := leaf j k t b c B C
    let u := leaf k n t c d C D
    let v := leaf n i t d a D E
    let validAA := ModuleLaw (bulk t) A E (decor i t a) (decor i t a)
    validAA (leftTree (bulk t) A B C D E f h u v) ∧
    validAA (rightTree (bulk t) A B C D E f h u v) ∧
    Diagram (bulk t) A B C D E f h u v := by
  have f := fullJunction ij x ha hb
  have h := fullJunction jk y hb hc
  have u := fullJunction kn z hc hd
  have q := MixedSites.fourth_edge i j k n ij jk kn in' t a b c d x y z
  have r := (full_iff i n in' t _).mp q
  have rev : Full (overlap n i t (a-d)) :=
    (full_iff n i in'.symm t _).mpr ((by decide : ∀ (a d : Fin 8) (t : Fin 2),
      (d-a).val % 4 = 2*t.val → (a-d).val % 4 = 2*t.val) a d t r)
  have v := fullJunction in'.symm rev hd he
  have w := closedBulk t
  exact ⟨balanced w (balanced w (balanced w f h) u) v,
    balanced w f (balanced w h (balanced w u v)),pentagon w _ _ _ _ _ _ _ _ _⟩

/-- Two lifts of the same two rows. Only the internal columns differ. -/
def col (g : G) : Col Bool := fun a => if a then g else 0
def lastCol : Col Bool := fun a => if a then 11 else 8

theorem witness :
    Fixed 0 (col 3) ∧ Fixed 1 (col 2) ∧ Fixed 2 (col 5) ∧ Fixed 3 (col 3) ∧
    Fixed 0 lastCol ∧ Fixed 1 (col 11) ∧ Fixed 2 (col 11) ∧
    (∀ x, MixedSites.site 1 (col 2 x) = MixedSites.site 1 (col 11 x) ∧
      MixedSites.site 2 (col 5 x) = MixedSites.site 2 (col 11 x)) ∧
    (long C76 (col 3) (col 2) (col 5) (col 3) lastCol false true -
     short C76 (col 3) (col 2) (col 5) (col 3) lastCol false true) % 8 = 4 ∧
    piCell C76 (col 3) (col 2) (col 5) (col 3) lastCol true = 4 ∧
    piCell C76 (col 3) (col 11) (col 11) (col 3) lastCol true = 0 ∧
    piCell (bulk 0) (col 3) (col 2) (col 5) (col 3) lastCol true = 0 := by
  unfold Fixed
  decide +kernel

theorem deletionFails :
    ¬ CellLaw (short C76 (col 3) (col 2) (col 5) (col 3) lastCol)
      (long C76 (col 3) (col 2) (col 5) (col 3) lastCol) (fun _ => 0) := by
  intro h
  exact (by decide +kernel : ¬ ((0 : Int) - 0 -
    long C76 (col 3) (col 2) (col 5) (col 3) lastCol false true +
    short C76 (col 3) (col 2) (col 5) (col 3) lastCol false true) % 8 = 0) (h false true)

theorem actual (t : Fin 2) :
    let b : Fin 8 := if t = 0 then 0 else 2
    let F := leaf 0 1 t 0 b (col 3) (col 2)
    let H := leaf 1 2 t b 0 (col 2) (col 5)
    let K := leaf 2 3 t 0 b (col 5) (col 3)
    let L := leaf 3 0 t b 0 (col 3) lastCol
    Diagram (bulk t) (col 3) (col 2) (col 5) (col 3) lastCol F H K L := by
  obtain ⟨ha,hb,hc,hd,he,_⟩ := witness
  have u : ∀ t : Fin 2, ((if t = 0 then 0 else 2 : Fin 8)-0).val%4=2*t.val ∧
    (0-(if t = 0 then 0 else 2 : Fin 8)).val%4=2*t.val := by decide
  let b : Fin 8 := if t = 0 then 0 else 2
  have x := (full_iff 0 1 (by decide) t (b-0)).mpr (u t).1
  have y := (full_iff 1 2 (by decide) t (0-b)).mpr (u t).2
  have z := (full_iff 2 3 (by decide) t (b-0)).mpr (u t).1
  exact (loop (a:=0) (b:=b) (c:=0) (d:=b) (by decide) (by decide) (by decide)
    (by decide) x y z ha hb hc hd he).2.2

end Junction
#print axioms Junction.before
#print axioms Junction.after
#print axioms Junction.pentagon
#print axioms Junction.loop
#print axioms Junction.witness
#print axioms Junction.deletionFails
#print axioms Junction.actual
