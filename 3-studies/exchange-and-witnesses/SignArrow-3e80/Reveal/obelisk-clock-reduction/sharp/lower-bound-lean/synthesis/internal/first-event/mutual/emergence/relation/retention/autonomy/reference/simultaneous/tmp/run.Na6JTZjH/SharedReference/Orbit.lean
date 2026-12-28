namespace Orbit
open RefFrame RationalPorts Synchrony Spectrum
noncomputable section
variable {T : Set motion} {Y : Type}

-- An edge says the two left readings admit exactly the same right placement.
inductive Chain (T : Set motion) : motion → motion → Prop where
  | stay (a) : Chain T a a
  | link {a b h k} : h ∈ T → k ∈ T → join h a = join k b → Chain T a b
  | back {a b} : Chain T a b → Chain T b a
  | glue {a b c} : Chain T a b → Chain T b c → Chain T a c

def cls (T : Set motion) (a : motion) : Set motion := {b | Chain T a b}
theorem same {e f : motion} : cls T e = cls T f ↔ Chain T e f := by
  constructor
  · intro u
    have k : f ∈ cls T f := Chain.stay _
    rw [← u] at k
    exact k
  · intro d
    exact Set.ext fun _ => ⟨fun p => Chain.glue (.back d) p,fun p => Chain.glue d p⟩

structure World (T : Set motion) where
  e : motion
  h : T
  i : Bool
  j : Bool
def right (w : World T) := join w.h.val w.e
def L (w : World T) := Raw.L (w.e,w.i,w.j)
def R (w : World T) := Raw.R (right w,w.i,w.j)
def sharedRecord (w : World T) := cls T w.e

theorem leftEq (x y : World T) : L x = L y ↔ x.e=y.e ∧ x.i=y.i :=
  (Raw.Lfib _ _).trans (Price.equalLeft _ _)
theorem rightEq (x y : World T) : R x = R y ↔ right x=right y ∧ x.j=y.j :=
  (Raw.Rfib _ _).trans (Price.equalRight _ _)

theorem both : Return.solve (fun x : World T => (L x,R x)) id := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  rintro ⟨e,h,i,j⟩ ⟨f,k,l,m⟩ u
  obtain ⟨a,b⟩ := (leftEq _ _).mp (Prod.mk.inj u).1
  obtain ⟨d,c⟩ := (rightEq _ _).mp (Prod.mk.inj u).2
  change e=f at a
  change i=l at b
  change j=m at c
  subst f;subst l;subst m
  have eq : h=k := by
    apply Subtype.ext;apply RefFrame.ext;intro x
    apply e.val.injective
    exact congrArg (fun r : motion => r.val x) d
  subst k;rfl

theorem maximal (goal : World T → Y) :
    Return.solve L goal ∧ Return.solve R goal ↔ Return.solve sharedRecord goal := by
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,leftEq,rightEq,sharedRecord,same]
  constructor
  · rintro ⟨l,r⟩ x y u
    let z := fun e : motion => World.mk e x.h false false
    have fix (v : World T) : goal v = goal (z v.e) := by
      let p := {v with j := false}
      exact (l v p ⟨rfl,rfl⟩).trans (r p {p with i := false} ⟨rfl,rfl⟩ |>.trans
        (l _ (z v.e) ⟨rfl,rfl⟩))
    have path {a b : motion} (w : Chain T a b) : goal (z a) = goal (z b) := by
      induction w with
      | stay => rfl
      | @link a b h k s t v =>
        let p : World T := ⟨a,⟨h,s⟩,false,false⟩
        let q : World T := ⟨b,⟨k,t⟩,false,false⟩
        exact (l (z a) p ⟨rfl,rfl⟩).trans ((r p q ⟨v,rfl⟩).trans (l q (z b) ⟨rfl,rfl⟩))
      | back _ i => exact i.symm
      | glue _ _ i j => exact i.trans j
    exact (fix x).trans ((path u).trans (fix y).symm)
  · intro h
    exact ⟨fun x y u => h _ _ (u.1 ▸ Chain.stay x.e : Chain T x.e y.e),
      fun x y u => h x y (.link x.h.property y.h.property u.1)⟩

theorem price (tag : motion → Y) :
    Return.solve (fun e => (cls T e,tag e)) id ↔
    ∀ a b, Chain T a b → tag a = tag b → a=b := by
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,Prod.mk.injEq,same,id_eq,and_imp]

theorem exactLoss : Return.solve (cls T) id ↔ T.Subsingleton := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro d h u k v
    let g := join (inverse k) h
    have t : join h (identity op) = join k g := by
      apply RefFrame.ext;intro x
      change h.val x = h.val (k.val.symm (k.val x))
      rw [Equiv.symm_apply_apply]
    have m : identity op = g := d _ _ (same.mpr (.link u v t))
    rw [← m] at t
    exact RefFrame.ext fun x => congrArg (fun f : motion => f.val x) t
  · intro d a b u
    change a=b
    have w := same.mp u
    clear u
    induction w with
    | stay => rfl
    | @link a b h k l r v =>
      have y := d l r
      subst h
      apply RefFrame.ext;intro x
      have z := congrArg (fun f : motion => f.val (k.val.symm x)) v
      change a.val (k.val (k.val.symm x)) = b.val (k.val (k.val.symm x)) at z
      simpa using z
    | back _ i => exact i.symm
    | glue _ _ i j => exact i.trans j

theorem invariantTag (tag : motion → Y) (s : scalar tag) :
    Return.solve (fun e => (cls T e,tag e)) id ↔ T.Subsingleton := by
  have c (e : motion) : tag e = tag (identity op) := by
    have d : join (identity op) e=e := RefFrame.ext fun _ => rfl
    exact d ▸ s (identity op) e
  rw [← exactLoss]
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,Prod.mk.injEq]
  exact ⟨fun h a b t => h _ _ ⟨t,(c a).trans (c b).symm⟩,fun h a b t => h a b t.1⟩

def options (p : motion) : Set motion := {identity op,p}
def act (p e : motion) := join p e
theorem edge (p e : motion) : Chain (options p) e (act p e) :=
  .link (Or.inr rfl : p ∈ options p) (Or.inl rfl : identity op ∈ options p)
    (RefFrame.ext fun _ => rfl)
theorem quarterTwice (e : motion) : act quarter (act quarter e)=e := by
  apply RefFrame.ext;intro x
  change e.val (quarter.val (quarter.val x))=e.val x
  apply congrArg e.val
  cases x with
  | none => simp [quarter,neg,inversion,RationalPorts.flip]
  | some x =>
    by_cases t : x=0
    · simp [quarter,neg,inversion,RationalPorts.flip,t]
    · simp [quarter,neg,inversion,RationalPorts.flip,t]

theorem double {a b : motion} : Chain (options quarter) a b ↔ b=a ∨ b=act quarter a := by
  constructor
  · intro w
    induction w with
    | stay => exact Or.inl rfl
    | @link a b h k s t u =>
      have v (x : motion) : join (identity op) x=x := RefFrame.ext fun _ => rfl
      rcases s with rfl|rfl <;> rcases t with rfl|rfl
      · rw [v,v] at u;exact Or.inl u.symm
      · rw [v] at u
        exact Or.inr (u.symm ▸ (quarterTwice b).symm : b=act quarter a)
      · rw [v] at u;exact Or.inr u.symm
      · exact Or.inl (RefFrame.ext fun x => by
          have d := congrArg (fun r : motion => r.val (quarter.val.symm x)) u
          change a.val (quarter.val (quarter.val.symm x)) = b.val (quarter.val (quarter.val.symm x)) at d
          simpa using d.symm)
    | @back a b _ i =>
      rcases i with rfl|rfl
      · exact Or.inl rfl
      · exact Or.inr (quarterTwice a).symm
    | @glue a b c _ _ i j =>
      rcases i with rfl|rfl <;> rcases j with rfl|rfl
      · exact Or.inl rfl
      · exact Or.inr rfl
      · exact Or.inr rfl
      · exact Or.inl (quarterTwice a)
  · rintro (rfl|rfl)
    · exact .stay _
    · exact edge _ _

theorem keepsPair :
    Return.solve (cls (options quarter)) (fun e : motion => ({e.val none,e.val (some 0)} : Set Pt)) := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro a b u
  rcases double.mp (same.mp u) with rfl|rfl
  · rfl
  · have d : quarter.val none=some 0 := by decide +kernel
    have f : quarter.val (some 0)=none := by decide +kernel
    change _ = ({a.val (quarter.val none),a.val (quarter.val (some 0))} : Set Pt)
    rw [d,f,Set.pair_comm]

theorem lost : ¬Return.solve (cls (options quarter)) id := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have d : identity op = act quarter (identity op) := h _ _ (same.mpr (edge _ _))
  exact Spectrum.zero none ((Spectrum.common _ _).mpr
    (congrArg (fun r : motion => r.val none) d.symm))

theorem bit : ∃ tag : motion → Bool,
    Return.solve (fun e => (cls (options quarter) e,tag e)) id := by
  classical
  let pick (S : Set motion) : motion := if h : S.Nonempty then h.choose else identity op
  let C := cls (options quarter)
  have ok (e : motion) : pick (C e) ∈ C e := by
    have m : (C e).Nonempty := ⟨e,Chain.stay _⟩
    simp only [pick,dite_eq_left m];exact m.choose_spec
  refine ⟨fun e => decide (e=pick (C e)),(price _).mpr ?_⟩
  intro a b d h
  have f : C a = C b := same.mpr d
  rw [← f] at h
  rcases double.mp d with rfl|rfl
  · rfl
  rcases double.mp (ok a) with v|v
  · rw [v] at h;symm;simpa using h
  · rw [v] at h;simpa using h

def drift : ℕ → motion
  | 0 => identity op
  | n+1 => act slide (drift n)
theorem chainDrift (n : ℕ) : Chain (options slide) (identity op) (drift n) := by
  induction n with
  | zero => exact .stay _
  | succ n h => exact h.glue (edge _ _)
theorem value (n : ℕ) (x : ℚ) : (drift n).val (some x)=some (x+20*(n:ℚ)) := by
  induction n generalizing x with
  | zero => simp [drift,identity]
  | succ n h =>
    change (drift n).val (some (x - (-20))) = _
    rw [h,Nat.cast_succ];congr 1;ring
theorem distinct : Function.Injective drift := by
  intro i j d
  have v := value i 0
  rw [d,value] at v
  have eq : (j:ℚ)=(i:ℚ) := by linarith [Option.some.inj v]
  exact_mod_cast eq.symm
theorem infinite [Finite Y] (tag : motion → Y) :
    ¬Return.solve (fun e => (cls (options slide) e,tag e)) id := by
  rw [price]
  intro d
  have i : Function.Injective (tag ∘ drift) :=
    fun a b k => distinct (d _ _ ((chainDrift a).back.glue (chainDrift b)) k)
  have : Finite ℕ := Finite.of_injective _ i
  exact not_finite ℕ

theorem countable (U : Set motion) :
    ∃ tag : motion → ℕ, Return.solve (fun e => (cls U e,tag e)) id := by
  let f := fun e : motion => (e.val none,e.val (some 0),e.val (some 1))
  have u : Function.Injective f := by
    intro e g k
    exact Price.frameEq (x:=(e,false,false)) (y:=(g,false,false)) k
  have : Countable motion := Function.Injective.countable u
  obtain ⟨g,h⟩ := Countable.exists_injective_nat motion
  exact ⟨g,(price _).mpr fun _ _ _ e => h e⟩
end
end Orbit
