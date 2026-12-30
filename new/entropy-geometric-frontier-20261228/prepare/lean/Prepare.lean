import Window
set_option autoImplicit false
/-!
Report 24. Initialization by a bank of binary readings. The product tariff,
the right to use earlier columns and the requirement of preparing every phase
are hypotheses. No primitive for selecting the next case is postulated.
-/
namespace Prepare
open Window Module Submodule

section Bank
variable {X : Type*}
abbrev Bank (X : Type*) := Submodule F (X → F)

def addRow (B : Bank X) (x : X → F) : Bank X := B ⊔ (F ∙ x)

theorem le_addRow (B : Bank X) (x : X → F) : B ≤ addRow B x := le_sup_left

theorem mem_addRow (B : Bank X) (x : X → F) : x ∈ addRow B x :=
  (show F ∙ x ≤ addRow B x from le_sup_right) (subset_span (Set.mem_singleton x))

theorem addRow_le {B C : Bank X} {x : X → F} (h : B ≤ C) (hx : x ∈ C) :
    addRow B x ≤ C := sup_le h ((span_singleton_le_iff_mem x C).mpr hx)

instance addRowFinite (B : Bank X) (x : X → F) [FiniteDimensional F B] :
    FiniteDimensional F (addRow B x) := finiteDimensional_sup B (F ∙ x)

theorem cost_one (B : Bank X) [FiniteDimensional F B] (x : X → F) :
    finrank F (addRow B x) ≤ finrank F B + 1 := by
  have h : finrank F (F ∙ x) ≤ 1 := by
    simpa only [Set.toFinset_singleton, Finset.card_singleton] using
      finrank_span_le_card (R := F) ({x} : Set (X → F))
  have k := finrank_sup_add_finrank_inf_eq B (F ∙ x)
  unfold addRow
  omega

theorem fresh (B : Bank X) [FiniteDimensional F B] (x : X → F) (h : x ∉ B) :
    finrank F (addRow B x) = finrank F B + 1 := by
  have h₁ := cost_one B x
  have h₂ : ¬ finrank F (addRow B x) ≤ finrank F B := by
    intro small
    have e := eq_of_le_of_finrank_le (le_addRow B x) small
    exact h (e.symm ▸ mem_addRow B x)
  omega

/-- All linear combinations are available. A single new product is charged. -/
inductive Build (A : Bank X) : ℕ → Bank X → Prop
  | root : Build A 0 A
  | step {n : ℕ} {B : Bank X} {x y : X → F} :
      Build A n B → x ∈ B → y ∈ B → Build A (n+1) (addRow B (x*y))

/-- No proper intermediate bank can trap every product allowed to land in C. -/
def Generating (A C : Bank X) : Prop :=
  A ≤ C ∧ ∀ B : Bank X, A ≤ B → B < C →
    ∃ x ∈ B, ∃ y ∈ B, x * y ∈ C ∧ x * y ∉ B

variable {A B C T : Bank X} {n : ℕ}

theorem Build.le (p : Build A n B) : A ≤ B := by
  induction p with
  | root => exact le_rfl
  | step _ _ _ ih => exact ih.trans (le_addRow _ _)

theorem Build.finite [FiniteDimensional F A] (p : Build A n B) :
    FiniteDimensional F B := by
  induction p with
  | root => infer_instance
  | step _ _ _ ih =>
    let _ := ih
    infer_instance

theorem Build.cost [FiniteDimensional F A] (p : Build A n B) :
    finrank F B ≤ finrank F A + n := by
  induction p with
  | root => exact le_rfl
  | step prev _ _ ih =>
    let _ := prev.finite
    exact (cost_one _ _).trans (Nat.add_le_add_right ih 1)

private theorem trapped (p : Build A n B) (land : B ≤ C) (start : A ≤ T)
    (closed : ∀ x ∈ T, ∀ y ∈ T, x * y ∈ C → x * y ∈ T) : B ≤ T := by
  induction p with
  | root => exact start
  | step _ hx hy ih =>
    have sub := ih ((le_addRow _ _).trans land)
    exact addRow_le sub (closed _ (sub hx) _ (sub hy) (land (mem_addRow _ _)))

theorem Build.generating (p : Build A n C) : Generating A C := by
  refine ⟨p.le, ?_⟩
  intro B h h'
  by_contra fail
  apply h'.not_ge
  refine trapped p le_rfl h ?_
  intro x hx y hy inC
  by_contra miss
  exact fail ⟨x,hx,y,hy,inC,miss⟩

private theorem finish [FiniteDimensional F C] (g : Generating A C)
    (d : ℕ) (p : Build A n B) (sub : B ≤ C)
    (gap : finrank F C = finrank F B + d) : Build A (n+d) C := by
  induction d generalizing n B with
  | zero =>
    have e := eq_of_le_of_finrank_le sub (by omega)
    exact e ▸ p
  | succ d ih =>
    let _ := finiteDimensional_of_le sub
    have ne : B ≠ C := by
      intro e
      rw [e] at gap
      omega
    obtain ⟨x,hx,y,hy,hc,hb⟩ := g.2 B p.le (lt_of_le_of_ne sub ne)
    have step := Build.step p hx hy
    rw [show n + (d+1) = n+1+d by omega]
    exact ih step (addRow_le sub hc) (by rw [fresh B _ hb]; omega)

theorem Generating.build [FiniteDimensional F C] (g : Generating A C) :
    Build A (finrank F C - finrank F A) C := by
  have e := finrank_mono g.1
  simpa only [zero_add] using
    finish g (finrank F C - finrank F A) Build.root g.1 (by omega)

/-- Exact budget theorem. Non-redundant constructions have a unit of
    rank per product, including products outside the target bank. -/
theorem budget_iff [FiniteDimensional F A] :
    (∃ m ≤ n, ∃ B : Bank X, Build A m B ∧ T ≤ B) ↔
    (∃ C : Bank X, FiniteDimensional F C ∧ T ≤ C ∧ Generating A C ∧
      finrank F C ≤ finrank F A + n) := by
  constructor
  · rintro ⟨m,hm,B,p,t⟩
    exact ⟨B,p.finite,t,p.generating,p.cost.trans (Nat.add_le_add_left hm _)⟩
  · rintro ⟨C,fc,h,g,e⟩
    let _ := fc
    exact ⟨_,by omega,C,g.build,h⟩

theorem saturation_iff [FiniteDimensional F T] (sub : A ≤ T) :
    (∃ m ≤ finrank F T - finrank F A, ∃ B : Bank X, Build A m B ∧ T ≤ B) ↔
    Generating A T := by
  let _ := finiteDimensional_of_le sub
  constructor
  · intro h
    obtain ⟨C,fc,t,g,e⟩ := budget_iff.mp h
    let _ := fc
    have ge := finrank_mono sub
    have eq := eq_of_le_of_finrank_le t (by omega)
    exact eq.symm ▸ g
  · intro g
    exact ⟨_,le_rfl,T,g.build,le_rfl⟩
end Bank

/-- The columns on the supplied trajectory. No repeated statistical trials. -/
def shift (s : ℕ → F) (j : ℕ) : ℕ → F := fun i => s (i+j)
def future (s : ℕ → F) : Bank ℕ := span F (Set.range (shift s))

theorem mem_future (s : ℕ → F) (j : ℕ) : shift s j ∈ future s :=
  subset_span (Set.mem_range_self j)

private theorem future_shift (s : ℕ → F) :
    ∀ x ∈ future s, successor x ∈ future s := by
  intro x hx
  induction hx using span_induction with
  | mem y hy =>
    obtain ⟨j,rfl⟩ := hy
    have e : successor (shift s j) = shift s (j+1) := by
      funext i
      change s (i+1+j) = s (i+(j+1))
      rw [Nat.add_assoc, Nat.add_comm 1]
    rw [e]
    exact mem_future _ _
  | zero => rw [map_zero]; exact zero_mem _
  | add _ _ _ _ ha hb => rw [map_add]; exact add_mem ha hb
  | smul a _ _ hx => rw [map_smul]; exact smul_mem _ a hx

private def move (s : ℕ → F) : End F (future s) :=
  successor.restrict (future_shift s)

private def current (s : ℕ → F) : future s := ⟨_,mem_future s 0⟩

private def sign (s : ℕ → F) : future s →ₗ[F] F where
  toFun z := z.val 0
  map_add' := by intros; rfl
  map_smul' := by intros; rfl

private theorem cyclic (s : ℕ → F) (n i : ℕ) :
    (((move s)^n) (current s)).val i = s (i+n) := by
  induction n generalizing i with
  | zero => simp [current, shift]
  | succ n ih =>
    rw [pow_succ', mul_apply_eq_comp]
    change (((move s)^n) (current s)).val (i+1) = _
    rw [ih, Nat.add_assoc, Nat.add_comm 1]

theorem future_rank {s : ℕ → F} {k : ℕ} (hk : 3 ≤ k)
    (period : ∀ i, s (2^k+i) = s i) (fair : Function.Injective (windows k s))
    [FiniteDimensional F (future s)] :
    2^(k-1) + k ≤ finrank F (future s) := by
  have cycle : ((move s)^(2^k)) (current s) = current s := by
    apply Subtype.ext
    funext i
    rw [cyclic, Nat.add_comm, period]
    rfl
  have word : trace (move s) (current s) (sign s) = s := by
    funext i
    change (((move s)^i) (current s)).val 0 = _
    rw [cyclic, Nat.zero_add]
  rw [← word] at fair
  exact lower_bound _ _ _ hk cycle fair

def raw {k : ℕ} (bits : Fin k → ℕ → F) : Bank ℕ :=
  span F (Set.range fun i : Option (Fin k) => i.elim (1 : ℕ → F) bits)

instance rawFinite {k : ℕ} (bits : Fin k → ℕ → F) : FiniteDimensional F (raw bits) :=
  FiniteDimensional.span_of_finite F (Set.finite_range _)

theorem raw_rank {k : ℕ} (bits : Fin k → ℕ → F) :
    finrank F (raw bits) ≤ k+1 := by
  classical
  let f := fun i : Option (Fin k) => i.elim (1 : ℕ → F) bits
  have h := finrank_span_le_card (R := F) (Set.range f)
  rw [Set.toFinset_card] at h
  exact (h.trans (Fintype.card_range_le f)).trans (by simp)

theorem products {s : ℕ → F} {k n : ℕ} {bits : Fin k → ℕ → F} {B : Bank ℕ}
    (hk : 3 ≤ k) (period : ∀ i, s (2^k+i) = s i)
    (fair : Function.Injective (windows k s))
    (bank : Build (raw bits) n B) (prepared : future s ≤ B) :
    2^(k-1) - 1 ≤ n := by
  let _ := bank.finite
  let _ := finiteDimensional_of_le prepared
  have a := (future_rank hk period fair).trans (finrank_mono prepared)
  have b := bank.cost
  have c := raw_rank bits
  omega

theorem nine {s : ℕ → F} {n : ℕ} {bits : Fin 9 → ℕ → F} {B : Bank ℕ}
    (period : ∀ i, s (512+i) = s i)
    (fair : Function.Injective (windows 9 s))
    (bank : Build (raw bits) n B) (prepared : future s ≤ B) :
    255 ≤ n := products (k:=9) (by decide) period fair bank prepared

variable {V : Type*} [AddCommGroup V] [Module F V]

/-- All linear observations are computed by this bank. -/
def Supplied (B : Bank ℕ) (x : ℕ → V) : Prop :=
  ∀ f : V →ₗ[F] F, (fun i => f (x i)) ∈ B

theorem prepares {B : Bank ℕ} (x : ℕ → V) (U : End F V) (L : V →ₗ[F] F)
    (step : ∀ i, x (i+1) = U (x i)) (h : Supplied B x) :
    future (fun i => L (x i)) ≤ B := by
  apply span_le.mpr
  rintro _ ⟨j,rfl⟩
  have e (i : ℕ) : x (i+j) = (U^j) (x i) := by
    induction j with
    | zero => simp
    | succ j ih => rw [← Nat.add_assoc, step, ih, pow_succ', mul_apply_eq_comp]
  change (fun i => L (x (i+j))) ∈ B
  simp_rw [e]
  exact h (L.comp (U^j))

theorem state_cost {k n : ℕ} {bits : Fin k → ℕ → F} {B : Bank ℕ}
    (x : ℕ → V) (U : End F V) (L : V →ₗ[F] F)
    (step : ∀ i, x (i+1) = U (x i)) (hk : 3 ≤ k)
    (period : ∀ i, L (x (2^k+i)) = L (x i))
    (fair : Function.Injective (windows k fun i => L (x i)))
    (bank : Build (raw bits) n B) (h : Supplied B x) :
    2^(k-1) - 1 ≤ n :=
  products hk period fair bank (prepares x U L step h)

theorem affine_no {k : ℕ} {bits : Fin k → ℕ → F}
    (x : ℕ → V) (U : End F V) (L : V →ₗ[F] F)
    (step : ∀ i, x (i+1) = U (x i)) (hk : 3 ≤ k)
    (period : ∀ i, L (x (2^k+i)) = L (x i))
    (fair : Function.Injective (windows k fun i => L (x i)))
    (h : Supplied (raw bits) x) : False := by
  have lower := state_cost x U L step hk period fair Build.root h
  have hpow : 2^2 ≤ 2^(k-1) := Nat.pow_le_pow_right (by decide) (by omega)
  omega

def turn (B : V →ₗ[F] V →ₗ[F] F) (a : V) : End F V where
  toFun x := x + (B a x) • a
  map_add' := by intro x y; rw [map_add, add_smul, add_add_add_comm]
  map_smul' := by
    intro c x
    simp only [map_smul, RingHom.id_apply, smul_add, smul_eq_mul, mul_smul]

def word (B : V →ₗ[F] V →ₗ[F] F) : List V → End F V
  | [] => 1
  | a :: tail => word B tail * turn B a

theorem fixed_no {k : ℕ} {bits : Fin k → ℕ → F}
    (B : V →ₗ[F] V →ₗ[F] F) (actors : List V) (start x : ℕ → V)
    (initial : Supplied (raw bits) start) (init : ∀ i, x i = word B actors (start i))
    (U : End F V) (L : V →ₗ[F] F)
    (step : ∀ i, x (i+1) = U (x i)) (hk : 3 ≤ k)
    (period : ∀ i, L (x (2^k+i)) = L (x i))
    (fair : Function.Injective (windows k fun i => L (x i))) : False := by
  apply affine_no (bits := bits) x U L step hk period fair
  intro f
  simp_rw [init]
  exact initial (f.comp (word B actors))

/-- A proper subspace trapping every product that stays inside the target
    forces at least one extra product. -/
theorem extra {X : Type*} {A T H B : Bank X} [FiniteDimensional F A] {n : ℕ}
    (sub : A ≤ H) (proper : H < T)
    (trap : ∀ x ∈ H, ∀ y ∈ H, x * y ∈ T → x * y ∈ H)
    (p : Build A n B) (goal : T ≤ B) :
    finrank F T + 1 ≤ finrank F A + n := by
  let _ := p.finite
  let _ := finiteDimensional_of_le goal
  have over : finrank F T < finrank F B := by
    by_contra! le
    have eq := eq_of_le_of_finrank_le goal le
    rw [← eq] at p
    exact proper.not_ge (trapped p le_rfl sub trap)
  have h := p.cost
  omega

theorem extra_fair {s : ℕ → F} {k n : ℕ} {bits : Fin k → ℕ → F} {B H : Bank ℕ}
    (hk : 3 ≤ k) (period : ∀ i, s (2^k+i) = s i)
    (fair : Function.Injective (windows k s)) (sub : raw bits ≤ H)
    (proper : H < future s)
    (trap : ∀ x ∈ H, ∀ y ∈ H, x * y ∈ future s → x * y ∈ H)
    (bank : Build (raw bits) n B) (prepared : future s ≤ B) :
    2^(k-1) ≤ n := by
  let _ := bank.finite
  let _ := finiteDimensional_of_le prepared
  have high := extra sub proper trap bank prepared
  have low := future_rank hk period fair
  have base := raw_rank bits
  omega

/-- Each charged slot adds an arbitrary bit times one fixed vector.
    The bit can be supplied externally or depend on the current state.
    Between slots even arbitrary fixed linear maps are permitted. -/
inductive Slots (A : Bank ℕ) : ℕ → (ℕ → V) → Prop
  | start {x : ℕ → V} : Supplied A x → Slots A 0 x
  | linear {x : ℕ → V} {n : ℕ} (L : End F V) : Slots A n x → Slots A n (L ∘ x)
  | add {x : ℕ → V} {n : ℕ} (a : V) (e : ℕ → F) : Slots A n x →
      Slots A (n+1) (fun i => x i + e i • a)

theorem enabled {A : Bank ℕ} {x : ℕ → V} {n : ℕ}
    (p : Slots A n x) (B : V →ₗ[F] V →ₗ[F] F) (a : V) (fire : ℕ → Prop)
    [DecidablePred fire] :
    Slots A (n+1) (fun i => if fire i then turn B a (x i) else x i) := by
  have eq : (fun i => if fire i then turn B a (x i) else x i) =
      (fun i => x i + (if fire i then B a (x i) else 0) • a) := by
    funext i
    split
    · rfl
    · simp
  rw [eq]
  exact Slots.add _ _ p

theorem Slots.capacity {A : Bank ℕ} [FiniteDimensional F A] {x : ℕ → V} {n : ℕ}
    (p : Slots A n x) :
    ∃ B : Bank ℕ, FiniteDimensional F B ∧ Supplied B x ∧
      finrank F B ≤ finrank F A + n := by
  induction p with
  | start h => exact ⟨A, inferInstance, h, le_rfl⟩
  | linear L _ ih =>
    obtain ⟨B,b,s,d⟩ := ih
    exact ⟨B,b,fun f => s (f.comp L),d⟩
  | add a e _ ih =>
    obtain ⟨B,b,s,d⟩ := ih
    let _ := b
    refine ⟨addRow B e, inferInstance, ?_, (cost_one B e).trans (Nat.add_le_add_right d 1)⟩
    intro f
    simp only [map_add, map_smul, smul_eq_mul, mul_comm _ (f a)]
    exact (addRow B e).add_mem (le_addRow B e (s f))
      ((addRow B e).smul_mem (f a) (mem_addRow B e))

theorem slot_cost {k n : ℕ} {bits : Fin k → ℕ → F}
    (x : ℕ → V) (U : End F V) (L : V →ₗ[F] F)
    (step : ∀ i, x (i+1) = U (x i)) (hk : 3 ≤ k)
    (period : ∀ i, L (x (2^k+i)) = L (x i))
    (fair : Function.Injective (windows k fun i => L (x i)))
    (slots : Slots (raw bits) n x) :
    2^(k-1) - 1 ≤ n := by
  obtain ⟨B,b,s,d⟩ := slots.capacity
  let _ := b
  have h := prepares x U L step s
  let _ := finiteDimensional_of_le h
  have v := (future_rank hk period fair).trans (finrank_mono h)
  have base := raw_rank bits
  omega


/-- On any affine leaf whose tests separate b from its mate c, the
    opposite-pair indicator has just one positive in the leaf. The tests
    and the indicator together must then separate the whole input cube. -/
theorem split_leaf {k n : ℕ} (A : (Fin k → F) →ₗ[F] (Fin n → F))
    (L : (Fin k → F) →ₗ[F] F) (offset : F) (b c : Fin k → F)
    (separated : A b ≠ A c)
    (indicator : ∀ x, A x = A b → (L x + offset = 1 ↔ x = b ∨ x = c)) :
    k ≤ n+1 := by
  have inj : Function.Injective (A.prod L) := by
    apply LinearMap.ker_eq_bot.mp
    apply LinearMap.ker_eq_bot'.mpr
    intro z hz
    have az : A z = 0 := congrArg Prod.fst hz
    have lz : L z = 0 := congrArg Prod.snd hz
    have a : A (b+z) = A b := by rw [map_add, az, add_zero]
    have l : L (b+z) + offset = 1 := by
      rw [map_add, lz, add_zero]
      exact (indicator b rfl).mpr (.inl rfl)
    rcases (indicator _ a).mp l with yes | no
    · exact add_left_cancel (yes.trans (add_zero b).symm)
    · exact False.elim (separated (a.symm.trans (congrArg A no)))
  simpa only [finrank_prod, finrank_pi, Fintype.card_fin, finrank_self] using
    LinearMap.finrank_le_finrank_of_injective inj

theorem two_point_affine (f : F → V) :
    ∀ u : F, f u = f 0 + u • (f 1 - f 0) := by
  intro u
  rcases (show ∀ z : F, z = 0 ∨ z = 1 by decide) u with rfl | rfl <;> simp

#print axioms le_addRow
#print axioms mem_addRow
#print axioms addRow_le
#print axioms cost_one
#print axioms fresh
#print axioms Build.le
#print axioms Build.finite
#print axioms Build.cost
#print axioms Build.generating
#print axioms Generating.build
#print axioms budget_iff
#print axioms saturation_iff
#print axioms mem_future
#print axioms future_rank
#print axioms raw_rank
#print axioms products
#print axioms nine
#print axioms prepares
#print axioms state_cost
#print axioms affine_no
#print axioms fixed_no
#print axioms extra
#print axioms extra_fair
#print axioms enabled
#print axioms Slots.capacity
#print axioms slot_cost
#print axioms split_leaf
#print axioms two_point_affine
end Prepare
