import FirstEvent
#print axioms Obelisk.recovery_iff_constant_on_fibres

section
open ObeliskV6.Bridges.PairingLoopSemantics
namespace Encounter
variable {X : Type} (F : Bool → X → X)
def turn (x : X) := F true (F false x)
def meets (x y : X) (n : ℕ) (b : Bool) :=
  (turn F)^[n] y = F b ((turn F)^[n] x)
def slot (n : ℕ) (b : Bool) := if b then 2*n else 2*n+1
def colour (m : ℕ) : Bool := decide (m % 2 = 0)
def delay (x y : X) (m : ℕ) :=
  (turn F)^[m] y = F true x ∧ ∀ j < m, (turn F)^[j] y ≠ F true x
def first (x y : X) (n : ℕ) :=
  (∃ b, meets F x y n b) ∧ ∀ j < n, ∀ b, ¬meets F x y j b
variable (h : Return.involutions F)
include h
lemma bijective : Function.Bijective (turn F) :=
  (h true).bijective.comp (h false).bijective
lemma reflect (x : X) (b : Bool) : turn F (F b (turn F x)) = F b x := by
  cases b <;> simp [turn,h false _,h true _]
lemma transport (x : X) (n : ℕ) (b : Bool) :
    (turn F)^[n] (F b ((turn F)^[n] x)) = F b x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply,Function.iterate_succ_apply',reflect F h,ih]
theorem half (x y : X) (n : ℕ) (b : Bool) :
    meets F x y n b ↔ (turn F)^[slot n b] y = F true x := by
  unfold meets
  rw [← ((bijective F h).1.iterate n).eq_iff,transport F h,← Function.iterate_add_apply]
  cases b
  · have e : turn F (F false x) = F true x := by simp [turn,h false _]
    simp only [slot,Bool.false_eq_true,ite_false,two_mul,Function.iterate_succ_apply']
    exact ((bijective F h).1.eq_iff (a := (turn F)^[n+n] y) (b := F false x)).symm.trans
      (by rw [e])
  · simp [slot,two_mul]
theorem reciprocal (x y : X) (n : ℕ) (b : Bool) :
    meets F x y n b ↔ meets F y x n b := by
  unfold meets
  exact ⟨fun e => by rw [e,h b _],fun e => by rw [e,h b _]⟩
omit h in
lemma decode (m : ℕ) : slot (m/2) (colour m) = m := by
  unfold slot colour
  split <;> simp_all <;> omega
theorem contact (x y : X) :
    (∃ n b, meets F x y n b) ↔ ∃ m, (turn F)^[m] y = F true x := by
  constructor
  · rintro ⟨n,b,e⟩;exact ⟨_,(half F h x y n b).mp e⟩
  · rintro ⟨m,e⟩
    exact ⟨m/2,colour m,(half F h _ _ _ _).mpr (by rw [decode,e])⟩
theorem exactTime {x y : X} {m : ℕ} (d : delay F x y m) :
    first F x y (m/2) ∧ meets F x y (m/2) (colour m) := by
  have atM := (half F h x y (m/2) (colour m)).mpr (by rw [decode,d.1])
  refine ⟨⟨⟨_,atM⟩,?_⟩,atM⟩
  intro j lt b g
  exact d.2 (slot j b) (by unfold slot;split <;> omega) ((half F h x y j b).mp g)
theorem unique {x y : X} (free : Function.Injective (fun k : ℕ => (turn F)^[k] y))
    {i j : ℕ} {a b : Bool} (s : meets F x y i a) (r : meets F x y j b) :
    i = j ∧ a = b := by
  have e : slot i a = slot j b :=
    free (((half F h _ _ _ _).mp s).trans ((half F h _ _ _ _).mp r).symm)
  cases a <;> cases b <;> simp [slot] at * <;> omega
theorem ceiling {x y : X} {m p : ℕ} (pos : 0 < p)
    (per : (turn F)^[p] y = y) (d : delay F x y m) :
    first F x y (m/2) ∧ m/2 ≤ (p-1)/2 := by
  refine ⟨(exactTime F h d).1,?_⟩
  have u : m < p := by
    by_contra! a
    apply d.2 (m-p) (by omega)
    have k := d.1
    rw [← Nat.sub_add_cancel a,Function.iterate_add_apply,per] at k
    exact k
  omega
theorem sharp {y : X} {p : ℕ} (pos : 0 < p)
    (base : ∀ i, 0 < i → i < p → (turn F)^[i] y ≠ y) :
    ∃ x, first F x y ((p-1)/2) := by
  let x := F true ((turn F)^[p-1] y)
  have d : delay F x y (p-1) := by
    unfold delay x
    rw [h true _]
    refine ⟨rfl,?_⟩
    intro j hj e
    apply base (p-1-j) (by omega) (by omega)
    apply (bijective F h).1.iterate j
    rw [← Function.iterate_add_apply,show j+(p-1-j)=p-1 by omega,e]
  exact ⟨x,(exactTime F h d).1⟩
theorem repeats {x y : X} {n p : ℕ} {b : Bool} (per : (turn F)^[p] y = y)
    (e : meets F x y n b) : meets F x y (n+p) b := by
  rw [half F h]
  have k : slot (n+p) b = slot n b + p + p := by cases b <;> simp [slot] <;> omega
  rw [k,Function.iterate_add_apply,per,Function.iterate_add_apply,per]
  exact (half F h _ _ _ _).mp e
theorem finitePeriod [Finite X] (y : X) : ∃ p : ℕ, 0 < p ∧ (turn F)^[p] y = y := by
  by_contra! g
  apply not_injective_infinite_finite (fun i : ℕ => (turn F)^[i] y)
  have ne (i j : ℕ) (lt : i < j) : (turn F)^[i] y ≠ (turn F)^[j] y := by
    intro e
    apply g (j-i) (by omega)
    apply (bijective F h).1.iterate i
    rw [← Function.iterate_add_apply,show i+(j-i)=j by omega,e]
  intro i j e
  exact le_antisymm (le_of_not_gt (fun a => ne _ _ a e.symm)) (le_of_not_gt (fun a => ne _ _ a e))
omit h in
theorem hexagon : (∀ x y : Fin 6,
    (∃ n : Fin 2, ∃ b, meets (fun u => (Return.pairing u).mate) x y n.val b) ↔
      x.val % 2 ≠ y.val % 2) ∧
    (∀ y : Fin 6, (turn (fun u => (Return.pairing u).mate))^[3] y = y) := by
  unfold meets
  decide +kernel
-- audit lines
#print axioms bijective
#print axioms reflect
#print axioms transport
#print axioms half
#print axioms reciprocal
#print axioms decode
#print axioms contact
#print axioms exactTime
#print axioms unique
#print axioms ceiling
#print axioms sharp
#print axioms repeats
#print axioms finitePeriod
#print axioms hexagon
end Encounter
end

section
namespace Sensor
open Line
abbrev S := Origin.Signal
abbrev Rule := X → X → S
def base : X := (0,false)
def rev (x : X) : X := ((if x.2 then 1 else 0)-x.1,x.2)
lemma back : Function.Involutive rev := by rintro ⟨m,c⟩;cases c <;> simp [rev]
lemma rename (x : X) (b : Bool) : rev (pair b x) = pair (!b) (rev x) := by
  rcases x with ⟨m,c⟩;cases c <;> cases b <;> simp [rev,pair]
lemma different (x : X) : pair false x ≠ pair true x := by simp [pair];omega
def emit (x y : X) : S :=
  if y = pair false x then some false else if y = pair true x then some true else none
lemma names (x y : X) (b : Bool) : emit x y = some b ↔ y = pair b x := by
  unfold emit
  have ne := different x
  cases b <;> split_ifs <;> simp_all
lemma options {s t : S} (e : ∀ b, s = some b ↔ t = some b) : s = t := by
  cases s with
  | some b => exact ((e b).mp rfl).symm
  | none => cases t with
    | none => rfl
    | some b => exact (e b).mpr rfl
theorem reciprocal (x y : X) : emit x y = emit y x := by
  apply options;intro b;rw [names,names]
  exact ⟨fun e => by rw [e,(perfect b).1 _],fun e => by rw [e,(perfect b).1 _]⟩
theorem independent {Y : Type} (f : X → X → Y)
    (g : ∀ u v, sym u → sym v → ∀ x y, f (u x) (v y) = f x y)
    (x y z w : X) : f x y = f z w := by
  have e : sym id := ⟨Function.bijective_id,fun _ _ => rfl⟩
  exact (noOrigin (fun t => f t y) (fun u h t => g u id h e t y) x z).trans
    (noOrigin (f z) (fun v h t => g id v e h z t) y w)
structure Valid (f : Rule) : Prop where
  sound : ∀ x y b, f x y = some b → y = pair b x
  natural : ∀ u, sym u → ∀ x y, f (u x) (u y) = f x y
  exchange : ∀ x y, f (rev x) (rev y) = Origin.Flip (f x y)
theorem ready : Valid emit := by
  refine ⟨fun x y b => (names x y b).mp,?_,?_⟩
  · intro u hu x y;apply options;intro b
    rw [names,names,← hu.2,hu.1.1.eq_iff]
  · intro x y;apply options;intro b
    have o : ∀ s, Origin.Flip s = some b ↔ s = some (!b) := by
      cases b <;> decide +kernel
    rw [names,o,names,← back.injective.eq_iff (a := y) (b := pair (!b) x),rename,Bool.not_not]
def off : Rule := fun _ _ => none
theorem muted : Valid off := ⟨by simp [off],fun _ _ _ _ => rfl,fun _ _ => rfl⟩
def active (f : Rule) := (f base (pair false base)).isSome
lemma uniform (f : Rule) (h : Valid f) (x : X) (b : Bool) :
    (f x (pair b x)).isSome = active f := by
  have same (a : Bool) (z w : X) : f z (pair a z) = f w (pair a w) :=
    noOrigin (fun t => f t (pair a t)) (by
      intro u hu t;rw [← hu.2];exact h.natural u hu t _) z w
  cases b
  · rw [same false x base];rfl
  · rw [same true x (rev base),← show rev (pair false base) = pair true (rev base)
       from rename base false,h.exchange]
    unfold active;cases f base (pair false base) <;> rfl
theorem dichotomy (f : Rule) (h : Valid f) : f = if active f then emit else off := by
  funext x y
  cases a : f x y with
  | some b =>
    have e := h.sound _ _ _ a
    have p := uniform f h x b
    rw [← e,a] at p
    rw [ite_eq_left (show active f = true from p.symm), (names _ _ _).mpr e]
  | none =>
    split
    · rename_i p
      cases t : emit x y with
      | none => rfl
      | some b =>
        have eq := uniform f h x b
        rw [← (names _ _ _).mp t,a,p] at eq
        contradiction
    · rfl
theorem compelled (f : Rule) (h : Valid f) (live : ∃ x y, f x y ≠ none) : f = emit := by
  obtain ⟨x,y,hx⟩ := live
  rw [dichotomy f h] at hx ⊢
  by_cases a : active f = true
  · rw [ite_eq_left a]
  · rw [ite_eq_right a] at hx;exact (hx rfl).elim
abbrev Policy := { f : Rule // Valid f }
def bit (f : Policy) := active f.1
def answer (f : Policy) : Rule := f.1
theorem cost {Y : Type} (tag : Policy → Y) :
    Return.solve (fun f => ((),tag f)) answer ↔ tag ⟨off,muted⟩ ≠ tag ⟨emit,ready⟩ := by
  unfold Return.solve
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    have a := congrFun (congrFun (h ⟨off,muted⟩ ⟨emit,ready⟩ (by simp [e])) base)
      (pair false base)
    exact absurd a (by decide +kernel)
  · intro ne f g eq
    have classify (r : Policy) : r = (⟨off,muted⟩ : Policy) ∨ r = ⟨emit,ready⟩ := by
      have k := dichotomy r.val r.property
      split at k
      · exact Or.inr (Subtype.ext k)
      · exact Or.inl (Subtype.ext k)
    have e : tag f = tag g := congrArg Prod.snd eq
    rcases classify f with rfl|rfl <;> rcases classify g with rfl|rfl <;> first
      | rfl
      | exact (ne e).elim
      | exact (ne e.symm).elim
theorem oneBit : Return.solve (fun f => ((),bit f)) answer ∧
    ¬ Return.solve (fun _ : Policy => ((),())) answer := by
  rw [cost, cost (fun _ => ())]
  decide +kernel
-- audit lines
#print axioms back
#print axioms rename
#print axioms different
#print axioms names
#print axioms options
#print axioms reciprocal
#print axioms independent
#print axioms ready
#print axioms muted
#print axioms uniform
#print axioms dichotomy
#print axioms compelled
#print axioms cost
#print axioms oneBit
end Sensor
end

section
namespace Coupled
open Line Sensor Centers
abbrev Z := X × X
-- Two joint perfect matchings. The partner's sheet affects both choices.
def mode (b : Bool) (z : Z) := if z.1.2 = z.2.2 then !b else b
def joint (b : Bool) (z : Z) : Z :=
  (pair (mode b z) z.1, pair (mode b z) z.2)
lemma stable (a b : Bool) (z : Z) : mode a (joint b z) = mode a z := by
  simp [mode,joint,pair]
theorem perfectJoint (b : Bool) : Function.Involutive (joint b) ∧ ∀ z, joint b z ≠ z := by
  constructor
  · intro z
    change (pair (mode b (joint b z)) (pair (mode b z) z.1),
      pair (mode b (joint b z)) (pair (mode b z) z.2)) = _
    rw [stable,(perfect _).1 _,(perfect _).1 _]
  · intro z e;exact (perfect _).2 _ (congrArg Prod.fst e)
theorem cross : ∀ b, (joint b (base,base)).1 ≠ (joint b (base,(0,true))).1 ∧
    (joint b (base,base)).2 ≠ (joint b ((0,true),base)).2 := by decide +kernel
def go (z : Z) := joint true (joint false z)
theorem reversibleGo : Function.Bijective go :=
  (perfectJoint true).1.bijective.comp (perfectJoint false).1.bijective
def mirror (z : Z) : Z := (rev z.1,rev z.2)
lemma reverseStep (z : Z) (b : Bool) : mirror (joint b z) = joint (!b) (mirror z) := by
  have a : mode (!b) (mirror z) = !(mode b z) := by simp [mode,mirror,rev];split <;> simp
  unfold joint;rw [a];simp only [mirror,rename]
theorem reversal (z : Z) : go (mirror (go z)) = mirror z := by
  unfold go
  rw [reverseStep,reverseStep]
  exact congrArg (joint true) ((perfectJoint false).1 _) |>.trans ((perfectJoint true).1 _)
theorem orientation (r : Z → Bool) (blind : ∀ z, r (mirror z) = r z)
    (mono : ∀ z, r z = true → r (go z) = true) (z : Z) : r (go z) = r z := by
  have h := mono (mirror (go z))
  rw [reversal,blind,blind] at h
  exact Bool.eq_iff_iff.mpr ⟨h,mono z⟩
def total (z : Z) := z.1.1+z.2.1
def opposite (z : Z) := z.1.2 ≠ z.2.2
instance : DecidablePred opposite := fun z => inferInstanceAs (Decidable (z.1.2 ≠ z.2.2))
theorem step (z : Z) : go z = if opposite z then (roll z.1,roll z.2)
    else ((z.1.1-1,z.1.2),(z.2.1-1,z.2.2)) := by
  rcases z with ⟨⟨m,c⟩,n,d⟩
  cases c <;> cases d <;> simp [go,joint,mode,pair,shift,opposite] <;> omega
theorem neverStops (z : Z) : go z ≠ z := by
  rw [step,shift,shift];split <;> intro e <;>
    have a := congrArg (fun t : Z => t.1.1) e <;> simp at a
def value (b : Bool) : ℤ := if b then 1 else 0
def pulse (z : Z) := emit z.1 z.2
theorem exactly (z : Z) (b : Bool) :
    pulse z = some b ↔ opposite z ∧ total z = value b := by
  unfold pulse;rw [names]
  rcases z with ⟨⟨m,c⟩,n,d⟩
  cases c <;> cases d <;> simp [opposite,pair,total,value] <;> omega
def frame (z : Z) : S :=
  if opposite z ∧ 2 ≤ total z then some (decide (total z % 2 = 1)) else none
theorem anonymous (z : Z) : go z.swap = (go z).swap ∧ pulse z.swap = pulse z ∧
    frame z.swap = frame z := by
  rw [step,step]
  have a : opposite z.swap ↔ opposite z := ne_comm
  have t : total z.swap = total z := add_comm _ _
  simp only [frame,a,t,pulse,Prod.fst_swap,Prod.snd_swap,reciprocal z.2 z.1]
  split <;> exact ⟨rfl,trivial,trivial⟩
theorem law (z : Z) :
    (pulse z = none ∧ frame (go z) = frame z) ∨
    (pulse z ≠ none ∧ frame z = none ∧ frame (go z) = pulse z) := by
  have a : opposite (go z) ↔ opposite z := by rw [step,shift,shift];split <;> rfl
  have t (h : opposite z) : total (go z) = total z + 2 := by
    rw [step,ite_eq_left h,shift,shift];unfold total;dsimp;omega
  cases p : pulse z with
  | none =>
    refine Or.inl ⟨rfl,?_⟩
    simp only [frame,a]
    by_cases h : opposite z
    · have i : total z ≠ 0 := fun e => by
        have j := (exactly z false).mpr ⟨h,e⟩;rw [p] at j;contradiction
      have j : total z ≠ 1 := fun e => by
        have l := (exactly z true).mpr ⟨h,e⟩;rw [p] at l;contradiction
      simp only [t h,show total z+2≥2 ↔ total z≥2 by omega,show (total z+2)%2=total z%2 by omega]
    · simp [h]
  | some b =>
    obtain ⟨h,g⟩ := (exactly z b).mp p
    right
    cases b <;> simp [frame,a,h,t h,g,value]
def observe : Origin.Device Z where
  run := go
  send := pulse
  site z := Origin.route 0 (frame z)
  view z := Origin.move full (frame z)
  sites z := by
    rcases law z with ⟨h,e⟩ | ⟨_,h,e⟩ <;> rw [h,e] <;> rfl
  record z := by
    rcases law z with ⟨h,e⟩ | ⟨_,h,e⟩ <;> rw [h,e] <;> rfl
def quiet : Origin.Device Z where
  run := go
  send _ := none
  site _ := 0
  view _ := full
  sites _ := rfl
  record _ := rfl
theorem parallelView (z : Z) (i : ℕ) :
    observe.view (observe.run^[i] z.swap) = observe.view (observe.run^[i] z) ∧
    observe.send (observe.run^[i] z.swap) = observe.send (observe.run^[i] z) := by
  have g : go^[i] z.swap = (go^[i] z).swap := by
    induction i with
    | zero => rfl
    | succ i ih => rw [Function.iterate_succ_apply',Function.iterate_succ_apply',ih,(anonymous _).1]
  change Origin.move full (frame (go^[i] z.swap)) = Origin.move full (frame (go^[i] z)) ∧
    pulse (go^[i] z.swap) = pulse (go^[i] z)
  rw [g,(anonymous _).2.2,(anonymous _).2.1];exact ⟨rfl,rfl⟩
theorem forever (z : Z) (h : ¬opposite z) (i : ℕ) :
    observe.view (observe.run^[i] z) = full ∧ observe.send (observe.run^[i] z) = none := by
  have n : ¬opposite (go^[i] z) := by
    induction i with
    | zero => exact h
    | succ i ih =>
      rw [Function.iterate_succ_apply',step,ite_eq_right ih];exact ih
  change Origin.move full (frame (go^[i] z)) = full ∧ pulse (go^[i] z) = none
  constructor
  · rw [frame,ite_eq_right (by simp [n])];rfl
  · cases e : pulse (go^[i] z) with
    | none => rfl
    | some b => exact (n ((exactly _ _).mp e).1).elim
def start (k : ℕ) (b : Bool) : Z := (base,(value b-2*k,true))
lemma path (k i : ℕ) (b : Bool) :
    go^[i] (start k b) = (((i:ℤ),false),(value b-2*k+i,true)) := by
  induction i with
  | zero => simp [start,base]
  | succ i ih => rw [Function.iterate_succ_apply',ih,step,ite_eq_left (by simp [opposite]),shift,shift]
                 simp [add_assoc]
theorem pulseTime (k i : ℕ) (b : Bool) :
    observe.send (observe.run^[i] (start k b)) = if i=k then some b else none := by
  change pulse (go^[i] (start k b)) = _
  apply options;intro c;rw [exactly,path]
  cases b <;> cases c <;> split <;> simp [opposite,total,value] <;> omega
theorem history (k i : ℕ) (b : Bool) :
    observe.view (observe.run^[i] (start k b)) = if i<k+1 then full else update full b := by
  change Origin.move full (frame (go^[i] (start k b))) = _
  rw [path];unfold frame
  split
  · rename_i h
    simp only [total] at h
    rw [ite_eq_right (by unfold value at h;split at h <;> omega)]
    have e : decide (total (((i:ℤ),false),(value b-2*k+i,true))%2 = 1) = b := by
      cases b <;> simp [total,value] <;> omega
    rw [e];rfl
  · rename_i h
    simp [opposite,total] at h
    rw [ite_eq_left (by unfold value at h;split at h <;> omega)];rfl
theorem both (k : ℕ) (b : Bool) :
    Event.writes observe (start k b) k ∧ Event.writes observe (start k b).swap k ∧
    observe.run = quiet.run ∧ (∀ i, Event.blank quiet (start k b) i) := by
  unfold Event.writes Event.blank
  rw [(parallelView _ _).1,(parallelView _ _).2,history,pulseTime]
  simp only [Nat.lt_succ_self,ite_true]
  exact ⟨⟨trivial,by simp⟩,⟨trivial,by simp⟩,rfl,fun _ => rfl⟩
-- audit lines
#print axioms stable
#print axioms perfectJoint
#print axioms cross
#print axioms reversibleGo
#print axioms reverseStep
#print axioms reversal
#print axioms orientation
#print axioms step
#print axioms neverStops
#print axioms exactly
#print axioms anonymous
#print axioms law
#print axioms parallelView
#print axioms forever
#print axioms path
#print axioms pulseTime
#print axioms history
#print axioms both
end Coupled
end

section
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
end Cost
end

section
namespace Hex
open Coupled Sensor Line Centers Encounter
-- The shared coordinate and the latch can both be defined with words in the two matchings.
def rel (z : Z) (t : ℤ) := opposite z ∧ total z = t
theorem relative (z : Z) (t : ℤ) :
    rel z t ↔ roll^[t.toNat] (pair false z.1) = roll^[(-t).toNat] z.2 := by
  rw [orbit,orbit]
  rcases z with ⟨⟨m,a⟩,q,b⟩
  cases a <;> cases b <;> simp [rel,opposite,total,pair] <;> omega
theorem transport (u : X → X) (hu : sym u) (z : Z) (t : ℤ) :
    rel (u z.1,u z.2) t ↔ rel z t := by
  have e (i : ℕ) (x : X) : u (roll^[i] x) = roll^[i] (u x) := by
    induction i with
    | zero => rfl
    | succ i ih =>
      rw [Function.iterate_succ_apply',Function.iterate_succ_apply',← ih]
      simp only [roll,hu.2]
  rw [relative,relative]
  simp only [← hu.2,← e,hu.1.1.eq_iff]
theorem intrinsic (u : X → X) (hu : sym u) (z : Z) :
    go (u z.1,u z.2) = (u (go z).1,u (go z).2) ∧
    pulse (u z.1,u z.2) = pulse z ∧ frame (u z.1,u z.2) = frame z := by
  have opp : opposite (u z.1,u z.2) ↔ opposite z :=
    ⟨fun h => ((transport u hu z _).mp ⟨h,rfl⟩).1,fun h => ((transport u hu z _).mpr ⟨h,rfl⟩).1⟩
  have g (y : Z) (b : Bool) :
      joint b (u y.1,u y.2) = (u (joint b y).1,u (joint b y).2) := by
    have h : opposite (u y.1,u y.2) ↔ opposite y :=
      ⟨fun h => ((transport u hu y _).mp ⟨h,rfl⟩).1,fun h => ((transport u hu y _).mpr ⟨h,rfl⟩).1⟩
    have a : mode b (u y.1,u y.2) = mode b y := by
      have v : (u y.1).2 = (u y.2).2 ↔ y.1.2 = y.2.2 := not_iff_not.mp h
      simp only [mode,v]
    simp only [joint,a,hu.2]
  refine ⟨by unfold go;rw [g,g], ready.natural _ hu _ _,?_⟩
  by_cases s : opposite z
  · have t := ((transport u hu z _).mpr ⟨s,rfl⟩).2
    simp only [frame,opp,t]
  · simp [frame,opp,s]
theorem past (z : Z) (b : Bool) :
    frame z = some b ↔ ∃ i : ℕ, z.2 = roll^[2*(i+1)] (pair b z.1) := by
  have eq (i : ℕ) : z.2 = roll^[2*(i+1)] (pair b z.1) ↔
      opposite z ∧ total z = value b + 2*((i:ℤ)+1) := by
    rw [orbit]
    rcases z with ⟨⟨m,c⟩,q,d⟩
    cases c <;> cases d <;> simp [pair,total,opposite,value] <;> omega
  simp only [eq,frame]
  constructor
  · split
    · rename_i h;intro e
      refine ⟨(total z/2-1).toNat,h.1,?_⟩
      cases b <;> simp [value] at e ⊢ <;> omega
    · simp
  · rintro ⟨i,h,t⟩
    cases b <;> simp [h,t,value]
-- Conditional compulsion for every device with the stipulated interfaces.
theorem forced (M : Origin.Device Z) (f : Rule) (h : Valid f)
    (r : M.run = go) (s : ∀ z, M.send z = f z.1 z.2)
    (live : ∃ z, M.view (M.run z) ≠ M.view z) (k : ℕ) (b : Bool)
    (startBlank : M.view (start k b) = full) :
    Event.writes M (start k b) k ∧
    ∀ i, M.view (M.run^[i] (start k b)) = observe.view (observe.run^[i] (start k b)) := by
  obtain ⟨z,a⟩ := live
  have fE : f = emit := by
    apply compelled f h
    refine ⟨z.1,z.2,?_⟩
    intro e;rw [M.record,s,e] at a;exact a rfl
  have p (i : ℕ) : M.send (M.run^[i] (start k b)) = observe.send (observe.run^[i] (start k b)) := by
    rw [s,fE,r];rfl
  have d (i : ℕ) : M.view (M.run^[i] (start k b)) = observe.view (observe.run^[i] (start k b)) := by
    induction i with
    | zero =>
      rw [history,ite_eq_left (by omega)];exact startBlank
    | succ i ih =>
      rw [Function.iterate_succ_apply',Function.iterate_succ_apply',M.record,observe.record,ih,p]
  have bothW := (both k b).1
  exact ⟨⟨(d k).trans bothW.1,fun e => bothW.2 ((p _).symm.trans e)⟩,d⟩
theorem finiteClosed {Y : Type} [Fintype Y] (M : Origin.Device Y)
    (r : Function.Bijective M.run) (z : Y) (i : ℕ) : ¬ Event.writes M z i :=
  fun h => h.2 (Origin.noStart M r _ h.1)
abbrev V := Fin 6
def F (b : Bool) := (Return.pairing b).mate
theorem six (x y : V) :
    (∃ n b, meets F x y n b) ↔ x.val%2 ≠ y.val%2 := by
  have a : ∀ i : V, (turn F i).val%2 = i.val%2 := by decide +kernel
  have g : ∀ (b : Bool) (i : V), (F b i).val%2 ≠ i.val%2 := by decide +kernel
  have t (n : ℕ) (i : V) : ((turn F)^[n] i).val%2 = i.val%2 := by
    induction n with
    | zero => rfl
    | succ n ih => rw [Function.iterate_succ_apply',a,ih]
  constructor
  · rintro ⟨n,b,h⟩
    have j := g b ((turn F)^[n] x)
    unfold meets at h
    rw [← h,t,t] at j
    exact Ne.symm j
  · intro ne
    obtain ⟨n,b,e⟩ := (hexagon.1 x y).mpr ne
    exact ⟨n.val,b,e⟩
-- Even giving one party its entire microscopic motion does not reveal the contact.
def localMotion (z : Z) (i : ℕ) := (go^[i] z).1
def examples : S → Z
  | none => start 1 false
  | some b => start 0 b
lemma examples_same (s : S) : localMotion (examples s) = (fun i : ℕ => ((i:ℤ),false)) ∧
    pulse (examples s) = s := by
  have fact (k : ℕ) (b : Bool) : localMotion (start k b) = (fun i : ℕ => ((i:ℤ),false)) := by
    funext i;unfold localMotion;rw [path]
  cases s with
  | none => exact ⟨fact 1 false,pulseTime 1 0 false⟩
  | some b => exact ⟨fact 0 b,pulseTime 0 0 b⟩
theorem referenceCost {Y : Type} (tag : Z → Y)
    (h : Return.solve (fun z => (localMotion z,tag z)) pulse) :
    Function.Injective (tag ∘ examples) := by
  unfold Return.solve at h
  rw [Obelisk.recovery_iff_constant_on_fibres] at h
  intro a b e
  have v := h (examples a) (examples b)
    (Prod.ext ((examples_same a).1.trans (examples_same b).1.symm) e)
  rwa [(examples_same a).2,(examples_same b).2] at v
theorem ternary : Fintype.card S = 3 ∧
    Return.solve (fun z => (localMotion z,pulse z)) pulse ∧
    ∀ tag : Z → Bool, ¬ Return.solve (fun z => (localMotion z,tag z)) pulse := by
  refine ⟨by simp [S,Origin.Signal],?_,?_⟩
  · unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
    intro z w h;exact congrArg Prod.snd h
  · intro tag h
    have c := Fintype.card_le_of_injective _ (referenceCost tag h)
    simp [S,Origin.Signal] at c
-- A change from blank needs either loss of global invertibility or infinitely many states.
theorem noFinitePair (M P : Origin.Device (Seven.Q × Seven.Q))
    (same : P.run = M.run) (rev : Function.Bijective M.run)
    (z : Seven.Q × Seven.Q) (i : ℕ) :
    ¬ (Event.writes M z i ∨ Event.writes P z i) :=
  not_or.mpr ⟨finiteClosed M rev z i,finiteClosed P (same.symm ▸ rev) z i⟩
-- audit lines
#print axioms relative
#print axioms transport
#print axioms intrinsic
#print axioms past
#print axioms forced
#print axioms finiteClosed
#print axioms six
#print axioms examples_same
#print axioms referenceCost
#print axioms ternary
#print axioms noFinitePair
end Hex
end

section
namespace Collapse
open Sensor Cost
variable {n : ℕ}
abbrev State (n : ℕ) := Input n ⊕ Bool
def output : State n → S
  | .inl _ => none
  | .inr b => some b
def tick : State n → State n
  | .inl none => .inl none
  | .inl (some (b,k)) => if k.val = 0 then .inr b else .inl (some (b,⟨k.val-1,by omega⟩))
  | .inr b => .inr b
def forecast (s : State n) (i : ℕ) : S :=
  match s with
  | .inl p => display p i
  | .inr b => some b
lemma step (s : State n) (i : ℕ) : forecast (tick s) i = forecast s (i+1) := by
  rcases s with (_|⟨b,k⟩)|b
  · rfl
  · by_cases e : k.val=0
    · simp [tick,forecast,display,e]
    · simp [tick,e,forecast,display,show (k.val-1 < i) ↔ k.val < i+1 by omega]
  · rfl
theorem every (s : State n) (i : ℕ) : output (tick^[i] s) = forecast s i := by
  induction i generalizing s with
  | zero => rcases s with (_|⟨b,k⟩)|b <;> simp [output,forecast,display]
  | succ i ih => rw [Function.iterate_succ_apply,ih,step]
def behavior (s : State n) (i : Fin (n+2)) := future (forecast s i.val)
theorem distinguish : Function.Injective (behavior (n:=n)) := by
  intro s t e
  have eq (i : ℕ) (h : i ≤ n+1) : forecast s i = forecast t i := by
    by_contra ne
    obtain ⟨b,a⟩ := probes _ _ ne
    exact a (congrFun (congrFun e ⟨i,by omega⟩) [b,!b])
  have o : output s = output t := (every s 0).trans ((eq 0 (by omega)).trans (every t 0).symm)
  rcases s with p|b <;> rcases t with q|c
  · by_contra ne
    obtain ⟨i,h,a⟩ := separate p q (fun f => ne (by rw [f]))
    exact a (eq i h)
  · contradiction
  · contradiction
  · exact congrArg Sum.inr (Option.some.inj o)
theorem repair {Y : Type} (tag : State n → Y) :
    Return.solve (fun s => (output s,tag s)) behavior ↔
      Function.Injective (fun s => (output s,tag s)) := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h _ _ e => distinguish (h _ _ e),fun h _ _ e => congrArg _ (h e)⟩
structure Simulates (n : ℕ) {Y : Type} (T : Y → Y) (x : Input n → Y)
    (ask : Y → List Bool → Bool) : Prop where
  correct : ∀ p i, i ≤ n+1 → ask (T^[i] (x p)) = future (display p i)
theorem lower {Y : Type} [Fintype Y] {T : Y → Y} {x : Input n → Y}
    {ask : Y → List Bool → Bool} (h : Simulates n T x ask) :
    2*(n+1)+3 ≤ Fintype.card Y := by
  let u : State n → Y := Sum.elim x (fun b => T (x (fast b)))
  have idle (p : Input n) : ask (x p) = future none := by
    have a := h.correct p 0 (by omega)
    cases p <;> simpa [display] using a
  have post (b : Bool) : ask (T (x (fast b))) = future (some b) := by
    simpa [fast,display] using h.correct (fast b) 1 (by omega)
  have sep (s t : S) (e : future s = future t) : s = t := by
    by_contra ne
    obtain ⟨a,k⟩ := probes _ _ ne
    exact k (congrFun e [a,!a])
  have inj : Function.Injective u := by
    rintro (p|b) (q|c) e
    · apply distinguish;funext i
      change x p = x q at e
      change future (display p i.val) = future (display q i.val)
      rw [← h.correct p i.val (by omega),← h.correct q i.val (by omega),e]
    · have j := sep _ _ ((idle p).symm.trans ((congrArg ask e).trans (post c)))
      contradiction
    · have j := sep _ _ ((post b).symm.trans ((congrArg ask e).trans (idle q)))
      contradiction
    · have j := sep _ _ ((post b).symm.trans ((congrArg ask e).trans (post c)))
      rw [Option.some.inj j]
  have k := Fintype.card_le_of_injective u inj
  simp [State,Input,Arm] at k
  omega
theorem sharp (n : ℕ) :
    Simulates n tick (Sum.inl : Input n → State n) (fun s => future (output s)) ∧
      Fintype.card (State n) = 2*(n+1)+3 ∧ ¬ Function.Injective (tick (n:=n)) := by
  refine ⟨⟨?_⟩,by simp [State,Input,Arm],?_⟩
  · intro p i _;rw [every];rfl
  · intro h
    have g := h (show tick (n:=n) (.inl (fast false)) = tick (.inr false) by simp [tick,fast])
    contradiction
-- audit lines
#print axioms step
#print axioms every
#print axioms distinguish
#print axioms repair
#print axioms lower
#print axioms sharp
end Collapse
end

section
namespace Twin
open Sensor Coupled Seven
abbrev Registers := Q × Q
abbrev State := Z × Registers
def advance (s : S) (q : Q) :=
  match s with
  | none => q
  | some b => step7 q b
def gate (s : S) (p : Registers) := (advance s p.1,advance s p.2)
def run (f : Rule) (x : State) : State := (go x.1,gate (f x.1.1 x.1.2) x.2)
def loaded (z : Z) : State := (z,Cost.index (frame z),Cost.index (frame z))
theorem simulate (z : Z) : run emit (loaded z) = loaded (go z) := by
  have a : advance (pulse z) (Cost.index (frame z)) = Cost.index (frame (go z)) := by
    rcases law z with ⟨h,e⟩|⟨_,h,e⟩
    · rw [h,e];rfl
    · rw [h,e]
      exact (by decide +kernel : ∀ s, advance s (Cost.index none) = Cost.index s) _
  exact Prod.ext rfl (Prod.ext a a)
theorem trajectory (z : Z) (i : ℕ) : (run emit)^[i] (loaded z) = loaded (go^[i] z) := by
  induction i with
  | zero => rfl
  | succ i ih => rw [Function.iterate_succ_apply',Function.iterate_succ_apply',ih,simulate]
theorem readout (z : Z) (i : ℕ) :
    let p := ((run emit)^[i] (loaded z)).2
    Cost.corner p.1 = observe.view (observe.run^[i] z) ∧
    Cost.corner p.2 = observe.view (observe.run^[i] z.swap) := by
  rw [trajectory,(parallelView _ _).1]
  have h : ∀ s, Cost.corner (Cost.index s) = Origin.move Centers.full s := by decide +kernel
  exact ⟨h _,h _⟩
theorem passive (z : Z) (p : Registers) (i : ℕ) :
    (run off)^[i] (z,p) = (go^[i] z,p) := by
  induction i with
  | zero => rfl
  | succ i ih => rw [Function.iterate_succ_apply',Function.iterate_succ_apply',ih];rfl
theorem once (z : Z) (m : frame z ≠ none) (p : Registers) (i : ℕ) :
    (run emit)^[i] (z,p) = (go^[i] z,p) := by
  induction i generalizing z with
  | zero => rfl
  | succ i ih =>
    obtain ⟨a,e⟩ := (law z).resolve_right (fun g => m g.2.1)
    have j : run emit (z,p) = (go z,p) := by
      change (go z,gate (pulse z) p) = _;rw [a];rfl
    rw [Function.iterate_succ_apply,Function.iterate_succ_apply,j,ih _ (e.symm ▸ m)]
-- A single choice distinguishes collisions at both ports.
def color (q : Q) := decide (q = 0 ∨ q = 5 ∨ q = 6)
def bits (x : State) := (color x.2.1,color x.2.2)
theorem single : ∀ (b : Bool) (p q : Q), step7 p b = step7 q b → color p = color q → p = q := by
  decide +kernel
theorem projection (f : Rule) (x : State) (i : ℕ) :
    ((run f)^[i] x).1 = go^[i] x.1 := by
  induction i with
  | zero => rfl
  | succ i ih =>
    rw [Function.iterate_succ_apply',Function.iterate_succ_apply']
    exact congrArg go ih
theorem retain (i : ℕ) : Return.solve (fun x => ((run emit)^[i] x,bits x)) id := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  induction i with
  | zero => exact fun x y h => congrArg Prod.fst h
  | succ i ih =>
    rintro ⟨z,p⟩ ⟨w,q⟩ h
    have e : (run emit)^[i+1] (z,p) = (run emit)^[i+1] (w,q) := congrArg Prod.fst h
    have t : bits (z,p) = bits (w,q) := congrArg Prod.snd h
    have a := congrArg Prod.fst e
    rw [projection,projection] at a
    have eq : z = w := reversibleGo.1.iterate _ a
    subst w
    rw [Function.iterate_succ_apply,Function.iterate_succ_apply] at e
    change (run emit)^[i] (go z,gate (pulse z) p) =
      (run emit)^[i] (go z,gate (pulse z) q) at e
    cases c : pulse z with
    | none =>
      rw [c] at e
      have v : (go z,p) = (go z,q) := ih (go z,p) (go z,q) (Prod.ext e t)
      exact Prod.ext rfl (Prod.mk.inj v).2
    | some b =>
      have u : frame (go z) ≠ none := by
        obtain ⟨_,_,g⟩ := (law z).resolve_left (fun h => by rw [c] at h;cases h.1)
        rw [g,c];simp
      rw [c,once _ u,once _ u] at e
      have r : gate (some b) p = gate (some b) q := congrArg Prod.snd e
      exact Prod.ext rfl (Prod.ext
        (single b _ _ (congrArg Prod.fst r) (congrArg Prod.fst t))
        (single b _ _ (congrArg Prod.snd r) (congrArg Prod.snd t)))
def choice (b a : Bool) : Q := if a then (if b then 2 else 1) else 0
def witness (b : Bool) (z : Z) (p : Bool × Bool) : State := (z,choice b p.1,choice b p.2)
theorem same (f : Rule) (z : Z) (b : Bool) (e : f z.1 z.2 = some b) (p : Bool × Bool) :
    run f (witness b z p) = (go z,step7 0 b,step7 0 b) := by
  change (go z,gate (f z.1 z.2) (choice b p.1,choice b p.2)) = _
  rw [e]
  have k : ∀ b a, step7 (choice b a) b = step7 0 b := by decide +kernel
  exact Prod.ext rfl (Prod.ext (k _ _) (k _ _))
theorem recoverChoice (b : Bool) (z : Z) (p : Bool × Bool) :
    bits (witness b z p) = (!p.1,!p.2) := by
  exact (by decide +kernel : ∀ b (p : Bool × Bool),
    (color (choice b p.1),color (choice b p.2)) = (!p.1,!p.2)) b p
theorem necessity {Y : Type} [Fintype Y] (f : Rule) (z : Z) (b : Bool)
    (e : f z.1 z.2 = some b) (i : ℕ) (tag : State → Y)
    (h : Return.solve (fun x => ((run f)^[i+1] x,tag x)) id) : 4 ≤ Fintype.card Y := by
  unfold Return.solve at h
  rw [Obelisk.recovery_iff_constant_on_fibres] at h
  have inj : Function.Injective (tag ∘ witness b z) := by
    intro p q a
    have r := h (witness b z p) (witness b z q) (Prod.ext (by
      rw [Function.iterate_succ_apply,Function.iterate_succ_apply,same f z b e,same f z b e]) a)
    have u := congrArg bits r
    simp only [id_eq,recoverChoice,Prod.mk.injEq] at u
    exact Prod.ext (by simpa using congrArg Bool.not u.1) (by simpa using congrArg Bool.not u.2)
  simpa using Fintype.card_le_of_injective _ inj
theorem sharp (i : ℕ) :
    Return.solve (fun x => ((run emit)^[i+1] x,bits x)) id ∧
    Fintype.card (Bool × Bool) = 4 ∧
    ∀ {Y : Type} [Fintype Y] (tag : State → Y),
      Return.solve (fun x => ((run emit)^[i+1] x,tag x)) id → 4 ≤ Fintype.card Y :=
  ⟨retain _,by simp,fun tag => necessity emit (start 0 false) false (by decide +kernel) i tag⟩
theorem reversible_iff (f : Rule) : Function.Bijective (run f) ↔ f = off := by
  constructor
  · intro j;funext x y
    cases e : f x y with
    | none => rfl
    | some b =>
      have a := j.1 ((same f (x,y) b e (false,false)).trans (same f (x,y) b e (true,true)).symm)
      have h := congrArg bits a
      rw [recoverChoice,recoverChoice] at h;contradiction
  · rintro rfl
    exact ⟨fun p q h => by
      have v := congrArg Prod.snd h
      exact Prod.ext (reversibleGo.1 (congrArg Prod.fst h)) v,
      fun p => by obtain ⟨z,e⟩ := reversibleGo.2 p.1;exact ⟨(z,p.2),Prod.ext e rfl⟩⟩
-- Includes state-dependent ports, distinct readouts and arbitrary hidden systems.
theorem blankPreimage : ∀ (s : S) (q : Q), advance s q = 0 → q = 0 ∧ s = none := by
  decide +kernel
theorem fullProduct {H : Type} (T : H → H) (inj : Function.Injective T)
    (R : H × Registers → H × Registers) (onto : Function.Surjective R)
    (left right : H × Registers → S)
    (h : ∀ w, R w = (T w.1,advance (left w) w.2.1,advance (right w) w.2.2))
    (z : H) : left (z,0,0) = none ∧ right (z,0,0) = none := by
  obtain ⟨⟨a,p,q⟩,e⟩ := onto (T z,0,0)
  rw [h] at e
  obtain ⟨j,k⟩ := Prod.mk.inj e
  obtain ⟨f,g⟩ := Prod.mk.inj k
  have za : a = z := inj j
  have l : p = 0 ∧ left (a,p,q) = none := blankPreimage _ _ f
  have r : q = 0 ∧ right (a,p,q) = none := blankPreimage _ _ g
  have lp := l.1;have rq := r.1;subst p;subst q;subst z
  exact ⟨l.2,r.2⟩
-- audit lines
#print axioms simulate
#print axioms trajectory
#print axioms readout
#print axioms passive
#print axioms once
#print axioms single
#print axioms projection
#print axioms retain
#print axioms same
#print axioms recoverChoice
#print axioms necessity
#print axioms sharp
#print axioms reversible_iff
#print axioms blankPreimage
#print axioms fullProduct
end Twin
end

section
namespace Extension
open Twin Sensor Coupled
abbrev blank : Registers := (0,0)
variable {H : Type}
def baseMap (R : H × Registers → H × Registers) (z : H) := (R (z,blank)).1
def marked (R : H × Registers → H × Registers) (z : H) := (R (z,blank)).2 ≠ blank
theorem origin (R : H × Registers → H × Registers) (L D : H × Registers → S)
    (lawful : ∀ p, (R p).2 = (advance (L p) p.2.1,advance (D p) p.2.2))
    (p : H × Registers) (h : (R p).2 = blank) : p.2 = blank := by
  rw [lawful] at h
  exact Prod.ext (blankPreimage _ _ (Prod.mk.inj h).1).1 (blankPreimage _ _ (Prod.mk.inj h).2).1
theorem oneBlank (R : H × Registers → H × Registers) (rev : Function.Bijective R)
    (back : ∀ p, (R p).2 = blank → p.2 = blank) (y : H) :
    ∃! z, baseMap R z = y ∧ ¬ marked R z := by
  obtain ⟨⟨z,p⟩,e⟩ := rev.2 (y,blank)
  have a : p = blank := back _ (congrArg Prod.snd e)
  subst p
  refine ⟨z,⟨by simp [baseMap,e],by simp [marked,e]⟩,?_⟩
  rintro w ⟨u,v⟩
  have b : R (w,blank) = (y,blank) := Prod.ext u (not_not.mp v)
  exact Prod.mk.inj (rev.1 (b.trans e.symm)) |>.1
theorem feedback (R : H × Registers → H × Registers) (rev : Function.Bijective R)
    (back : ∀ p, (R p).2 = blank → p.2 = blank) :
    (∃ z, marked R z) ↔ ¬Function.Injective (baseMap R) := by
  constructor
  · rintro ⟨z,h⟩ inj
    obtain ⟨w,⟨e,c⟩,_⟩ := oneBlank R rev back (baseMap R z)
    exact c ((inj e).symm ▸ h)
  · intro bad
    by_contra! a
    apply bad
    intro z w e
    exact (oneBlank R rev back (baseMap R w)).unique ⟨e,a _⟩ ⟨rfl,a _⟩
theorem finite {K : Type} [Finite K] (R : K × Registers → K × Registers)
    (rev : Function.Bijective R) (back : ∀ p, (R p).2 = blank → p.2 = blank) :
    ¬∃ z, marked R z := by
  have onto : Function.Surjective (baseMap R) := by
    intro y
    obtain ⟨w,⟨e,_⟩,_⟩ := oneBlank R rev back y
    exact ⟨_,e⟩
  exact fun e => ((feedback R rev back).mp e) ((Finite.injective_iff_surjective).mpr onto)
-- On the graph the two perfect matchings lift the two coupled pairings.
-- On its complement they use the same fixed-point-free involution.
def allied (x : State) := x.2 = (loaded x.1).2
instance : DecidablePred allied := fun x => inferInstanceAs (Decidable (x.2 = (loaded x.1).2))
def other (x : State) : State := ((Line.flip x.1.1,Line.flip x.1.2),x.2)
lemma otherTwice (x : State) : other (other x) = x := by simp [other,Line.flip]
lemma disjoint (x : State) : allied (other x) ↔ allied x := by
  have a := (Hex.intrinsic Line.flip Line.reflects x.1).2.2
  simp only [allied,other,loaded,a]
def lift (b : Bool) (x : State) : State :=
  if allied x then loaded (joint b x.1) else other x
lemma liftOn (b : Bool) (z : Z) : lift b (loaded z) = loaded (joint b z) :=
  ite_eq_left (show allied (loaded z) from rfl)
theorem pairing (b : Bool) : Function.Involutive (lift b) ∧ ∀ x, lift b x ≠ x := by
  constructor
  · intro x
    by_cases h : allied x
    · have a : x = loaded x.1 := Prod.ext rfl h
      have e (z : Z) : lift b (lift b (loaded z)) = loaded z := by
        rw [liftOn,liftOn,(perfectJoint b).1 _]
      exact (congrArg (fun y => lift b (lift b y)) a).trans ((e _).trans a.symm)
    · have j : lift b x = other x := ite_eq_right h
      rw [j,lift,ite_eq_right (mt (disjoint x).mp h),otherTwice]
  · intro x e
    unfold lift at e
    split at e
    · have a := congrArg Prod.fst e;exact (perfectJoint b).2 x.1 a
    · have a := congrArg (fun w : State => w.1.1.2) e
      simp [other,Line.flip] at a
def system (x : State) := lift true (lift false x)
def send (x : State) := if allied x then pulse x.1 else none
theorem reversible : Function.Bijective system :=
  (pairing true).1.bijective.comp (pairing false).1.bijective
theorem acts (z : Z) : system (loaded z) = loaded (go z) := by
  rw [system,liftOn,liftOn];rfl
theorem fixed (x : State) (h : ¬allied x) : system x = x := by
  have j : lift false x = other x := ite_eq_right h
  rw [system,j,lift,ite_eq_right (mt (disjoint x).mp h),otherTwice]
theorem lawful (x : State) : (system x).2 = gate (send x) x.2 := by
  by_cases h : allied x
  · have a : x = loaded x.1 := Prod.ext rfl h
    have e (z : Z) : (system (loaded z)).2 = gate (send (loaded z)) (loaded z).2 := by
      rw [acts,← simulate,send,ite_eq_left (show allied (loaded z) from rfl)];rfl
    rw [a];exact e _
  · rw [fixed _ h,send,ite_eq_right h];rfl
theorem onGraph (z : Z) (i : ℕ) : system^[i] (loaded z) = loaded (go^[i] z) := by
  induction i with
  | zero => rfl
  | succ i ih => rw [Function.iterate_succ_apply',Function.iterate_succ_apply',ih,acts]
theorem follows (k i : ℕ) (b : Bool) :
    let p := (system^[i] (loaded (start k b))).2
    Cost.corner p.1 = (if i < k+1 then Centers.full else Centers.update Centers.full b) ∧
    Cost.corner p.2 = Cost.corner p.1 := by
  have a := readout (start k b) i
  rw [onGraph,← trajectory]
  simp only [(parallelView _ _).1,history] at a
  exact ⟨a.1,a.2.trans a.1.symm⟩
theorem concrete : marked system (start 0 false) ∧
    baseMap system (start 0 false) = baseMap system (go (start 0 false)) ∧
    ¬marked system (go (start 0 false)) := by
  unfold marked baseMap
  decide +kernel
theorem lostProjection {Y : Type} (tag : Z → Y) :
    Return.solve (fun z => (baseMap system z,tag z)) id ↔
      Function.Injective (fun z => (baseMap system z,tag z)) := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres];rfl
theorem oneBit : Return.solve (fun z => (baseMap system z,(send (z,blank)).isSome)) id ∧
    ¬ Return.solve (fun z => (baseMap system z,())) id := by
  rw [lostProjection,lostProjection]
  constructor
  · rintro z w e
    obtain ⟨a,h⟩ := Prod.mk.inj e
    have tr (u : Z) (g : (send (u,blank)).isSome = true) : baseMap system u = go u := by
      by_cases b : allied (u,blank)
      · have j : (u,blank) = loaded u := Prod.ext rfl b
        unfold baseMap;rw [j,acts];rfl
      · simp [send,b] at g
    have fl (u : Z) (g : (send (u,blank)).isSome = false) :
        (system (u,blank)).2 = blank := by
      have j : send (u,blank) = none := by
        cases e : send (u,blank) <;> simp [e] at g ⊢
      rw [lawful,j];rfl
    cases j : (send (z,blank)).isSome with
    | true => rw [tr z j,tr w (h.symm.trans j)] at a;exact reversibleGo.1 a
    | false =>
      have e' : system (z,blank) = system (w,blank) :=
        Prod.ext a ((fl z j).trans (fl w (h.symm.trans j)).symm)
      exact (Prod.mk.inj (reversible.1 e')).1
  · intro inj
    have j : start 0 false = go (start 0 false) := inj (Prod.ext concrete.2.1 rfl)
    exact neverStops _ j.symm
def flag (z : Z) := decide ((system (z,blank)).2.1 ≠ 0)
theorem readable (z : Z) : flag z = (send (z,blank)).isSome := by
  unfold flag
  rw [lawful]
  exact (by decide +kernel : ∀ s, decide ((gate s blank).1 ≠ 0) = s.isSome) _
theorem minimum :
    Return.solve (fun z => (baseMap system z,flag z)) id ∧
      ¬ Return.solve (fun z => (baseMap system z,())) id := by
  simp only [readable];exact oneBit
theorem loss (z : Z) : marked system z ↔ flag z = true := by
  unfold marked flag
  rw [lawful]
  exact (by decide +kernel : ∀ s, gate s blank ≠ blank ↔ decide ((gate s blank).1 ≠ 0) = true) _
-- audit lines
#print axioms origin
#print axioms oneBlank
#print axioms feedback
#print axioms finite
#print axioms otherTwice
#print axioms disjoint
#print axioms liftOn
#print axioms pairing
#print axioms reversible
#print axioms acts
#print axioms fixed
#print axioms lawful
#print axioms onGraph
#print axioms follows
#print axioms concrete
#print axioms lostProjection
#print axioms oneBit
#print axioms readable
#print axioms minimum
#print axioms loss
end Extension
end

section
namespace Boundary
open Twin Sensor Extension
variable {H : Type}
-- If the seven-state monitor law is required at each individual involution,
-- even the lifted construction cannot produce a first mark.
theorem atom (J : H × Registers → H × Registers) (invol : Function.Involutive J)
    (back : ∀ x, (J x).2 = blank → x.2 = blank) (x : H × Registers)
    (e : x.2 = blank) : (J x).2 = blank :=
  back (J x) (by rw [invol,e])
theorem everyWord (F : Bool → H × Registers → H × Registers) (matchings : Return.involutions F)
    (back : ∀ b x, (F b x).2 = blank → x.2 = blank) (w : List Bool) (x : H × Registers)
    (e : x.2 = blank) : (w.foldl (fun p b => F b p) x).2 = blank := by
  induction w generalizing x with
  | nil => exact e
  | cons b w ih => exact ih (F b x) (atom _ (matchings b) (back b) x e)
theorem obstruction :
    ¬∀ b x, (lift b x).2 = blank → x.2 = blank := by
  intro h
  apply concrete.1
  exact atom _ (pairing true).1 (h true) _ (atom _ (pairing false).1 (h false) _ rfl)
-- Law for any common signal on the blank slice.
variable (R : H × Registers → H × Registers) (s : H → S)
    (rev : Function.Bijective R) (legal : ∀ z, (R (z,blank)).2 = gate (s z) blank)
include rev legal
theorem signed : Return.solve (fun z => (baseMap R z,s z)) id := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  intro a b e
  obtain ⟨t,h⟩ := Prod.mk.inj e
  have eq : R (a,blank) = R (b,blank) := Prod.ext t (by rw [legal,legal,h])
  exact (Prod.mk.inj (rev.1 eq)).1
theorem bitCriterion : Return.solve (fun z => (baseMap R z,(s z).isSome)) id ↔
    ¬∃ a b, baseMap R a = baseMap R b ∧ s a = some false ∧ s b = some true := by
  have full := signed R s rev legal
  unfold Return.solve at full ⊢
  rw [Obelisk.recovery_iff_constant_on_fibres] at full ⊢
  constructor
  · rintro h ⟨a,b,e,f,g⟩
    have eq : a = b := h a b (Prod.ext e (by rw [f,g];rfl))
    rw [eq,g] at f;contradiction
  · intro h a b e
    obtain ⟨eq,j⟩ := Prod.mk.inj e
    apply full
    refine Prod.ext eq ?_
    change s a = s b
    cases f : s a with
    | none => cases g : s b <;> simp [f,g] at j ⊢
    | some u =>
      cases g : s b with
      | none => simp [f,g] at j
      | some v =>
        cases u <;> cases v
        · rfl
        · exact (h ⟨a,b,eq,f,g⟩).elim
        · exact (h ⟨b,a,eq.symm,g,f⟩).elim
        · rfl
theorem three (back : ∀ p, (R p).2 = blank → p.2 = blank)
    (a b : H) (e : baseMap R a = baseMap R b) (f : s a = some false) (g : s b = some true)
    {Y : Type} [Fintype Y] (tag : H → Y)
    (r : Return.solve (fun z => (baseMap R z,tag z)) id) : 3 ≤ Fintype.card Y := by
  obtain ⟨w,⟨m,h⟩,_⟩ := oneBlank R rev back (baseMap R a)
  have k : s w = none := by
    have t : (R (w,blank)).2 = blank := not_not.mp h
    rw [legal] at t
    exact (by decide +kernel : ∀ u, gate u blank = blank → u = none) _ t
  let pick : S → H := fun u => match u with
    | none => w
    | some false => a
    | some true => b
  have on (u : S) : s (pick u) = u ∧ baseMap R (pick u) = baseMap R a := by
    rcases u with _|(_|_)
    · exact ⟨k,m⟩
    · exact ⟨f,rfl⟩
    · exact ⟨g,e.symm⟩
  unfold Return.solve at r;rw [Obelisk.recovery_iff_constant_on_fibres] at r
  have inj : Function.Injective (tag ∘ pick) := by
    intro u v p
    have t : pick u = pick v := r _ _ (Prod.ext ((on u).2.trans (on v).2.symm) p)
    exact (on u).1.symm.trans ((congrArg s t).trans (on v).1)
  simpa [S,Origin.Signal] using Fintype.card_le_of_injective _ inj
-- audit lines
#print axioms atom
#print axioms everyWord
#print axioms obstruction
#print axioms signed
#print axioms bitCriterion
#print axioms three
end Boundary
end
