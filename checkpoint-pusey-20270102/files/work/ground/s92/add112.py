f='/home/user/obelisk-everything/framework-20261223/checks/TwoIsForced.lean'
s=open(f,encoding='utf8').read()
new='''/-! ## Nothing is asked about loss, but no side is favoured (CHAIN step 112)
The turn above fires what is other to c with c on the second side, [s, c]. Here the same is asked of the turn with c on the first side, [c, s]. Then "nothing is lost" is not
needed. What a reading can say is the meaning, the sign, and whether the thing was made or was there at the start. -/
namespace Reading
variable {R : Reading}
def turnFirst (R : Reading) (c s : R.S) : R.S := if R.m s = R.m c then s else R.op c s
def CarriesFirst (R : Reading) : Prop := ∀ c s t, R.m s ≠ R.m t → R.turnFirst c (R.op s t) = R.op (R.turnFirst c s) (R.turnFirst c t)
theorem lawA' (h : R.CarriesFirst) {s t c : R.S} (o : R.m s ≠ R.m t) (e : R.m s = R.m c) : R.op s (R.op c t) = R.op c (R.op s t) := by
  have k := h c s t o
  have n : R.m (R.op s t) ≠ R.m c := by rw [R.m_op _ _ o, ← e]; revert o; cases R.m s <;> cases R.m t <;> decide
  have o' : R.m t ≠ R.m c := by rw [← e]; exact fun i => o i.symm
  simp only [turnFirst, if_neg n, if_pos e, if_neg o'] at k; exact k.symm
theorem lawB' (h : R.CarriesFirst) {s t c : R.S} (o : R.m s ≠ R.m t) (e : R.m t = R.m c) : R.op (R.op c s) t = R.op c (R.op s t) := by
  have k := h c s t o
  have n : R.m (R.op s t) ≠ R.m c := by rw [R.m_op _ _ o, ← e]; revert o; cases R.m s <;> cases R.m t <;> decide
  have o' : R.m s ≠ R.m c := by rw [← e]; exact o
  simp only [turnFirst, if_neg n, if_pos e, if_neg o'] at k; exact k.symm
theorem lawC' (h : R.CarriesFirst) {s t c : R.S} (o : R.m s ≠ R.m t) (a : R.m s ≠ R.m c) (b : R.m t ≠ R.m c) : R.op (R.op c s) (R.op c t) = R.op s t := by
  have k := h c s t o
  have n : R.m (R.op s t) = R.m c := by rw [R.m_op _ _ o]; revert o a b; cases R.m s <;> cases R.m t <;> cases R.m c <;> decide
  simp only [turnFirst, if_pos n, if_neg a, if_neg b] at k; exact k.symm
/-- s and w fire alike: the same meaning, and the same results on both sides -/
def Alike (R : Reading) (s w : R.S) : Prop := R.m s = R.m w ∧ ∀ r, R.m r ≠ R.m s → R.op r w = R.op r s ∧ R.op w r = R.op s r
theorem third_ne {p r : M} (o : p ≠ r) : third p r ≠ p ∧ third p r ≠ r ∧ r ≠ third p r ∧ p ≠ third p r ∧ third r (third p r) = p ∧ third (third p r) r = p := by
  revert o; cases p <;> cases r <;> decide
theorem one_of (p r q : M) (o : p ≠ r) (n : q ≠ p) : q = r ∨ q = third p r := by revert o n; cases p <;> cases r <;> cases q <;> decide
/-- **6.** For any two that fire: [t, [s, t]] fires like s. No cancelling is used. -/
theorem round_alike (h : R.Carries) (h' : R.CarriesFirst) {s t : R.S} (o : R.m s ≠ R.m t) : R.Alike s (R.op t (R.op s t)) := by
  have mz : R.m (R.op s t) = third (R.m s) (R.m t) := R.m_op _ _ o
  have T := third_ne o
  have o' : R.m t ≠ R.m s := fun i => o i.symm
  have nz : R.m t ≠ R.m (R.op s t) := by rw [mz]; exact T.2.2.1
  have mw : R.m (R.op t (R.op s t)) = R.m s := by rw [R.m_op _ _ nz, mz]; exact T.2.2.2.2.1
  -- with r of the third meaning
  have third1 : ∀ r, R.m r = third (R.m s) (R.m t) → R.op r (R.op t (R.op s t)) = R.op r s := fun r e => by
    have a : R.m r ≠ R.m t := by rw [e]; exact T.2.1
    have b : R.m r ≠ R.m s := by rw [e]; exact T.1
    rw [lawA h (s := r) (t := t) (c := R.op s t) a (by rw [e, mz])]
    exact lawC h b a o
  have third2 : ∀ r, R.m r = third (R.m s) (R.m t) → R.op (R.op t (R.op s t)) r = R.op s r := fun r e => by
    have a : R.m t ≠ R.m r := by rw [e]; exact T.2.2.1
    have b : R.m s ≠ R.m r := by rw [e]; exact T.2.2.2.1
    have mts : R.m (R.op t s) = R.m r := by rw [R.m_op _ _ o', e]; revert o; cases R.m s <;> cases R.m t <;> decide
    rw [lawA h (s := t) (t := s) (c := t) o' rfl, lawB' h' (s := t) (t := r) (c := R.op t s) a mts.symm]
    exact lawC' h' b o a.symm
  refine ⟨mw.symm, fun r n => ?_⟩
  rcases one_of _ _ _ o n with e | e
  · -- r means what t means: go by way of z
    have z1 : R.m r ≠ R.m (R.op s t) := by rw [e]; exact nz
    have z2 : R.m s ≠ R.m (R.op s t) := by rw [mz]; exact T.2.2.2.1
    have z3 : R.m (R.op t (R.op s t)) ≠ R.m (R.op s t) := by rw [mw]; exact z2
    have nw : R.m r ≠ R.m (R.op t (R.op s t)) := by rw [mw]; exact n
    constructor
    · rw [← lawC h nw z1 z3, third2 _ mz, lawC h n z1 z2]
    · rw [← lawC h (fun i => nw i.symm) z3 z1, third2 _ mz, lawC h (fun i => n i.symm) z2 z1]
  · exact ⟨third1 r e, third2 r e⟩
/-- **7.** What is made comes back exactly: for m = [s, t] and any c that it fires with, [c, [m, c]] = m. -/
theorem made_comes_back (h : R.Carries) (h' : R.CarriesFirst) {s t c : R.S} (o : R.m s ≠ R.m t) (n : R.m c ≠ R.m (R.op s t)) :
    R.op c (R.op (R.op s t) c) = R.op s t := by
  have mz : R.m (R.op s t) = third (R.m s) (R.m t) := R.m_op _ _ o
  rw [mz] at n
  have T := third_ne o
  have two : R.m c = R.m t ∨ R.m c = R.m s := by revert o n; cases R.m s <;> cases R.m t <;> cases R.m c <;> decide
  rcases two with e | e
  · have a : R.m s ≠ R.m c := by rw [e]; exact o
    have b : R.m c ≠ R.m (R.op s c) := by rw [R.m_op _ _ a, e]; exact T.2.2.1
    rw [← lawB h (s := s) (t := t) (c := c) o e.symm, lawA h (s := c) (t := R.op s c) (c := t) b e]
    exact ((round_alike h h' a).2 t (fun i => o i.symm)).2
  · have a : R.m t ≠ R.m c := by rw [e]; exact fun i => o i.symm
    have b : R.m s ≠ R.m (R.op t c) := by rw [R.m_op _ _ a, e]; revert o; cases R.m s <;> cases R.m t <;> decide
    rw [← lawA h (s := s) (t := t) (c := c) o e.symm, ← lawA' h' (s := s) (t := R.op t c) (c := c) b e.symm]
    exact ((round_alike h h' a).2 s (by exact o)).1
/-- what comes back -/
def Back (R : Reading) (s : R.S) : Prop := ∀ c, R.m c ≠ R.m s → R.op c (R.op s c) = s
/-- the part of the reading that comes back, started from what fires like x and like y -/
def back (R : Reading) (h : R.Carries) (h' : R.CarriesFirst) : Reading where
  S := { p : R.S × R.S // p.1 = p.2 ∧ R.Back p.1 }
  m := fun s => R.m s.1.1
  op := fun s t => if o : R.m s.1.1 ≠ R.m t.1.1 then ⟨(R.op s.1.1 t.1.1, R.op s.1.1 t.1.1), rfl, fun _ n => made_comes_back h h' o n⟩ else s
  m_op := fun s t o => by simp only [dif_pos o]; exact R.m_op _ _ o
  X := ⟨(R.op R.Y (R.op R.X R.Y), R.op R.Y (R.op R.X R.Y)), rfl, fun _ n => made_comes_back h h' (by rw [R.m_op _ _ (by rw [R.mX, R.mY]; decide), R.mX, R.mY]; decide) n⟩
  Y := ⟨(R.op R.X (R.op R.Y R.X), R.op R.X (R.op R.Y R.X)), rfl, fun _ n => made_comes_back h h' (by rw [R.m_op _ _ (by rw [R.mX, R.mY]; decide), R.mX, R.mY]; decide) n⟩
  mX := by
    have a : R.m R.X ≠ R.m R.Y := by rw [R.mX, R.mY]; decide
    show R.m (R.op R.Y (R.op R.X R.Y)) = _
    rw [← (round_alike h h' a).1, R.mX]
  mY := by
    have a : R.m R.Y ≠ R.m R.X := by rw [R.mX, R.mY]; decide
    show R.m (R.op R.X (R.op R.Y R.X)) = _
    rw [← (round_alike h h' a).1, R.mY]
theorem back_op (h : R.Carries) (h' : R.CarriesFirst) (s t : (R.back h h').S) (o : (R.back h h').m s ≠ (R.back h h').m t) :
    ((R.back h h').op s t).1.1 = R.op s.1.1 t.1.1 := by
  show (dite _ _ _ : { p : R.S × R.S // p.1 = p.2 ∧ R.Back p.1 }).1.1 = _
  rw [dif_pos (show R.m s.1.1 ≠ R.m t.1.1 from o)]
theorem back_ext (h : R.Carries) (h' : R.CarriesFirst) {s t : (R.back h h').S} (e : s.1.1 = t.1.1) : s = t := by
  apply Subtype.ext; exact Prod.ext e (by rw [← s.2.1, ← t.2.1]; exact e)
theorem back_turn (h : R.Carries) (h' : R.CarriesFirst) (c s : (R.back h h').S) : ((R.back h h').turn c s).1.1 = R.turn c.1.1 s.1.1 := by
  unfold turn
  by_cases e : (R.back h h').m s = (R.back h h').m c
  · rw [if_pos e, if_pos (show R.m s.1.1 = R.m c.1.1 from e)]
  · rw [if_neg e, if_neg (show ¬ R.m s.1.1 = R.m c.1.1 from e)]; exact back_op h h' s c e
theorem turn_mean (c : R.S) {s t : R.S} (o : R.m s ≠ R.m t) : R.m (R.turn c s) ≠ R.m (R.turn c t) := by
  unfold turn
  by_cases a : R.m s = R.m c
  · by_cases b : R.m t = R.m c
    · exact absurd (a.trans b.symm) o
    · rw [if_pos a, if_neg b, R.m_op _ _ b]; revert o a b; cases R.m s <;> cases R.m t <;> cases R.m c <;> decide
  · by_cases b : R.m t = R.m c
    · rw [if_neg a, if_pos b, R.m_op _ _ a]; revert o a b; cases R.m s <;> cases R.m t <;> cases R.m c <;> decide
    · rw [if_neg a, if_neg b, R.m_op _ _ a, R.m_op _ _ b]; revert o a b; cases R.m s <;> cases R.m t <;> cases R.m c <;> decide
theorem back_carries (h : R.Carries) (h' : R.CarriesFirst) : (R.back h h').Carries := fun c s t o => by
  apply back_ext h h'
  have o2 : (R.back h h').m ((R.back h h').turn c s) ≠ (R.back h h').m ((R.back h h').turn c t) := turn_mean (R := R.back h h') c o
  rw [back_turn, back_op h h' s t o, back_op h h' _ _ o2, back_turn, back_turn]; exact h _ _ _ o
/-- on what comes back, nothing is lost -/
theorem back_keeps (h : R.Carries) (h' : R.CarriesFirst) : (R.back h h').KeepsSecond := fun s t t' o o' i => by
  apply back_ext h h'
  have j : R.op s.1.1 t.1.1 = R.op s.1.1 t'.1.1 := by rw [← back_op h h' s t o, ← back_op h h' s t' o', i]
  have a := t.2.2 s.1.1 o
  have b := t'.2.2 s.1.1 o'
  rw [lawA h (s := s.1.1) (t := t.1.1) (c := s.1.1) o rfl] at a
  rw [lawA h (s := s.1.1) (t := t'.1.1) (c := s.1.1) o' rfl] at b
  rw [← a, ← b, j]
/-- each thing fires like its copy in the part that comes back, and a made thing is its copy -/
theorem copy (h : R.Carries) (h' : R.CarriesFirst) (d : Th) (m : Made d) :
    R.Alike ((R.back h h').say d).1.1 (R.say d) ∧ ∀ u v, d = .made u v → R.say d = ((R.back h h').say d).1.1 := by
  have flip : ∀ {s w : R.S}, R.Alike s w → R.Alike w s := fun a => ⟨a.1.symm, fun r n => by
    have k := a.2 r (by rw [a.1]; exact n); exact ⟨k.1.symm, k.2.symm⟩⟩
  have a : R.m R.X ≠ R.m R.Y := by rw [R.mX, R.mY]; decide
  induction m with
  | x => exact ⟨flip (round_alike h h' a), fun _ _ i => Th.noConfusion i⟩
  | y => exact ⟨flip (round_alike h h' (fun i => a i.symm)), fun _ _ i => Th.noConfusion i⟩
  | fire u v mu mv o iu iv =>
    have ou : R.m (R.say u) ≠ R.m (R.say v) := by rw [R.say_mean u mu, R.say_mean v mv]; exact o
    have ob : (R.back h h').m ((R.back h h').say u) ≠ (R.back h h').m ((R.back h h').say v) := by
      rw [(R.back h h').say_mean u mu, (R.back h h').say_mean v mv]; exact o
    have e : R.say (.made u v) = ((R.back h h').say (.made u v)).1.1 := by
      show R.op (R.say u) (R.say v) = ((R.back h h').op _ _).1.1
      rw [back_op h h' _ _ ob, ((iu.1).2 (R.say v) (by rw [iu.1.1]; exact fun i => ou i.symm)).2]
      exact ((iv.1).2 _ (fun i => ou (iu.1.1.symm.trans (i.trans iv.1.1)))).1
    exact ⟨by rw [e]; exact ⟨rfl, fun _ _ => ⟨rfl, rfl⟩⟩, fun _ _ _ => e⟩
/-- **8. Meaning, sign, and made or not.** Any reading that lasts and whose turn carries firing to firing from both sides says the same of two made things with one meaning and
one sign. Nothing is asked about loss. -/
theorem made_things_alike (h : R.Carries) (h' : R.CarriesFirst) (u v u' v' : Th) (md : Made (.made u v)) (me : Made (.made u' v'))
    (a : mean (.made u v) = mean (.made u' v')) (b : rd (.made u v) = rd (.made u' v')) : R.say (.made u v) = R.say (.made u' v') := by
  rw [(copy h h' _ md).2 _ _ rfl, (copy h h' _ me).2 _ _ rfl, read_alike (back_carries h h') (back_keeps h h') _ _ md me a b]
end Reading
/-- the sign, and whether the thing was made -/
def signAndMade : Reading where
  S := M × Bool × Bool
  m := fun s => s.1
  op := fun s t => (third s.1 t.1, xor (xor s.2.1 t.2.1) (sign s.1 t.1), true)
  m_op := fun _ _ _ => rfl
  X := (.x, false, false)
  Y := (.y, false, false)
  mX := rfl
  mY := rfl
/-- **9.** It meets both demands, and it tells x from the made thing with the meaning and the sign of x. So the three are reached. -/
theorem it_meets_both : signAndMade.Carries ∧ signAndMade.CarriesFirst ∧
    signAndMade.say .x ≠ signAndMade.say (.made .y (.made .x .y)) ∧ mean (.made .y (.made .x .y)) = mean .x ∧ rd (.made .y (.made .x .y)) = rd .x := by
  refine ⟨?_, ?_, fun i => Bool.noConfusion (congrArg (fun p : M × Bool × Bool => p.2.2) i), rfl, rfl⟩
  · rintro ⟨c, g, g'⟩ ⟨s, e, e'⟩ ⟨t, f, f'⟩ o
    revert o; cases c <;> cases s <;> cases t <;> first | exact fun o => absurd rfl o | (intro _; cases g <;> cases e <;> cases f <;> rfl)
  · rintro ⟨c, g, g'⟩ ⟨s, e, e'⟩ ⟨t, f, f'⟩ o
    revert o; cases c <;> cases s <;> cases t <;> first | exact fun o => absurd rfl o | (intro _; cases g <;> cases e <;> cases f <;> rfl)
/-- which start item stands first of all in a thing -/
def firstOfAll : Reading where
  S := M × Bool
  m := fun s => s.1
  op := fun s t => (third s.1 t.1, s.2)
  m_op := fun _ _ _ => rfl
  X := (.x, false)
  Y := (.y, true)
  mX := rfl
  mY := rfl
/-- **10.** It carries from one side and not from the other. So it favours a side. -/
theorem first_favours_a_side : firstOfAll.Carries ∧ ¬ firstOfAll.CarriesFirst := by
  refine ⟨?_, fun h => ?_⟩
  · rintro ⟨c, g⟩ ⟨s, e⟩ ⟨t, f⟩ o
    revert o; cases c <;> cases s <;> cases t <;> first | exact fun o => absurd rfl o | exact fun _ => rfl
  · have k : ((M.z, false) : M × Bool) = (.z, true) := h (.z, true) (.x, false) (.y, false) (fun i => M.noConfusion (show M.x = M.y from i))
    exact Bool.noConfusion (congrArg Prod.snd k)
end TwoIsForced
'''
assert s.count("end TwoIsForced\n")==1 and 'made_things_alike' not in s
s=s.replace("end TwoIsForced\n",new).rstrip('\n')+"\n"+"\n".join("#print axioms TwoIsForced."+x for x in ("Reading.round_alike","Reading.made_comes_back","Reading.made_things_alike","it_meets_both","first_favours_a_side"))+"\n"
open('/tmp/claude-0/s/503938981348/scratchpad/work/ground/s92/Two2.lean','w',encoding='utf8').write(s)
