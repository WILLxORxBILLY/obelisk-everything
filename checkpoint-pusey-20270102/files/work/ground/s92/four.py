s=open('/home/user/obelisk-everything/framework-20261223/checks/TwoIsForced.lean',encoding='utf8').read(); assert 'state_lasts' not in s
new='''/-! ## Any view at all: its state lasts (F22), so "it lasts" is no demand (CHAIN step 120) -/
section AnyView
variable {A : Type} (W : Th → A)
/-- fire on, one after the other: each entry is a thing and the side on which it stands -/
def onward : List (Bool × Th) → Th → Th
  | [], d => d
  | (false, v) :: l, d => onward l (.made d v)
  | (true, v) :: l, d => onward l (.made v d)
/-- two things with one meaning are in one state when the view answers alike after every way of firing on (F21, F22) -/
def OneState (d e : Th) : Prop := mean d = mean e ∧ ∀ l, W (onward l d) = W (onward l e)
/-- **11. The state lasts.** Whatever the view W is. -/
theorem state_lasts {d d' e e' : Th} (a : OneState W d d') (b : OneState W e e') : OneState W (.made d e) (.made d' e') :=
  ⟨by show third _ _ = third _ _; rw [a.1, b.1], fun l => (a.2 ((false, e) :: l)).trans (b.2 ((true, d') :: l))⟩
def stateOf : Setoid Th where
  r := OneState W
  iseqv := ⟨fun _ => ⟨rfl, fun _ => rfl⟩, fun h => ⟨h.1.symm, fun l => (h.2 l).symm⟩, fun h k => ⟨h.1.trans k.1, fun l => (h.2 l).trans (k.2 l)⟩⟩
/-- the state of any view is a reading in the sense of this file -/
def ofView : Reading where
  S := Quotient (stateOf W)
  m := Quotient.lift mean fun _ _ h => h.1
  op := Quotient.lift₂ (fun d e => Quotient.mk (stateOf W) (.made d e)) fun _ _ _ _ a b => Quotient.sound (state_lasts W a b)
  m_op := fun s t => Quotient.inductionOn₂ s t fun _ _ _ => rfl
  X := Quotient.mk (stateOf W) .x
  Y := Quotient.mk (stateOf W) .y
  mX := rfl
  mY := rfl
theorem ofView_say (d : Th) : (ofView W).say d = Quotient.mk (stateOf W) d := by
  induction d with
  | x => rfl
  | y => rfl
  | made u v iu iv => show (ofView W).op ((ofView W).say u) ((ofView W).say v) = _; rw [iu, iv]; rfl
/-- the turn of a thing by c, with c on the second side and on the first side -/
def turned (c d : Th) : Th := if mean d = mean c then d else .made d c
def turnedFirst (c d : Th) : Th := if mean d = mean c then d else .made c d
/-- **The one demand on the view:** no way of firing on tells "fire, then turn" from "turn both, then fire", on either side. -/
structure GoesWithTurns : Prop where
  second : ∀ c u v, mean u ≠ mean v → OneState W (turned c (.made u v)) (.made (turned c u) (turned c v))
  first : ∀ c u v, mean u ≠ mean v → OneState W (turnedFirst c (.made u v)) (.made (turnedFirst c u) (turnedFirst c v))
theorem ofView_carries (h : GoesWithTurns W) : (ofView W).Carries ∧ (ofView W).CarriesFirst := by
  have t : ∀ c d, (ofView W).turn (Quotient.mk (stateOf W) c) (Quotient.mk (stateOf W) d) = Quotient.mk (stateOf W) (turned c d) := fun c d => by
    unfold Reading.turn turned
    by_cases e : mean d = mean c
    · rw [if_pos e, if_pos (show (ofView W).m (Quotient.mk (stateOf W) d) = (ofView W).m (Quotient.mk (stateOf W) c) from e)]
    · rw [if_neg e, if_neg (show ¬ (ofView W).m (Quotient.mk (stateOf W) d) = (ofView W).m (Quotient.mk (stateOf W) c) from e)]; rfl
  have t' : ∀ c d, Reading.turnFirst (ofView W) (Quotient.mk (stateOf W) c) (Quotient.mk (stateOf W) d) = Quotient.mk (stateOf W) (turnedFirst c d) := fun c d => by
    unfold Reading.turnFirst turnedFirst
    by_cases e : mean d = mean c
    · rw [if_pos e, if_pos (show (ofView W).m (Quotient.mk (stateOf W) d) = (ofView W).m (Quotient.mk (stateOf W) c) from e)]
    · rw [if_neg e, if_neg (show ¬ (ofView W).m (Quotient.mk (stateOf W) d) = (ofView W).m (Quotient.mk (stateOf W) c) from e)]; rfl
  constructor
  · intro c s u
    refine Quotient.inductionOn₂ s u fun d e => Quotient.inductionOn c fun g o => ?_
    show (ofView W).turn (Quotient.mk _ g) (Quotient.mk (stateOf W) (.made d e)) = _
    rw [t, t, t]; exact Quotient.sound (h.second g d e o)
  · intro c s u
    refine Quotient.inductionOn₂ s u fun d e => Quotient.inductionOn c fun g o => ?_
    show Reading.turnFirst (ofView W) (Quotient.mk _ g) (Quotient.mk (stateOf W) (.made d e)) = _
    rw [t', t', t']; exact Quotient.sound (h.first g d e o)
/-- **12. One demand is enough.** Any view, of any kind: if it goes with the turns, it answers alike on two made things with one meaning and one sign, now and after every way of firing on. -/
theorem any_view (h : GoesWithTurns W) (u v u' v' : Th) (md : Made (.made u v)) (me : Made (.made u' v'))
    (a : mean (.made u v) = mean (.made u' v')) (b : rd (.made u v) = rd (.made u' v')) : OneState W (.made u v) (.made u' v') := by
  have k := Reading.made_things_alike (ofView_carries W h).1 (ofView_carries W h).2 u v u' v' md me a b
  rw [ofView_say, ofView_say] at k; exact Quotient.exact k
end AnyView
/-! ## How many such readings there are -/
namespace Reading
variable {R : Reading}
/-- **13. The sign is read everywhere or nowhere.** If one [u, v] is read like its [v, u], then all made things with one meaning are read alike. -/
theorem sign_all_or_none (h : R.Carries) (h' : R.CarriesFirst) (u v : Th) (md : Made (.made u v)) (me : Made (.made v u)) (o : mean u ≠ mean v)
    (same : R.say (.made u v) = R.say (.made v u)) (d d' e e' : Th) (m1 : Made (.made d e)) (m2 : Made (.made d' e')) (a : mean (.made d e) = mean (.made d' e')) :
    R.say (.made d e) = R.say (.made d' e') := by
  have hb := back_carries h h'
  have kb := back_keeps h h'
  have sv : ∀ u v, Made (.made u v) → R.say (.made u v) = (val (R.back h h') (mean (.made u v)) (rd (.made u v))).1.1 := fun u v m => by
    rw [(copy h h' _ m).2 _ _ rfl, only_meaning_and_sign hb kb _ m]
  -- one meaning whose two signs are read alike
  have one : ∃ p, val (R.back h h') p false = val (R.back h h') p true := by
    refine ⟨mean (.made u v), ?_⟩
    have mm : mean (.made v u) = mean (.made u v) := by show third _ _ = third _ _; revert o; cases mean u <;> cases mean v <;> decide
    have rr : rd (.made v u) = !rd (.made u v) := by
      show xor (xor _ _) (sign _ _) = !(xor (xor _ _) (sign _ _)); revert o; cases rd u <;> cases rd v <;> cases mean u <;> cases mean v <;> decide
    have k := back_ext h h' (s := val _ _ _) (t := val _ _ _) ((sv u v md).symm.trans (same.trans (sv v u me)))
    rw [mm, rr] at k
    cases r : rd (.made u v) <;> rw [r] at k
    · exact k
    · exact k.symm
  obtain ⟨p, hp⟩ := one
  have spread : ∀ r, p ≠ r → val (R.back h h') (third p r) false = val (R.back h h') (third p r) true := fun r n => by
    have t1 := table hb kb p r n false false
    have t2 := table hb kb p r n true false
    rw [hp] at t1
    have k := t1.symm.trans t2
    revert k; cases sign p r
    · exact fun k => k
    · exact fun k => k.symm
  have all : ∀ q, val (R.back h h') q false = val (R.back h h') q true := fun q => by
    have w1 := spread; revert hp w1; cases p <;> cases q <;> intro hp w1 <;>
      first | exact hp | exact w1 .x (by decide) | exact w1 .y (by decide) | exact w1 .z (by decide)
  rw [sv d e m1, sv d' e' m2, a]
  have w := all (mean (.made d' e'))
  cases rd (.made d e) <;> cases rd (.made d' e') <;> first | rfl | rw [w]
/-- **14.** If the start item x is read like a made thing of the other sign, no sign is read at all. So where the sign is read, x is read like the made things of its own sign, or it is
read apart from all. (For y the same with the names changed.) -/
theorem start_item (h : R.Carries) (h' : R.CarriesFirst) (u v : Th) (md : Made (.made u v)) (a : mean (.made u v) = .x) (b : rd (.made u v) = true)
    (same : R.say .x = R.say (.made u v)) : R.say (.made .x .y) = R.say (.made .y .x) := by
  have m1 : Made (.made (.made u v) .y) := .fire _ _ md .y (by rw [a]; decide)
  have m2 : Made (.made .y .x) := .fire _ _ .y .x (by decide)
  have k : R.say (.made .x .y) = R.say (.made (.made u v) .y) := by show R.op (R.say .x) _ = R.op (R.say (.made u v)) _; rw [same]
  rw [k]
  refine made_things_alike h h' _ _ _ _ m1 m2 ?_ ?_
  · show third (mean (.made u v)) .y = _; rw [a]; rfl
  · show xor (xor (rd (.made u v)) false) (sign (mean (.made u v)) .y) = _; rw [a, b]; rfl
end Reading
/-- the four: the meaning alone; with made or not; with the sign; with both -/
def two (withSign withMade : Bool) : Reading where
  S := M × Bool × Bool
  m := fun s => s.1
  op := fun s t => (third s.1 t.1, withSign && xor (xor s.2.1 t.2.1) (sign s.1 t.1), withMade)
  m_op := fun _ _ _ => rfl
  X := (.x, false, false)
  Y := (.y, false, false)
  mX := rfl
  mY := rfl
/-- **15.** Each of the four meets the demand, and they are four. -/
theorem four_readings (i j : Bool) : (two i j).Carries ∧ (two i j).CarriesFirst ∧
    (((two i j).say (.made .x .y) = (two i j).say (.made .y .x)) ↔ i = false) ∧ (((two i j).say .x = (two i j).say (.made .y (.made .x .y))) ↔ j = false) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rintro ⟨c, g, g'⟩ ⟨s, e, e'⟩ ⟨t, f, f'⟩ o
    revert o; cases c <;> cases s <;> cases t <;> first | exact fun o => absurd rfl o | (intro _; cases i <;> cases j <;> cases g <;> cases e <;> cases f <;> rfl)
  · rintro ⟨c, g, g'⟩ ⟨s, e, e'⟩ ⟨t, f, f'⟩ o
    revert o; cases c <;> cases s <;> cases t <;> first | exact fun o => absurd rfl o | (intro _; cases i <;> cases j <;> cases g <;> cases e <;> cases f <;> rfl)
  · cases i <;> cases j <;> first | exact ⟨fun _ => rfl, fun _ => rfl⟩ | exact ⟨fun k => Bool.noConfusion (congrArg (fun p : M × Bool × Bool => p.2.1) k), fun k => Bool.noConfusion k⟩
  · cases i <;> cases j <;> first | exact ⟨fun _ => rfl, fun _ => rfl⟩ | exact ⟨fun k => Bool.noConfusion (congrArg (fun p : M × Bool × Bool => p.2.2) k), fun k => Bool.noConfusion k⟩
end TwoIsForced
'''
assert s.count("end TwoIsForced\n")==1
s=s.replace("end TwoIsForced\n",new).rstrip('\n')+"\n"+"\n".join("#print axioms TwoIsForced."+x for x in ("state_lasts","any_view","Reading.sign_all_or_none","Reading.start_item","four_readings"))+"\n"
open('/tmp/claude-0/s/503938981348/scratchpad/work/ground/s92/Two3.lean','w',encoding='utf8').write(s)
