namespace Build
open Equalizer RationalPorts RefFrame Obelisk.One Synchrony Pulse Axis
noncomputable section

def support (D : Equalizer.Input) := {x | ∃ U ∈ D, x ∈ U}
def generate (D : Equalizer.Input) : Set Pt :=
  {z | ∃ a ∈ support D, ∃ b ∈ support D, ∃ c ∈ support D, s op a b c=z}
def roots (D : Equalizer.Input) := generate D ∩ test D
def applyTo (D : Equalizer.Input) (x : Pt) : Set Pt :=
  {v | ∃ a ∈ roots D, ∃ b ∈ roots D, a ≠ b ∧ s op a b x=v}

def edge (e : motion) (x : ℚ) : Set Pt := {e.val (some x),e.val (some (-x))}
def deck (e : motion) (t : ℚ) : Equalizer.Input := {edge e t,edge e (3*t)}
def poles (e : motion) : Set Pt := {e.val none,e.val (some 0)}
theorem member (e : motion) (t : ℚ) (x : Pt) :
    x ∈ support (deck e t) ↔ x=e.val (some t) ∨ x=e.val (some (-t)) ∨
        x=e.val (some (3*t)) ∨ x=e.val (some (-(3*t))) := by
  simp [support,deck,edge,or_assoc]
theorem stable (e : motion) (t : ℚ) : deck (join l e) t=deck e t := by
  have h (x : ℚ) : l.val (some x)=some (-x) := by
    change s op none (some 0) _=_
    simp [affine]
  have k (x : ℚ) : edge (join l e) x=edge e x := by
    change ({e.val (l.val (some x)),e.val (l.val (some (-x)))} : Set Pt)=_
    rw [h,h,neg_neg,Set.pair_comm];rfl
  rw [deck,deck,k,k]

def canon (e : motion) : Line := ⟨e.val none,e.val (some 0),e.val.injective.ne (by simp)⟩
def line (e : motion) (x : ℚ) (d : x ≠ 0) : Line :=
  ⟨e.val (some x),e.val (some (-x)),e.val.injective.ne (fun h => d (by linarith [Option.some.inj h]))⟩
theorem matched (e : motion) (x : ℚ) (d : x ≠ 0) :
    Capacity.answer op (canon e) (line e x d) := by
  change s op (e.val none) (e.val (some 0)) (e.val (some x))=e.val (some (-x))
  rw [← e.property,affine];simp
theorem filter (e : motion) (t : ℚ) (d : t ≠ 0) :
    test (deck e t)=poles e := by
  have j : 3*t ≠ 0 := mul_ne_zero (by norm_num) d
  apply exactTwo (matched e t d) (matched e _ j)
  intro g
  have z : e.val (some t) ∈ edge e (3*t) := show e.val (some t) ∈ Capacity.ends (line e _ j) from
    g ▸ (show e.val (some t) ∈ Capacity.ends (line e _ d) from Or.inl rfl)
  simp only [edge,Set.mem_insert_iff,Set.mem_singleton_iff,e.val.injective.eq_iff] at z
  rcases z with z|z <;> apply d <;> linarith [Option.some.inj z]
theorem makeInfinity (t : ℚ) (d : t ≠ 0) :
    s op (some (-t)) (some (3*t)) (some t) = none := by
  apply (harmonic (fun h => d (by linarith [Option.some.inj h])) _ _).mpr
  simp only [form,det];ring
theorem makeZero (t : ℚ) (d : t ≠ 0) :
    s op (some (-(3*t))) (some t) (some (3*t)) = some 0 := by
  apply (harmonic (fun h => d (by linarith [Option.some.inj h])) _ _).mpr
  simp only [form,det];ring
theorem construct (e : motion) (t : ℚ) (d : t ≠ 0) : roots (deck e t)=poles e := by
  unfold roots;rw [filter e t d]
  apply Set.inter_eq_right.mpr
  have a := (member e t _).mpr (Or.inl rfl)
  have b := (member e t _).mpr (Or.inr (Or.inl rfl))
  have c := (member e t _).mpr (Or.inr (Or.inr (Or.inl rfl)))
  have f := (member e t _).mpr (Or.inr (Or.inr (Or.inr rfl)))
  rintro x (rfl|rfl)
  · exact ⟨_,b,_,c,_,a,by rw [← e.property,makeInfinity _ d]⟩
  · exact ⟨_,f,_,a,_,c,by rw [← e.property,makeZero _ d]⟩
theorem useGate (e : motion) (t : ℚ) (d : t ≠ 0) (x : Pt) :
    applyTo (deck e t) x={gate l e x} := by
  unfold applyTo;rw [construct e t d]
  have z : gate l e x=s op (e.val none) (e.val (some 0)) x := Axis.atPair _ _ _ _ _
  ext y
  constructor
  · rintro ⟨a,u,b,v,k,rfl⟩
    rcases u with rfl|rfl <;> rcases v with rfl|rfl
    · exact (k rfl).elim
    · exact z.symm
    · exact (symmetry _ _ _).trans z.symm
    · exact (k rfl).elim
  · rintro rfl
    exact ⟨_,Or.inl rfl,_,Or.inr rfl,(canon e).ne,z.symm⟩
theorem split (e : motion) :
    Disjoint (support (deck e 1)) (support (deck e 2)) := by
  rw [Set.disjoint_left]
  intro x a b
  rw [member] at a b
  rcases a with rfl|rfl|rfl|rfl <;> norm_num [e.val.injective.eq_iff] at b
theorem common (e : motion) :
    Disjoint (support (deck e 1)) (support (deck e 2)) ∧
    roots (deck e 1)=poles e ∧ roots (deck e 2)=poles e ∧
    (∀ x, applyTo (deck e 1) x={gate l e x} ∧ applyTo (deck e 2) x={gate l e x}) ∧
    deck (join l e) 1=deck e 1 ∧ deck (join l e) 2=deck e 2 ∧
    join l e ≠ e :=
  ⟨split _,construct _ _ one_ne_zero,construct _ _ (by norm_num),
    fun x => ⟨useGate _ _ one_ne_zero _,useGate _ _ (by norm_num) _⟩,
    stable _ _,stable _ _,(Witness.movesLeft e).symm⟩
theorem applicationExact (t : ℚ) (d : t ≠ 0) :
    Return.solve (fun e => deck e t) (gate l) := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro e f h
  funext x
  have k := useGate e t d x
  rw [h,useGate _ _ d] at k;simpa using k.symm
end
end Build
