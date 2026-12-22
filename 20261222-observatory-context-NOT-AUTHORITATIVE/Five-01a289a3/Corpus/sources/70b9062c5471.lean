import LivePadding
import Obelisk.Recovery

/-! The observation is just the unordered pair of full record states
at the two ends of the current write. Its label, direction and possible
next results are recovered. No last label or external clock is an input. -/
namespace TwistStudy.Memory.React.Formation.Handoff
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096

variable {g : Moves} {x y : Point} {i j k s : Label} {w : Word} {b c : Bool}

def Recovers {A B C : Type} (f : A → B) (t : A → C) :=
  ∃ d : {v // ∃ a, f a = v} → C, ∀ a, d ⟨f a,a,rfl⟩ = t a

theorem criterion {A B C : Type} {f : A → B} {t : A → C} :
    Recovers f t ↔ ∀ a b, f a = f b → t a = t b :=
  Obelisk.recovery_iff_constant_on_fibres _ _

structure Base (g : Moves) (x : Point) : Prop where
  cancel : Cancels g
  vis : ∀ i y, (g i y).1 = plus y.1 (symbol i)
  twice : ∀ i y, g i (g i y) ≠ y
  onto : ∀ y, ∃ w, eval g x w = y

def Unordered (e : Point × Point) : Point → Prop := fun z => z = e.1 ∨ z = e.2
def observe (g : Moves) (x : Point) (h : Hist s) := Unordered (ends g x h)
def menu (h : Hist s) := fun i => i ≠ h.last

theorem possibilities (h : Hist s) (b : Bool) (i : Label) :
    menu h i ↔ ∃ d, reply (follow d) b h = i := (options _ _ _).symm

theorem unord {a d z t : Point} :
    Unordered (a,d) = Unordered (z,t) ↔ (a = z ∧ d = t) ∨ (a = t ∧ d = z) := by
  constructor
  · intro e
    have h (p) : p = a ∨ p = d ↔ p = z ∨ p = t := Iff.of_eq (congrFun e p)
    have p := h a; have q := h d; have r := h z; have u := h t
    grind
  · rintro (⟨rfl,rfl⟩|⟨rfl,rfl⟩)
    · rfl
    · exact funext fun _ => propext Or.comm

theorem label_at (p : Base g x) (h : Hist s) :
    plus (ends g x h).1.1 (ends g x h).2.1 = symbol h.last := by
  rw [actual_write,p.vis]
  exact (by decide : ∀ a b, plus a (plus a b) = b) _ _

theorem observed (p : Base g x) (h k : Hist s) :
    observe g x h = observe g x k ↔ edge g x h = edge g x k := by
  change Unordered ((ends g x h).1,(ends g x h).2) =
    Unordered ((ends g x k).1,(ends g x k).2) ↔ _
  rw [unord]
  have l := label_at p h
  have q := label_at p k
  have u := actual_write g x h
  have v := actual_write g x k
  constructor
  · rintro (⟨a,d⟩|⟨a,d⟩)
    · rw [a,d] at l
      exact Prod.ext d (symbol_inj _ _ (l.symm.trans q))
    · rw [a,d,show ∀ a b, plus a b = plus b a by decide] at l
      have ij := symbol_inj _ _ (l.symm.trans q)
      rw [a,d,ij,v] at u
      exact False.elim (p.twice _ _ u.symm)
  · intro e
    have eq : (ends g x h).2 = (ends g x k).2 := congrArg Prod.fst e
    have ij : h.last = k.last := congrArg Prod.snd e
    rw [ij,eq,v] at u
    exact .inl ⟨(p.cancel _ _ _ u).symm,eq⟩

theorem see_menu (p : Base g x) : Recovers (observe g x (s := s)) menu := by
  apply criterion.mpr
  intro h k e
  have eq : h.last = k.last := congrArg Prod.snd ((observed p h k).mp e)
  unfold menu; rw [eq]

theorem all_edges (p : Base g x) (s : Label) (y : Point) (i : Label) :
    ∃ h : Hist s, edge g x h = (y,i) := by
  obtain ⟨w,e⟩ := p.onto y
  obtain ⟨v,k,h,_⟩ := pad p.cancel x s w i
  exact ⟨⟨i,v,k⟩,Prod.ext (h.trans e) rfl⟩

-- A parity collision at every target in the asymmetric case will be
-- derived from the earlier machine classification in the bridge.
def Fixed (g : Moves) (x : Point) := Recovers (eval g x) parity
def Double (g : Moves) (x : Point) := ∀ y c, ∃ w, eval g x w = y ∧ parity w = c

theorem all_fibres (p : Base g x) (d : Double g x) (s : Label) (b : Bool)
    (y : Point) (i : Label) (c : Bool) :
    ∃ h : Hist s, edge g x h = (y,i) ∧ color b h.path = c := by
  obtain ⟨w,e,l⟩ := d y (!(b ^^ c))
  obtain ⟨v,k,h,q⟩ := pad p.cancel x s w i
  refine ⟨⟨i,v,k⟩,Prod.ext (h.trans e) rfl,?_⟩
  change color b v = c
  unfold color; rw [q,l]; cases b <;> cases c <;> rfl

#print axioms criterion
#print axioms possibilities
#print axioms unord
#print axioms label_at
#print axioms observed
#print axioms see_menu
#print axioms all_edges
#print axioms all_fibres
end TwistStudy.Memory.React.Formation.Handoff
