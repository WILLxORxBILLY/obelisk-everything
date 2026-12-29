import Rows
import Exact

/-! Characterize right carrying with arbitrary loss by the original
signAndMade and firstOfAll readings, evaluated on legal terms only. -/
namespace RightTable
open TwoIsForced TwoIsForced.Reading Tag BareReturn
set_option autoImplicit false

theorem unpack (m : M) (b a : Bool) :
    color (pack m b a) = m ∧ phase (pack m b a) = b ∧ head (pack m b a) = a := by
  cases m <;> cases b <;> cases a <;> exact ⟨rfl,rfl,rfl⟩

def fourteen : Reading where
  S := Tag
  m := color
  op := mul
  m_op _ _ _ := (unpack _ _ _).1
  X := t0
  Y := t1
  mX := rfl
  mY := rfl

def tag (w : Th) : Tag := fourteen.say w

theorem represented (i : Tag) : tag (rep i) = i := by cases i <;> rfl

theorem generated : Generated fourteen :=
  fun i => ⟨rep i, legal i, represented i⟩

def Joint (s t : Th) :=
  signAndMade.say s = signAndMade.say t ∧ firstOfAll.say s = firstOfAll.say t

theorem fields (w : Th) :
    signAndMade.say w = (color (tag w), phase (tag w), (match w with
      | .made _ _ => true | _ => false)) ∧
    firstOfAll.say w = (color (tag w), head (tag w)) := by
  induction w with
  | x | y => exact ⟨rfl,rfl⟩
  | made s t a b =>
    simp only [say,a.1,a.2,b.1,b.2]
    have e := unpack (third (color (tag s)) (color (tag t)))
      ((phase (tag s) ^^ phase (tag t)) ^^ sign (color (tag s)) (color (tag t))) (head (tag s))
    change color (tag (.made s t)) = _ ∧ phase (tag (.made s t)) = _ ∧ head (tag (.made s t)) = _ at e
    rw [e.1,e.2.1,e.2.2]
    exact ⟨rfl,rfl⟩

def decode (a : M × Bool × Bool) (b : M × Bool) : Tag :=
  if a.2.2 then pack a.1 a.2.1 b.2 else if a.1 = M.x then t0 else t1

theorem decode_tag (w : Th) : decode (signAndMade.say w) (firstOfAll.say w) = tag w := by
  cases w with
  | x | y => rfl
  | made s t =>
    simp only [say,(fields s).1,(fields s).2,(fields t).1,(fields t).2]
    rfl

theorem joint_iff (s t : Th) : Joint s t ↔ tag s = tag t := by
  constructor
  · intro p
    rw [← decode_tag s,← decode_tag t,p.1,p.2]
  · intro p
    have f (w : Th) : Joint w (rep (tag w)) := by
      unfold Joint
      rw [(fields w).1,(fields w).2,(fields (rep (tag w))).1,(fields (rep (tag w))).2,represented]
      refine ⟨?_,rfl⟩
      cases w with
      | x | y => rfl
      | made u v =>
        have made (m : M) (b a : Bool) : (match rep (pack m b a) with
            | .made _ _ => true | _ => false) = true := by
          cases m <;> cases b <;> cases a <;> rfl
        change (_,_,true) = (_,_,match rep (mul (tag u) (tag v)) with
            | .made _ _ => true | _ => false)
        unfold mul
        rw [made]
    have a := f s
    rw [p] at a
    exact ⟨a.1.trans (f t).1.symm,a.2.trans (f t).2.symm⟩

variable {R : Reading}
theorem normal_form (h : Closed R) (w : Th) (m : Made w) :
    R.say w = point R (tag w) := by
  induction m with
  | x | y => rfl
  | fire u v hu hv o a b =>
    rw [say,a,b]
    exact h (tag u) (tag v) (by
      change fourteen.m (fourteen.say u) ≠ fourteen.m (fourteen.say v)
      rw [fourteen.say_mean u hu,fourteen.say_mean v hv]
      exact o)

def Factors (R : Reading) (P : Th → Th → Prop) :=
  ∀ u v, Made u → Made v → P u v → R.say u = R.say v

theorem factors (h : Closed R) : Factors R Joint := by
  intro u v hu hv p
  rw [normal_form h u hu,normal_form h v hv,(joint_iff u v).mp p]

/-- These are exactly the trees obtained by a turn on the indicated side. -/
def act (left : Bool) (c u : Th) : Th :=
  if mean u = mean c then u else if left then .made c u else .made u c

theorem active {c u : Th} (hc : Made c) (hu : Made u) (left : Bool) :
    Made (act left c u) := by
  unfold act
  split
  · exact hu
  next o =>
    split
    · exact .fire _ _ hc hu (Ne.symm o)
    · exact .fire _ _ hu hc o

def turnAt (R : Reading) (left : Bool) := if left then R.turnFirst else R.turn

theorem act_say (R : Reading) {c u : Th} (hc : Made c) (hu : Made u) (left : Bool) :
    R.say (act left c u) = turnAt R left (R.say c) (R.say u) := by
  cases left <;> simp only [turnAt,turn,turnFirst,act,↓reduceIte,Bool.false_eq_true,
    say_mean R c hc,say_mean R u hu] <;> split <;> rfl

def Pass (R : Reading) (l : Bool) :=
  ∀ c s t, R.m s ≠ R.m t →
    turnAt R l c (R.op s t) = R.op (turnAt R l c s) (turnAt R l c t)

def Checks (l : Bool) (P : Th → Th → Prop) :=
  ∀ c s t, Made c → Made s → Made t → mean s ≠ mean t →
    P (act l c (.made s t)) (.made (act l c s) (act l c t))

def Same (A : Reading) (s t : Th) := A.say s = A.say t

theorem checks {l : Bool} (h : Pass R l) : Checks l (Same R) := by
  intro c s t hc hs ht o
  unfold Same
  rw [act_say R hc (.fire s t hs ht o),say,say,act_say R hc hs,act_say R hc ht]
  exact h _ _ _ (by rw [R.say_mean s hs,R.say_mean t ht]; exact o)

theorem transfer {l : Bool} {P : Th → Th → Prop} (g : Generated R)
    (f : Factors R P) (q : Checks l P) : Pass R l := by
  intro c s t
  obtain ⟨a,ha,rfl⟩ := g c
  obtain ⟨b,hb,rfl⟩ := g s
  obtain ⟨d,hd,rfl⟩ := g t
  rw [R.say_mean b hb,R.say_mean d hd]
  intro o
  have ne : mean (act l a b) ≠ mean (act l a d) := by
    have z := Origin.preserves Origin.record a b d o
    cases l
    · exact z.1
    · exact z.2.2.1
  have z := f _ _ (active ha (.fire b d hb hd o) l)
    (.fire _ _ (active ha hb l) (active ha hd l) ne) (q _ _ _ ha hb hd o)
  rw [act_say R ha (.fire b d hb hd o),say,say,act_say R ha hb,act_say R ha hd] at z
  exact z

theorem right_iff (g : Generated R) : R.Carries ↔ Factors R Joint := by
  refine ⟨fun h => factors (complete h),fun f => transfer (l := false) g f ?_⟩
  intro c s t hc hs ht o
  exact ⟨checks (R := signAndMade) (l := false) it_meets_both.1 c s t hc hs ht o,
         checks (R := firstOfAll) (l := false) first_favours_a_side.1 c s t hc hs ht o⟩

theorem closed_iff (g : Generated R) : R.Carries ↔ Closed R :=
  ⟨complete,fun h => (right_iff g).mpr (factors h)⟩

theorem sharp : fourteen.Carries ∧ ¬ fourteen.CarriesFirst := by
  refine ⟨(right_iff generated).mpr (fun u v _ _ => (joint_iff u v).mp),?_⟩
  intro h
  exact (show t2 ≠ t11 by decide) (h t3 t0 t1 (by decide))

#print axioms unpack
#print axioms represented
#print axioms generated
#print axioms fields
#print axioms decode_tag
#print axioms joint_iff
#print axioms normal_form
#print axioms factors
#print axioms active
#print axioms act_say
#print axioms checks
#print axioms transfer
#print axioms right_iff
#print axioms closed_iff
#print axioms sharp
end RightTable
