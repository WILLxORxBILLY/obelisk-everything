namespace Equalizer
open RationalPorts Obelisk.One RefFrame Capacity
noncomputable section
abbrev Line := Edge Pt
abbrev Input := Set (Set Pt)
def test (D : Input) : Set Pt :=
  {z | ∀ x y : Line, ends x ∈ D → ends y ∈ D → act op x z = act op y z}
def src (x y : Line) : Input := {ends x,ends y}
theorem check (x y : Line) (z : Pt) :
    z ∈ test (src x y) ↔ act op x z=act op y z := by
  constructor
  · exact fun f => f x y (Or.inl rfl) (Or.inr rfl)
  · intro k a b m n
    have t (u : Line) (v : ends u ∈ src x y) : act op u z=act op x z := by
      rcases v with v|v
      · exact congrFun ((faithful sentence Concrete.roomPt _ _).mpr v) _
      · exact (congrFun ((faithful sentence Concrete.roomPt _ _).mpr v) _).trans k.symm
    exact (t a m).trans (t b n).symm

theorem atEnds {u x y : Line} (i : answer op u x) (j : answer op u y) :
    act op x u.a=act op y u.a ∧ act op x u.b=act op y u.b := by
  have a : act op x u.a=u.b := (reciprocal sentence Concrete.roomPt u x).mp i
  have b : act op y u.a=u.b := (reciprocal sentence Concrete.roomPt u y).mp j
  have inv (f : Line) (v : act op f u.a=u.b) : act op f u.b=u.a := by
    rw [← v];exact ((axiom_iff op).mp sentence).twice _ _ _
  exact ⟨a.trans b.symm,(inv x a).trans (inv y b).symm⟩
theorem exactTwo {u x y : Line} (i : answer op u x) (j : answer op u y) (n : ends x ≠ ends y) :
    test (src x y)=ends u := by
  obtain ⟨a,b⟩ := atEnds i j
  ext z
  rw [check]
  constructor
  · intro k
    by_contra h
    have d : u.a ≠ z := fun e => h (.inl e.symm)
    have f : u.b ≠ z := fun e => h (.inr e.symm)
    apply n
    apply (faithful sentence Concrete.roomPt x y).mp
    have p (w : Line) : preserves op (act op w) :=
      (exchange sentence w.a w.b).property
    funext t
    apply Generators.unique (p x) (p y) _ (Generators.triple u.ne d f t)
    intro r l
    simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at l
    rcases l with rfl|rfl|rfl
    · exact a
    · exact b
    · exact k
  · rintro (rfl|rfl)
    · exact a
    · exact b

structure Model where
  anchor : Line
  fst : Line
  snd : Line
  diff : ends fst ≠ ends snd
  first : answer op anchor fst
  second : answer op anchor snd

def read (z : Model) := src z.fst z.snd
def target (z : Model) := act op z.anchor
theorem solved : Return.solve read target := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro u v k
  apply (faithful sentence Concrete.roomPt _ _).mpr
  exact (exactTwo u.first u.second u.diff).symm.trans
    ((congrArg test k).trans (exactTwo v.first v.second v.diff))

-- No outcome of the one-pair measurement at {1,-1} can identify a unique gate.
def observed : Line := ⟨some 1,some (-1),by norm_num⟩
def candidate (n : ℕ) : Line :=
  ⟨some ((n:ℚ)+2),some (((n:ℚ)+2)⁻¹),by
    have h : (1:ℚ) < (n:ℚ)+2 := by linarith [Nat.cast_nonneg (α:=ℚ) n]
    have l := inv_lt_one_of_one_lt₀ h
    exact fun t => (ne_of_gt (lt_trans l h)) (Option.some.inj t)⟩
theorem consistent (n : ℕ) : answer op (candidate n) observed := by
  apply (harmonic (candidate n).ne _ _).mpr
  have k : (n:ℚ)+2 ≠ 0 := by linarith [Nat.cast_nonneg (α:=ℚ) n]
  simp only [candidate,observed,form,det]
  field_simp
  ring
theorem distinct : Function.Injective (fun n => act op (candidate n)) := by
  intro n m k
  have e := (faithful sentence Concrete.roomPt _ _).mp k
  have j : (candidate n).a ∈ ends (candidate m) :=
    e ▸ (show (candidate n).a ∈ ends (candidate n) from Or.inl rfl)
  rcases j with a|a
  · have t : (n:ℚ)+2=(m:ℚ)+2 := Option.some.inj a
    exact_mod_cast add_right_cancel t
  · have t : (n:ℚ)+2=((m:ℚ)+2)⁻¹ := Option.some.inj a
    have l := inv_lt_one_of_one_lt₀ (show (1:ℚ) < (m:ℚ)+2 by
      linarith [Nat.cast_nonneg (α:=ℚ) m])
    linarith [Nat.cast_nonneg (α:=ℚ) n]

def single := {u : Line // answer op u observed}
def singletonRead (_ : single) := ends observed
def singleGoal (u : single) := act op u.val
theorem onePrice {Y : Type} (tag : single → Y) :
    Return.solve (fun w => (singletonRead w,tag w)) singleGoal ↔
      ∀ u v, tag u=tag v → ends u.val=ends v.val := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h u v e => (faithful sentence Concrete.roomPt _ _).mp (h u v (Prod.ext rfl e)),
    fun h u v e => (faithful sentence Concrete.roomPt _ _).mpr (h u v (Prod.mk.inj e).2)⟩
theorem noFinite {Y : Type} [Finite Y] (tag : single → Y) :
    ¬Return.solve (fun w => (singletonRead w,tag w)) singleGoal := by
  rw [onePrice]
  let r := fun n => (⟨candidate n,consistent n⟩ : single)
  intro h
  have j : Function.Injective (tag ∘ r) := fun a b t =>
    distinct ((faithful sentence Concrete.roomPt _ _).mpr (h _ _ t))
  have : Finite ℕ := Finite.of_injective _ j
  exact not_finite ℕ
theorem countable :
    ∃ tag : single → ℕ, Return.solve (fun w => (singletonRead w,tag w)) singleGoal := by
  obtain ⟨r,k⟩ := Countable.exists_injective_nat (Pt × Pt)
  refine ⟨fun w => r (w.val.a,w.val.b),(onePrice _).mpr ?_⟩
  intro a b h
  obtain ⟨u,v⟩ := Prod.mk.inj (k h)
  rw [ends,ends,u,v]
end
end Equalizer
