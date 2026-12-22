namespace Shadow
open Axis Pulse RefFrame RationalPorts Price Synchrony
noncomputable section

def key (e : motion) : Pt × Pt := (e.val none,e.val (some 0))
def alg (u v : Pt) := Obelisk.One.s op u v
def rotate (d : Lab) : Lab := (join l d.1,d.2)
def pack (f : Lab → Finset Pt) (d : Lab) := ({f d,f (rotate d)} : Set (Finset Pt))
def selectA (U : Set (Finset Pt)) : Set (Pt × Pt) :=
  {q | ∃ V ∈ U, ∃ a b c, Unlabelled.shape V a b c ∧ q=(a,b)}
def selectB (U : Set (Finset Pt)) : Set (Pt × Pt) :=
  {q | ∃ V ∈ U, ∃ a b c, Unlabelled.shape V a b c ∧
    q=((cook a b c).1,(cook a b c).2.1)}
def query (e : motion) (x : Pt) := alg (key e).1 (key e).2 x
theorem keySame (e : motion) : key (join l e) = key e := by
  have z : l.val none = none := RationalPorts.pole _
  have y : l.val (some 0)=some 0 := by
    change Obelisk.One.s op none (some 0) (some 0)=_
    rw [affine];norm_num
  exact Prod.ext (congrArg e.val z) (congrArg e.val y)
theorem period : Function.Involutive rotate := by
  intro d;exact Prod.ext (Tandem.undo il _) rfl
theorem flipped (f : Lab → Finset Pt) (d : Lab) : pack f (rotate d)=pack f d := by
  unfold pack;rw [period d,Set.pair_comm]
theorem reconstructA (d : Lab) : selectA (pack Raw.L d)={key d.1} := by
  have a (s : Lab) (x y z : Pt) (k : Unlabelled.shape (Raw.L s) x y z) :
      (x,y)=key s.1 := congrArg (fun q : Pt × Pt × Pt => (q.1,q.2.1)) ((Raw.selectL _ _ _ _).mp k)
  ext q;constructor
  · rintro ⟨V,t,x,y,z,u,rfl⟩
    rcases t with rfl|rfl
    · exact a _ _ _ _ u
    · exact (a _ _ _ _ u).trans (keySame d.1)
  · rintro rfl
    exact ⟨Raw.L d,Or.inl rfl,_,_,_,(Raw.selectL _ _ _ _).mpr rfl,rfl⟩
theorem reconstructB (d : Lab) : selectB (pack Raw.R d)={key d.1} := by
  have a (s : Lab) (x y z : Pt) (k : Unlabelled.shape (Raw.R s) x y z) :
      ((cook x y z).1,(cook x y z).2.1)=key s.1 := by
    have j := (Raw.selectR _ _ _ _).mp k
    have v := congrArg (fun t : Pt × Pt × Pt => cook t.1 t.2.1 t.2.2) j
    exact congrArg (fun q : Pt × Pt × Pt => (q.1,q.2.1)) (v.trans (recipe _))
  ext q;constructor
  · rintro ⟨V,t,x,y,z,u,rfl⟩
    rcases t with rfl|rfl
    · exact a _ _ _ _ u
    · exact (a _ _ _ _ u).trans (keySame d.1)
  · rintro rfl
    have k : Unlabelled.shape (Raw.R d) (d.1.val (some 2)) (d.1.val (some 3)) (d.1.val (some 4)) :=
      (Raw.selectR _ _ _ _).mpr rfl
    exact ⟨Raw.R d,Or.inl rfl,_,_,_,k,(a d _ _ _ k).symm⟩

theorem anchors : Return.solve (pack Raw.L) (fun d => key d.1) ∧
    Return.solve (pack Raw.R) (fun d => key d.1) := by
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro d v t
    have z := congrArg selectA t
    rw [reconstructA,reconstructA] at z;simpa using z
  · intro d v t
    have z := congrArg selectB t
    rw [reconstructB,reconstructB] at z;simpa using z
theorem operator (e : motion) : query e=gate l e :=
  funext fun x => (Axis.atPair sentence e none (some 0) x).symm
theorem complete : Return.solve (pack Raw.L) (fun d => gate l d.1) ∧
    Return.solve (pack Raw.R) (fun d => gate l d.1) := by
  have k := anchors
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k ⊢
  have v (d f : Lab) (t : key d.1=key f.1) : gate l d.1=gate l f.1 := by
    rw [← operator,← operator];funext x;unfold query;rw [t]
  exact ⟨fun d f t => v _ _ (k.1 d f t),fun d f t => v _ _ (k.2 d f t)⟩

theorem applied (d : Lab) :
    (Raw.L d).image (query d.1) = Raw.L (rotate d) ∧
    (Raw.R d).image (query d.1) = Raw.R (rotate d) :=
  ⟨(moveSet (Raw.A d.2.1) d.1 none (some 0)).symm,
   (moveSet (Raw.B d.2.2) d.1 none (some 0)).symm⟩
theorem activeBoth (d : Lab) : Raw.L d ≠ Raw.L (rotate d) ∧ Raw.R d ≠ Raw.R (rotate d) := by
  exact ⟨fun k => Witness.movesLeft _ ((equalLeft _ _).mp ((Raw.Lfib _ _).mp k)).1,
    fun k => Witness.movesLeft _ ((equalRight _ _).mp ((Raw.Rfib _ _).mp k)).1⟩
theorem unchanged (d : Lab) :
    (pack Raw.L d,pack Raw.R d,query d.1) =
    (pack Raw.L (rotate d),pack Raw.R (rotate d),query (rotate d).1) := by
  rw [flipped,flipped];unfold query;rw [show key (rotate d).1=key d.1 from keySame d.1]
theorem noOrientation :
    ¬Return.solve (fun d => (pack Raw.L d,pack Raw.R d,query d.1)) Raw.L := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro h
  let d : Lab := (identity op,false,false)
  exact (activeBoth d).1 (h _ _ (unchanged d))
end
end Shadow
