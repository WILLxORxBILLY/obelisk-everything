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
/-! ## Nothing is asked about loss, but no side is favoured (CHAIN step 112)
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
/-! ## Any view at all: its state lasts, so "it lasts" is no demand (CHAIN step 120)
In `OneState` the view is also asked about [u, v] with u and v of one meaning, which never fire. The dummy value there, `third p p = p`, depends on the meanings alone. `any_view_made`
below takes these cases away: its demand and its result speak only of made things and of firings that can take place. -/
section AnyView
variable {A : Type} (W : Th → A)
/-- fire on, one after the other: each entry is a thing and the side on which it stands -/
def onward : List (Bool × Th) → Th → Th
  | [], d => d
  | (false, v) :: l, d => onward l (.made d v)
  | (true, v) :: l, d => onward l (.made v d)
/-- two things with one meaning are in one state when the view answers alike after every way of firing on (made after F21 and F22) -/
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
/-! ### The same, asked only of what can be made
Above, the view answers on every expression, also on [u, v] with u and v of one meaning, which never fire. Here such expressions play no part. -/
/-- put a made thing in the place of each expression; what is made stays as it is -/
def fix : Th → Th
  | .x => .x
  | .y => .y
  | .made u v => if mean (fix u) = mean (fix v) then fix u else .made (fix u) (fix v)
theorem third_self (p : M) : third p p = p := by cases p <;> rfl
theorem fix_mean (d : Th) : mean (fix d) = mean d := by
  induction d with
  | x => rfl
  | y => rfl
  | made u v iu iv =>
    unfold fix; by_cases e : mean (fix u) = mean (fix v)
    · rw [if_pos e]; show _ = third _ _; rw [← iu, ← iv, ← e, third_self]
    · rw [if_neg e]; show third _ _ = third _ _; rw [iu, iv]
theorem fix_made (d : Th) : Made (fix d) := by
  induction d with
  | x => exact .x
  | y => exact .y
  | made u v iu iv =>
    unfold fix; by_cases e : mean (fix u) = mean (fix v)
    · rw [if_pos e]; exact iu
    · rw [if_neg e]; exact .fire _ _ iu iv e
theorem fix_same (d : Th) (m : Made d) : fix d = d := by
  induction m with
  | x => rfl
  | y => rfl
  | fire u v _ _ o iu iv => unfold fix; rw [iu, iv, if_neg o]
/-- a run of firings that can take place from a thing of meaning p: each entry is made, and other to what is there -/
def Can : List (Bool × Th) → M → Prop
  | [], _ => True
  | (false, v) :: l, p => Made v ∧ p ≠ mean v ∧ Can l (third p (mean v))
  | (true, v) :: l, p => Made v ∧ mean v ≠ p ∧ Can l (third (mean v) p)
/-- one meaning, and the view answers alike after every run of firings that can take place -/
def OneStateMade (d e : Th) : Prop := mean d = mean e ∧ ∀ l, Can l (mean d) → W (onward l d) = W (onward l e)
theorem to_fix (l : List (Bool × Th)) : ∀ d e : Th, Made (fix d) → OneStateMade W (fix d) (fix e) → W (fix (onward l d)) = W (fix (onward l e)) := by
  induction l with
  | nil => exact fun d e _ h => h.2 [] trivial
  | cons a l ih =>
    intro d e md h
    obtain ⟨side, v⟩ := a
    cases side with
    | false =>
      refine ih (.made d v) (.made e v) (fix_made _) ?_
      show OneStateMade W (if _ then _ else _) (if _ then _ else _)
      by_cases o : mean (fix d) = mean (fix v)
      · rw [if_pos o, if_pos (h.1.symm.trans o)]; exact h
      · rw [if_neg o, if_neg (fun k => o (h.1.trans k))]
        exact ⟨by show third _ _ = third _ _; rw [h.1], fun k c => h.2 ((false, fix v) :: k) ⟨fix_made v, o, c⟩⟩
    | true =>
      refine ih (.made v d) (.made v e) (fix_made _) ?_
      show OneStateMade W (if _ then _ else _) (if _ then _ else _)
      by_cases o : mean (fix v) = mean (fix d)
      · rw [if_pos o, if_pos (o.trans h.1)]; exact ⟨rfl, fun _ _ => rfl⟩
      · rw [if_neg o, if_neg (fun k => o (k.trans h.1.symm))]
        exact ⟨by show third _ _ = third _ _; rw [h.1], fun k c => h.2 ((true, fix v) :: k) ⟨fix_made v, o, c⟩⟩
/-- **The one demand, asked only of made things and of firings that can take place.** -/
structure GoesWithTurnsMade : Prop where
  second : ∀ c u v, Made c → Made u → Made v → mean u ≠ mean v → OneStateMade W (turned c (.made u v)) (.made (turned c u) (turned c v))
  first : ∀ c u v, Made c → Made u → Made v → mean u ≠ mean v → OneStateMade W (turnedFirst c (.made u v)) (.made (turnedFirst c u) (turnedFirst c v))
theorem turn_ne (c : M) {p r : M} (o : p ≠ r) : (if p = c then p else third p c) ≠ (if r = c then r else third r c) := by
  revert o; cases c <;> cases p <;> cases r <;> decide
theorem turn_ne' (c : M) {p r : M} (o : p ≠ r) : (if p = c then p else third c p) ≠ (if r = c then r else third c r) := by
  revert o; cases c <;> cases p <;> cases r <;> decide
theorem goes_fix (h : GoesWithTurnsMade W) : GoesWithTurns (fun d => W (fix d)) := by
  have ft : ∀ c d, fix (turned c d) = turned (fix c) (fix d) := fun c d => by
    unfold turned; rw [fix_mean, fix_mean]
    by_cases e : mean d = mean c
    · rw [if_pos e, if_pos e]
    · rw [if_neg e, if_neg e]; show (if _ then _ else _) = _; rw [if_neg (by rw [fix_mean, fix_mean]; exact e)]
  have ft' : ∀ c d, fix (turnedFirst c d) = turnedFirst (fix c) (fix d) := fun c d => by
    unfold turnedFirst; rw [fix_mean, fix_mean]
    by_cases e : mean d = mean c
    · rw [if_pos e, if_pos e]
    · rw [if_neg e, if_neg e]; show (if _ then _ else _) = _; rw [if_neg (by rw [fix_mean, fix_mean]; exact fun k => e k.symm)]
  have fm : ∀ u v, mean u ≠ mean v → fix (.made u v) = .made (fix u) (fix v) := fun u v o => by
    show (if _ then _ else _) = _; rw [if_neg (by rw [fix_mean, fix_mean]; exact o)]
  have mt : ∀ c d, mean (turned c d) = if mean d = mean c then mean d else third (mean d) (mean c) := fun c d => by unfold turned; split <;> rfl
  have mt' : ∀ c d, mean (turnedFirst c d) = if mean d = mean c then mean d else third (mean c) (mean d) := fun c d => by unfold turnedFirst; split <;> rfl
  constructor
  · intro c u v o
    have o2 : mean (turned c u) ≠ mean (turned c v) := by rw [mt, mt]; exact turn_ne _ o
    have k := h.second (fix c) (fix u) (fix v) (fix_made c) (fix_made u) (fix_made v) (by rw [fix_mean, fix_mean]; exact o)
    rw [← fm u v o, ← ft, ← ft, ← ft, ← fm _ _ o2] at k
    exact ⟨by rw [← fix_mean, k.1, fix_mean], fun l => to_fix W l _ _ (fix_made _) k⟩
  · intro c u v o
    have o2 : mean (turnedFirst c u) ≠ mean (turnedFirst c v) := by rw [mt', mt']; exact turn_ne' _ o
    have k := h.first (fix c) (fix u) (fix v) (fix_made c) (fix_made u) (fix_made v) (by rw [fix_mean, fix_mean]; exact o)
    rw [← fm u v o, ← ft', ← ft', ← ft', ← fm _ _ o2] at k
    exact ⟨by rw [← fix_mean, k.1, fix_mean], fun l => to_fix W l _ _ (fix_made _) k⟩
theorem onward_made (l : List (Bool × Th)) : ∀ d, Made d → Can l (mean d) → Made (onward l d) := by
  induction l with
  | nil => exact fun d m _ => m
  | cons a l ih =>
    intro d m c
    obtain ⟨side, v⟩ := a
    cases side with
    | false => exact ih _ (.fire _ _ m c.1 c.2.1) c.2.2
    | true => exact ih _ (.fire _ _ c.1 m c.2.1) c.2.2
/-- **12b. One demand is enough, asked only of what can be made.** -/
theorem any_view_made (h : GoesWithTurnsMade W) (u v u' v' : Th) (md : Made (.made u v)) (me : Made (.made u' v'))
    (a : mean (.made u v) = mean (.made u' v')) (b : rd (.made u v) = rd (.made u' v')) : OneStateMade W (.made u v) (.made u' v') := by
  refine ⟨a, fun l c => ?_⟩
  have k := (any_view (fun d => W (fix d)) (goes_fix W h) u v u' v' md me a b).2 l
  have k' : W (fix (onward l (.made u v))) = W (fix (onward l (.made u' v'))) := k
  rw [fix_same _ (onward_made l _ md c), fix_same _ (onward_made l _ me (by rw [← a]; exact c))] at k'; exact k'
end AnyView
/-! ## How many such readings there are -/
namespace Reading
variable {R : Reading}
/-- **13. The sign is read everywhere or nowhere.** If two made things with one meaning and other signs are read alike, all made things with one meaning are read alike. -/
theorem alike_once (h : R.Carries) (h' : R.CarriesFirst) (u v u' v' : Th) (md : Made (.made u v)) (me : Made (.made u' v'))
    (mm : mean (.made u' v') = mean (.made u v)) (rr : rd (.made u' v') = !rd (.made u v))
    (same : R.say (.made u v) = R.say (.made u' v')) (d d' e e' : Th) (m1 : Made (.made d e)) (m2 : Made (.made d' e')) (a : mean (.made d e) = mean (.made d' e')) :
    R.say (.made d e) = R.say (.made d' e') := by
  have hb := back_carries h h'
  have kb := back_keeps h h'
  have sv : ∀ u v, Made (.made u v) → R.say (.made u v) = (val (R.back h h') (mean (.made u v)) (rd (.made u v))).1.1 := fun u v m => by
    rw [(copy h h' _ m).2 _ _ rfl, only_meaning_and_sign hb kb _ m]
  -- one meaning whose two signs are read alike
  have one : ∃ p, val (R.back h h') p false = val (R.back h h') p true := by
    refine ⟨mean (.made u v), ?_⟩
    have k := back_ext h h' (s := val _ _ _) (t := val _ _ _) ((sv u v md).symm.trans (same.trans (sv u' v' me)))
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
theorem swapped_sign (u v : Th) (o : mean u ≠ mean v) : mean (.made v u) = mean (.made u v) ∧ rd (.made v u) = !rd (.made u v) := by
  constructor
  · show third _ _ = third _ _; revert o; cases mean u <;> cases mean v <;> decide
  · show xor (xor _ _) (sign _ _) = !(xor (xor _ _) (sign _ _)); revert o; cases rd u <;> cases rd v <;> cases mean u <;> cases mean v <;> decide
/-- The same, for [u, v] and [v, u]. -/
theorem sign_all_or_none (h : R.Carries) (h' : R.CarriesFirst) (u v : Th) (md : Made (.made u v)) (me : Made (.made v u)) (o : mean u ≠ mean v)
    (same : R.say (.made u v) = R.say (.made v u)) (d d' e e' : Th) (m1 : Made (.made d e)) (m2 : Made (.made d' e')) (a : mean (.made d e) = mean (.made d' e')) :
    R.say (.made d e) = R.say (.made d' e') :=
  alike_once h h' u v v u md me (swapped_sign u v o).1 (swapped_sign u v o).2 same d d' e e' m1 m2 a
/-- **13b. Two or four (CHAIN step 122).** If one made thing turned twice by one c is read as the thing again, then no sign is read at all. So the turns come back after two for all
made things, or after four and not after two for all. -/
theorem twice_is_nothing (h : R.Carries) (h' : R.CarriesFirst) (u v c : Th) (md : Made (.made u v)) (mc : Made c) (o : mean (.made u v) ≠ mean c)
    (same : R.say (.made u v) = R.say (.made (.made (.made u v) c) c)) (d d' e e' : Th) (m1 : Made (.made d e)) (m2 : Made (.made d' e'))
    (a : mean (.made d e) = mean (.made d' e')) : R.say (.made d e) = R.say (.made d' e') := by
  have o1 : mean (.made (.made u v) c) ≠ mean c := by show third (mean (.made u v)) (mean c) ≠ _; revert o; cases mean (.made u v) <;> cases mean c <;> decide
  refine alike_once h h' u v (.made (.made u v) c) c md (.fire _ _ (.fire _ _ md mc o) mc o1) ?_ ?_ same d d' e e' m1 m2 a
  · show third (third (mean (.made u v)) (mean c)) (mean c) = _; revert o; cases mean (.made u v) <;> cases mean c <;> decide
  · show xor (xor (xor (xor (rd (.made u v)) (rd c)) (sign (mean (.made u v)) (mean c))) (rd c)) (sign (third (mean (.made u v)) (mean c)) (mean c)) = _
    revert o; cases mean (.made u v) <;> cases mean c <;> cases rd (.made u v) <;> cases rd c <;> decide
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
/-- **14b. All that is left of a way round (CHAIN step 126).** Take any two ways to come back from x to the meaning and the sign of x, by whatever firings, however many. They are read
alike. So a view can tell at most that x is not one of them: that something happened, and not what, how often or in which order. -/
theorem only_that_it_happened (h : R.Carries) (h' : R.CarriesFirst) (u v u' v' : Th) (md : Made (.made u v)) (me : Made (.made u' v'))
    (a : mean (.made u v) = mean .x) (a' : mean (.made u' v') = mean .x) (b : rd (.made u v) = rd .x) (b' : rd (.made u' v') = rd .x) :
    R.say (.made u v) = R.say (.made u' v') :=
  made_things_alike h h' u v u' v' md me (a.trans a'.symm) (b.trans b'.symm)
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
#print axioms TwoIsForced.Reading.round
#print axioms TwoIsForced.Reading.table
#print axioms TwoIsForced.Reading.only_meaning_and_sign
#print axioms TwoIsForced.Reading.read_alike
#print axioms TwoIsForced.the_sign_meets_them
#print axioms TwoIsForced.without_the_turn
#print axioms TwoIsForced.Reading.round_alike
#print axioms TwoIsForced.Reading.made_comes_back
#print axioms TwoIsForced.Reading.made_things_alike
#print axioms TwoIsForced.it_meets_both
#print axioms TwoIsForced.first_favours_a_side
#print axioms TwoIsForced.state_lasts
#print axioms TwoIsForced.any_view
#print axioms TwoIsForced.any_view_made
#print axioms TwoIsForced.Reading.sign_all_or_none
#print axioms TwoIsForced.Reading.twice_is_nothing
#print axioms TwoIsForced.Reading.start_item
#print axioms TwoIsForced.Reading.only_that_it_happened
#print axioms TwoIsForced.four_readings
