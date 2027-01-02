namespace Concrete
open RationalPorts Obelisk.One Native Domino Gate FrameTest
noncomputable section
def idx (x : Site) : ℤ := if x.2 then 3-4*x.1 else 4*x.1+1
def embed (x : Site) : Pt := some (idx x : ℚ)
def centre (b : Bool) : ℚ := if b then 2 else 4
theorem faithful : Function.Injective embed := by
  rintro ⟨i,c⟩ ⟨j,d⟩ e
  have h := Option.some.inj e
  have k : idx (i,c) = idx (j,d) := Int.cast_injective (α:=ℚ) h
  cases c <;> cases d <;> simp [idx] at k ⊢ <;> omega
theorem matching (b : Bool) (x : Site) :
    s op none (some (centre b)) (embed x) = embed (pair b x) := by
  rcases x with ⟨i,c⟩
  unfold embed;rw [affine];apply congrArg some
  cases b <;> cases c <;> simp [idx,centre,pair] <;> ring
theorem action : Axiom op ∧ Function.Injective embed ∧
    (∀ b x, s op none (some (centre b)) (embed x) = embed (pair b x)) ∧
    (∀ b, Function.Involutive (pair b) ∧ ∀ x, pair b x ≠ x) :=
  ⟨sentence,faithful,matching,fun b => ⟨Domino.inv b,perfect b⟩⟩
theorem roomPt : Room Pt := of_triple TripleLoss.pre.1 TripleLoss.pre.2.1 TripleLoss.pre.2.2

-- D is selected in the raw language. Two particular matchings are then used to compare.
def view (D : Pt → Pt → Prop) (g : Site → Site) (u : Site) :=
  D (embed (g leftRoot)) (embed (g u))
def record (D : Pt → Pt → Prop) (z : ℤ) := joint (view D id) (view D (mirror z)) z
def single (x : Site) := leftRoot = x
theorem singleInternal : internal single :=
  ⟨rfl,fun x e => by change leftRoot=x at e;rw [← e];exact Walk.start rfl⟩
theorem singleApart : apart single single := by
  apply (exclusion singleInternal singleInternal).mpr
  have h : Gate.separate single := fun e => perfect false leftRoot (Eq.symm e)
  exact ⟨h,h⟩
variable {D : Pt → Pt → Prop}
theorem restrict (h : support op D) (t : distinct D) (g : Site → Site) (k : Function.Injective g) :
    view D g = single := by
  funext x;apply propext
  rw [view,atom sentence roomPt h t,faithful.eq_iff,k.eq_iff];rfl
theorem reduction (h : support op D) (t : distinct D) :
    record D = joint single single := by
  funext z;unfold record
  rw [restrict h t id Function.injective_id,restrict h t _ (Domino.refl z).injective]
theorem forced (h : support op D) (t : distinct D) :
    exclusive D ∧ internal (view D id) ∧ (∀ z, internal (view D (mirror z))) ∧
    (∀ z w, 0 < z → 0 < w → record D z = record D w) ∧
    record D 0 ≠ record D 1 ∧ ¬Factor.descends (record D) (Factor.shift (-1)) ∧
    (∀ (Y : Type) [Finite Y] (tag : ℤ → Y), ¬Return.solve (fun z => (record D z,tag z)) id) := by
  rw [reduction h t,restrict h t id Function.injective_id]
  have r := collapse singleInternal singleInternal singleApart
  refine ⟨Native.separate sentence roomPt h t,singleInternal,?_,r.1,r.2.1,r.2.2,
    fun _ _ tag => Gate.noFinite singleInternal singleInternal singleApart tag⟩
  intro z;rw [restrict h t _ (Domino.refl z).injective];exact singleInternal

theorem full : Return.solve (record (fun _ _ => True)) id := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro z w e
  have j : record (fun _ _ => True) z false true (mirror z leftRoot) leftRoot none :=
    ⟨trivial,trivial,rfl⟩
  rw [e] at j
  have k : mirror z leftRoot = mirror w leftRoot := j.2.2
  have v := congrArg Prod.fst k
  simp only [mirror] at v;change z=w;omega
theorem exactLaw (h : support op D) :
    Return.solve (record D) id ↔ ∀ a b, D a b := by
  constructor
  · intro k
    rcases dichotomy sentence roomPt h with l|l
    · have t : distinct D := by
        refine ⟨none,some 0,fun e => ?_⟩
        have p := h.1 none;rw [e] at p
        exact TripleLoss.pre.1 ((l _ _).mp p).symm
      have j := (forced h t).2.2.2.1 1 2 (by omega) (by omega)
      rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k
      exact ((by decide : (1:ℤ) ≠ 2) (k _ _ j)).elim
    · exact l
  · intro g
    have q : D = fun _ _ => True := funext fun x => funext fun y => propext (iff_true_intro (g x y))
    rw [q];exact full
theorem inhabited : support op Eq ∧ distinct (P:=Pt) Eq := by
  refine ⟨⟨fun _ => rfl,?_⟩,none,some 0,?_⟩
  · intro u v x y
    exact propext ((show Function.Involutive (s op u v) from
      ((axiom_iff _).mp sentence).twice u v).injective.eq_iff)
  · intro k;exact TripleLoss.pre.1 (Eq.mp (congrFun k (some 0)).symm rfl)
theorem forbidden (h : support op D) :
    ¬∀ x y, D (embed x) (embed y) ↔ parity x y := by
  intro p
  apply cellBan (z:=embed (pair false leftRoot)) sentence roomPt h (faithful.ne (Ne.symm (perfect true leftRoot)))
    ((p _ _).mpr (by simp [parity,leftRoot,pair]))
  rw [p];simp [parity,leftRoot,pair]
theorem stepQ (p x : ℚ) (j : p ≠ 0) :
    Coordinates.step op none (some 0) (some p) (some x) = some (x+p) := by
  unfold Coordinates.step
  rw [midpoint p j,affine,affine]
  congr 1;ring
theorem digits (p : ℚ) (j : p ≠ 0) (n : ℕ) :
    Coordinates.seq op none (some 0) (some p) n = some (n*p) := by
  induction n with
  | zero => simp [Coordinates.seq]
  | succ n ih =>
    unfold Coordinates.seq at *
    rw [Function.iterate_succ_apply',ih,stepQ p _ j]
    simp [add_mul]
end
end Concrete
