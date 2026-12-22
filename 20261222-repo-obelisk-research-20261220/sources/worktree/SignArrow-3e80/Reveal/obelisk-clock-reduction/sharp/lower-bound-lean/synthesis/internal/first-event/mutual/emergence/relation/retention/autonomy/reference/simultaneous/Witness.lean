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
