import Detection
import Normalize
import Obstruction

/-! Exactly which views can certify interchangeable gaps from the current
answers on the two histories of F19? -/
namespace Threshold
open Turns Cross Signs Detection Conjugacy
set_option autoImplicit false

def Transitive (c : Table) := ∀ g k : G, ∃ F H : X → X, Function.Injective F ∧
    Function.Surjective F ∧ Function.Surjective H ∧ Intertwines c c F H ∧ (F (false,g)).2 = k

variable {c : Table} {S : G → Prop} {O : Type}

theorem carries : Full c ↔ ∀ a, Carries c a := by
  constructor
  · intro h a x y
    have e := (changes c a x y).trans (h _ _ _)
    exact Prod.ext ((show ∀ u v : Bool, (u ^^ v) = false → u = v by decide) _ _ e)
      (unsigned _ _ _).symm
  · intro h a x y
    unfold error
    rw [h (false,a) (false,x) (false,y),Bool.xor_self]

theorem transitive (h : Full c) : Transitive c := by
  have surj (a : X) : Function.Surjective (R c a) :=
    fun x => ⟨R c a (R c a (R c a x)),four c a x⟩
  intro g k
  obtain ⟨a,b,eq⟩ := two_steps c (false,g) (false,k)
  let F := R c b ∘ R c a
  have onto : Function.Surjective F := (surj b).comp (surj a)
  refine ⟨F,F,(inj c b).comp (inj c a),onto,onto,?_,congrArg Prod.snd eq⟩
  intro u x
  have act (t w z : X) : R c t (R c w z) = R c (R c t w) (R c t z) :=
    carries.mp h t z w
  simp only [F,Function.comp_apply,act a u x,act b (R c a u) (R c a x)]

theorem force (o : Turns.Order c) (span : Spans S) (ok : Pass c S) : Full c := by
  obtain ⟨cy,flat⟩ := structure_of_pass o span ok
  exact Normalize.full o cy flat

theorem necessary (h : ∀ d, Turns.Order d → Pass d S → Transitive d) : Spans S := by
  intro r
  apply Classical.byContradiction
  intro miss
  apply Obstruction.not_transitive r
  apply h _ (Hidden.order base_order r)
  intro a x y sel
  cases e : error (Obstruction.twist r) a x y with
  | false => rfl
  | true =>
    exact (miss ⟨_,sel,(Hidden.support base_ok r _).mp ⟨a,x,y,rfl,e⟩⟩).elim

theorem threshold (S : G → Prop) :
    (∀ d, Turns.Order d → Pass d S → Full d) ↔ Spans S :=
  ⟨fun h => necessary (fun d o ok => transitive (h d o ok)),fun span _ o ok => force o span ok⟩

def Now (c : Table) (v : X → O) := ∀ a x y, v (lhs c a x y) = v (rhs c a x y)

theorem immediate (v : X → O) : Now c v ↔ Pass c (visible v) := by
  constructor
  · intro h a x y sel
    cases e : error c a x y with
    | false => rfl
    | true =>
      exact ((detected c v (false,a) (false,x) (false,y)).mpr ⟨sel,e⟩ (h _ _ _)).elim
  · intro ok a x y
    apply Classical.byContradiction
    intro ne
    obtain ⟨sel,e⟩ := (detected _ _ _ _ _).mp ne
    exact Bool.noConfusion (e.symm.trans (ok _ _ _ sel))

theorem observation (v : X → O) :
    (∀ d, Turns.Order d → Now d v → Transitive d) ↔ Spans (visible v) :=
  ⟨fun h => necessary (fun d o ok => h d o ((immediate v).mpr ok)),
    fun span _ o h => transitive (force o span ((immediate v).mp h))⟩

theorem next_visible (v : X → O) (a : X) (g : G) :
    visible (v ∘ R c a) g ↔ visible v (T a.2 g) := by
  unfold visible
  simp only [Function.comp_apply,R]
  cases offset c a g <;> simp [ne_comm]

theorem one_more (o : Turns.Order c) (v : X → O) (z : G) (showSign : visible v z) :
    (∀ b, Now c (v ∘ R c b)) ↔ Full c := by
  constructor
  · intro h
    apply force (S := fun g => ∃ a, visible v (T a g)) o
    · intro r
      obtain ⟨g,hg,hz⟩ := common r z
      have e := (join g z ((b_sym g z).trans hz)).2.1
      exact ⟨g,⟨plus g z,by rw [e]; exact showSign⟩,(b_sym g r).trans hg⟩
    · rintro a x y ⟨b,sel⟩
      exact (immediate _).mp (h (false,b)) _ _ _ ((next_visible _ _ _).mpr sel)
  · intro h b a x y
    exact congrArg _ (carries.mp h a x y)

#print axioms carries
#print axioms transitive
#print axioms force
#print axioms necessary
#print axioms threshold
#print axioms immediate
#print axioms observation
#print axioms next_visible
#print axioms one_more
end Threshold
