import LiveCost

/-! A single native transposition agreeing with a legal policy already
rules out an order-blind choice. The two-input syntax derives its own
compatibility. A third input can instead serve as a reference. -/
namespace TwistStudy.Memory.React.Formation.Handoff
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096

variable {g : Moves} {x y : Point} {i j k s : Label} {w : Word} {b c : Bool}

def turn (i j : Label) := if i = j then j else if pick i false = j then pick i true else pick i false
def Compatible (i : Label) (q : Policy) :=
  ∀ k b, q (turn i k) (!b) = turn i (q k b)

theorem turn_rule : ∀ i j b, pick (turn i j) (!b) = turn i (pick j b) := by decide
theorem turn_fixed : ∀ i j, turn i j = j ↔ i = j := by decide

theorem breaks (q : Policy) (v : Valid q) (h : Compatible i q) : ¬Anonymous q := by
  intro a
  have e := h i false
  rw [show turn i i = i from (turn_fixed _ _).mpr rfl,← a i false] at e
  exact v i false ((turn_fixed _ _).mp e.symm).symm

theorem compatible_iff (q : Policy) (v : Valid q) :
    (∀ i, Compatible i q) ↔ ∃ d, q = follow d := by
  constructor
  · intro h
    obtain ⟨d,l⟩ := (realizable_rule q).mp v 0 false
    have tr (a j c) : follow d (turn a j) (!c) = turn a (follow d j c) := by
      unfold follow answer; rw [show ((!c) ^^ d) = !(c ^^ d) by cases c <;> cases d <;> rfl,turn_rule]
    have pass (a j c) (e : q j c = follow d j c) :
        q (turn a j) (!c) = follow d (turn a j) (!c) := by rw [h,tr,e]
    have all (c) (e : q 0 c = follow d 0 c) (j) : q j (!c) = follow d j (!c) := by
      obtain ⟨a,rfl⟩ := (by decide : ∀ j, ∃ a, turn a 0 = j) j
      exact pass a 0 c e
    refine ⟨d,?_⟩
    funext j c
    cases c
    · exact all true (all false l.symm 0) j
    · exact all false l.symm j
  · rintro ⟨d,rfl⟩ i j c
    unfold follow answer
    rw [show ((!c) ^^ d) = !(c ^^ d) by cases c <;> cases d <;> rfl,turn_rule]

def ImplementsTerm (t : Term) (q : Policy) :=
  ∀ i b, result t i b 0 = symbol (q i b)

theorem generated_iff (q : Policy) (v : Valid q) :
    (∃ t, ImplementsTerm t q) ↔ ∀ i, Compatible i q := by
  rw [compatible_iff q v]
  constructor
  · rintro ⟨t,h⟩
    have a : Legal t := by
      intro i b
      obtain ⟨d,e⟩ := (realizable_rule q).mp v i b
      rw [h,← e]
      cases d <;> cases b <;> first | exact .inl rfl | exact .inr rfl
    obtain ⟨d,k⟩ := (only_two t).mp a
    exact ⟨d,funext fun i => funext fun b => symbol_inj _ _ ((h i b).symm.trans (k i b))⟩
  · rintro ⟨d,rfl⟩
    exact ⟨nested d,fun i b => implemented i b d 0⟩

-- No direction is forced. Both alternatives agree with all local tests.
theorem neither_privileged : (∀ d i, Compatible i (follow d)) ∧
    (∀ i b, follow false i b ≠ follow true i b) :=
  ⟨fun d => (compatible_iff _ (follows d).1).mpr ⟨d,rfl⟩,by decide⟩

def cyclic : Policy := fun i _ => pick i false
theorem rival (p : Base g x) (alt : Fixed g x ∨ Double g x) (s : Label) (b : Bool) :
    Valid cyclic ∧ Anonymous cyclic ∧ Solves g x s b cyclic ∧ ¬∃ t, ImplementsTerm t cyclic := by
  have v : Valid cyclic := fun i _ => (distinct i false).1
  have a : Anonymous cyclic := fun _ _ => rfl
  exact ⟨v,a,(policy_iff p alt s b cyclic).mpr (.inr a),
    fun h => breaks cyclic v ((generated_iff cyclic v).mp h 0) a⟩

-- Even reading the full previous visible label as an extra term input
-- cannot resolve the two orders over a blank visible value.
def Succeeds (g : Moves) (x : Point) (s : Label) (b : Bool) (t : Term) :=
  Recovers (observe g x (s := s)) (fun h =>
    result t h.last (color b h.path) (ends g x h).1.1)

theorem with_reference (p : Base g x) (alt : Fixed g x ∨ Double g x) (s : Label) (b : Bool)
    (t : Term) (l : Legal t) : Succeeds g x s b t ↔ Fixed g x := by
  constructor
  · intro a
    rcases alt with f|d
    · exact f
    obtain ⟨side,v⟩ := (only_two _).mp l
    let y : Point := (0,0)
    obtain ⟨u,w,e,q,_,n⟩ := collision p d s b (g s y) s
    have blank (h : Hist s) (k : edge g x h = (g s y,s)) : (ends g x h).1 = y := by
      have j : h.last = s := congrArg Prod.snd k
      have z := actual_write g x h
      rw [j] at z
      exact p.cancel s _ _ (z.symm.trans (congrArg Prod.fst k))
    have c := criterion.mp a u w q
    rw [blank u e,blank w (((observed p _ _).mp q).symm.trans e)] at c
    change result t u.last (color b u.path) 0 = result t w.last (color b w.path) 0 at c
    rw [v,v] at c
    exact False.elim (n side (symbol_inj _ _ c))
  · intro f
    apply criterion.mpr
    intro u v e
    have same := (observed p _ _).mp e
    have j : u.last = v.last := congrArg Prod.snd same
    have a : color b u.path = color b v.path := congrArg Prod.snd (predictable p f b _ _ e)
    have k := actual_write g x u
    rw [j] at k
    have l : (ends g x u).2 = (ends g x v).2 := congrArg Prod.fst same
    have z := p.cancel _ _ _ (k.symm.trans (l.trans (actual_write g x v)))
    rw [j,a,z]

#print axioms turn_rule
#print axioms turn_fixed
#print axioms breaks
#print axioms compatible_iff
#print axioms generated_iff
#print axioms neither_privileged
#print axioms rival
#print axioms with_reference
end TwistStudy.Memory.React.Formation.Handoff
