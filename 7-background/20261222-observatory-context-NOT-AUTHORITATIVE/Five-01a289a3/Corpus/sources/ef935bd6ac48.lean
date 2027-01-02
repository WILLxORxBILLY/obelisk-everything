import LiveEdge

/-! The decoder sees the write alone. Everything from a single
side-sensitive question on one attained write up to supporting all
subsequent side programs has the same obstruction. -/
namespace TwistStudy.Memory.React.Formation.Handoff
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096

variable {g : Moves} {x y : Point} {i j k s : Label} {w : Word} {b c : Bool}

theorem predictable (p : Base g x) (a : Fixed g x) (b : Bool) (h k : Hist s)
    (e : observe g x h = observe g x k) : edgePlus g x b h = edgePlus g x b k := by
  have eq := (observed p _ _).mp e
  have same := criterion.mp a h.path k.path (congrArg Prod.fst eq)
  exact Prod.ext eq (congrArg (fun z => b ^^ !z) same)

theorem collision (p : Base g x) (d : Double g x) (s : Label) (b : Bool)
    (y : Point) (i : Label) :
    ∃ h k : Hist s, edge g x h = (y,i) ∧ observe g x h = observe g x k ∧
      live b k = (live b h).swap ∧ ∀ side,
      reply (follow side) b h ≠ reply (follow side) b k := by
  obtain ⟨h,l,z⟩ := all_fibres p d s b y i false
  obtain ⟨k,r,t⟩ := all_fibres p d s b y i true
  have a : h.last = i := congrArg Prod.snd l
  have c : k.last = i := congrArg Prod.snd r
  refine ⟨h,k,l,(observed p _ _).mpr (l.trans r.symm),?_,?_⟩
  · unfold live; rw [z,t,a,c]; exact reverse_pair _ false
  · intro side
    unfold reply follow; rw [a,c,z,t]
    exact fun e => Bool.false_ne_true ((unique_color _ _ _ _).mp e)

def Solves (g : Moves) (x : Point) (s : Label) (b : Bool) (q : Policy) :=
  Recovers (observe g x (s := s)) (reply q b)

theorem policy_iff (p : Base g x) (alt : Fixed g x ∨ Double g x)
    (s : Label) (b : Bool) (q : Policy) :
    Solves g x s b q ↔ Fixed g x ∨ Anonymous q := by
  constructor
  · intro ok
    rcases alt with a|d
    · exact .inl a
    right
    intro i t
    obtain ⟨h,l,z⟩ := all_fibres p d s b x i t
    obtain ⟨k,r,u⟩ := all_fibres p d s b x i (!t)
    have e := criterion.mp ok h k ((observed p _ _).mpr (l.trans r.symm))
    have a : h.last = i := congrArg Prod.snd l
    have c : k.last = i := congrArg Prod.snd r
    unfold reply at e; rw [a,c,z,u] at e; exact e
  · intro h
    apply criterion.mpr
    intro u v eq
    have i : u.last = v.last := congrArg Prod.snd ((observed p _ _).mp eq)
    unfold reply; rw [i]
    rcases h with a|t
    · exact congrArg (q _) (congrArg Prod.snd (predictable p a b _ _ eq))
    · have same : ∀ l r, q v.last l = q v.last r := by
        intro l r
        cases l <;> cases r <;> first | rfl | exact t _ false | exact t _ true
      exact same _ _

theorem one_edge (p : Base g x) (alt : Fixed g x ∨ Double g x)
    (s : Label) (b side : Bool) (y : Point) (i : Label) :
    (∀ h k : Hist s, edge g x h = (y,i) → observe g x h = observe g x k →
      reply (follow side) b h = reply (follow side) b k) ↔ Fixed g x := by
  constructor
  · intro h
    rcases alt with f|d
    · exact f
    obtain ⟨u,v,l,e,_,n⟩ := collision p d s b y i
    exact False.elim (n side (h u v l e))
  · intro f h k _ e
    exact criterion.mp ((policy_iff p alt s b (follow side)).mpr (.inl f)) _ _ e

def execute (b : Bool) (h : Hist s) : List Bool → Hist s
  | [] => h
  | side::u => execute b (advance b side h) u

def Continues (g : Moves) (x : Point) (s : Label) (b : Bool) :=
  ∀ u, Recovers (observe g x (s := s)) (fun h => observe g x (execute b h u))

theorem successor (p : Base g x) (b side : Bool) (h k : Hist s)
    (e : observe g x h = observe g x k) :
    observe g x (advance b side h) = observe g x (advance b side k) ↔
    reply (follow side) b h = reply (follow side) b k := by
  rw [observed p]
  have eq : eval g x h.path = eval g x k.path := congrArg Prod.fst ((observed p _ _).mp e)
  constructor
  · exact fun a => congrArg Prod.snd a
  · intro a
    change (g (reply (follow side) b h) (eval g x h.path),reply (follow side) b h) =
      (g (reply (follow side) b k) (eval g x k.path),reply (follow side) b k)
    rw [a,eq]

theorem continues_iff (p : Base g x) (alt : Fixed g x ∨ Double g x) (s : Label) (b : Bool) :
    Continues g x s b ↔ Fixed g x := by
  constructor
  · intro h
    apply (one_edge p alt s b false x s).mp
    exact fun u v _ e => (successor p b false _ _ e).mp (criterion.mp (h [false]) u v e)
  · intro a u
    apply criterion.mpr
    intro h k e
    induction u generalizing h k with
    | nil => exact e
    | cons side u ih =>
      exact ih _ _ ((successor p b side h k e).mpr
        (criterion.mp ((policy_iff p alt s b (follow side)).mpr (.inl a)) h k e))

#print axioms predictable
#print axioms collision
#print axioms policy_iff
#print axioms one_edge
#print axioms successor
#print axioms continues_iff
end TwistStudy.Memory.React.Formation.Handoff
