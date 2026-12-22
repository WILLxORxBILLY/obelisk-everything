import FirstEvent
open Module Age Coupled Sensor Centers
open scoped InnerProductSpace
namespace Cost
variable {n : ℕ}
abbrev Arm (n : ℕ) := Bool × Fin (n+1)
abbrev Input (n : ℕ) := Option (Arm n)
def display (p : Input n) (i : ℕ) : S :=
  match p with
  | none => none
  | some (b,k) => if k.val < i then some b else none
def initial (p : Input n) : Z :=
  match p with
  | none => (base,(1,false))
  | some (b,k) => start k.val b
theorem monitors (p : Input n) (i : ℕ) :
    observe.view (observe.run^[i] (initial p)) = Origin.move full (display p i) ∧
    observe.view (observe.run^[i] (initial p).swap) = Origin.move full (display p i) := by
  rw [(parallelView _ _).1,and_self]
  rcases p with _|⟨b,k⟩
  · exact (forever (base,(1,false)) (by simp [opposite,base]) i).1
  · simp only [initial,history,display]
    split
    · rename_i a;rw [ite_eq_right (by omega)];rfl
    · rename_i a;rw [ite_eq_left (by omega)];rfl
theorem separate (p q : Input n) (ne : p ≠ q) :
    ∃ i ≤ n+1, display p i ≠ display q i := by
  rcases p with _|⟨b,k⟩ <;> rcases q with _|⟨c,j⟩
  · contradiction
  · exact ⟨j.val+1,by omega,by simp [display]⟩
  · exact ⟨k.val+1,by omega,by simp [display]⟩
  · rcases lt_trichotomy k.val j.val with e|e|e
    · exact ⟨k.val+1,by omega,by simp [display,show ¬ j.val < k.val+1 by omega]⟩
    · have h : b ≠ c := fun a => ne (by rw [a,Fin.ext e])
      exact ⟨k.val+1,by omega,by simp [display,e,h]⟩
    · exact ⟨j.val+1,by omega,by simp [display,show ¬ k.val < j.val+1 by omega]⟩
def logbook (p : Input n) (i : Fin (n+2)) := display p i.val
theorem repair {Y : Type} (tag : Input n → Y) :
    Return.solve (fun p => (full,tag p)) logbook ↔ Function.Injective tag := by
  unfold Return.solve
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h p q e
    by_contra ne
    obtain ⟨i,le,d⟩ := separate p q ne
    exact d (congrFun (h p q (by simp [e])) ⟨i,by omega⟩)
  · intro h p q e;rw [h (show tag p = tag q from congrArg Prod.snd e)]
theorem classicalMinimum (n : ℕ) : Fintype.card (Input n) = 2*(n+1)+1 ∧
    Return.solve (fun p : Input n => (full,p)) logbook := by
  exact ⟨by simp [Input,Arm],(repair id).mpr Function.injective_id⟩
variable {H Y : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
  [NormedAddCommGroup Y] [InnerProductSpace ℂ Y]
def future (s : S) (w : List Bool) := Centers.any (w.foldl update (Origin.move full s))
def corner (q : Seven.Q) : Triple :=
  ![full,(false,true,true),(true,false,true),(true,false,false),
    (false,true,false),(false,false,false),(false,false,true)] q
theorem transition : ∀ q b, corner (Seven.step7 q b) = update (corner q) b := by decide +kernel
theorem continued (q : Seven.Q) (w : List Bool) :
    corner (w.foldl Seven.step7 q) = w.foldl update (corner q) := by
  induction w generalizing q with
  | nil => rfl
  | cons b w ih => simp only [List.foldl_cons,ih,transition]
def index : S → Seven.Q
  | none => 0
  | some false => 1
  | some true => 2
theorem operational (s : S) (w : List Bool) :
    future s w = Seven.read7 (w.foldl Seven.step7 (index s)) := by
  have a : ∀ t, Origin.move full t = corner (index t) := by decide +kernel
  have b : ∀ q, Centers.any (corner q) = Seven.read7 q := by decide +kernel
  rw [future,a,← continued,b]
theorem probes : ∀ a b : S, a ≠ b → ∃ t : Bool, future a [t,!t] ≠ future b [t,!t] := by
  decide +kernel
structure Reads (n : ℕ) (U : H ≃ₗᵢ[ℂ] H) (x : Input n → H)
    (D : List Bool → Bool → H →ₗ[ℂ] Y) : Prop where
  nonzero : ∀ p, x p ≠ 0
  iso : ∀ t a b, ⟪D t false a,D t false b⟫_ℂ + ⟪D t true a,D t true b⟫_ℂ = ⟪a,b⟫_ℂ
  exactBit : ∀ p i, i ≤ n+1 → ∀ t, D t (!(future (display p i) t)) (vec U (x p) i) = 0
variable {U : H ≃ₗᵢ[ℂ] H} {x : Input n → H} {D : List Bool → Bool → H →ₗ[ℂ] Y}
lemma zero (r : Reads n U x D) (p q : Input n) (i j : ℕ) (a : i ≤ n+1) (b : j ≤ n+1)
    (ne : display p i ≠ display q j) : ⟪vec U (x p) i,vec U (x q) j⟫_ℂ = 0 := by
  obtain ⟨t,e⟩ := probes _ _ ne
  have l := r.exactBit p i a [t,!t]
  have g := r.exactBit q j b [t,!t]
  rw [← r.iso [t,!t]]
  cases a₀ : future (display p i) [t,!t] <;> cases b₀ : future (display q j) [t,!t] <;>
    simp [a₀,b₀] at e l g <;> simp [l,g]
lemma pre (r : Reads n U x D) (p q : Input n) (ne : p ≠ q) : ⟪x p,x q⟫_ℂ = 0 := by
  obtain ⟨i,le,d⟩ := separate p q ne
  have z := zero r p q i i le le d
  have h := PairCost.translated U (x p) (x q) 0 0 i
  rw [zero_add] at h
  exact h.symm.trans z
def fast (b : Bool) : Input n := some (b,0)
def post (U : H ≃ₗᵢ[ℂ] H) (x : Input n → H) (s : Arm n) :=
  vec U (x (fast s.1)) (s.2.val+1)
lemma across (r : Reads n U x D) (p : Input n) (s : Arm n) :
    ⟪x p,post U x s⟫_ℂ = 0 := by
  apply zero r p (fast s.1) 0 (s.2.val+1) (by omega) (by omega)
  cases p <;> simp [display,fast]
lemma later (r : Reads n U x D) (s t : Arm n) (lt : s.2.val < t.2.val) :
    ⟪post U x s,post U x t⟫_ℂ = 0 := by
  have e := PairCost.translated U (x (fast s.1)) (x (fast t.1)) 0 (t.2.val-s.2.val) (s.2.val+1)
  rw [zero_add,show t.2.val-s.2.val+(s.2.val+1)=t.2.val+1 by omega] at e
  exact e.trans (zero r _ _ _ _ (by omega) (by omega) (by simp [display,fast];omega))
lemma after (r : Reads n U x D) (s t : Arm n) (ne : s ≠ t) :
    ⟪post U x s,post U x t⟫_ℂ = 0 := by
  rcases lt_trichotomy s.2.val t.2.val with a|a|a
  · exact later r s t a
  · have f : s.1 ≠ t.1 := fun e => ne (Prod.ext e (Fin.ext a))
    exact zero r (fast s.1) (fast t.1) _ _ (by omega) (by omega) (by simp [fast,display,f])
  · exact inner_eq_zero_symm.mp (later r t s a)
theorem capacity [FiniteDimensional ℂ H] (r : Reads n U x D) :
    4*(n+1)+1 ≤ finrank ℂ H := by
  let u : Input n ⊕ Arm n → H := Sum.elim x (post U x)
  have nz (i) : u i ≠ 0 := by
    cases i with
    | inl p => exact r.nonzero p
    | inr s =>
      intro e
      have a := Age.norm U (x (fast s.1)) (s.2.val+1)
      change ‖u (Sum.inr s)‖ = _ at a
      rw [e,norm_zero] at a
      exact r.nonzero _ (norm_eq_zero.mp a.symm)
  have orth : Pairwise (fun i j => ⟪u i,u j⟫_ℂ = 0) := by
    rintro (p|s) (q|t) ne
    · exact pre r p q (fun e => ne (by rw [e]))
    · exact across r p t
    · exact inner_eq_zero_symm.mp (across r q s)
    · exact after r s t (fun e => ne (by rw [e]))
  have h := (linearIndependent_of_ne_zero_of_inner_eq_zero nz orth).fintype_card_le_finrank
  simp [Input,Arm] at h
  omega
-- The common unitary is two cycles and a single fixed state.
abbrev Cell (n : ℕ) := Option (Bool × Fin (n+n+2))
abbrev Space (n : ℕ) := EuclideanSpace ℂ (Cell n)
noncomputable def advance (n : ℕ) : Space n ≃ₗᵢ[ℂ] Space n :=
  LinearIsometryEquiv.piLpCongrLeft 2 ℂ ℂ (Equiv.optionCongr
    (Equiv.prodCongr (Equiv.refl Bool) (Equiv.addRight 1)))
def addr (p : Input n) (i : ℕ) (le : i ≤ n+1) : Cell n :=
  match p with
  | none => none
  | some (b,k) => some (b,⟨n-k.val+i,by omega⟩)
noncomputable def load (p : Input n) : Space n := EuclideanSpace.single (addr p 0 (by omega)) 1
def label (s : Cell n) : S :=
  match s with
  | none => none
  | some (b,j) => if n < j.val then some b else none
def test (s : Cell n) (t : List Bool) : Bool := future (label s) t
lemma correct (p : Input n) (i : ℕ) (le : i ≤ n+1) :
    label (addr p i le) = display p i := by
  rcases p with _|⟨b,k⟩
  · rfl
  · simp only [addr,label,display,show (n < n-k.val+i) ↔ (k.val < i) by omega]
lemma run (p : Input n) (i : ℕ) (le : i ≤ n+1) :
    vec (advance n) (load p) i = EuclideanSpace.single (addr p i le) 1 := by
  induction i with
  | zero => rfl
  | succ i ih =>
    rw [Age.succ,ih (by omega)]
    unfold advance
    rw [EuclideanSpace.piLpCongrLeft_single]
    congr 1
    rcases p with _|⟨b,k⟩
    · rfl
    · change some (b, (⟨n-k.val+i,by omega⟩ : Fin (n+n+2))+1) =
        some (b, (⟨n-k.val+(i+1),by omega⟩ : Fin (n+n+2)))
      apply congrArg (fun q : Fin (n+n+2) => some (b,q))
      apply Fin.ext
      rw [Fin.val_add_one]
      simp [Fin.ext_iff,Nat.add_assoc];omega
theorem attain (n : ℕ) :
    Reads n (advance n) load (Seven.mask test) ∧ finrank ℂ (Space n) = 4*(n+1)+1 := by
  refine ⟨⟨?_,(Seven.attains (test (n:=n))).iso,?_⟩,by simp [Space,Cell];omega⟩
  · intro p
    have a : ‖load p‖ = 1 := by simp [load]
    intro e;simp [e] at a
  · intro p i le t
    rw [run p i le]
    ext j
    by_cases e : j = addr p i le
    · subst j;simp [Seven.mask,test,correct]
    · simp [Seven.mask,e]
abbrev Time (n : ℕ) := Input n × Fin (n+2)
def required (a : Time n) := future (display a.1 a.2.val)
variable {K : Type} [Fintype K]
def atTime (U : H ≃ₗᵢ[ℂ] H) (rho : Input n → K → H) (a : Time n) (j : K) :=
  vec U (rho a.1 j) a.2.val
theorem mixed [FiniteDimensional ℂ H] (rho : Input n → K → H)
    (h : Seven.Readable required (atTime U rho) D) : 4*(n+1)+1 ≤ finrank ℂ H := by
  have nz (p : Input n) : ∃ j, rho p j ≠ 0 := by
    by_contra! e
    have a := h.unit (p,0)
    simp [atTime,vec,e] at a
  choose j nonzero using nz
  apply capacity (U:=U) (x:=fun p => rho p (j p)) (D:=D)
  refine ⟨nonzero,h.iso,?_⟩
  intro p i le w
  have z := (Finset.sum_eq_zero_iff_of_nonneg (fun _ _ => sq_nonneg _)).mp
    (h.exactBit (p,⟨i,by omega⟩) w)
  simpa [required,atTime] using z (j p) (Finset.mem_univ _)
theorem common (n : ℕ) :
    Seven.Readable required (atTime (advance n) (fun p (_ : Unit) => load p)) (Seven.mask test) ∧
      finrank ℂ (Space n) = 4*(n+1)+1 := by
  obtain ⟨r,d⟩ := attain n
  refine ⟨⟨?_,r.iso,?_⟩,d⟩
  · intro a;simp [atTime,Age.norm,load]
  · intro a t
    have h := r.exactBit a.1 a.2.val (by omega) t
    simp [atTime,required,h]
-- audit lines
#print axioms monitors
#print axioms separate
#print axioms repair
#print axioms classicalMinimum
#print axioms transition
#print axioms continued
#print axioms operational
#print axioms probes
#print axioms zero
#print axioms pre
#print axioms across
#print axioms later
#print axioms after
#print axioms capacity
#print axioms correct
#print axioms run
#print axioms attain
#print axioms mixed
#print axioms common
