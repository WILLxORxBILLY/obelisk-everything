import Resolution
import Concrete

namespace Blind
open Obelisk.One PortPairs PortChoice Classical
noncomputable section
variable {V : Type} {G R T : Graph V} {D E : Family V}

def Adj (R : Graph V) (x y : V) := x = y ∨ R x y
theorem perfect_diff (esc : Escapes G) {A B : V → Prop} (ha : perfect G A) (hb : perfect G B)
    {x : V} (ax : A x) (bx : ¬ B x) : {v | B v ∧ ¬ A v}.Infinite := by
  intro fin
  obtain ⟨z,zx,out⟩ := esc x fin.toFinset (fun e => bx (fin.mem_toFinset.mp e).1)
  obtain ⟨v,⟨zv,bv⟩,_⟩ := hb z
  have nv : ¬ A v := fun av => bx (((ha z).unique ⟨zv,av⟩ ⟨zx,ax⟩) ▸ bv)
  exact out v (fin.mem_toFinset.mpr ⟨bv,nv⟩) zv

theorem legal_infinite (k : Legal G D) (s : Member D) : {v | s.val v}.Infinite := by
  let _ := k.many
  obtain ⟨t,ts⟩ := exists_ne s
  obtain ⟨u,tu,su⟩ := k.room t s ts
  obtain ⟨x,⟨xt,xu⟩,_⟩ := k.unique t u tu
  have nx : ¬ s.val x := by
    intro xs
    obtain ⟨p,q,_,d⟩ := k.degree x
    have := (d _).mp xs
    have h1 := (d _).mp xt
    have h2 := (d _).mp xu
    grind
  apply (perfect_diff (degree_law (sound k)).2 (k.cover t) (k.cover s) xt nx).mono
  rintro w ⟨h,_⟩
  exact h

theorem clique (k : Legal G D) {S : V → Prop} (inf : {v | S v}.Infinite)
    (adj : ∀ x y, S x → S y → Adj (co D) x y) : ∃ p : Member D, ∀ x, S x → p.val x := by
  have join (x y : V) (sx : S x) (sy : S y) : ∃ p : Member D, p.val x ∧ p.val y := by
    rcases adj x y sx sy with rfl|z
    · obtain ⟨p,_,_,u⟩ := k.degree x
      exact ⟨p,(u _).mpr (.inl rfl),(u _).mpr (.inl rfl)⟩
    exact z.1
  obtain ⟨x,sx⟩ := inf.nonempty
  obtain ⟨a,b,_,l⟩ := k.degree x
  by_contra no
  have split (c : Member D) : ∃ w, S w ∧ ¬ c.val w := by
    by_contra bad
    exact no ⟨c,fun w sw => not_not.mp (fun cw => bad ⟨w,sw,cw⟩)⟩
  have thin (c : Member D) : {w | S w ∧ c.val w}.Finite := by
    obtain ⟨v,sv,cv⟩ := split c
    obtain ⟨p,q,_,ends⟩ := k.degree v
    have cp : c ≠ p := by rintro rfl; exact cv ((ends _).mpr (.inl rfl))
    have cq : c ≠ q := by rintro rfl; exact cv ((ends _).mpr (.inr rfl))
    obtain ⟨i,_,ui⟩ := k.unique _ _ cp
    obtain ⟨j,_,uj⟩ := k.unique _ _ cq
    apply (Set.toFinite ({i,j} : Set V)).subset
    rintro w ⟨sw,cw⟩
    obtain ⟨r,rv,rw⟩ := join v w sv sw
    rcases (ends _).mp rv with rfl|rfl
    · exact .inl (ui _ ⟨cw,rw⟩)
    · exact .inr (uj _ ⟨cw,rw⟩)
  apply inf
  apply ((thin a).union (thin b)).subset
  intro w sw
  obtain ⟨p,px,pw⟩ := join x w sx sw
  rcases (l _).mp px with rfl|rfl
  · exact .inl ⟨sw,pw⟩
  · exact .inr ⟨sw,pw⟩

theorem inclusion (k : Legal G D) (l : Legal G E) (sub : ∀ x y, co D x y → co E x y)
    (s : V → Prop) (hs : D s) : E s := by
  let a : Member D := ⟨s,hs⟩
  have rel : ∀ x y, s x → s y → Adj (co E) x y := by
    intro x y sx sy
    by_cases e : x = y
    · exact .inl e
    exact .inr (sub x y ⟨⟨a,sx,sy⟩,e⟩)
  obtain ⟨p,hp⟩ := clique l (legal_infinite k a) rel
  have eq : s = p.val := by
    funext x
    apply propext
    refine ⟨hp x,?_⟩
    intro px
    obtain ⟨w,⟨xw,sw⟩,_⟩ := k.cover a x
    have wx := (l.cover p x).unique ⟨xw,hp w sw⟩ ⟨.inl rfl,px⟩
    exact wx ▸ (show s w from sw)
  exact eq.symm ▸ p.property

theorem identifiable (k : Legal G D) (l : Legal G E) : co D = co E ↔ D = E := by
  constructor
  · intro eq
    funext s
    exact propext ⟨inclusion k l (by rw [eq]; exact fun _ _ => id) s,
      inclusion l k (by rw [eq]; exact fun _ _ => id) s⟩
  · exact congrArg co

theorem row_exact (r : Represents G R) (t : Represents G T) (x : V) :
    R x = T x ↔ {w | R x w ∧ ¬ T x w}.Finite := by
  obtain ⟨br,esc⟩ := degree_law r
  have bt := (degree_law t).1
  constructor
  · intro eq
    simp [eq]
  · intro f
    funext y
    exact propext ⟨fun p => not_not.mp (fun q => (both_signs esc br bt p q).2 f),
      fun p => not_not.mp (fun q => abundant esc bt br p q f)⟩

theorem swap_sym (r : Represents G R) (x y : V) : R x y ↔ R y x := by
  obtain ⟨_,_,_,_,_,e,_,i⟩ := r
  rw [i,i,one,one,PortPairs.sym]

def amb (R T : Graph V) (x : V) := R x ≠ T x

theorem global_spread (r : Represents G R) (t : Represents G T) (n : R ≠ T) :
    {x | amb R T x}.Infinite ∧ ∀ x, amb R T x →
      {w | R x w ∧ ¬ T x w}.Infinite ∧ {w | T x w ∧ ¬ R x w}.Infinite := by
  have big (x) (a : amb R T x) : {w | R x w ∧ ¬ T x w}.Infinite :=
    fun f => a ((row_exact r t x).mpr f)
  refine ⟨?_,fun x a => ⟨big x a,fun f => a ((row_exact t r x).mpr f).symm⟩⟩
  obtain ⟨x,hx⟩ := Function.ne_iff.mp n
  apply (big x hx).mono
  rintro y ⟨xy,ny⟩ eq
  apply ny
  rw [swap_sym t,← eq,swap_sym r]
  exact xy

abbrev World (V : Type) := {p : Graph V × Graph V // Represents p.1 p.2}
def graph (w : World V) := w.val.1
def answer (w : World V) := w.val.2

theorem graph_test :
    (∃ decoder : {g // ∃ w : World V, graph w = g} → Graph V,
        ∀ w, decoder ⟨graph w,w,rfl⟩ = answer w) ↔
      ∀ (g : Graph V) (D E : Family V), Legal g D → Legal g E → D = E := by
  rw [Obelisk.recovery_iff_constant_on_fibres graph answer]
  constructor
  · intro k g d e a b
    exact (identifiable a b).mp (k ⟨(g,co d),sound a⟩ ⟨(g,co e),sound b⟩ rfl)
  · rintro k ⟨⟨g,r⟩,p⟩ ⟨⟨j,t⟩,q⟩ eq
    change g = j at eq
    subst j
    obtain ⟨d,a,rfl⟩ := complete p
    obtain ⟨e,b,rfl⟩ := complete q
    exact congrArg co (k g d e a b)

theorem exact_tag {U : Type} (tag : World V → U) :
    (∃ decoder : {y // ∃ w, (graph w,tag w) = y} → Graph V,
      ∀ w, decoder ⟨(graph w,tag w),w,rfl⟩ = answer w) ↔
    ∀ w z, graph w = graph z → tag w = tag z →
      ∀ x, {y | answer w x y ∧ ¬ answer z x y}.Finite := by
  rw [Obelisk.recovery_iff_constant_on_fibres (fun w => (graph w,tag w)) answer]
  constructor
  · intro k w z g t x
    rw [k w z (Prod.ext g t)]
    simp
  · intro k w z e
    have g : graph w = graph z := (Prod.mk.inj e).1
    have p : Represents (graph w) (answer z) := g.symm ▸ (show Represents (graph z) (answer z) from z.property)
    exact funext (fun x => (row_exact w.property p x).mpr (k w z g (congrArg Prod.snd e) x))

theorem inhabited :
    ∃ D, Legal (OrderFree (H := PortPairs.Line.table)) D :=
  ⟨_,canonical PortPairs.Line.rational_model
    (of_triple (show (none : PortPairs.Line.Pt) ≠ some 0 by decide)
      (show (none : PortPairs.Line.Pt) ≠ some 1 by decide) (by decide))
    (Equiv.refl _) (fun _ _ => Iff.rfl)⟩
end
end Blind
#print axioms Obelisk.recovery_iff_constant_on_fibres
-- AUDIT
#print axioms Blind.perfect_diff
#print axioms Blind.legal_infinite
#print axioms Blind.clique
#print axioms Blind.inclusion
#print axioms Blind.identifiable
#print axioms Blind.row_exact
#print axioms Blind.swap_sym
#print axioms Blind.global_spread
#print axioms Blind.graph_test
#print axioms Blind.exact_tag
#print axioms Blind.inhabited
