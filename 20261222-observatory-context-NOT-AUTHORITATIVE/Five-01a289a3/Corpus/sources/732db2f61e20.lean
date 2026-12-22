import LiveEmergence

/-! For the same requested field, the complete transition is always
invertible. Descent to the observed write alone is a separate question.
Repeating just one side can hide the obstruction forever. -/
namespace TwistStudy.Memory.React.Formation.Handoff
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096

variable {g : Moves} {x y : Point} {i j k s : Label} {w : Word} {b c : Bool}

abbrev Full := (Point × Label) × Bool
def push (g : Moves) (d : Bool) (a : Full) : Full :=
  let j := answer a.1.2 a.2 d
  ((g j a.1.1,j),!a.2)

theorem push_ok (g : Moves) (x : Point) (b d : Bool) (h : Hist s) :
    edgePlus g x b (advance b d h) = push g d (edgePlus g x b h) := by
  exact Prod.ext rfl (change_color _ _ _)

theorem ans_twice : ∀ i b d, answer (answer i b d) (!b) d = i := by decide

theorem push_injective (p : Cancels g) (d : Bool) (a z : Full)
    (e : push g d a = push g d z) : a = z := by
  rcases a with ⟨⟨y,i⟩,b⟩
  rcases z with ⟨⟨t,j⟩,c⟩
  simp only [push,Prod.mk.injEq] at e
  obtain ⟨⟨k,l⟩,q⟩ := e
  have eq : b = c := by simpa using congrArg Bool.not q
  subst c
  have a := ans_twice i b d
  rw [l,ans_twice] at a
  subst j
  exact congrArg (fun v => ((v,i),b)) (p _ _ _ k)

theorem push_surjective (p : Cancels g) (d : Bool) (a : Full) :
    ∃ z, push g d z = a := by
  rcases a with ⟨⟨y,i⟩,b⟩
  obtain ⟨n,e⟩ := periodic (g i) (p i) y
  refine ⟨((power (g i) y n,answer i b d),!b),?_⟩
  simp only [push,ans_twice,Bool.not_not]
  exact Prod.ext (Prod.ext e rfl) rfl

-- The extra bit is never necessary for an indefinitely repeated single
-- side, even as an online controller. The third label cannot occur.
def stream (s : Label) (b d : Bool) : Nat → Hist s
  | 0 => initial s
  | n+1 => advance b d (stream s b d n)

theorem alternates (s : Label) (b d : Bool) (n : Nat) :
    (stream s b d n).last = s ∧ color b (stream s b d n).path = b ∨
    (stream s b d n).last = answer s b d ∧ color b (stream s b d n).path = !b := by
  induction n with
  | zero => exact .inl ⟨rfl,start_color _⟩
  | succ n ih =>
    let u := stream s b d n
    change (answer u.last (color b u.path) d = _ ∧ color b (_ :: u.path) = _) ∨
      (answer u.last (color b u.path) d = _ ∧ color b (_ :: u.path) = _)
    rcases ih with ⟨l,k⟩|⟨l,k⟩
    · right; unfold u; rw [change_color,l,k]; exact ⟨rfl,rfl⟩
    · left; unfold u; rw [change_color,l,k,ans_twice,Bool.not_not]; exact ⟨rfl,rfl⟩

theorem one_schedule (p : Base g x) (s : Label) (b d : Bool) :
    Recovers (fun n => observe g x (stream s b d n)) (fun n => live b (stream s b d n)) := by
  apply criterion.mpr
  intro n k e
  have a : (stream s b d n).last = (stream s b d k).last :=
    congrArg Prod.snd ((observed p _ _).mp e)
  have ne : answer s b d ≠ s := (follows d).1 s b
  unfold live
  rcases alternates s b d n with ⟨l,h⟩|⟨l,h⟩ <;>
    rcases alternates s b d k with ⟨q,r⟩|⟨q,r⟩ <;> grind

def Descends (g : Moves) (x : Point) (s : Label) (b d : Bool) :=
  ∃ f : Point × Label → Point × Label, ∀ h : Hist s,
    f (edge g x h) = edge g x (advance b d h)

theorem descent (p : Base g x) (alt : Fixed g x ∨ Double g x) (s : Label) (b d : Bool) :
    Descends g x s b d ↔ Fixed g x := by
  constructor
  · rintro ⟨f,k⟩
    apply (one_edge p alt s b d x s).mp
    intro u v _ e
    apply (successor p _ _ _ _ e).mp
    rw [observed p,← k,← k,(observed p _ _).mp e]
  · intro a
    have ok := (continues_iff p alt s b).mpr a [d]
    have r : Recovers (edge g x (s := s)) (fun h => edge g x (advance b d h)) :=
      criterion.mpr fun u v e => (observed p _ _).mp
        (criterion.mp ok u v ((observed p _ _).mpr e))
    obtain ⟨dec,k⟩ := r
    exact ⟨fun e => dec ⟨e,all_edges p s e.1 e.2⟩,k⟩

#print axioms push_ok
#print axioms ans_twice
#print axioms push_injective
#print axioms push_surjective
#print axioms alternates
#print axioms one_schedule
#print axioms descent
end TwistStudy.Memory.React.Formation.Handoff
