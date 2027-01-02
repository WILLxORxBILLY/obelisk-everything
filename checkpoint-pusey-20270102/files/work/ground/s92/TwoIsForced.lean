/-! # Two is forced. Lean 4.15.0, core only. Agent-written, Dec 28, 2026.
Steps 104 to 108 ask what a one-bit reading of how things were made can be. Here nothing is said about how many answers there are. The answers may be of any kind,
and as many as one likes. One pair, x and y, fired again and again. -/
namespace TwoIsForced
inductive M where
  | x | y | z
deriving DecidableEq
inductive Th where
  | x | y
  | made (u v : Th)
/-- the third meaning; for two alike the value is not used -/
def third : M → M → M
  | .x, .y => .z | .y, .x => .z | .y, .z => .x | .z, .y => .x | .z, .x => .y | .x, .z => .y
  | p, _ => p
def mean : Th → M
  | .x => .x
  | .y => .y
  | .made u v => third (mean u) (mean v)
/-- what firing makes: only two of other meaning fire -/
inductive Made : Th → Prop
  | x : Made .x
  | y : Made .y
  | fire (u v : Th) : Made u → Made v → mean u ≠ mean v → Made (.made u v)
def nx : M → M
  | .x => .y | .y => .z | .z => .x
/-- the sign (step 104): 1 when the pair fires against the round x, y, z -/
def sign (p r : M) : Bool := decide (p = nx r)
def rd : Th → Bool
  | .x => false
  | .y => false
  | .made u v => xor (xor (rd u) (rd v)) (sign (mean u) (mean v))
/-- A reading: S is what it can say of a thing, of any size, with the meaning among it. `op` says it lasts: what is said of [u, v] follows from what is said of u and of v. -/
structure Reading where
  S : Type
  m : S → M
  op : S → S → S
  m_op : ∀ s t, m s ≠ m t → m (op s t) = third (m s) (m t)
  X : S
  Y : S
  mX : m X = .x
  mY : m Y = .y
namespace Reading
variable (R : Reading)
/-- the turn by c: what is other to c is fired with c, the rest stays (F18) -/
def turn (c s : R.S) : R.S := if R.m s = R.m c then s else R.op s c
/-- the turn carries firing to firing -/
def Carries : Prop := ∀ c s t, R.m s ≠ R.m t → R.turn c (R.op s t) = R.op (R.turn c s) (R.turn c t)
/-- nothing is lost: the made thing and its first maker give back the second -/
def KeepsSecond : Prop := ∀ s t t', R.m s ≠ R.m t → R.m s ≠ R.m t' → R.op s t = R.op s t' → t = t'
def say : Th → R.S
  | .x => R.X
  | .y => R.Y
  | .made u v => R.op (say u) (say v)
theorem say_mean (d : Th) (h : Made d) : R.m (R.say d) = mean d := by
  induction h with
  | x => exact R.mX
  | y => exact R.mY
  | fire u v _ _ o iu iv => simp only [say, mean]; rw [R.m_op _ _ (by rw [iu, iv]; exact o), iu, iv]
variable {R}
/-! The turn law, case by case: c means what s means, what t means, or the third. -/
theorem lawA (h : R.Carries) {s t c : R.S} (o : R.m s ≠ R.m t) (e : R.m s = R.m c) : R.op s (R.op t c) = R.op (R.op s t) c := by
  have k := h c s t o
  have n : R.m (R.op s t) ≠ R.m c := by rw [R.m_op _ _ o, ← e]; revert o; cases R.m s <;> cases R.m t <;> decide
  have o' : R.m t ≠ R.m c := by rw [← e]; exact fun i => o i.symm
  simp only [turn, if_neg n, if_pos e, if_neg o'] at k; exact k.symm
theorem lawB (h : R.Carries) {s t c : R.S} (o : R.m s ≠ R.m t) (e : R.m t = R.m c) : R.op (R.op s c) t = R.op (R.op s t) c := by
  have k := h c s t o
  have n : R.m (R.op s t) ≠ R.m c := by rw [R.m_op _ _ o, ← e]; revert o; cases R.m s <;> cases R.m t <;> decide
  have o' : R.m s ≠ R.m c := by rw [← e]; exact o
  simp only [turn, if_neg n, if_pos e, if_neg o'] at k; exact k.symm
theorem lawC (h : R.Carries) {s t c : R.S} (o : R.m s ≠ R.m t) (a : R.m s ≠ R.m c) (b : R.m t ≠ R.m c) : R.op (R.op s c) (R.op t c) = R.op s t := by
  have k := h c s t o
  have n : R.m (R.op s t) = R.m c := by rw [R.m_op _ _ o]; revert o a b; cases R.m s <;> cases R.m t <;> cases R.m c <;> decide
  simp only [turn, if_pos n, if_neg a, if_neg b] at k; exact k.symm
/-- **1. The round is forced.** For any two that fire, t with [s, t] gives s back. -/
theorem round (h : R.Carries) (l : R.KeepsSecond) {s t : R.S} (o : R.m s ≠ R.m t) : R.op t (R.op s t) = s := by
  have o' : R.m t ≠ R.m s := fun i => o i.symm
  have mst := R.m_op _ _ o; have mts := R.m_op _ _ o'
  have n1 : R.m (R.op s t) ≠ R.m s := by rw [mst]; revert o; cases R.m s <;> cases R.m t <;> decide
  have n2 : R.m (R.op s t) ≠ R.m t := by rw [mst]; revert o; cases R.m s <;> cases R.m t <;> decide
  have n3 : R.m t ≠ R.m (R.op s t) := fun i => n2 i.symm
  have mt : R.m (R.op t (R.op s t)) = R.m s := by rw [R.m_op _ _ n3, mst]; revert o; cases R.m s <;> cases R.m t <;> decide
  -- [z, [t, z]] = [s, [t, s]] = [z, s], with z = [s, t]
  have c1 : R.op (R.op s t) (R.op (R.op t s) t) = R.op s (R.op t s) := by
    have n4 : R.m s ≠ R.m (R.op t s) := by rw [mts]; revert o; cases R.m s <;> cases R.m t <;> decide
    have n5 : R.m (R.op t s) ≠ R.m t := by rw [mts]; revert o; cases R.m s <;> cases R.m t <;> decide
    exact lawC h n4 o n5
  have c2 : R.op (R.op t s) t = R.op t (R.op s t) := (lawA h o' rfl).symm
  have c3 : R.op s (R.op t s) = R.op (R.op s t) s := lawA h o rfl
  rw [c2, c3] at c1
  exact l _ _ _ (by rw [mt]; exact n1) n1 c1
/-- what is said of a thing with meaning p and sign e -/
def val (R : Reading) : M → Bool → R.S
  | .x, false => R.X
  | .y, false => R.Y
  | .z, false => R.op R.X R.Y
  | .z, true => R.op R.Y R.X
  | .x, true => R.op (R.op R.X R.Y) R.Y
  | .y, true => R.op R.X (R.op R.X R.Y)
theorem m_val (R : Reading) (p : M) (e : Bool) : R.m (val R p e) = p := by
  have o : R.m R.X ≠ R.m R.Y := by rw [R.mX, R.mY]; decide
  have o' : R.m R.Y ≠ R.m R.X := fun i => o i.symm
  have a : R.m (R.op R.X R.Y) = .z := by rw [R.m_op _ _ o, R.mX, R.mY]; rfl
  have b : R.m (R.op R.Y R.X) = .z := by rw [R.m_op _ _ o', R.mX, R.mY]; rfl
  cases p <;> cases e
  · exact R.mX
  · show R.m (R.op (R.op R.X R.Y) R.Y) = _; rw [R.m_op _ _ (by rw [a, R.mY]; decide), a, R.mY]; rfl
  · exact R.mY
  · show R.m (R.op R.X (R.op R.X R.Y)) = _; rw [R.m_op _ _ (by rw [a, R.mX]; decide), a, R.mX]; rfl
  · exact a
  · exact b
/-- **2. The whole table is forced:** six, and what fires is said by the meanings and the sign. -/
theorem table (h : R.Carries) (l : R.KeepsSecond) (p r : M) (o : p ≠ r) (e f : Bool) :
    R.op (val R p e) (val R r f) = val R (third p r) (xor (xor e f) (sign p r)) := by
  have ne : ∀ {p r : M} (_ : p ≠ r) (e f : Bool), R.m (val R p e) ≠ R.m (val R r f) := fun o e f => by rw [m_val, m_val]; exact o
  -- if [s, t] = w then [t, w] = s and [w, s] = t
  have c1 : ∀ {p r : M} (_ : p ≠ r) (e f : Bool) {w : R.S}, R.op (val R p e) (val R r f) = w → R.op (val R r f) w = val R p e :=
    fun o e f _ i => by rw [← i]; exact round h l (ne o e f)
  have xy : R.op (val R .x false) (val R .y false) = val R .z false := rfl
  have yz := c1 (by decide) false false xy
  have zx := c1 (by decide) false false yz
  have yx : R.op (val R .y false) (val R .x false) = val R .z true := rfl
  have xZ := c1 (by decide) false false yx
  have Zy := c1 (by decide) false true xZ
  have zy : R.op (val R .z false) (val R .y false) = val R .x true := rfl
  have yX := c1 (by decide) false false zy
  have Xz := c1 (by decide) false true yX
  have xz : R.op (val R .x false) (val R .z false) = val R .y true := rfl
  have zY := c1 (by decide) false false xz
  have Yx := c1 (by decide) false true zY
  have Zx : R.op (val R .z true) (val R .x false) = val R .y true := by
    have k := lawC h (s := val R .z true) (t := val R .x false) (c := val R .y false) (ne (by decide) _ _) (ne (by decide) _ _) (ne (by decide) _ _)
    rw [Zy, xy, xz] at k; exact k.symm
  have xY := c1 (by decide) true false Zx
  have YZ := c1 (by decide) false true xY
  have yZ : R.op (val R .y false) (val R .z true) = val R .x true := by
    have k := lawC h (s := val R .z false) (t := val R .y false) (c := val R .x false) (ne (by decide) _ _) (ne (by decide) _ _) (ne (by decide) _ _)
    rw [zx, yx, zy] at k; exact k
  have ZX := c1 (by decide) false true yZ
  have Xy := c1 (by decide) true true ZX
  have XY : R.op (val R .x true) (val R .y true) = val R .z false := by
    have k := lawB h (s := val R .z false) (t := val R .y true) (c := val R .y false) (ne (by decide) _ _) (by rw [m_val, m_val])
    rw [zy, zY, xy] at k; exact k
  have Yz := c1 (by decide) true true XY
  have zX := c1 (by decide) true false Yz
  have YX : R.op (val R .y true) (val R .x true) = val R .z true := by
    have k := lawB h (s := val R .z true) (t := val R .x true) (c := val R .x false) (ne (by decide) _ _) (by rw [m_val, m_val])
    rw [Zx, ZX, yx] at k; exact k
  have XZ := c1 (by decide) true true YX
  have ZY := c1 (by decide) true true XZ
  cases p <;> cases r <;> first | exact absurd rfl o | (cases e <;> cases f <;> assumption)
/-- **3. Two is forced.** Any reading that lasts, whose turn carries firing to firing, and that keeps the second maker, says of a made thing only what its meaning and its
sign say: two things with one meaning and one sign are read alike. So there are at most two answers for each meaning. -/
theorem only_meaning_and_sign (h : R.Carries) (l : R.KeepsSecond) (d : Th) (m : Made d) : R.say d = val R (mean d) (rd d) := by
  induction m with
  | x => rfl
  | y => rfl
  | fire u v _ _ o iu iv => simp only [say, mean, rd]; rw [iu, iv]; exact table h l _ _ o _ _
theorem read_alike (h : R.Carries) (l : R.KeepsSecond) (d e : Th) (md : Made d) (me : Made e) (a : mean d = mean e) (b : rd d = rd e) : R.say d = R.say e := by
  rw [only_meaning_and_sign h l d md, only_meaning_and_sign h l e me, a, b]
end Reading
/-! ## The sign is such a reading, and each demand is needed -/
def signReading : Reading where
  S := M × Bool
  m := fun s => s.1
  op := fun s t => (third s.1 t.1, xor (xor s.2 t.2) (sign s.1 t.1))
  m_op := fun _ _ _ => rfl
  X := (.x, false)
  Y := (.y, false)
  mX := rfl
  mY := rfl
/-- **4.** The sign meets both demands, so two are reached. -/
theorem the_sign_meets_them : signReading.Carries ∧ signReading.KeepsSecond := by
  refine ⟨?_, ?_⟩
  · rintro ⟨c, g⟩ ⟨s, e⟩ ⟨t, f⟩ o
    revert o; cases c <;> cases s <;> cases t <;> first | exact fun o => absurd rfl o | (intro _; cases g <;> cases e <;> cases f <;> rfl)
  · rintro ⟨s, e⟩ ⟨t, f⟩ ⟨t', f'⟩ o o' i
    have o1 : s ≠ t := o
    have o2 : s ≠ t' := o'
    have i1 : third s t = third s t' := congrArg Prod.fst (show ((third s t, xor (xor e f) (sign s t)) : M × Bool) = (third s t', xor (xor e f') (sign s t')) from i)
    have i2 : xor (xor e f) (sign s t) = xor (xor e f') (sign s t') :=
      congrArg Prod.snd (show ((third s t, xor (xor e f) (sign s t)) : M × Bool) = (third s t', xor (xor e f') (sign s t')) from i)
    show ((t, f) : M × Bool) = (t', f')
    revert o1 o2 i1 i2; cases s <;> cases t <;> cases t' <;> cases e <;> cases f <;> cases f' <;> decide
/-- how many firings are behind a thing, by threes: it lasts and keeps the second maker, and the turn does not carry -/
def byThrees : Reading where
  S := M × Fin 3
  m := fun s => s.1
  op := fun s t => (third s.1 t.1, s.2 + t.2 + 1)
  m_op := fun _ _ _ => rfl
  X := (.x, 0)
  Y := (.y, 0)
  mX := rfl
  mY := rfl
/-- **5. Without the turn's demand more is left:** three answers for one meaning. -/
theorem without_the_turn : byThrees.KeepsSecond ∧ ¬ byThrees.Carries ∧
    byThrees.say .x = (.x, 0) ∧ byThrees.say (.made (.made .x .y) .y) = (.x, 2) ∧ byThrees.say (.made (.made (.made (.made .x .y) .y) .y) .y) = (.x, 1) := by
  refine ⟨?_, fun h => ?_, rfl, rfl, rfl⟩
  · rintro ⟨s, e⟩ ⟨t, f⟩ ⟨t', f'⟩ o o' i
    have o1 : s ≠ t := o
    have o2 : s ≠ t' := o'
    have i0 : ((third s t, e + f + 1) : M × Fin 3) = (third s t', e + f' + 1) := i
    have i1 : third s t = third s t' := congrArg Prod.fst i0
    have i2 : e + f + 1 = e + f' + 1 := congrArg Prod.snd i0
    have k : ∀ e f f' : Fin 3, e + f + 1 = e + f' + 1 → f = f' := by decide
    have j := k e f f' i2; subst j
    show ((t, f) : M × Fin 3) = (t', f)
    have : t = t' := by revert o1 o2 i1; cases s <;> cases t <;> cases t' <;> decide
    rw [this]
  · have k : (((.z, 1) : M × Fin 3)) = (.z, 0) := h (.z, 0) (.x, 0) (.y, 0) (fun i => M.noConfusion (show M.x = M.y from i))
    exact absurd (congrArg Prod.snd k) (by decide)
end TwoIsForced
#print axioms TwoIsForced.Reading.round
#print axioms TwoIsForced.Reading.table
#print axioms TwoIsForced.Reading.only_meaning_and_sign
#print axioms TwoIsForced.Reading.read_alike
#print axioms TwoIsForced.the_sign_meets_them
#print axioms TwoIsForced.without_the_turn
