import Probe

namespace Blind
open Obelisk.One PortPairs PortChoice Classical
noncomputable section
variable {V P : Type} {H : Op P}

def one (x y : Act H) := B x y = true

/- Each closed neighborhood meets a port star exactly once. -/
theorem unique_hit (h : Axiom H) (m : Room P) (z : Act H) (p : P) :
    ∃! y, cell OrderFree z y ∧ y.val p = p := by
  by_cases fp : z.val p = p
  · refine ⟨z,⟨.inl rfl,fp⟩,?_⟩
    rintro y ⟨e|adj,hy⟩
    · exact e.symm
    · exact (disjoint h m z y adj p (fp.trans hy.symm)).elim
  have ne := Ne.symm fp
  refine ⟨pair H ne,⟨.inr ((switch h m z ne).mpr rfl),
    (fixed h m ne p).mpr (.inl rfl)⟩,?_⟩
  rintro y ⟨e|adj,hy⟩
  · exact (fp (e.symm ▸ hy)).elim
  obtain ⟨b,pb,rfl⟩ := rebase h m y hy
  have eq := (switch h m z pb).mp adj
  subst b
  rfl

def Double (S : V → Prop) := ∃ a b, a ≠ b ∧ ∀ w, S w ↔ w = a ∨ w = b
def Balanced (G R : Graph V) :=
  ∀ x z, (cell G z x → ∀ y, cell G z y → ¬ R x y) ∧
    (¬ cell G z x → Double (fun y => cell G z y ∧ R x y))

theorem disjoint_cell (h : Axiom H) (m : Room P) (x z : Act H) (zx : cell OrderFree z x)
    (y : Act H) (zy : cell OrderFree z y) : ¬ one x y := by
  intro pos
  obtain ⟨p,xp,yp,ne⟩ := stationary h x y pos
  exact ne ((unique_hit h m z p).unique ⟨zx,xp⟩ ⟨zy,yp⟩)

theorem balance (h : Axiom H) (m : Room P) : Balanced OrderFree (one (H := H)) := by
  intro x z
  refine ⟨disjoint_cell h m x z,?_⟩
  intro missing
  obtain ⟨a,b,ab,f⟩ := x.property
  have ex : x = pair H ab := Subtype.ext f
  subst x
  obtain ⟨i,⟨zi,ia⟩,un⟩ := unique_hit h m z a
  obtain ⟨j,⟨zj,jb⟩,vn⟩ := unique_hit h m z b
  have different (y) (zy : cell OrderFree z y) : pair H ab ≠ y :=
    fun e => missing (e.symm ▸ zy)
  refine ⟨i,j,?_,?_⟩
  · intro e
    subst j
    exact different i zi ((fixes_both h m i ab).mp ⟨ia,jb⟩).symm
  intro w
  constructor
  · rintro ⟨zw,pos⟩
    obtain ⟨t,xt,wt,_⟩ := stationary h _ _ pos
    rcases (fixed h m ab t).mp xt with rfl|rfl
    · exact .inl (un _ ⟨zw,wt⟩)
    · exact .inr (vn _ ⟨zw,wt⟩)
  · rintro (rfl|rfl)
    · exact ⟨zi,(shared h m _ _).mpr ⟨⟨a,(fixed h m ab a).mpr (.inl rfl),ia⟩,different _ zi⟩⟩
    · exact ⟨zj,(shared h m _ _).mpr ⟨⟨b,(fixed h m ab b).mpr (.inr rfl),jb⟩,different _ zj⟩⟩

theorem offset {S T : V → Prop} (s : Double S) (t : Double T)
    (y : V) (a : S y) (b : ¬ T y) : ∃ w, T w ∧ ¬ S w := by
  obtain ⟨p,q,_,l⟩ := s
  obtain ⟨r,u,ne,k⟩ := t
  have tr := (k r).mpr (.inl rfl)
  have tu := (k u).mpr (.inr rfl)
  by_contra no
  have sr := not_not.mp (fun e => no ⟨r,tr,e⟩)
  have su := not_not.mp (fun e => no ⟨u,tu,e⟩)
  have hy := (l y).mp a
  have hr := (l r).mp sr
  have hu := (l u).mp su
  apply b
  apply (k _).mpr
  grind

theorem spread {G R T : Graph V} (r : Balanced G R) (t : Balanced G T)
    {x y : V} (pos : R x y) (neg : ¬ T x y) (z : V) (zy : cell G z y) :
    ∃ w, cell G z w ∧ T x w ∧ ¬ R x w := by
  have miss : ¬ cell G z x := fun zx => (r x z).1 zx y zy pos
  obtain ⟨w,⟨zw,tw⟩,no⟩ := offset ((r x z).2 miss) ((t x z).2 miss) y ⟨zy,pos⟩ (fun p => neg p.2)
  exact ⟨w,zw,tw,fun rw => no ⟨zw,rw⟩⟩

def Escapes (G : Graph V) := ∀ y (F : Finset V), y ∉ F → ∃ z, cell G z y ∧ ∀ w ∈ F, ¬ cell G z w

theorem abundant {G R T : Graph V} (esc : Escapes G) (r : Balanced G R) (t : Balanced G T)
    {x y : V} (pos : R x y) (neg : ¬ T x y) : {w | T x w ∧ ¬ R x w}.Infinite := by
  intro fin
  have out : y ∉ fin.toFinset := fun e => neg (fin.mem_toFinset.mp e).1
  obtain ⟨z,zy,fresh⟩ := esc y fin.toFinset out
  obtain ⟨w,zw,tw,no⟩ := spread r t pos neg z zy
  exact fresh w (fin.mem_toFinset.mpr ⟨tw,no⟩) zw

theorem any_escape (h : Axiom H) (m : Room P) : Escapes (OrderFree (H := H)) := by
  intro y f n
  obtain ⟨z,e,k⟩ := escape h m y f n
  exact ⟨z,.inr ((PortChoice.reverse y z).mp e),k⟩

theorem both_signs {G R T : Graph V} (esc : Escapes G) (r : Balanced G R) (t : Balanced G T)
    {x y : V} (pos : R x y) (neg : ¬ T x y) :
    {w | T x w ∧ ¬ R x w}.Infinite ∧ {w | R x w ∧ ¬ T x w}.Infinite := by
  have a := abundant esc r t pos neg
  obtain ⟨w,tw,rw⟩ := a.nonempty
  exact ⟨a,abundant esc t r tw rw⟩
end
end Blind
-- AUDIT
#print axioms Blind.unique_hit
#print axioms Blind.disjoint_cell
#print axioms Blind.balance
#print axioms Blind.offset
#print axioms Blind.spread
#print axioms Blind.abundant
#print axioms Blind.any_escape
#print axioms Blind.both_signs
