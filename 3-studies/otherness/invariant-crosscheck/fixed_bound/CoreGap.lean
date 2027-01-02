import Obelisk
import FixedTests
namespace PortGap
open Obelisk.One PortPairs PortChoice Second Blind FixedTests Classical
noncomputable section
variable {P : Type} {H : Op P} {a b c : P} {x w y z : Act H}

theorem response (h : Axiom H) (m : Room P) (ab : a ≠ b)
    (e : OrderFree (pair H ab) w) (p : P) :
    (((axiom_iff H).mp h).exchange m).imageOf a b p (w.val p) := by
  obtain ⟨i,j,ij,k⟩ := w.property
  have eq : w = pair H ij := Subtype.ext k
  subst w
  have d := (switch h m (pair H ab) ij).mp e
  have miss : ¬ (i = a ∨ i = b) := fun l => ij
    (((fixed h m ab i).mpr l).symm.trans d)
  refine .inr ⟨i,fun t => miss (.inl t),fun t => miss (.inr t),?_⟩
  change s H i ((pair H ab).val i) p = _
  rw [d]
  rfl

theorem no_triangle (h : Axiom H) (m : Room P) (e : OrderFree x w) :
    ¬ signal OrderFree w x := by
  obtain ⟨a,b,ab,ex⟩ := x.property
  have eq : x = pair H ab := Subtype.ext ex
  subst x
  obtain ⟨i,j,ij,ew⟩ := w.property
  have eq : w = pair H ij := Subtype.ext ew
  subst w
  rintro ⟨p,wp,xp⟩
  have inj := (switch h m _ ij).mp e
  have d : ¬ (i = a ∨ i = b) := fun l => ij
    (((fixed h m ab i).mpr l).symm.trans inj)
  have ai : a ≠ i := fun t => d (.inl t.symm)
  have bi : b ≠ i := fun t => d (.inr t.symm)
  have bj : b ≠ j := by
    intro t
    have hj := (fixed h m ab j).mpr (.inr t.symm)
    exact ij ((twice h (pair H ab) i).symm.trans (by rw [inj,hj]))
  have aj : a ≠ j := by
    intro t
    have hj := (fixed h m ab j).mpr (.inl t.symm)
    exact ij ((twice h (pair H ab) i).symm.trans (by rw [inj,hj]))
  have swap := (switch h m p ij).mp ((PortChoice.reverse _ _).mp wp)
  have L := (axiom_iff H).mp h
  have g := L.gap m a b i ab ai bi b (p.val i) (.inl rfl) (response h m ab xp i)
  apply g
  change s H a (s H b ((pair H ab).val i) a) b = _
  rw [inj,swap]
  have ne : a ≠ s H b j a := fun t => (((L.fixed m b j bj a).mp t.symm).elim ab aj)
  exact (L.exchange m).reciprocal bj ne rfl

def cut (H : Op P) (a b c : P) := s H a (s H c (s H a c b) a)

theorem same_input (h : Axiom H) (m : Room P) (ab : a ≠ b) (ac : a ≠ c)
    (r : profile OrderFree (pair H ab) (pair H ac) w) :
    (((axiom_iff H).mp h).exchange m).imageOf a c b (w.val c) := by
  obtain ⟨xw,p,wp,yp⟩ := r
  have wa := (switch h m w ab).mp ((PortChoice.reverse _ _).mp xw)
  have pa := (switch h m p ac).mp ((PortChoice.reverse _ _).mp yp)
  have eq := wp.2 a
  rw [wa,pa] at eq
  rw [eq]
  exact response h m ac yp b

theorem forbidden (h : Axiom H) (m : Room P) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    (r : profile OrderFree (pair H ab) (pair H ac) w)
    (t : profile OrderFree (pair H ab) (pair H ac) z) :
    cut H a b c (w.val c) ≠ z.val c :=
  ((axiom_iff H).mp h).gap m a c b ac ab bc.symm _ _
    (same_input h m ab ac r) (same_input h m ab ac t)

theorem full (e : OrderFree x y) : profile OrderFree x y = OrderFree x := by
  funext w
  apply propext
  exact ⟨And.left,fun z => ⟨z,x,(PortChoice.reverse _ _).mp z,(PortChoice.reverse _ _).mp e⟩⟩

theorem large (h : Axiom H) (m : Room P) (x : Act H) :
    {y | profile OrderFree x y = OrderFree x}.Infinite := by
  intro f
  have n : x ∉ f.toFinset := by
    rw [Set.Finite.mem_toFinset]
    change ¬ profile OrderFree x x = OrderFree x
    intro eq
    obtain ⟨w,e⟩ := commute_exists h m x
    exact no_triangle h m e ((congrFun eq w).symm ▸ e : profile OrderFree x x w).2
  obtain ⟨z,e,r⟩ := escape h m x f.toFinset n
  exact r z (f.mem_toFinset.mpr (full e)) (.inl rfl)

theorem missing (h : Axiom H) (m : Room P) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    ∃ w, OrderFree (pair H ab) w ∧ ¬ profile OrderFree (pair H ab) (pair H ac) w := by
  have d : c ≠ s H a b c := Ne.symm (h.fourth a b c ab ac bc).2.2.1
  let w := pair H d
  have e := (switch h m (pair H ab) d).mpr rfl
  refine ⟨w,e,?_⟩
  rintro ⟨_,p,wp,yp⟩
  have hit := (shared h m w (pair H ac)).mpr
    ⟨⟨c,(fixed h m d _).mpr (.inl rfl),(fixed h m ac _).mpr (.inr rfl)⟩,by
      intro eq
      change OrderFree (pair H ab) w at e
      rw [eq] at e
      exact disjoint h m _ _ e a (((fixed h m ab _).mpr (.inl rfl)).trans
        ((fixed h m ac _).mpr (.inl rfl)).symm)⟩
  exact disjoint_cell h m _ _ (.inr ((PortChoice.reverse _ _).mp wp))
    _ (.inr ((PortChoice.reverse _ _).mp yp)) hit

theorem outside (h : Axiom H) (m : Room P) (t : one x y)
    (eq : profile OrderFree x z = profile OrderFree x y) : ¬ cell OrderFree x z := by
  rintro (rfl|e)
  · obtain ⟨p,_,⟨⟨_,w,⟨a,b⟩,_⟩,_,_,yp,_⟩⟩ := two_tests h m _ _ t
    have k : profile OrderFree x y w := ⟨a,p,b,yp⟩
    rw [← eq] at k
    exact no_triangle h m a k.2
  · rw [full e] at eq
    obtain ⟨a,xa,ya,ne⟩ := stationary h x y t
    obtain ⟨b,ab,rfl⟩ := rebase h m x xa
    obtain ⟨c,ac,rfl⟩ := rebase h m y ya
    obtain ⟨w,k,d⟩ := missing h m ab ac (show b ≠ c by rintro rfl; exact ne rfl)
    exact d (by rw [← eq]; exact k)
end
end PortGap
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms PortGap.response
#print axioms PortGap.no_triangle
#print axioms PortGap.same_input
#print axioms PortGap.forbidden
#print axioms PortGap.full
#print axioms PortGap.large
#print axioms PortGap.missing
#print axioms PortGap.outside
