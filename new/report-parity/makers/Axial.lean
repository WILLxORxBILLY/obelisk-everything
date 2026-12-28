import Paths

/-!
Use two opposite orientations for each edge. Relative to ordinary directed
concatenation, d i j k indicates reversal of the output for ij followed by jk.
All formulas are on distinct sites unless a permutation is being defined.
-/
namespace Axial
open Paths
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 40000

def side (x : Site) := decide (x.val ≥ 3)
def swap (u v i : Site) : Site := if i = u then v else if i = v then u else i
def err (d : Rule) (i j k : Site) := d i j k ^^ d i k j
def Reverse (d : Rule) := ∀ i j k, Tri i j k → d i j k = d k j i

/-- Change of the right turn relative to the standard oriented turn by uv.
    The sign on an edge is independent of its orientation. -/
structure Turn (d : Rule) (u v : Site) (s : Names) : Prop where
  symm : ∀ i j, s i j = s j i
  fixed : s u v = false
  quiet : ∀ i j, Four i j u v → s i j = false
  left : ∀ i, Tri i u v → s i u = d i u v
  right : ∀ i, Tri i u v → s i v = d i v u
  transport : ∀ i j k, Tri i j k →
    (d i j k ^^ s i k) = (s i j ^^ s j k ^^ d (swap u v i) (swap u v j) (swap u v k))

def Six (d : Rule) := ∀ u v, u ≠ v → side u = side v → ∃ s, Turn d u v s
variable {d : Rule}

theorem internal (o : Reverse d) (h : Six d) (i j k : Site) (a : Tri i j k)
    (eq : side j = side k) : err d i j k = false := by
  obtain ⟨s,t⟩ := h j k a.2.2 eq
  have e := t.transport j i k ⟨a.1.symm,a.2.2,a.2.1⟩
  rw [t.fixed,t.symm j i,t.left i a,t.right i a,
      show swap j k j = k by simp [swap],show swap j k k = j by simp [swap,a.2.2.symm],
      show swap j k i = i by simp [swap,a.1,a.2.1],o k i j ⟨a.2.1.symm,a.2.2.symm,a.1⟩] at e
  exact (show ∀ x y z : Bool, (x ^^ false) = (y ^^ z ^^ x) → (y ^^ z) = false
    by decide) _ _ _ e

theorem invariant (h : Six d) (i j k u v : Site) (a : Tri i j k) (eq : side u = side v) :
    err d i j k = err d (swap u v i) (swap u v j) (swap u v k) := by
  by_cases uv : u = v
  · subst v
    have e : ∀ i : Site, swap u u i = i := by intro x; unfold swap; split <;> simp_all
    simp [e]
  obtain ⟨s,t⟩ := h u v uv eq
  have p := t.transport i j k a
  have q := t.transport i k j ⟨a.2.1,a.1,a.2.2.symm⟩
  rw [t.symm k j] at q
  exact (show ∀ x y z w a b c : Bool, (x ^^ c) = (a ^^ b ^^ z) →
    (y ^^ a) = (c ^^ b ^^ w) → (x ^^ y) = (z ^^ w) by decide) _ _ _ _ _ _ _ p q

def root (b : Bool) : Site := if b then 3 else 0
def nextSite (b : Bool) : Site := if b then 4 else 1
def choice (d : Rule) (b : Bool) := err d (root b) (nextSite b) (root (!b))

/-- Three explicit internal swaps take the triple to its chosen representative. -/
theorem route : ∀ i j k : Site, Tri i j k → side i = side j → side j ≠ side k →
    let x := root (side i)
    let y := nextSite (side i)
    let z := root (!(side i))
    let f := swap i x
    let g := swap (f j) y
    let r := swap (g (f k)) z
    side i = side x ∧ side (f j) = side y ∧ side (g (f k)) = side z ∧
    Tri (f i) (f j) (f k) ∧ Tri (g (f i)) (g (f j)) (g (f k)) ∧
    r (g (f i)) = x ∧ r (g (f j)) = y ∧ r (g (f k)) = z := by decide +kernel

theorem mixed (h : Six d) (i j k : Site) (a : Tri i j k)
    (same : side i = side j) (diff : side j ≠ side k) :
    err d i j k = choice d (side i) := by
  obtain ⟨p,q,r,b,c,e,f,g⟩ := route i j k a same diff
  rw [invariant h _ _ _ _ _ a p,invariant h _ _ _ _ _ b q,invariant h _ _ _ _ _ c r,e,f,g]
  rfl

theorem ticks (o : Reverse d) (h : Six d) (i j k : Site) (a : Tri i j k) :
    err d i j k = if side j = side k then false else choice d (side i) := by
  split
  next eq => exact internal o h i j k a eq
  next ne =>
    by_cases e : side i = side j
    · exact mixed h i j k a e ne
    have eq : side i = side k :=
      (show ∀ x y z : Bool, x ≠ y → y ≠ z → x = z by decide) _ _ _ e ne
    rw [← mixed h i k j ⟨a.2.1,a.1,a.2.2.symm⟩ eq (Ne.symm ne)]
    exact Bool.xor_comm _ _

def twist (p : Bool → Bool) (i j k : Site) :=
  if side i ≠ side j ∧ side j ≠ side k then p (side i) else false

def flat (d : Rule) (i j k l : Site) :=
  (d i j k ^^ d i k l) = (d j k l ^^ d i j l)

theorem end_path (h : Six d) (i j k l : Site) (a : Four i j k l)
    (eq : side k = side l) : flat d i j k l := by
  obtain ⟨⟨ij,ik,jk⟩,il,jl,kl⟩ := a
  obtain ⟨s,t⟩ := h k l kl eq
  have e := t.transport i j k ⟨ij,ik,jk⟩
  rw [t.quiet i j ⟨⟨ij,ik,jk⟩,il,jl,kl⟩,t.left i ⟨ik,il,kl⟩,t.left j ⟨jk,jl,kl⟩,
    show swap k l i = i by simp [swap,ik,il],show swap k l j = j by simp [swap,jk,jl],
    show swap k l k = l by simp [swap],Bool.false_xor] at e
  exact e

#print axioms internal
#print axioms invariant
#print axioms route
#print axioms mixed
#print axioms ticks
#print axioms end_path
end Axial
