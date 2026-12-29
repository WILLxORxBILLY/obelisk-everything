import Std

/-!
One bit on an undirected firing. The transition ij ↔ ik uses the
unsigned actor jk and has spectator i. The reversal condition is
involutivity on the retained bit. Square compares the two orders
of the disjoint actors jk and il. All formulas use distinct sites.
-/
namespace Squares
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 50000
set_option synthInstance.maxSize 4096

abbrev Site := Fin 6
abbrev Rule := Site → Site → Site → Bool
abbrev Pair := Site → Site → Bool
abbrev Tri (i j k : Site) := i ≠ j ∧ i ≠ k ∧ j ≠ k
abbrev Four (i j k l : Site) := Tri i j k ∧ i ≠ l ∧ j ≠ l ∧ k ≠ l

def Reversal (f : Rule) := ∀ i j k, Tri i j k → f i j k = f i k j
def Square (f : Rule) := ∀ i j k l, Four i j k l →
  (f i j k ^^ f l j k) = (f j i l ^^ f k i l)

def Form (f : Rule) (u h : Pair) (ε : Bool) :=
  (∀ j k, j ≠ k → h j k = h k j) ∧
  (∀ i j, i ≠ j → (u i j ^^ u j i) = ε) ∧
  (∀ i j k, Tri i j k → f i j k = (u i j ^^ u i k ^^ h j k))

variable {f : Rule} {u h : Pair} {ε : Bool}

/-- The ten values with spectator zero and the twenty values q determine
the table. Each use of this equation is a square involving site zero. -/
def q (f : Rule) (i j : Site) := f i 0 j
def e (f : Rule) (i j : Site) := q f i j ^^ q f j i

theorem root (s : Square f) (i j k : Site) (t : Tri i j k)
    (hi : i ≠ 0) (hj : j ≠ 0) (hk : k ≠ 0) :
    f i j k = (f 0 j k ^^ q f j i ^^ q f k i) := by
  have a := s 0 j k i ⟨⟨hj.symm,hk.symm,t.2.2⟩,hi.symm,t.1.symm,t.2.1.symm⟩
  exact (show ∀ x y z w : Bool, (x ^^ y) = (z ^^ w) → y = (x ^^ z ^^ w)
    by decide) _ _ _ _ a

/-- All remaining squares reduce to four-cycles of the symmetric e. -/
theorem rectangle (s : Square f) (i j k l : Site) (t : Four i j k l)
    (hi : i ≠ 0) (hj : j ≠ 0) (hk : k ≠ 0) (hl : l ≠ 0) :
    (e f i j ^^ e f i k) = (e f l j ^^ e f l k) := by
  have a := s i j k l t
  obtain ⟨⟨ij,ik,jk⟩,il,jl,kl⟩ := t
  rw [root s i j k ⟨ij,ik,jk⟩ hi hj hk,root s l j k ⟨jl.symm,kl.symm,jk⟩ hl hj hk,
    root s j i l ⟨ij.symm,jl,il⟩ hj hi hl,root s k i l ⟨ik.symm,kl,il⟩ hk hi hl] at a
  unfold e
  exact (show ∀ m n x y z w a b c d : Bool,
    ((m ^^ x ^^ y) ^^ (m ^^ z ^^ w)) = ((n ^^ a ^^ b) ^^ (n ^^ c ^^ d)) →
    ((a ^^ x) ^^ (c ^^ y)) = ((b ^^ z) ^^ (d ^^ w)) by decide +kernel)
    _ _ _ _ _ _ _ _ _ _ a

def tau (f : Rule) (i j : Site) := e f 1 i ^^ e f 1 j ^^ e f i j
def exchange (f : Rule) := tau f 2 3

private theorem both (f : Rule) (i j : Site) : e f i j = e f j i := Bool.xor_comm _ _

private theorem change (s : Square f) (i j k : Site)
    (i0 : i ≠ 0) (j0 : j ≠ 0) (k0 : k ≠ 0)
    (i1 : i ≠ 1) (j1 : j ≠ 1) (k1 : k ≠ 1) (ij : i ≠ j) (ik : i ≠ k) :
    tau f i j = tau f i k := by
  by_cases eq : j = k
  · subst k; rfl
  have a := rectangle s 1 j k i ⟨⟨j1.symm,k1.symm,eq⟩,i1.symm,ij.symm,ik.symm⟩
    (by decide) j0 k0 i0
  exact (show ∀ a b c d e : Bool, (b ^^ c) = (d ^^ e) →
    (a ^^ b ^^ d) = (a ^^ c ^^ e) by decide) _ _ _ _ _ a

theorem common (s : Square f) (i j : Site) (i0 : i ≠ 0) (j0 : j ≠ 0)
    (i1 : i ≠ 1) (j1 : j ≠ 1) (ij : i ≠ j) : tau f i j = exchange f := by
  by_cases eq : i = 2
  · subst i
    exact change s 2 j 3 i0 j0 (by decide) i1 j1 (by decide) ij (by decide)
  rw [change s i j 2 i0 j0 (by decide) i1 j1 (by decide) ij eq,
    show tau f i 2 = tau f 2 i by
      unfold tau
      rw [both f i 2,Bool.xor_comm (e f 1 i)]]
  exact change s 2 i 3 (by decide) i0 (by decide) (by decide) i1 (by decide)
    (Ne.symm eq) (by decide)

/-- On the five remaining sites fix v 1 = 0. -/
def v (f : Rule) (i : Site) := if i = 1 then false else e f 1 i ^^ exchange f

theorem split (s : Square f) (i j : Site) (i0 : i ≠ 0) (j0 : j ≠ 0) (ij : i ≠ j) :
    (e f i j ^^ v f i ^^ v f j) = exchange f := by
  unfold v
  by_cases i1 : i = 1
  · subst i
    rw [ite_eq_left rfl,ite_eq_right ij.symm]
    exact (show ∀ a b : Bool, (a ^^ false ^^ (a ^^ b)) = b by decide) _ _
  by_cases j1 : j = 1
  · subst j
    rw [ite_eq_left rfl,ite_eq_right ij,both f i 1]
    exact (show ∀ a b : Bool, (a ^^ (a ^^ b) ^^ false) = b by decide) _ _
  rw [ite_eq_right i1,ite_eq_right j1]
  exact (show ∀ a b c d : Bool, (a ^^ b ^^ c) = d →
    (c ^^ (a ^^ d) ^^ (b ^^ d)) = d by decide) _ _ _ _ (common s i j i0 j0 i1 j1 ij)

def potential (f : Rule) (i j : Site) :=
  if i = 0 then v f j ^^ exchange f
  else if j = 0 then v f i
  else q f i j ^^ v f i

def actor (f : Rule) (i j : Site) :=
  if i = 0 ∨ j = 0 then false else f 0 i j ^^ v f i ^^ v f j

theorem normalization (rev : Reversal f) (s : Square f) :
    Form f (potential f) (actor f) (exchange f) := by
  refine ⟨?_,?_,?_⟩
  · intro i j ij
    unfold actor
    by_cases i0 : i = 0
    · rw [ite_eq_left (.inl i0),ite_eq_left (.inr i0)]
    by_cases j0 : j = 0
    · rw [ite_eq_left (.inr j0),ite_eq_left (.inl j0)]
    rw [ite_eq_right (not_or_intro i0 j0),ite_eq_right (not_or_intro j0 i0),
      rev 0 i j ⟨Ne.symm i0,Ne.symm j0,ij⟩]
    exact (show ∀ a b c : Bool, (a ^^ b ^^ c) = (a ^^ c ^^ b) by decide) _ _ _
  · intro i j ij
    unfold potential
    by_cases i0 : i = 0
    · subst i
      rw [ite_eq_left rfl,ite_eq_right ij.symm,ite_eq_left rfl]
      exact (show ∀ a b : Bool, ((a ^^ b) ^^ a) = b by decide) _ _
    by_cases j0 : j = 0
    · subst j
      rw [ite_eq_right ij,ite_eq_left rfl,ite_eq_left rfl]
      exact (show ∀ a b : Bool, (a ^^ (a ^^ b)) = b by decide) _ _
    rw [ite_eq_right i0,ite_eq_right j0,ite_eq_right j0,ite_eq_right i0]
    exact (show ∀ a b c d z : Bool, ((a ^^ b) ^^ c ^^ d) = z →
      ((a ^^ c) ^^ (b ^^ d)) = z by decide) _ _ _ _ _ (split s i j i0 j0 ij)
  · intro i j k t
    obtain ⟨ij,ik,jk⟩ := t
    by_cases i0 : i = 0
    · subst i
      simp only [potential,actor,ij.symm,ik.symm,or_self,↓reduceIte]
      exact (show ∀ a b c d : Bool, a = ((b ^^ d) ^^ (c ^^ d) ^^ (a ^^ b ^^ c))
        by decide) _ _ _ _
    by_cases j0 : j = 0
    · subst j
      simp only [potential,actor,ij,jk.symm,true_or,↓reduceIte,q]
      exact (show ∀ a b : Bool, a = (b ^^ (a ^^ b) ^^ false) by decide) _ _
    by_cases k0 : k = 0
    · subst k
      rw [rev i j 0 ⟨ij,ik,jk⟩]
      simp only [potential,actor,ik,jk,or_true,↓reduceIte,q]
      exact (show ∀ a b : Bool, a = ((a ^^ b) ^^ b ^^ false) by decide) _ _
    simp only [potential,actor,i0,j0,k0,or_self,↓reduceIte]
    rw [root s i j k ⟨ij,ik,jk⟩ i0 j0 k0]
    exact (show ∀ x a b c d l m n z : Bool,
      ((c ^^ a) ^^ l ^^ m) = z → ((d ^^ b) ^^ l ^^ n) = z →
      (x ^^ a ^^ b) = ((c ^^ l) ^^ (d ^^ l) ^^ (x ^^ m ^^ n)) by decide +kernel)
      _ _ _ _ _ _ _ _ _ (split s i j i0 j0 ij) (split s i k i0 k0 ik)

theorem sufficient (good : Form f u h ε) : Reversal f ∧ Square f := by
  obtain ⟨sym,skew,val⟩ := good
  constructor
  · intro i j k t
    rw [val i j k t,val i k j ⟨t.2.1,t.1,t.2.2.symm⟩,sym j k t.2.2,Bool.xor_comm (u i j)]
  · rintro i j k l ⟨⟨ij,ik,jk⟩,il,jl,kl⟩
    rw [val i j k ⟨ij,ik,jk⟩,val l j k ⟨jl.symm,kl.symm,jk⟩,
        val j i l ⟨ij.symm,jl,il⟩,val k i l ⟨ik.symm,kl,il⟩]
    have flip (i j : Site) (ne : i ≠ j) : u i j = (u j i ^^ ε) :=
      (show ∀ a b c : Bool, (a ^^ b) = c → a = (b ^^ c) by decide) _ _ _ (skew i j ne)
    rw [flip j i ij.symm,flip j l jl,flip k i ik.symm,flip k l kl]
    exact (show ∀ a b c d x y z : Bool, ((a ^^ b ^^ x) ^^ (c ^^ d ^^ x)) =
      (((a ^^ z) ^^ (c ^^ z) ^^ y) ^^ ((b ^^ z) ^^ (d ^^ z) ^^ y))
      by decide +kernel) _ _ _ _ _ _ _

theorem classification : Reversal f ∧ Square f ↔ ∃ u h ε, Form f u h ε :=
  ⟨fun ⟨rev,s⟩ => ⟨_,_,_,normalization rev s⟩,
   fun ⟨_,_,_,good⟩ => sufficient good⟩

def star (f : Rule) (i j k l : Site) := f i j k ^^ f i j l ^^ f i k l
def inner (f : Rule) (i j k : Site) := f i j k ^^ f j i k ^^ f k i j
def triangle (h : Pair) (i j k : Site) := h i j ^^ h i k ^^ h j k

theorem star_value (good : Form f u h ε) (i j k l : Site) (t : Four i j k l) :
    star f i j k l = triangle h j k l := by
  obtain ⟨⟨ij,ik,jk⟩,il,jl,kl⟩ := t
  have val := good.2.2
  unfold star triangle
  rw [val i j k ⟨ij,ik,jk⟩,val i j l ⟨ij,il,jl⟩,val i k l ⟨ik,il,kl⟩]
  exact (show ∀ a b c d e g : Bool,
    ((a ^^ b ^^ d) ^^ (a ^^ c ^^ e) ^^ (b ^^ c ^^ g)) = (d ^^ e ^^ g)
    by decide) _ _ _ _ _ _

theorem inner_value (good : Form f u h ε) (i j k : Site) (t : Tri i j k) :
    inner f i j k = (triangle h i j k ^^ ε) := by
  obtain ⟨ij,ik,jk⟩ := t
  have val := good.2.2
  unfold inner triangle
  rw [val i j k ⟨ij,ik,jk⟩,val j i k ⟨ij.symm,jk,ik⟩,val k i j ⟨ik.symm,jk.symm,ij⟩]
  exact (show ∀ a b c d e g x y z w : Bool,
    (a ^^ c) = w → (b ^^ e) = w → (d ^^ g) = w →
    ((a ^^ b ^^ z) ^^ (c ^^ d ^^ y) ^^ (e ^^ g ^^ x)) = (x ^^ y ^^ z ^^ w)
    by decide +kernel) _ _ _ _ _ _ _ _ _ _
      (good.2.1 i j ij) (good.2.1 i k ik) (good.2.1 j k jk)

/-- One star per actor triangle through zero, plus one ordinary triangle. -/
def Probes (f : Rule) (b : Bool) :=
  (∀ j k, Tri 0 j k → ∃ i, Four i 0 j k ∧ star f i 0 j k = b) ∧
  inner f 0 1 2 = b

def Endpoint (f : Rule) (b : Bool) :=
  ∃ g : Pair, (∀ i j, i ≠ j → g i j = g j i) ∧
    ∀ i j k, Tri i j k → f i j k = (g i j ^^ g i k ^^ b)

theorem from_probes (good : Form f u h ε) {b : Bool} (tests : Probes f b) :
    Endpoint f b := by
  have anchor (j k : Site) (t : Tri 0 j k) : triangle h 0 j k = b := by
    obtain ⟨i,a,v⟩ := tests.1 j k t
    exact (star_value good i 0 j k a).symm.trans v
  have z : ε = false := by
    have eq := tests.2
    rw [inner_value good 0 1 2 (by decide),anchor 1 2 (by decide)] at eq
    exact (show ∀ x y : Bool, (x ^^ y) = x → y = false by decide) _ _ eq
  subst ε
  let w (j : Site) := if j = 0 then false else h 0 j ^^ b
  have recover (j k : Site) (ne : j ≠ k) : h j k = (w j ^^ w k ^^ b) := by
    unfold w
    by_cases hj : j = 0
    · subst j
      rw [ite_eq_left rfl,ite_eq_right ne.symm]
      exact (show ∀ x y : Bool, x = (false ^^ (x ^^ y) ^^ y) by decide) _ _
    by_cases hk : k = 0
    · subst k
      rw [ite_eq_left rfl,ite_eq_right ne,good.1 j 0 ne]
      exact (show ∀ x y : Bool, x = ((x ^^ y) ^^ false ^^ y) by decide) _ _
    rw [ite_eq_right hj,ite_eq_right hk]
    exact (show ∀ x y z t : Bool, (x ^^ y ^^ z) = t → z = ((x ^^ t) ^^ (y ^^ t) ^^ t)
      by decide) _ _ _ _ (anchor j k ⟨Ne.symm hj,Ne.symm hk,ne⟩)
  refine ⟨fun i j => u i j ^^ w i ^^ w j,?_,?_⟩
  · intro i j ij
    exact (show ∀ a b x y : Bool, (a ^^ b) = false → (a ^^ x ^^ y) = (b ^^ y ^^ x)
      by decide) _ _ _ _ (good.2.1 i j ij)
  · intro i j k t
    rw [good.2.2 i j k t,recover j k t.2.2]
    exact (show ∀ a b x y z w : Bool, (a ^^ b ^^ (y ^^ z ^^ w)) =
      ((a ^^ x ^^ y) ^^ (b ^^ x ^^ z) ^^ w) by decide) _ _ _ _ _ _

theorem to_probes {b : Bool} (ep : Endpoint f b) : Probes f b := by
  obtain ⟨g,sym,val⟩ := ep
  have good : Form f g (fun _ _ => b) false := by
    refine ⟨fun _ _ _ => rfl,?_,val⟩
    intro i j ij
    rw [sym i j ij,Bool.xor_self]
  constructor
  · intro j k t
    obtain ⟨i,a⟩ := (show ∀ j k, Tri 0 j k → ∃ i, Four i 0 j k by decide +kernel) _ _ t
    refine ⟨i,a,?_⟩
    rw [star_value good i 0 j k a]
    exact (show ∀ x : Bool, (x ^^ x ^^ x) = x by decide) _
  · rw [inner_value good 0 1 2 (by decide)]
    exact (show ∀ x : Bool, (x ^^ x ^^ x ^^ false) = x by decide) _

theorem criterion (rev : Reversal f) (s : Square f) (b : Bool) :
    Probes f b ↔ Endpoint f b :=
  ⟨from_probes (normalization rev s),to_probes⟩

#print axioms root
#print axioms rectangle
#print axioms common
#print axioms split
#print axioms normalization
#print axioms sufficient
#print axioms classification
#print axioms star_value
#print axioms inner_value
#print axioms from_probes
#print axioms to_probes
#print axioms criterion
end Squares
