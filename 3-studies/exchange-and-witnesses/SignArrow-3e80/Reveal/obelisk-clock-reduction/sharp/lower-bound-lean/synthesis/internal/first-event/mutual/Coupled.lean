import FirstEvent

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
