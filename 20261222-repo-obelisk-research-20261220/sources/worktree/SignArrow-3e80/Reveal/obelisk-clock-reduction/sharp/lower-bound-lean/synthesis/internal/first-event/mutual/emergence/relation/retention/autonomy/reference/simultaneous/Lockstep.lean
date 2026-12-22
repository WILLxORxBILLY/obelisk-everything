import SharedReference
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms RationalPorts.sentence
#print axioms Orbit.maximal
#print axioms Orbit.price

namespace Tandem
open RefFrame Obelisk.One
noncomputable section
variable {P : Type} {H : Op P}
abbrev Pair (H : Op P) := Aut H × Aut H
def diag (H : Op P) (v : Pair H) := v.1 = v.2
def change (a b : Aut H) (v : Pair H) : Pair H := (join a v.1,join b v.2)
def rel (v : Pair H) := Gauge.rel v.1 v.2
def closed (a b : Aut H) (R : Pair H → Prop) := ∀ v, R v → R (change a b v)
def covers (R : Pair H → Prop) := ∀ e, R (e,e)
def invol (a : Aut H) := ∀ x, a.val (a.val x) = x
theorem swap (q : Axiom H) (a b : P) : invol (exchange q a b) :=
  ((axiom_iff H).mp q).twice a b
theorem cancel (e : Aut H) {a b : Aut H} : join a e = join b e ↔ a=b :=
  ⟨fun d => RefFrame.ext fun x => e.val.injective (congrArg (fun g : Aut H => g.val x) d),
   fun d => by rw [d]⟩
theorem undo {a : Aut H} (u : invol a) (e : Aut H) : join a (join a e) = e :=
  RefFrame.ext fun x => congrArg e.val (u x)
theorem twice {a b : Aut H} (u : invol a) (v : invol b) :
    Function.Involutive (change a b) :=
  fun p => Prod.ext (undo u p.1) (undo v p.2)
theorem stable (a b : Aut H) : closed a b (diag H) ↔ a=b := by
  constructor
  · intro d
    exact (cancel _).mp (d (identity H,identity H) rfl)
  · rintro rfl ⟨e,f⟩ (t : e=f)
    exact (cancel e).mpr rfl |>.trans (congrArg (join a) t)
theorem rigidPair (q : Axiom H) (m : Room P) {a b c d : P} (ab : a ≠ b) (cd : c ≠ d) :
    exchange q a b = exchange q c d ↔ (a=c ∧ b=d) ∨ (a=d ∧ b=c) := by
  have law := (axiom_iff H).mp q
  constructor
  · intro k
    have p (x : P) (u : x=a ∨ x=b) : x=c ∨ x=d := by
      apply (law.fixed m c d cd x).mp
      change (exchange q c d).val x=x
      rw [← k]
      exact (law.fixed m a b ab x).mpr u
    rcases p a (.inl rfl) with ac|ad <;> rcases p b (.inr rfl) with bc|bd
    · exact (ab (ac.trans bc.symm)).elim
    · exact .inl ⟨ac,bd⟩
    · exact .inr ⟨ad,bc⟩
    · exact (ab (ad.trans bd.symm)).elim
  · rintro (⟨rfl,rfl⟩|⟨rfl,rfl⟩)
    · rfl
    · exact RefFrame.ext (law.sym _ _)
theorem twoPort (q : Axiom H) {a b c d : P} (ab : a ≠ b) (ac : a ≠ c)
    (bc : b ≠ c) (cd : c ≠ d) :
    exchange q a b ≠ exchange q c d := by
  have m := of_triple ab ac bc
  intro h
  exact ((rigidPair q m ab cd).mp h).elim (fun r => ac r.1) (fun r => bc r.2)

-- No common axis or special choice of initial relative placement is needed.
theorem intrinsic (q : Axiom H) {a b c d : P} (e f : Aut H)
    (ab : a ≠ b) (cd : c ≠ d) (ac : e.val a ≠ f.val c) (bc : e.val b ≠ f.val c) :
    rel (change (exchange q a b) (exchange q c d) (e,f)) ≠ rel (e,f) := by
  intro eq
  obtain ⟨g,u,v⟩ := (Gauge.complete e f _ _).mp eq.symm
  have left (x : P) : g.val (e.val x)=e.val (s H a b x) :=
    congrArg (fun r : Aut H => r.val x) u
  have right (x : P) : g.val (f.val x)=f.val (s H c d x) :=
    congrArg (fun r : Aut H => r.val x) v
  have m := of_triple (e.val.injective.ne ab) ac bc
  have w : s H (e.val a) (e.val b) (f.val c) = f.val c := by
    have z := left (e.val.symm (f.val c))
    rw [e.property,Equiv.apply_symm_apply,right,
      (((axiom_iff H).mp q).fixed m c d cd c).mpr (.inl rfl)] at z
    exact z.symm
  exact (q.fourth _ _ _ (e.val.injective.ne ab) ac bc).2.2.1 w

variable {a b : Aut H} {R : Pair H → Prop}
def patch (a b : Aut H) (v : Pair H) := diag H v ∨ ∃ e, v=change a b (e,e)
theorem least (u : invol a) (v : invol b) :
    covers (patch a b) ∧ closed a b (patch a b) ∧
    ∀ S : Pair H → Prop, covers S → closed a b S → ∀ z, patch a b z → S z := by
  refine ⟨fun _ => .inl rfl,?_,?_⟩
  · rintro ⟨e,f⟩ (d|⟨g,k⟩)
    · change e=f at d
      subst f; exact .inr ⟨e,rfl⟩
    · rw [k,twice u v];exact .inl rfl
  · rintro S c t ⟨e,f⟩ (d|⟨g,k⟩)
    · change e=f at d
      subst f;exact c _
    · rw [k];exact t _ (c _)

def delta (a b : Aut H) := Gauge.rel a b
theorem delta_eq (a b : Aut H) : delta a b=identity H ↔ a=b := by
  constructor
  · intro d;apply RefFrame.ext;intro x
    have k := Gauge.coord a b x
    rw [show Gauge.rel a b = identity H from d] at k
    exact k
  · rintro rfl;exact RefFrame.ext fun _ => a.val.symm_apply_apply _
theorem alternatives (a b : Aut H) (e f : Aut H) :
    patch a b (e,f) ↔ f=e ∨ f=join (delta a b) e := by
  constructor
  · rintro (t|⟨g,d⟩)
    · exact Or.inl (Eq.symm t)
    · obtain ⟨w,z⟩ := Prod.mk.inj d
      change e = join a g at w
      change f = join b g at z
      rw [w,z]
      exact Or.inr (RefFrame.ext fun x => congrArg g.val (Gauge.coord a b x).symm)
  · rintro (rfl|rfl)
    · exact Or.inl rfl
    · refine Or.inr ⟨join (inverse a) e,Prod.ext ?_ rfl⟩
      exact RefFrame.ext fun x => congrArg e.val (a.val.symm_apply_apply x).symm

def first (z : {v // R v}) := z.val.1
def second (z : {v // R v}) := z.val.2
def aligned (z : {v // R v}) := diag H z.val
def phase (z : {v // R v}) : Bool := by classical exact decide (aligned z)
theorem collision (c : covers R) (k : closed a b R) (d : a ≠ b) :
    ¬Return.solve (@first P H R) aligned ∧ ¬Return.solve (@second P H R) aligned := by
  let x := identity H
  let w : {v // R v} := ⟨change a b (x,x),k _ (c _)⟩
  have fail : ¬aligned w := fun t => d ((cancel x).mp t)
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun t => fail ((t w ⟨(_, _),c _⟩ rfl).mpr rfl),
    fun t => fail ((t w ⟨(_, _),c _⟩ rfl).mpr rfl)⟩

theorem bitRepairs (a b : Aut H) :
    Return.solve (fun z : {v // patch a b v} => (first z,phase z)) id := by
  classical
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  rintro ⟨⟨e,f⟩,p⟩ ⟨⟨g,h⟩,q⟩ eq
  obtain ⟨s,t⟩ := Prod.mk.inj eq
  change e=g at s
  subst g
  have w : e=f ↔ e=h := by
    by_cases u : e=f <;> by_cases v : e=h <;> simp [phase,aligned,diag,u,v] at t ⊢ <;> assumption
  apply Subtype.ext;refine Prod.ext rfl ?_
  change f=h
  rcases (alternatives _ _ _ _).mp p with rfl|rfl <;>
    rcases (alternatives _ _ _ _).mp q with t|t
  · exact t.symm
  · exact w.mp rfl
  · exact (w.mpr t.symm).symm.trans t.symm
  · exact t.symm
end
end Tandem
#print axioms Tandem.swap
#print axioms Tandem.cancel
#print axioms Tandem.undo
#print axioms Tandem.twice
#print axioms Tandem.stable
#print axioms Tandem.rigidPair
#print axioms Tandem.twoPort
#print axioms Tandem.intrinsic
#print axioms Tandem.least
#print axioms Tandem.delta_eq
#print axioms Tandem.alternatives
#print axioms Tandem.collision
#print axioms Tandem.bitRepairs

namespace Pulse
open Tandem RefFrame RationalPorts Obelisk.One Synchrony
noncomputable section

def l : motion := exchange sentence none (some 0)
def r : motion := exchange sentence (some 2) (some 3)
def p := delta l r
def menu := Orbit.options p
def permitted := patch l r
theorem il : invol l := swap sentence _ _
theorem ir : invol r := swap sentence _ _
theorem different : l ≠ r := twoPort sentence (by simp) (by simp) (by norm_num) (by norm_num)
theorem nontrivial : p ≠ identity op := fun d => different ((delta_eq l r).mp d)
theorem two : covers permitted ∧ closed l r permitted ∧
    ∀ R : Pair op → Prop, covers R → closed l r R → ∀ x, permitted x → R x := least il ir
theorem actual : Function.Involutive (change l r) := Tandem.twice il ir
theorem active : closed l l (diag op) ∧ Function.Involutive (change l l) ∧
    ∀ e, change l l (e,e) ≠ (e,e) := by
  refine ⟨(stable l l).mpr rfl,Tandem.twice il il,?_⟩
  intro e h
  have d : join l e=e := (Prod.mk.inj h).1
  have u := congrArg (fun g : motion => g.val (some 1)) d
  have g : s op none (some 0) (some 1) = some 1 := e.val.injective u
  rw [affine] at g;norm_num at g

-- Every finite common postcomposition leaves the relative placement unchanged.
def together (g : motion) (z : Pair op) := (join z.1 g,join z.2 g)
def word : List motion → Pair op → Pair op
  | [],z => z
  | g::gs,z => word gs (together g z)
theorem synchronized (gs : List motion) (z : Pair op) : rel (word gs z) = rel z := by
  induction gs generalizing z with
  | nil => rfl
  | cons g gs ih => exact (ih _).trans (Gauge.intrinsic _ _ g)

theorem applyP (x : Pt) : p.val x = s op none (some 0) (s op (some 2) (some 3) x) := rfl

theorem separate (i j : Bool) (h : motion) (k : h ∈ menu) :
    Worlds.avoid (Raw.B j) (Raw.A i) h := by
  rcases k with k|k
  · rw [k];exact (Spectrum.valid i j).1
  · change h=p at k;subst h
    have d : ∀ i j, ∀ x ∈ Raw.B j, Unlabelled.turn none (some 0)
        (Unlabelled.turn (some 2) (some 3) x) ∉ Raw.A i := by decide +kernel
    intro x v
    rw [applyP,Unlabelled.arithmetic,Unlabelled.arithmetic]
    exact d i j x v

theorem realized (e f : motion) : permitted (e,f) ↔
    ∃ h ∈ menu, f=join h e := by
  rw [permitted,alternatives]
  have u : join (identity op) e=e := RefFrame.ext fun _ => rfl
  constructor
  · rintro (d|d)
    · exact ⟨_,Or.inl rfl,d.trans u.symm⟩
    · exact ⟨p,Or.inr rfl,d⟩
  · rintro ⟨h,t,g⟩
    rcases t with rfl|rfl
    · exact Or.inl (g.trans u)
    · exact Or.inr g

theorem apart (e f : motion) (k : permitted (e,f)) (i j : Bool) :
    Disjoint (Raw.L (e,i,j)) (Raw.R (f,i,j)) := by
  obtain ⟨h,t,rfl⟩ := (realized _ _).mp k
  apply Finset.disjoint_left.mpr
  intro z a b
  obtain ⟨x,u,rfl⟩ := Finset.mem_image.mp a
  obtain ⟨y,v,d⟩ := Finset.mem_image.mp b
  have eq : h.val y=x := e.val.injective d
  exact separate i j h t _ v (eq.symm ▸ u)

-- The same single set operation is used by both sides.
def rule (U V : Finset Pt) :=
  ∃ a b c, Unlabelled.shape U a b c ∧ V=U.image (s op a b)
theorem moveSet (U : Finset Pt) (g : motion) (a b : Pt) :
    U.image (join (exchange sentence a b) g).val =
      (U.image g.val).image (s op (g.val a) (g.val b)) := by
  rw [Finset.image_image]
  exact Finset.image_congr fun x _ => g.property _ _ x
theorem leftRule (e : motion) (i j : Bool) (V : Finset Pt) :
    rule (Raw.L (e,i,j)) V ↔ V=Raw.L (join l e,i,j) := by
  constructor
  · rintro ⟨a,b,c,u,rfl⟩
    have d : (a,b,c)=(e.val none,e.val (some 0),e.val (some 1)) :=
      (Raw.selectL _ _ _ _).mp u
    obtain ⟨rfl,w⟩ := Prod.mk.inj d
    obtain ⟨rfl,rfl⟩ := Prod.mk.inj w
    exact (moveSet (Raw.A i) e _ _).symm
  · rintro rfl
    exact ⟨_,_,_,Raw.seen e (Raw.markedL i),moveSet (Raw.A i) e _ _⟩
theorem rightRule (e : motion) (i j : Bool) (V : Finset Pt) :
    rule (Raw.R (e,i,j)) V ↔ V=Raw.R (join r e,i,j) := by
  constructor
  · rintro ⟨a,b,c,u,rfl⟩
    have d : (a,b,c)=(e.val (some 2),e.val (some 3),e.val (some 4)) :=
      (Raw.selectR _ _ _ _).mp u
    obtain ⟨rfl,w⟩ := Prod.mk.inj d
    obtain ⟨rfl,rfl⟩ := Prod.mk.inj w
    exact (moveSet (Raw.B j) e _ _).symm
  · rintro rfl
    exact ⟨_,_,_,Raw.seen e (Raw.markedR j),moveSet (Raw.B j) e _ _⟩

theorem alternative (e : motion) (i j : Bool) :
    ∃ a b c, Unlabelled.shape (Raw.R (e,i,j)) a b c ∧
    Price.cook a b c=(e.val none,e.val (some 0),e.val (some 1)) := by
  exact ⟨_,_,_,Raw.seen e (Raw.markedR j),Price.recipe _⟩

theorem oldFrame : ¬Return.solve (Orbit.cls menu) id := by
  rw [Orbit.exactLoss]
  intro h
  exact nontrivial (h (Or.inr rfl) (Or.inl rfl))
end
end Pulse
#print axioms Pulse.il
#print axioms Pulse.ir
#print axioms Pulse.different
#print axioms Pulse.nontrivial
#print axioms Pulse.two
#print axioms Pulse.actual
#print axioms Pulse.active
#print axioms Pulse.synchronized
#print axioms Pulse.applyP
#print axioms Pulse.separate
#print axioms Pulse.realized
#print axioms Pulse.apart
#print axioms Pulse.moveSet
#print axioms Pulse.leftRule
#print axioms Pulse.rightRule
#print axioms Pulse.alternative
#print axioms Pulse.oldFrame

namespace Escape
open Pulse RefFrame RationalPorts Obelisk.One Synchrony
noncomputable section

def next (x : ℚ) := (5*x-12)/(5-2*x)
def value : ℕ → ℚ
  | 0 => 0
  | n+1 => next (value n)
theorem compute (x : ℚ) (d : 5-2*x ≠ 0) : p.val (some x) = some (next x) := by
  rw [applyP,Unlabelled.arithmetic (some 2)]
  have n : 2*x-2-3 ≠ 0 := by intro z;apply d;linarith
  simp [Unlabelled.turn,n,affine,next]
  rw [show 2*x-2-3 = -(5-2*x) by ring]
  field_simp
  ring

theorem below (n : ℕ) : value n ≤ 0 := by
  induction n with
  | zero => exact le_refl _
  | succ n h =>
    rw [value,next]
    exact div_nonpos_of_nonpos_of_nonneg (by linarith) (by linarith)
theorem inc {x y : ℚ} (u : x<y) (v : y≤0) : next x < next y := by
  unfold next
  rw [div_lt_div_iff₀ (by linarith) (by linarith)]
  nlinarith
theorem descent : StrictAnti value := by
  apply strictAnti_nat_of_succ_lt
  intro n
  induction n with
  | zero => norm_num [value,next]
  | succ n h => exact inc h (below _)

-- Powers here move along equal-reading chains, not along the physical evolution.
def run : ℕ → motion
  | 0 => identity op
  | n+1 => Orbit.act p (run n)
theorem step (n : ℕ) (x : Pt) : (run (n+1)).val x=p.val ((run n).val x) := by
  induction n generalizing x with
  | zero => rfl
  | succ n h => exact h (p.val x)
theorem atZero (n : ℕ) : (run n).val (some 0)=some (value n) := by
  induction n with
  | zero => rfl
  | succ n h => rw [step,h,compute _ (by linarith [below n])];rfl
theorem injective : Function.Injective run := by
  intro a b k
  have e := atZero a
  rw [k,atZero] at e
  exact descent.injective (Option.some.inj e.symm)
theorem links (e : motion) (n : ℕ) : Orbit.Chain menu e (join (run n) e) := by
  induction n with
  | zero =>
    have k : join (run 0) e=e := RefFrame.ext fun _ => rfl
    rw [k];exact .stay _
  | succ n ih =>
    have k : join (run (n+1)) e=Orbit.act p (join (run n) e) := RefFrame.ext fun _ => rfl
    rw [k];exact ih.glue (Orbit.edge _ _)

theorem noFinite {Y : Type} [Finite Y] (tag : motion → Y) :
    ¬Return.solve (fun e => (Orbit.cls menu e,tag e)) id := by
  rw [Orbit.price]
  intro d
  let z := fun n => join (run n) (identity op)
  have i : Function.Injective (tag ∘ z) :=
    fun a b k => injective ((Tandem.cancel _).mp
      (d _ _ ((links _ a).back.glue (links _ b)) k))
  have : Finite ℕ := Finite.of_injective _ i
  exact not_finite ℕ
theorem precise :
    (∀ (Y : Type) [Finite Y] (tag : motion → Y),
      ¬Return.solve (fun e => (Orbit.cls menu e,tag e)) id) ∧
    ∃ tag : motion → ℕ, Return.solve (fun e => (Orbit.cls menu e,tag e)) id :=
  ⟨fun _ _ tag => noFinite tag, Orbit.countable _⟩

theorem noRoot (x : ℚ) : x^2 ≠ 6 := by
  intro h
  have y : (x.num:ℚ)^2=6*(x.den:ℚ)^2 := by
    have e : (x.den:ℚ) ≠ 0 := by exact_mod_cast x.den_ne_zero
    have l : ((x.num:ℚ)/x.den)^2=6 := by rw [Rat.num_div_den,h]
    rw [div_pow] at l
    exact (div_eq_iff (pow_ne_zero _ e)).mp l
  have j : x.num^2=6*(x.den:ℤ)^2 := by exact_mod_cast y
  have w : x.num.natAbs^2=6*x.den^2 := by
    simpa [Int.natAbs_pow,Int.natAbs_mul] using congrArg Int.natAbs j
  have a : 2 ∣ x.num.natAbs := Nat.prime_two.dvd_of_dvd_pow (n:=2) (by omega)
  obtain ⟨m,u⟩ := a
  rw [u] at w
  have g : 4*m^2=6*x.den^2 := by rw [← w];ring
  have b : 2 ∣ x.den := Nat.prime_two.dvd_of_dvd_pow (n:=2) (by omega)
  exact Nat.not_coprime_of_dvd_of_dvd (d:=2) (by decide) ⟨m,u⟩ b x.reduced

theorem noPoint (x : Pt) : ¬shared menu x := by
  rw [menu,Orbit.options,Spectrum.common]
  intro t
  cases x with
  | none =>
    have w : p.val none = some (-5/2) := by
      rw [applyP,Unlabelled.arithmetic (some 2)]
      norm_num [Unlabelled.turn,affine]
    rw [w] at t;contradiction
  | some x =>
    by_cases d : 5-2*x=0
    · have e : x=5/2 := by linarith
      subst x
      rw [applyP,Unlabelled.arithmetic (some 2)] at t
      norm_num [Unlabelled.turn,pole] at t
    · rw [compute _ d] at t
      have k := (div_eq_iff d).mp (Option.some.inj t)
      exact noRoot x (by nlinarith)
end
end Escape
#print axioms Escape.compute
#print axioms Escape.below
#print axioms Escape.inc
#print axioms Escape.descent
#print axioms Escape.step
#print axioms Escape.atZero
#print axioms Escape.injective
#print axioms Escape.links
#print axioms Escape.noFinite
#print axioms Escape.precise
#print axioms Escape.noRoot
#print axioms Escape.noPoint

namespace Witness
open Tandem RefFrame RationalPorts Pulse Synchrony
noncomputable section
abbrev SeedData := Price.Lab
abbrev State := SeedData × Bool
def flip (w : State) : State := (w.1,!w.2)
def atSide (g : motion) (w : State) := if w.2 then join g w.1.1 else w.1.1
def frame (w : State) : Pair op := (atSide l w,atSide r w)
def left (w : State) := (atSide l w,w.1.2.1)
def right (w : State) := (atSide r w,w.1.2.2)
def A (w : State) := Raw.L ((left w).1,w.1.2)
def B (w : State) := Raw.R ((right w).1,w.1.2)
def pose (w : State) := Tandem.rel (frame w)
theorem leftRaw (x y : State) : A x=A y ↔ left x=left y := by
  rw [A,A,Raw.Lfib,Price.equalLeft];simp [left]
theorem rightRaw (x y : State) : B x=B y ↔ right x=right y := by
  rw [B,B,Raw.Rfib,Price.equalRight];simp [right]
theorem current (w : State) : permitted (frame w) := by
  rcases w with ⟨d,_|_⟩
  · exact Or.inl rfl
  · exact Or.inr ⟨d.1,rfl⟩
theorem allStates (e f : motion) (i j : Bool) : permitted (e,f) ↔
    ∃ w : State, frame w = (e,f) ∧ w.1.2=(i,j) := by
  constructor
  · rintro (d|⟨u,k⟩)
    · change e=f at d
      subst f;exact ⟨((e,i,j),false),rfl,rfl⟩
    · exact ⟨((u,i,j),true),k.symm,rfl⟩
  · rintro ⟨w,t,_⟩;rw [← t];exact current _
theorem disjoint (w : State) : Disjoint (A w) (B w) :=
  apart _ _ (current w) _ _
theorem reverse : Function.Involutive flip := by
  rintro ⟨d,_|_⟩ <;> rfl
theorem nextSide (g : motion) (u : invol g) (w : State) :
    atSide g (flip w)=join g (atSide g w) := by
  rcases w with ⟨d,_|_⟩
  · rfl
  · exact (undo u d.1).symm
theorem oneRule (w : State) (U V : Finset Pt) :
    rule (A w) U ∧ rule (B w) V ↔ (U,V)=(A (flip w),B (flip w)) := by
  rcases w with ⟨⟨e,i,j⟩,b⟩
  unfold A B left right
  simp only [leftRule,rightRule,Prod.mk.injEq,nextSide _ il,nextSide _ ir]
  rfl

theorem placement (w : State) :
    pose w = if w.2 then p else identity op := by
  rcases w with ⟨⟨e,i,j⟩,_|_⟩
  · exact (delta_eq e e).mpr rfl
  · exact Gauge.intrinsic l r e
theorem distinct (d : SeedData) : pose (d,false) ≠ pose (d,true) := by
  rw [placement,placement];exact Ne.symm nontrivial
theorem agreement (w : State) : (left w).1.val none =
    (Price.cook ((right w).1.val (some 2)) ((right w).1.val (some 3))
      ((right w).1.val (some 4))).1 ↔ w.2=false := by
  rw [Price.recipe]
  rcases w with ⟨⟨e,i,j⟩,_|_⟩
  · exact iff_of_true rfl rfl
  · change e.val (l.val none) = e.val (r.val none) ↔ true = false
    rw [e.val.injective.eq_iff]
    have n : l.val none ≠ r.val none := by
      change Obelisk.One.s op none (some 0) none ≠ Obelisk.One.s op (some 2) (some 3) none
      rw [RationalPorts.pole,Unlabelled.arithmetic]
      norm_num [Unlabelled.turn]
    simp [n]
def comparePorts (w : State) : Bool := by
  classical
  exact decide ((left w).1.val none =
    (Price.cook ((right w).1.val (some 2)) ((right w).1.val (some 3))
      ((right w).1.val (some 4))).1)
theorem bit (w : State) : comparePorts w = !w.2 := by
  classical
  unfold comparePorts
  by_cases h : w.2=false
  · simp [(agreement w).mpr h,h]
  · simp [mt (agreement w).mp h,Bool.eq_true_of_not_eq_false h]

def packet (g : motion) (z : motion × Bool) :=
  (({z.1,join g z.1} : Set motion),z.2)
def record (w : State) := (packet l (left w),packet r (right w))
theorem packetFixed {g : motion} (u : invol g) (e : motion) (i : Bool) :
    packet g (join g e,i)=packet g (e,i) := by
  unfold packet
  simp only [undo u,Set.pair_comm (join g e) e]
theorem canonical (d : SeedData) (b : Bool) : record (d,b)=record (d,false) := by
  cases b
  · rfl
  · exact Prod.ext (packetFixed il _ _) (packetFixed ir _ _)

theorem fiber (x y : State) : record x=record y ↔ x.1=y.1 := by
  rcases x with ⟨⟨e,i,j⟩,u⟩
  rcases y with ⟨⟨f,k,m⟩,v⟩
  rw [canonical _ u,canonical _ v]
  constructor
  · intro t
    obtain ⟨h,g⟩ := Prod.mk.inj t
    obtain ⟨a,b⟩ := Prod.mk.inj h
    obtain ⟨c,d⟩ := Prod.mk.inj g
    change ({e,join l e} : Set motion)={f,join l f} at a
    change ({e,join r e} : Set motion)={f,join r f} at c
    have z : e=f := by
      have h1 : e=f ∨ e=join l f := show e ∈ ({f,join l f} : Set motion) from a ▸
        (show e ∈ ({e,join l e} : Set motion) from Or.inl rfl)
      have h2 : e=f ∨ e=join r f := show e ∈ ({f,join r f} : Set motion) from c ▸
        (show e ∈ ({e,join r e} : Set motion) from Or.inl rfl)
      by_contra n
      exact different ((cancel f).mp ((h1.resolve_left n).symm.trans (h2.resolve_left n)))
    exact Prod.ext z (Prod.ext b d)
  · intro t;exact congrArg (fun d => record (d,false)) t

variable {Y Z : Type}
theorem maximal (goal : State → Y) :
    Return.solve record goal ↔ ∀ w, goal (flip w) = goal w := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h w => h _ _ ((fiber _ _).mpr rfl)
  · rintro h ⟨x,b⟩ ⟨y,c⟩ u
    have d : x=y := (fiber _ _).mp u
    subst y
    cases b <;> cases c
    · rfl
    · exact h (_,true)
    · exact h (_,false)
    · rfl

theorem blind (read : State → Y) (d : SeedData) (k : read (d,false)=read (d,true)) :
    ¬Return.solve read pose := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => distinct d (h _ _ k)
theorem repeated (d : SeedData) (n : ℕ) :
    record (flip^[n] (d,false)) = record (flip^[n] (d,true)) := by
  induction n with
  | zero => exact (fiber _ _).mpr rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply',Function.iterate_succ_apply']
    have j := (fiber _ _).mp ih
    exact (fiber _ _).mpr j
theorem histories : ¬Return.solve (fun w => fun n : ℕ => record (flip^[n] w)) pose :=
  blind _ (identity op,false,false) (funext (repeated _))

theorem repair (tag : State → Y) :
    Return.solve (fun w => (record w,tag w)) id ↔
    ∀ d : SeedData, tag (d,false) ≠ tag (d,true) := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h d k
    have e : (d,false)=(d,true) := h _ _ (Prod.ext ((fiber _ _).mpr rfl) k)
    exact Bool.false_ne_true (Prod.mk.inj e).2
  · rintro h ⟨x,b⟩ ⟨y,c⟩ k
    have d : x=y := (fiber _ _).mp (Prod.mk.inj k).1
    subst y
    have a : tag (x,b)=tag (x,c) := (Prod.mk.inj k).2
    cases b <;> cases c
    · rfl
    · exact (h x a).elim
    · exact (h x a.symm).elim
    · rfl
theorem oneBit : Return.solve (fun w => (record w,comparePorts w)) id :=
  (repair _).mpr (fun d => by simp [bit])
theorem classify (u : motion × Bool → Y) (v : motion × Bool → Z) :
    Return.solve (fun w => (record w,u (left w),v (right w))) id ↔
    ∀ e i j, u (e,i) ≠ u (join l e,i) ∨ v (e,j) ≠ v (join r e,j) := by
  rw [repair (fun w => (u (left w),v (right w)))]
  simp only [Prod.forall,Ne,Prod.mk.injEq,not_and_or]
  rfl

theorem movesLeft (e : motion) : e ≠ join l e := by
  intro k
  exact (active.2.2 e) (Prod.ext k.symm k.symm)
theorem oneSide : Return.solve (fun w => (record w,left w)) id :=
  (repair left).mpr (fun d k => movesLeft d.1 (Prod.mk.inj k).1)
theorem joint : Return.solve (fun w => (A w,B w)) id := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  have g := oneSide
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at g
  intro x y t
  have a := (leftRaw x y).mp (Prod.mk.inj t).1
  have b := (rightRaw x y).mp (Prod.mk.inj t).2
  exact g _ _ (Prod.ext (by rw [record,record,a,b]) a)
end
end Witness
#print axioms Witness.leftRaw
#print axioms Witness.rightRaw
#print axioms Witness.current
#print axioms Witness.allStates
#print axioms Witness.disjoint
#print axioms Witness.reverse
#print axioms Witness.nextSide
#print axioms Witness.oneRule
#print axioms Witness.placement
#print axioms Witness.distinct
#print axioms Witness.agreement
#print axioms Witness.bit
#print axioms Witness.packetFixed
#print axioms Witness.canonical
#print axioms Witness.fiber
#print axioms Witness.maximal
#print axioms Witness.blind
#print axioms Witness.repeated
#print axioms Witness.histories
#print axioms Witness.repair
#print axioms Witness.oneBit
#print axioms Witness.classify
#print axioms Witness.movesLeft
#print axioms Witness.oneSide
#print axioms Witness.joint

namespace EndToEnd
open Pulse RefFrame RationalPorts Witness Synchrony
noncomputable section
variable {Y : Type}
def common (w : State) := Orbit.cls menu (left w).1
def aligned (e : motion) : State := ((e,false,false),false)
def crossed (e : motion) : State := ((join l e,false,false),true)
theorem onLeft (e : motion) : left (crossed e) = left (aligned e) :=
  Prod.ext (Tandem.undo il _) rfl
theorem onRight (e : motion) :
    right (crossed e) = right (aligned (join p e)) := rfl

theorem agreementStep (goal : State → Y) (u : Return.solve A goal) (v : Return.solve B goal)
    (e : motion) : goal (aligned e) = goal (aligned (join p e)) := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at u v
  exact (u _ _ ((leftRaw _ _).mpr (onLeft e).symm)).trans
    (v _ _ ((rightRaw _ _).mpr (onRight e)))

theorem commonLaw (goal : State → Y) :
    Return.solve A goal ∧ Return.solve B goal ↔ Return.solve common goal := by
  constructor
  · rintro ⟨u,v⟩
    have step := agreementStep goal u v
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at u v ⊢
    have plain (w : State) : goal w = goal (aligned (left w).1) := by
      let z : State := (((left w).1,(left w).2,false),false)
      exact (u w z ((leftRaw _ _).mpr rfl)).trans (v z (aligned (left w).1) ((rightRaw _ _).mpr rfl))
    have jump (e h : motion) (r : h ∈ menu) :
        goal (aligned e) = goal (aligned (join h e)) := by
      rcases r with rfl|rfl
      · rw [show join (identity op) e = e from RefFrame.ext fun _ => rfl]
      · exact step _
    have chain {e f : motion} (k : Orbit.Chain menu e f) :
        goal (aligned e) = goal (aligned f) := by
      induction k with
      | stay => rfl
      | link i j d => exact (jump _ _ i).trans ((congrArg (fun g => goal (aligned g)) d).trans
          (jump _ _ j).symm)
      | back _ t => exact t.symm
      | glue _ _ t w => exact t.trans w
    intro x y t
    exact (plain x).trans ((chain (Orbit.same.mp t)).trans (plain y).symm)
  · intro h
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at h
    simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,leftRaw,rightRaw]
    refine ⟨fun x y u => h x y (congrArg (fun g : motion × Bool => Orbit.cls menu g.1) u),?_⟩
    intro x y d
    obtain ⟨g,i,k⟩ := (realized (left x).1 (right x).1).mp (current x)
    obtain ⟨f,j,z⟩ := (realized (left y).1 (right y).1).mp (current y)
    exact h x y (Orbit.same.mpr (.link i j (k.symm.trans ((congrArg Prod.fst d).trans z))))

theorem anyCommon {Z : Type} [Finite Z] (goal : State → Y)
    (a : Return.solve A goal) (b : Return.solve B goal) (tag : State → Z) :
    ¬Return.solve (fun w => (goal w,tag w)) (fun w => (left w).1) := by
  have g := (commonLaw goal).mp ⟨a,b⟩
  intro h
  apply Escape.noFinite (fun e => tag (aligned e))
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at g h ⊢
  exact fun e f k => h (aligned e) (aligned f)
    (Prod.ext (g _ _ (Prod.mk.inj k).1) (Prod.mk.inj k).2)

theorem attainable :
    Return.solve A common ∧ Return.solve B common ∧
      ∃ tag : State → ℕ, Return.solve (fun w => (common w,tag w)) (fun w => (left w).1) := by
  obtain ⟨a,b⟩ := (commonLaw common).mpr
    (by rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres];exact fun _ _ t => t)
  obtain ⟨tag,u⟩ := Orbit.countable menu
  refine ⟨a,b,fun w => tag (left w).1,?_⟩
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at u ⊢
  exact fun _ _ t => u _ _ t

theorem forgotten (read : State → Y) (k : ∀ w, read (Witness.flip w)=read w) :
    ¬Return.solve (fun w => fun n : ℕ => read (Witness.flip^[n] w)) pose := by
  have t := (maximal read).mpr k
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at t
  exact blind _ (identity op,false,false) (funext fun n => t _ _ (repeated _ n))

theorem phaseChange (d : SeedData) : A (d,false) ≠ A (d,true) := by
  intro h
  exact movesLeft d.1 (Prod.mk.inj ((leftRaw _ _).mp h)).1

theorem noErasure : Return.solve (fun w => (A (Witness.flip w),B (Witness.flip w))) id := by
  have d := joint
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at d ⊢
  exact fun _ _ k => reverse.injective (d _ _ k)

theorem counterexample :
    Obelisk.One.Axiom op ∧
    (∀ x : Price.Lab, Disjoint (Raw.L x) (Raw.R x)) ∧
    (¬Return.solve Raw.L Raw.R ∧ ¬Return.solve Raw.R Raw.L) ∧
    (Return.solve Raw.L Prod.fst ∧ Return.solve Raw.R Prod.fst) ∧
    Tandem.closed l l (Tandem.diag op) ∧
    Function.Involutive (Tandem.change l l) ∧
    ∀ e, Tandem.change l l (e,e) ≠ (e,e) :=
  ⟨sentence,Raw.disjoint,Raw.survives.2.1,Raw.survives.2.2.1,active⟩
end
end EndToEnd
#print axioms EndToEnd.onLeft
#print axioms EndToEnd.onRight
#print axioms EndToEnd.agreementStep
#print axioms EndToEnd.commonLaw
#print axioms EndToEnd.anyCommon
#print axioms EndToEnd.attainable
#print axioms EndToEnd.forgotten
#print axioms EndToEnd.phaseChange
#print axioms EndToEnd.noErasure
#print axioms EndToEnd.counterexample

namespace Landmarks
open RefFrame RationalPorts Pulse Synchrony Escape Witness EndToEnd
noncomputable section

theorem infinity : p.val none=some (-5/2) := by
  rw [applyP,Unlabelled.arithmetic (some 2)]
  norm_num [Unlabelled.turn,affine]
theorem atPole : p.val (some (5/2))=none := by
  rw [applyP,Unlabelled.arithmetic (some 2)]
  norm_num [Unlabelled.turn,pole]
theorem noFixed (x : Pt) : x ≠ p.val x :=
  fun e => noPoint x ((Spectrum.common _ _).mpr e.symm)
theorem noTwo (x : Pt) : x ≠ p.val (p.val x) := by
  intro h
  cases x with
  | none =>
    rw [infinity,compute _ (by norm_num)] at h
    contradiction
  | some x =>
    by_cases a : 5-2*x=0
    · have v : x=5/2 := by linarith
      subst x;rw [atPole,infinity] at h;norm_num at h
    rw [compute _ a] at h
    by_cases b : 5-2*next x=0
    · rw [show next x=5/2 by linarith, atPole] at h
      contradiction
    rw [compute _ b] at h
    have u : next x * (5-2*x) = 5*x-12 := (eq_div_iff a).mp rfl
    have v : x*(5-2*next x)=5*next x-12 := (eq_div_iff b).mp (Option.some.inj h)
    apply noFixed (some x)
    rw [compute _ a]
    exact congrArg some (by linarith)

theorem free (x : Pt) : Function.Injective (fun n => (run n).val x) := by
  intro a b h
  change (run a).val x=(run b).val x at h
  have advance (y : Pt) (k : (run a).val y=(run b).val y) :
      (run a).val (p.val y)=(run b).val (p.val y) := by
    change (run (a+1)).val y=(run (b+1)).val y
    rw [step,step,k]
  have i := advance _ h
  have j := advance _ i
  apply Escape.injective
  apply RefFrame.ext
  intro t
  apply Generators.unique (run a).property (run b).property _
    (Generators.triple (noFixed x) (noTwo x) (noFixed (p.val x)) t)
  intro z u
  simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at u
  rcases u with rfl|rfl|rfl
  · exact h
  · exact i
  · exact j

def report (S : Set Pt) (w : State) : Set Pt := (left w).1.val '' S
theorem closure {S : Set Pt} (x : Pt) (f : S.Finite) :
    ¬∀ n, (run n).val x ∈ S := by
  intro h
  let t : ℕ → S := fun n => ⟨(run n).val x,h n⟩
  have i : Function.Injective t := fun a b d => free x (congrArg Subtype.val d)
  have : Finite S := f.to_subtype
  have : Finite ℕ := Finite.of_injective _ i
  exact not_finite ℕ

variable {Y Z : Type}
theorem noTag [Finite Z] (goal : State → Y) (a : Return.solve A goal)
    (b : Return.solve B goal) (tag : State → Z) (S : Set Pt) (f : S.Finite) (t : S.Nonempty) :
    ¬Return.solve (fun w => (goal w,tag w)) (report S) := by
  obtain ⟨x,u⟩ := t
  intro k
  have c := (commonLaw goal).mp ⟨a,b⟩
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k c
  let w := fun n => aligned (join (run n) (identity op))
  have constant (m n : ℕ) : goal (w m)=goal (w n) :=
    c _ _ (Orbit.same.mpr ((links (identity op) m).back.glue (links _ n)))
  let bag := fun z : Z => {y : Pt | ∃ n, tag (w n)=z ∧ y ∈ report S (w n)}
  have each (z : Z) (_ : z ∈ Set.univ) : (bag z).Finite := by
    by_cases v : ∃ n, tag (w n)=z
    · obtain ⟨n,d⟩ := v
      apply (f.image (left (w n)).1.val).subset
      rintro y ⟨m,i,h⟩
      have r := k _ _ (Prod.ext (constant m n) (i.trans d.symm))
      rw [r] at h
      exact h
    · exact Set.finite_empty.subset (by rintro y ⟨n,d,_⟩;exact (v ⟨n,d⟩).elim)
  have fin : (⋃ z ∈ (Set.univ : Set Z), bag z).Finite := Set.finite_univ.biUnion each
  have hit (n : ℕ) : (run n).val x ∈ ⋃ z ∈ (Set.univ : Set Z), bag z :=
    Set.mem_biUnion (Set.mem_univ (tag (w n))) (show (run n).val x ∈ bag (tag (w n))
      from ⟨n,rfl,x,u,rfl⟩)
  exact closure x fin hit

theorem noFiniteSet (S : Set Pt) (f : S.Finite) (t : S.Nonempty) :
    ¬(Return.solve A (report S) ∧ Return.solve B (report S)) := by
  rintro ⟨a,b⟩
  apply noTag _ a b (fun _ => ()) S f t
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  exact fun _ _ d => (Prod.mk.inj d).1

theorem countableRepair (S : Set Pt) :
    ∃ tag : State → ℕ, Return.solve (fun w => (common w,tag w)) (report S) := by
  obtain ⟨tag,k⟩ := attainable.2.2
  refine ⟨tag,?_⟩
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k ⊢
  exact fun a b d => congrArg (fun e : motion => e.val '' S) (k a b d)
end
end Landmarks
#print axioms Landmarks.infinity
#print axioms Landmarks.atPole
#print axioms Landmarks.noFixed
#print axioms Landmarks.noTwo
#print axioms Landmarks.free
#print axioms Landmarks.closure
#print axioms Landmarks.noTag
#print axioms Landmarks.noFiniteSet
#print axioms Landmarks.countableRepair
