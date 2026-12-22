open Direction Dihedral RelationLine Factor
-- Static read made directly from the unlabeled relational depth.
def read (z : ℤ) : ℕ := (1-z).toNat
def byDepth (d : ℕ) : ℕ := if d=0 then 1 else if d%2 = 0 then 0 else d/2+2
def asks (z : ℤ) (n : ℕ) := z+n=0
theorem static (z : ℤ) : byDepth (depth z) = read z := by
  have a := levels z;unfold byDepth read;split at a <;> split_ifs <;> omega
theorem profile (x y : ℤ) : read x = read y ↔ asks x = asks y := by
  unfold read asks
  constructor
  · intro e;funext i;apply propext;omega
  · intro t
    have a := iff_of_eq (congrFun t (-x).toNat)
    have b := iff_of_eq (congrFun t (-y).toNat)
    omega
theorem contact (z : ℤ) : read z = 1 ↔ z = 0 := by unfold read;omega
theorem countdown (z : ℤ) : read (z+1) = read z - 1 := by unfold read;omega
theorem induced : forwardOnly read := by
  refine ⟨(fibres _ _).mpr ?_, (collision _).mpr ⟨0,1,by unfold broken read;omega⟩⟩
  intro x y e;unfold shift;rw [countdown,countdown,e]
theorem permanent (z : ℤ) : recurrent read z ↔ read z = 0 := by
  have j : broken read 0 1 := by unfold broken read;omega
  rw [start read induced.1 j];unfold read;omega
theorem lost (z : ℤ) :
    (read z = 0 ↔ ∀ i : ℕ, ¬asks z i) ∧ (read z = 0 ↔ 0 < z) := by
  unfold read asks
  refine ⟨⟨fun a i => by omega,fun a => ?_⟩,by omega⟩
  have := a (-z).toNat;omega
theorem forbidden : read 1 = read 2 ∧ read (1-1) ≠ read (2-1) := by decide +kernel
theorem reverse : ¬Return.solve read (fun z => read (z-1)) := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => forbidden.2 (h 1 2 forbidden.1)
theorem anyWord (w : List Bool) :
    descends read (eval step inv w) ↔ ∃ i : ℤ, 0 ≤ i ∧ ∀ z, eval step inv w z = z+i := by
  rw [menu _ induced]
  exact ⟨fun ⟨i,p,e⟩ => ⟨i,p,fun z => by rw [e,power]⟩,
    fun ⟨i,p,e⟩ => ⟨i,p,Equiv.ext fun z => (e z).trans (power i z).symm⟩⟩
variable {Y : Type} (R : ℤ → Y)
def knows := Return.solve R (fun z => z=0)
theorem least :
    Return.solve R read ↔ Return.solve R asks := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h x y e => (profile x y).mp (h x y e),fun h x y e => (profile x y).mpr (h x y e)⟩
theorem minimal (p : knows R) (d : descends R (shift 1)) : Return.solve R read := by
  unfold knows Return.solve at p;rw [Obelisk.recovery_iff_constant_on_fibres] at p
  rw [least];unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y e;funext i
  exact p _ _ (carry R d e i (by omega))
theorem both (p : knows R) (d : descends R (shift 1)) :
    descends R (shift (-1)) ↔ Function.Injective R := by
  constructor
  · intro b
    have q := minimal R p d
    unfold Return.solve at q;rw [Obelisk.recovery_iff_constant_on_fibres] at q
    have eq (x y : ℤ) (e : R x = R y) (n : ℕ) : R (x-n) = R (y-n) := by
      induction n with
      | zero => simpa using e
      | succ n ih =>
        rw [Nat.cast_succ,← sub_sub,← sub_sub]
        simpa [shift,sub_eq_add_neg] using (fibres R _).mp b _ _ ih
    intro x y e
    have a := q _ _ (eq x y e (max x y).toNat)
    unfold read at a;omega
  · exact fun i => (fibres _ _).mpr fun _ _ e => congrArg (fun z => R (shift (-1) z)) (i e)
theorem forced (p : knows R) (d : descends R (shift 1)) (loss : ¬Function.Injective R) :
    (∃! a, ¬recurrent R a ∧ recurrent R (a+1)) ∧
    (∀ w, descends R (eval step inv w) ↔ safe (recurrent R) (eval step inv w)) ∧
    (∀ w, descends R (eval step inv w) ↔ descends read (eval step inv w)) := by
  have h : forwardOnly R := ⟨d,mt (both R p d).mp loss⟩
  exact ⟨(endogenous R h).2.2,zeroReset R h,fun w => (menu R h w).trans (menu read induced w).symm⟩
-- The opposite order admits an equally small mirror reading.
def opposite (z : ℤ) := read (-z)
theorem twin :
    knows read ∧ knows opposite ∧ descends opposite (shift (-1)) ∧
    ¬descends opposite (shift 1) ∧ Function.Injective (fun z => (read z,opposite z)) := by
  unfold knows Return.solve
  rw [Obelisk.recovery_iff_constant_on_fibres,Obelisk.recovery_iff_constant_on_fibres,
    fibres,fibres]
  unfold opposite read shift
  refine ⟨fun _ _ e => propext (by omega),fun _ _ e => propext (by omega),
    fun _ _ e => by omega,fun h => ?_,fun x y e => ?_⟩
  · have := h (-1) (-2) (by decide +kernel);omega
  · obtain ⟨a,b⟩ := Prod.mk.inj e;omega
theorem allFinite [Finite Y] (p : knows R) : ¬descends R (shift 1) := by
  intro d
  have j : Function.Injective R := (both R p d).mp (by
    by_contra n;exact finiteImpossible R ⟨d,n⟩)
  have : Finite ℤ := Finite.of_injective _ j
  exact not_finite ℤ
-- An invariant state constraint on a complete path cannot forbid its own retracing.
theorem retrace {X : Type} (F : Bool → X → X) (q : Return.involutions F)
    (u v : X) (w : List Bool) (e : eval F q w u = v) : eval F q w.reverse v = u := by
  subst v;exact Anonymity.inv F q w u
