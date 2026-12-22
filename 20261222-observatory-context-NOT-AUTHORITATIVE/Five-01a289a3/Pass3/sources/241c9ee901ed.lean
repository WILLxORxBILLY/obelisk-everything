import CellOffers
import ObeliskV6.Bridges.CosetLoops

/-! A stronger interpretation. One decorated vertex is attached to each
point. Every mixed full junction, even across different windows, is offered
to the same two local rules. Equal graph indices are outside this mixed
sector. We prove an obstruction on four levels even allowing each point
to choose its own decoration. -/
namespace Contact.Extent
open Obelisk ObeliskV6.Bridges.CosetLoops

structure Vertex where
  id : Graph
  lab : Fin 8

def Link (t : Fin 2) (x y : Vertex) :=
  x.id ≠ y.id ∧ Full (overlap x.id y.id t (y.lab-x.lab))

theorem code {t : Fin 2} {x y : Vertex} :
    Link t x y ↔ x.id ≠ y.id ∧ (y.lab-x.lab).val%4 = 2*t.val := by
  exact ⟨fun h => ⟨h.1,(full_iff x.id y.id h.1 t (y.lab-x.lab)).mp h.2⟩,
    fun h => ⟨h.1,(full_iff x.id y.id h.1 t (y.lab-x.lab)).mpr h.2⟩⟩

abbrev Assign := Rat → Rat → Vertex
structure Net (S : Rat → Prop) (t : Fin 2) (g : Assign) (L R : Offer) : Prop where
  covers : ∀ a b, S a → S b → a < b →
    (g a a).id ≠ (g b b).id ∧ Link t (g a a) (g a b) ∧ Link t (g a b) (g b b)
  feet : ∀ a b, S a → S b → a < b → L (a,b) b ∧ R (a,b) a
  safe : ∀ a b c d, S a → S b → S c → S d → a ≤ b → c ≤ d →
    Link t (g a b) (g c d) →
    ∀ u v, L (a,c) u → R (b,d) v → IsCell (ofPair u v ())

variable {S : Rat → Prop} {t : Fin 2} {g : Assign} {L R : Offer} {a b c d : Rat}

private theorem congr : ∀ (x y : Fin 8) (t : Fin 2),
    (y-x).val%4 = 2*t.val ↔ y.val%4 = (x.val%4 + 2*t.val)%4 := by decide +kernel
private theorem small : ∀ (x y z : Fin 8) (t : Fin 2),
    (y-x).val%4 = 2*t.val → (z-y).val%4 = 2*t.val →
    z.val%4 = x.val%4 := by decide +kernel

private theorem path : ∀ (x y z v : Fin 8) (t : Fin 2),
    (y-x).val%4 = 2*t.val → (z-y).val%4 = 2*t.val →
    (v-z).val%4 = 2*t.val → (v-x).val%4 = 2*t.val := by
  intro x y z v t u w r
  rw [congr] at r ⊢
  rwa [small x y z t u w] at r

private theorem twoStep : ∀ (x y z : Fin 8) (t : Fin 2),
    (y-x).val%4 = 2*t.val → (z-y).val%4 = 2*t.val → t = 0 →
    (z-x).val%4 = 2*t.val := by
  intro x y z t u w e
  rw [congr,small x y z t u w,e]
  simp

theorem forced (n : Net S t g L R) (x : S a) (y : S b) (h : a < b) : t = 1 := by
  obtain ⟨ne,l,r⟩ := n.covers a b x y h
  have p := (code.mp l).2
  have q := (code.mp r).2
  by_cases z : t = 0
  · have link : Link t (g a a) (g b b) := code.mpr ⟨ne,twoStep _ _ _ _ p q z⟩
    obtain ⟨u,v⟩ := n.feet a b x y h
    have bad := n.safe a a b b x x y y (by grind) (by grind) link b a u v
    rw [isCell_ofPair_iff] at bad
    grind
  · exact (by decide : ∀ i : Fin 2, i ≠ 0 → i = 1) t z

/-- Any earlier foot must reuse the graph of a later interval; their
decorations necessarily differ by two modulo four. -/
theorem before (n : Net S t g L R) (x : S a) (y : S b) (z : S c)
    (h : a < b) (k : b < c) :
    (g a a).id = (g b c).id ∧ (g a a).lab ≠ (g b c).lab := by
  obtain ⟨_,l,r⟩ := n.covers a b x y h
  have p := (code.mp l).2
  have q := (code.mp r).2
  have j := (code.mp (n.covers b c y z k).2.1).2
  have t1 := forced n x y h
  have diff : ((g b c).lab - (g a a).lab).val%4 = 2*t.val := path _ _ _ _ _ p q j
  constructor
  case right =>
    intro e
    rw [e,t1] at diff
    exact (by decide : ∀ x : Fin 8, (x-x).val%4 ≠ 2*(1:Fin 2).val) _ diff
  apply Classical.byContradiction
  intro ne
  have link : Link t (g a a) (g b c) := code.mpr ⟨ne,diff⟩
  have bad := n.safe a a b c x x y z (by grind) (by grind) link b a
    (n.feet a b x y h).1 (n.feet a c x z (by grind)).2
  rw [isCell_ofPair_iff] at bad
  grind

theorem noThree (n : Net S t g L R) (x : S a) (y : S b) (z : S c)
    (h : a < b) (k : b < c) (labels : Graph → Fin 8)
    (fixed : ∀ r s, S r → S s → r ≤ s → (g r s).lab = labels (g r s).id) : False := by
  obtain ⟨e,ne⟩ := before n x y z h k
  apply ne
  rw [fixed a a x x (by grind),fixed b c y z (by grind),e]

theorem noFour (n : Net S t g L R) (x : S a) (y : S b) (z : S c) (v : S d)
    (h : a < b) (k : b < c) (l : c < d) : False := by
  have u := (before n x z v (by grind) l).1
  have r := (before n y z v k l).1
  exact (n.covers a b x y h).1 (u.trans r.symm)

def three (a b c x : Rat) := x = a ∨ x = b ∨ x = c
def index (a b x : Rat) : Graph := if x = a then 0 else if x = b then 1 else 2
def label (a b : Rat) : Assign := fun x y =>
  if x = y then ⟨index a b x,0⟩
  else if x = a then (if y = b then ⟨2,2⟩ else ⟨1,2⟩)
  else ⟨0,2⟩

set_option maxHeartbeats 2000000

theorem threeWorks (lo : 0 < a) (h : a < b) (k : b < c) (hi : c ≤ 1) :
    Net (three a b c) 1 (label a b) ends ends := by
  constructor
  · intro r s i j u
    simp only [code,label,index,three] at *
    have x : ((2:Fin 8)-0).val%4 = 2*(1:Fin 2).val := by decide
    have y : ((0:Fin 8)-2).val%4 = 2*(1:Fin 2).val := by decide
    grind
  · intro r s _ _ _
    simp [ends]
  · intro r s u v i j l m o p e f q d g
    rw [isCell_ofPair_iff]
    have edge := code.mp e
    have cut : ((0:Fin 8)-0).val%4 ≠ 2*(1:Fin 2).val := by decide
    have alt : ((2:Fin 8)-2).val%4 ≠ 2*(1:Fin 2).val := by decide
    simp only [label,index,three,ends] at edge i j l m d g
    grind

theorem twoWorks (w : Window) :
    Net (fun x => x = w.a ∨ x = w.b) 1 (label w.a w.b) ends ends ∧
    ∃ l : Graph → Fin 8, ∀ r s, (r = w.a ∨ r = w.b) → (s = w.a ∨ s = w.b) → r ≤ s →
      (label w.a w.b r s).lab = l (label w.a w.b r s).id := by
  have cut : ((0:Fin 8)-0).val%4 ≠ 2*(1:Fin 2).val := by decide
  have x : ((2:Fin 8)-0).val%4 = 2*(1:Fin 2).val := by decide
  have y : ((0:Fin 8)-2).val%4 = 2*(1:Fin 2).val := by decide
  have lo := w.pos
  have hi := w.last
  have h := w.gap
  constructor
  · constructor
    · intro r s i j u
      simp only [code,label,index] at *
      grind
    · intro r s _ _ _
      simp [ends]
    · intro r s u v i j l m o p e f q d g
      rw [isCell_ofPair_iff]
      have edge := code.mp e
      have alt : ((2:Fin 8)-2).val%4 ≠ 2*(1:Fin 2).val := by decide
      simp only [label,index,ends] at edge d g
      grind
  · refine ⟨fun i => if i = 2 then 2 else 0,?_⟩
    intro r s i j o
    unfold label index
    grind

#print axioms congr
#print axioms small
#print axioms path
#print axioms twoStep
end Contact.Extent
#print axioms Contact.Extent.code
#print axioms Contact.Extent.forced
#print axioms Contact.Extent.before
#print axioms Contact.Extent.noThree
#print axioms Contact.Extent.noFour
#print axioms Contact.Extent.threeWorks
#print axioms Contact.Extent.twoWorks
