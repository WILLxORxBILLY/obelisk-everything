import JunctionGrid

/-!
Scalar transport on composable diagrams, in eighths modulo 8. X indexes
rows in a common pullback. Column labels are potentials. Typed diagrams
may restrict rows to any component of the vertical action groupoid.
These are rank-one cells, without a semisimple completion.
-/
namespace Junction
open ObeliskV6.Bridges.QuaternionFourClass
set_option maxHeartbeats 4000000

def inv (x : G) : G := if (pq x).val % 4 = 0 then x else x ^^^ 4
def step (x y : G) := gmul (inv x) y

theorem span : ∀ x y z, gmul (step x y) (step y z) = step x z := by decide +kernel
theorem translate : ∀ a x y, step (gmul a x) (gmul a y) = step x y := by decide +kernel

def C76 : Co4 := fun a b c d e =>
  4 * (om (step a b) (step b c) (step c d) (step d e) : Int)

theorem closed76 : Closed C76 := by
  intro a b c d e f
  have h := om_cocycle (step a b) (step b c) (step c d) (step d e) (step e f)
  simp only [span] at h
  unfold d4 C76
  try dsimp only
  omega

theorem difference : S40 C76 0 1 4 6 14 % 8 = 4 ∧
    S40 (fun _ _ _ _ _ => 0) 0 1 4 6 14 = 0 := by decide

theorem regauge (w : Co4) (hw : Closed w) (u : Co3) :
    Closed (fun a b c d e => w a b c d e + d3 u a b c d e) := by
  intro a b c d e f
  have h := hw a b c d e f
  have k := dd u a b c d e f
  unfold d4 at *
  try dsimp only
  omega

variable {X : Type}
abbrev Col (X : Type) := X → G
abbrev Face (X : Type) := X → X → X → Int
abbrev Line (X : Type) := X → X → Int
abbrev Cell (X : Type) := X → Int

def ModuleLaw (w : Co4) (A B : Col X) (l r : Co3) (F : Face X) :=
  ∀ a b c d, (F b c d - F a c d + F a b d - F a b c -
    S13 w (A a) (B a) (A b) (B b) (A c) (B c) (A d) (B d) -
    r (B a) (B b) (B c) (B d) + l (A a) (A b) (A c) (A d)) % 8 = 0

def MapLaw (F H : Face X) (p : Line X) :=
  ∀ a b c, (p b c - p a c + p a b - H a b c + F a b c) % 8 = 0

def CellLaw (p q : Line X) (v : Cell X) :=
  ∀ a b, (v b - v a - q a b + p a b) % 8 = 0

def fuse (w : Co4) (A B C : Col X) (F H : Face X) : Face X := fun a b c =>
  F a b c + H a b c - S22 w (A a) (B a) (C a) (A b) (B b) (C b) (A c) (B c) (C c)
def alpha (w : Co4) (A B C D : Col X) : Line X := fun a b =>
  S31 w (A a) (B a) (C a) (D a) (A b) (B b) (C b) (D b)
def piCell (w : Co4) (A B C D E : Col X) : Cell X := fun a =>
  S40 w (A a) (B a) (C a) (D a) (E a)

variable {w : Co4} {A B C D E : Col X} {l m r : Co3}
  {F F' H H' K K' : Face X} {p p' q q' : Line X} {u v : Cell X}

theorem balanced (hw : Closed w) (x : ModuleLaw w A B l m F)
    (y : ModuleLaw w B C m r H) : ModuleLaw w A C l r (fuse w A B C F H) := by
  intro a b c d
  have f := x a b c d
  have g := y a b c d
  have h := product w hw (A a) (B a) (C a) (A b) (B b) (C b)
    (A c) (B c) (C c) (A d) (B d) (C d)
  unfold fuse
  try dsimp only
  omega

def plus (p q : Line X) : Line X := fun a b => p a b + q a b
def addCell (u v : Cell X) : Cell X := fun a => u a + v a

theorem compose (x : MapLaw F H p) (y : MapLaw H K q) : MapLaw F K (plus p q) := by
  intro a b c
  have f := x a b c
  have g := y a b c
  unfold plus
  try dsimp only
  omega

theorem tensor (w : Co4) (A B C : Col X) (x : MapLaw F F' p) (y : MapLaw H H' q) :
    MapLaw (fuse w A B C F H) (fuse w A B C F' H') (plus p q) := by
  intro a b c
  have f := x a b c
  have g := y a b c
  unfold plus fuse
  try dsimp only
  omega

theorem horizontal (x : CellLaw p p' u) (y : CellLaw q q' v) :
    CellLaw (plus p q) (plus p' q') (addCell u v) := by
  intro a b
  have f := x a b
  have g := y a b
  unfold plus addCell
  try dsimp only
  omega

theorem vertical (x : CellLaw p q u) (y : CellLaw q q' v) :
    CellLaw p q' (addCell u v) := by
  intro a b
  have f := x a b
  have g := y a b
  unfold addCell
  try dsimp only
  omega

theorem interchange (a b c d : Cell X) :
    addCell (addCell a b) (addCell c d) = addCell (addCell a c) (addCell b d) := by
  funext x
  unfold addCell
  try dsimp only
  omega

theorem inverse (h : MapLaw F H p) :
    MapLaw H F (fun a b => -p a b) ∧ plus p (fun a b => -p a b) = (fun _ _ => 0) := by
  constructor
  · intro a b c
    have f := h a b c
    try dsimp only
    omega
  · funext a b
    unfold plus
    try dsimp only
    omega

theorem reassociate (hw : Closed w) (A B C D : Col X) (F H K : Face X) :
    MapLaw (fuse w A C D (fuse w A B C F H) K)
      (fuse w A B D F (fuse w B C D H K)) (alpha w A B C D) := by
  intro a b c
  have h := associate w hw (A a) (B a) (C a) (D a)
    (A b) (B b) (C b) (D b) (A c) (B c) (C c) (D c)
  unfold fuse alpha
  try dsimp only
  omega

theorem natural (w : Co4) (A B C D : Col X) (p q h : Line X) :
    plus (plus (plus p q) h) (alpha w A B C D) =
      plus (alpha w A B C D) (plus p (plus q h)) := by
  funext a b
  unfold plus
  try dsimp only
  omega

/-- Transport an internal line between two rows of site data through
reassociation. The constituent lines need not factor through the inputs. -/
def conjugate (a b p : Line X) : Line X := fun i j => p i j + b i j - a i j
theorem internal (a : MapLaw F F' p) (b : MapLaw H H' q)
    {s : Line X} (f : MapLaw F H s) :
    MapLaw F' H' (conjugate p q s) ∧ plus p (conjugate p q s) = plus s q := by
  constructor
  · intro i j k
    have x := a i j k
    have y := b i j k
    have z := f i j k
    unfold conjugate
    try dsimp only
    omega
  · funext i j
    unfold conjugate plus
    try dsimp only
    omega

def long (w : Co4) (A B C D E : Col X) :=
  plus (plus (alpha w A B C D) (alpha w A B D E)) (alpha w B C D E)
def short (w : Co4) (A B C D E : Col X) :=
  plus (alpha w A C D E) (alpha w A B C E)

theorem pentagonator (hw : Closed w) (A B C D E : Col X) :
    CellLaw (short w A B C D E) (long w A B C D E) (piCell w A B C D E) := by
  intro a b
  have h := modify w hw (A a) (B a) (C a) (D a) (E a)
    (A b) (B b) (C b) (D b) (E b)
  unfold short long plus alpha piCell
  try dsimp only
  omega

theorem invertCell (h : CellLaw p q u) : CellLaw q p (fun a => -u a) ∧
    addCell u (fun a => -u a) = (fun _ => 0) := by
  constructor
  · intro a b
    have f := h a b
    try dsimp only
    omega
  · funext a
    unfold addCell
    try dsimp only
    omega

theorem five (hw : Closed w) (A B C D E L : Col X) (a : X) :
    (piCell w B C D E L a + piCell w A B D E L a + piCell w A B C D L a -
     (piCell w A C D E L a + piCell w A B C E L a + piCell w A B C D E a)) % 8 = 0 := by
  have h := coherence w hw (A a) (B a) (C a) (D a) (E a) (L a)
  unfold piCell
  try dsimp only
  omega

end Junction
#print axioms Junction.span
#print axioms Junction.translate
#print axioms Junction.closed76
#print axioms Junction.difference
#print axioms Junction.regauge
#print axioms Junction.balanced
#print axioms Junction.compose
#print axioms Junction.tensor
#print axioms Junction.horizontal
#print axioms Junction.vertical
#print axioms Junction.interchange
#print axioms Junction.inverse
#print axioms Junction.reassociate
#print axioms Junction.natural
#print axioms Junction.internal
#print axioms Junction.pentagonator
#print axioms Junction.invertCell
#print axioms Junction.five
