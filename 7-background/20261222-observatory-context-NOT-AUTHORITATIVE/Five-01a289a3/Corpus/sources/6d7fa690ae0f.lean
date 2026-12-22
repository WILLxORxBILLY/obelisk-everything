import Relay
open Relay Equiv
namespace InternalTime

-- In a fixed tag fibre, f is the common correct display, r the other
-- agreement, b the right-only display, a the left-only display.
inductive Place where | f | r | b | a
  deriving DecidableEq, Repr
open Place
def forward : Place → Place | f => f | r => b | b => a | a => r
def backward : Place → Place | f => f | r => a | a => b | b => r

theorem square (u v : Place → Place)
    (iu : Function.Injective u) (iv : Function.Injective v)
    (uf : u f = f ∨ u f = b) (ur : u r = f ∨ u r = b)
    (vf : v f = f ∨ v f = a) (vr : v r = f ∨ v r = a)
    (com : ∀ w, u (v w) = v (u w)) :
    u = forward ∧ v = backward := by
  have unique (g : Place → Place) (i : Function.Injective g) :
      g f ≠ g r ∧ g f ≠ g a ∧ g f ≠ g b ∧ g r ≠ g a ∧ g r ≠ g b ∧ g a ≠ g b :=
    ⟨i.ne (by decide),i.ne (by decide),i.ne (by decide),i.ne (by decide),
      i.ne (by decide),i.ne (by decide)⟩
  have hu := unique u iu
  have hv := unique v iv
  have cf := com f
  have cr := com r
  have ca := com a
  have cb := com b
  have rest (x : Place) : x = f ∨ x = r ∨ x = a ∨ x = b := by cases x <;> simp
  have ua := rest (u a)
  have ub := rest (u b)
  have va := rest (v a)
  have vb := rest (v b)
  clear com unique rest iu iv
  have k : u f = f ∧ u r = b ∧ u b = a ∧ u a = r ∧
           v f = f ∧ v r = a ∧ v b = r ∧ v a = b := by grind (splits := 30)
  constructor <;> funext x <;> cases x <;> simp [forward,backward,k]

-- One autonomous mechanism may be observed after any two (unspecified)
-- numbers of repetitions. Its action commutes with both observations.
theorem central (p : Perm Place) (comm : ∀ x, p (forward x) = forward (p x)) :
    (∀ x, p x = x) ∨ (∀ x, p x = forward x) ∨ (∀ x, p x = backward x) := by
  have pf : p f = f := by
    have e : p f = forward (p f) := comm f
    revert e
    generalize p f = u
    cases u <;> decide
  have pr := p.injective.ne (show r ≠ f by decide)
  rw [pf] at pr
  have pb : p b = forward (p r) := comm r
  have pa : p a = forward (p b) := comm b
  cases h : p r with
  | f => exact False.elim (pr h)
  | r =>
    left
    intro x
    cases x <;> simp [pf,pa,pb,h,forward]
  | b =>
    right; left
    intro x
    cases x <;> simp [pf,pa,pb,h,forward]
  | a =>
    right; right
    intro x
    cases x <;> simp [pf,pa,pb,h,forward,backward]

theorem autonomous (p : Perm Place) (m n : ℕ)
    (rightOK : ∀ x, (x = f ∨ x = r) → (p^m) x = f ∨ (p^m) x = b)
    (leftOK : ∀ x, (x = f ∨ x = r) → (p^n) x = f ∨ (p^n) x = a) :
    (∀ x, p x = forward x) ∨ (∀ x, p x = backward x) := by
  have cv (i j : ℕ) (x : Place) : (p^i) ((p^j) x) = (p^j) ((p^i) x) := by
    rw [← Perm.mul_apply,← pow_add,add_comm,pow_add,Perm.mul_apply]
  obtain ⟨e,_⟩ := square _ _ (p^m).injective (p^n).injective
    (rightOK f (Or.inl rfl)) (rightOK r (Or.inr rfl))
    (leftOK f (Or.inl rfl)) (leftOK r (Or.inr rfl)) (cv m n)
  have h (x : Place) : p (forward x) = forward (p x) := by
    rw [← e]
    simpa using cv 1 m x
  rcases central p h with trivialCase | valid
  · have z : p = 1 := Perm.ext trivialCase
    have g := rightOK r (Or.inr rfl)
    simp [z] at g
  · exact valid

-- No commutation: two involutions can separately record and undo.
def rightSwap : Place → Place | r => b | b => r | x => x
def leftSwap : Place → Place | r => a | a => r | x => x
theorem singleJobs (x : Place) :
    rightSwap (rightSwap x) = x ∧ leftSwap (leftSwap x) = x ∧
    ((x = f ∨ x = r) → (rightSwap x = f ∨ rightSwap x = b) ∧
       (leftSwap x = f ∨ leftSwap x = a)) := by cases x <;> decide
theorem orderMatters : rightSwap (leftSwap r) ≠ leftSwap (rightSwap r) := by decide

-- Connect the four static places to the actual two-field relay.
def place (w : W) : Place :=
  if ready w then (if B w then f else r) else (if B w then b else a)
theorem labels (w : W) :
    (ready w ↔ place w = f ∨ place w = r) ∧
    (B w ↔ place w = f ∨ place w = b) ∧
    (A w ↔ place w = f ∨ place w = a) ∧
    (step w = w ↔ place w = f) ∧
    place (step w) = forward (place w) := by
  rcases w with ⟨⟨_|_,_|_⟩,⟨_|_,_|_⟩⟩ <;> decide
def world (i j : Bool) (x : Place) : W :=
  let d := i != j
  match x with
  | f => ((d,i),(d,j))
  | r => ((!d,i),(!d,j))
  | b => ((!d,i),(d,j))
  | a => ((d,i),(!d,j))
theorem coordinates (w : W) : world w.1.2 w.2.2 (place w) = w := by
  rcases w with ⟨⟨_|_,_|_⟩,⟨_|_,_|_⟩⟩ <;> decide
theorem realizePlace (i j : Bool) (x : Place) : place (world i j x) = x := by
  cases i <;> cases j <;> cases x <;> rfl

-- All recovery arguments use the same theorem as the original relay.
-- The tag comparison q separates every ambiguous pair of display readings.
theorem phaseCode : Recovers (fun w => (visible w,q w)) place := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro x s2 h
  obtain ⟨d,e⟩ := Prod.mk.inj h
  rcases x with ⟨⟨x,i⟩,⟨y,j⟩⟩
  rcases s2 with ⟨⟨z,k⟩,⟨t,l⟩⟩
  change (x,y) = (z,t) at d
  obtain ⟨rfl,rfl⟩ := Prod.mk.inj d
  cases i <;> cases j <;> cases k <;> cases l <;> simp_all [q] <;> rfl

abbrev Active := {w : W // place w ≠ f}
def activeR : Active := ⟨world false false r,by decide⟩
def activeB : Active := ⟨world false false b,by decide⟩
def activeA : Active := ⟨world false false a,by decide⟩
def whereAt (x : Active) := place x.val

theorem visibleLower {Z : Type} [Fintype Z] (g : Active → Z)
    (ok : Recovers (fun x => (visible x.val,g x)) whereAt) :
    2 ≤ Fintype.card Z := by
  let y : Active := ⟨world false true a, by decide⟩
  have h := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok
  by_contra! lt
  have sub := Fintype.card_le_one_iff_subsingleton.mp (show Fintype.card Z ≤ 1 by omega)
  have bad : b = a := h activeB y (Prod.ext rfl (sub.elim _ _))
  contradiction

theorem visibleFails : ¬ Recovers (fun x : Active => visible x.val) whereAt := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have bad : b = a := h activeB ⟨world false true a,by decide⟩ rfl
  contradiction

theorem visibleEnough : Recovers (fun x : Active => (visible x.val,q x.val)) whereAt := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  exact fun x y e => (Obelisk.recovery_iff_constant_on_fibres _ _).mp phaseCode x.val y.val e

-- All three phases can share even an entire individual field.
def sample (i : Fin 3) : Active :=
  if i = 0 then activeR else if i = 1 then activeB else ⟨world false true a,by decide⟩
theorem sampleFact (i : Fin 3) : (sample i).val.1 = (true,false) := by
  exact (by decide : ∀ j : Fin 3, (sample j).val.1 = (true,false)) i
theorem sampleInj : Function.Injective (fun i => whereAt (sample i)) := by
  intro i j
  exact (by decide : ∀ k l : Fin 3, whereAt (sample k) = whereAt (sample l) → k=l) i j
theorem privateMin {Z : Type} [Fintype Z] (g : Active → Z)
    (ok : Recovers (fun x => (x.val.1,g x)) whereAt) :
    3 ≤ Fintype.card Z := by
  have h := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok
  have inj : Function.Injective (fun i => g (sample i)) := by
    intro i j e
    exact sampleInj (h _ _ (Prod.ext ((sampleFact i).trans (sampleFact j).symm) e))
  simpa using Fintype.card_le_of_injective _ inj

def index : Place → Fin 3 | r => 0 | b => 1 | a => 2 | f => 0
theorem indexUnique (x y : Place) (hx : x ≠ f) (hy : y ≠ f) :
    index x = index y → x = y := by
  revert hx hy
  cases x <;> cases y <;> decide
theorem privateEnough : Recovers (fun x : Active => (x.val.1,index (whereAt x))) whereAt := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  exact fun x y e => indexUnique _ _ x.property y.property (Prod.mk.inj e).2

-- Direction is a choice of one of two admissible laws, not a time value.
def tick (d : Bool) (w : W) := if d then step w else step (step w)
def flip : Place → Place | b => a | a => b | x => x
theorem exchange (w : W) : place w.swap = flip (place w) ∧
    tick false w.swap = (tick true w).swap := by
  rcases w with ⟨⟨_|_,_|_⟩,⟨_|_,_|_⟩⟩ <;> decide

-- At the ready relation exchange fixes R but swaps the two successors.
-- Thus no rule on these relational places can prefer one compatibly.
theorem noPreferred (g : Place → Place)
    (sym : ∀ x, g (flip x) = flip (g x)) : ¬(g r = b ∨ g r = a) := by
  have h : g r = flip (g r) := sym r
  rintro (e|e) <;> rw [e] at h <;> contradiction

abbrev Case := Active × Bool
def arrow (c : Case) := c.2
def pairRead (c : Case) := (visible c.1.val, visible (tick c.2 c.1.val))
def tripleRead (c : Case) :=
  (pairRead c, visible (tick c.2 (tick c.2 c.1.val)))

theorem stillUnknown : ¬ Recovers (fun c : Case => c.1.val) arrow := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => Bool.false_ne_true (h (activeR,false) (activeR,true) rfl)

theorem twoUnknown : ¬ Recovers pairRead arrow := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => Bool.false_ne_true (h (⟨world false true a,by decide⟩,false) (activeB,true) rfl)

abbrev Displays := Bool × Bool
def direct (u v t : Displays) : Bool :=
  if u.1 = u.2 then u.1 == v.1
  else if v.1 = v.2 then u.2 == v.2 else v.2 == t.2

theorem directed (w : W) (d : Bool) (act : place w ≠ f) :
    direct (visible w) (visible (tick d w)) (visible (tick d (tick d w))) = d := by
  revert act
  rcases w with ⟨⟨_|_,_|_⟩,⟨_|_,_|_⟩⟩ <;> cases d <;> decide

theorem threeDirected : Recovers tripleRead arrow := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  let read := fun z : (Displays × Displays) × Displays => direct z.1.1 z.1.2 z.2
  exact (directed _ _ x.1.property).symm.trans ((congrArg read e).trans (directed _ _ y.1.property))

-- Isolating one field: swapping R and B fixes the entire left observation
-- and intertwines forward with backward for an arbitrary number of steps.
def reflect (w : W) : W := (w.1,(right (step w),w.2.2))
theorem reflectLaw (w : W) :
    (reflect w).1 = w.1 ∧ reflect (step w) = tick false (reflect w) := by
  rcases w with ⟨⟨_|_,_|_⟩,⟨_|_,_|_⟩⟩ <;> decide
def localStream (c : Case) (n : ℕ) := ((tick c.2)^[n] c.1.val).1
theorem localUnknown : ¬ Recovers localStream arrow := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  let x : Case := (activeR,true)
  let y : Case := (⟨reflect activeR.val,by decide⟩,false)
  intro h
  apply Bool.false_ne_true
  apply h y x
  funext n
  have e : (tick false)^[n] (reflect activeR.val) = reflect ((tick true)^[n] activeR.val) := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply',ih]
      exact (reflectLaw _).2.symm
  exact (congrArg Prod.fst e).trans (reflectLaw _).1

theorem arrowMin {Y Z : Type} (read : Case → Y) (miss : ¬ Recovers read arrow)
    [Fintype Z] (g : Case → Z) (ok : Recovers (fun w => (read w,g w)) arrow) :
    2 ≤ Fintype.card Z := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres] at *
  by_contra! lt
  have sub := Fintype.card_le_one_iff_subsingleton.mp (show Fintype.card Z ≤ 1 by omega)
  exact miss (fun x y e => ok _ _ (Prod.ext e (sub.elim _ _)))

theorem arrowEnough {Y : Type} (read : Case → Y) :
    Recovers (fun w => (read w,arrow w)) arrow := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  exact fun _ _ e => congrArg (fun t : Y × Bool => t.2) e

-- Elapsed encounters are a target in the proof, never an input to the relay.
def after (w : W) (n : ℕ) := (perm ^ n) w
theorem reduce (w : W) (n : ℕ) : after w n = after w (n % 3) := by
  have e := repeatReady (n / 3) w
  unfold after
  calc
    _ = (perm ^ (n % 3 + 3 * (n / 3))) w := by rw [Nat.mod_add_div]
    _ = _ := by rw [pow_add,Perm.mul_apply,e]

theorem exactPeriod (w : W) (active : place w ≠ f) (i j : ℕ) :
    after w i = after w j ↔ i % 3 = j % 3 := by
  rw [reduce w i,reduce w j]
  have n : step w ≠ w := fun h => active ((labels w).2.2.2.1.mp h)
  have m : step (step w) ≠ w := by
    intro h
    have e := (cycle w).1
    rw [h] at e
    exact n e
  have k : step (step w) ≠ step w := fun h => n (perm.injective h)
  have h (x y : ℕ) (hx : x < 3) (hy : y < 3) : after w x = after w y ↔ x = y := by
    have ex : x = 0 ∨ x = 1 ∨ x = 2 := by omega
    have ey : y = 0 ∨ y = 1 ∨ y = 2 := by omega
    rcases ex with rfl|rfl|rfl <;> rcases ey with rfl|rfl|rfl <;>
      simp only [show after w 0 = w from rfl,show after w 1 = step w from rfl,
        show after w 2 = step (step w) from rfl] <;> grind
  exact h _ _ (Nat.mod_lt _ (by decide)) (Nat.mod_lt _ (by decide))

theorem phaseCount (w : Active) : Recovers (after w.val) (fun n => n % 3) := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  exact fun x y => (exactPeriod _ w.property x y).mp

theorem noCount (w : W) : ¬ Recovers (after w) id := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have bad : (3 : ℕ) = 0 := h 3 0 (cycle w).1
  contradiction

theorem countMin (w : W) (N : ℕ) {Z : Type} [Fintype Z] (g : Fin (N+1) → Z)
    (ok : Recovers (fun i => (after w i.val,g i)) id) : N / 3 + 1 ≤ Fintype.card Z := by
  have h := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok
  let j : Fin (N / 3 + 1) → Fin (N+1) := fun i => ⟨3 * i.val,by omega⟩
  have ret (i : Fin (N / 3 + 1)) : after w (j i).val = w := repeatReady _ _
  have inj : Function.Injective (fun i => g (j i)) := by
    intro x y e
    have eq : j x = j y := h _ _ (Prod.ext ((ret x).trans (ret y).symm) e)
    have v : 3*x.val = 3*y.val := congrArg Fin.val eq
    omega
  simpa using Fintype.card_le_of_injective _ inj

def laps (N : ℕ) (i : Fin (N+1)) : Fin (N/3+1) := ⟨i.val/3, by omega⟩
theorem countEnough (w : Active) (N : ℕ) :
    Recovers (fun i => (after w.val i.val,laps N i)) id := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  have rem := (exactPeriod _ w.property _ _).mp (Prod.mk.inj e).1
  have d := congrArg Fin.val (Prod.mk.inj e).2
  change x.val / 3 = y.val / 3 at d
  change x = y
  omega

theorem noIncrease {L : Type} [Preorder L] (t : W → L) (w : W) :
    ¬ (t w < t (step w) ∧ t (step w) < t (step (step w)) ∧
        t (step (step w)) < t (step (step (step w)))) := by
  rw [(cycle w).1]
  rintro ⟨x,y,z⟩
  exact (lt_irrefl _) (lt_trans (lt_trans x y) z)
end InternalTime

namespace InternalTime
open Place
-- Direct bridge from any two commuting full-world maps to the four corners.
def FixedTags (u : W → W) := ∀ w, (u w).1.2 = w.1.2 ∧ (u w).2.2 = w.2.2
def induce (i j : Bool) (u : W → W) (c : Place) := place (u (world i j c))

theorem back (i j : Bool) (u : W → W) (fix : FixedTags u) (c : Place) :
    world i j (induce i j u c) = u (world i j c) := by
  have h := coordinates (u (world i j c))
  rw [(fix _).1,(fix _).2] at h
  cases c <;> exact h

theorem onWorld (u v : W → W) (fu : FixedTags u) (fv : FixedTags v)
    (ru : Recovers u id) (rv : Recovers v id)
    (hu : ∀ w, ready w → right (u w) = q w)
    (hv : ∀ w, ready w → left (v w) = q w)
    (com : ∀ w, u (v w) = v (u w)) :
    u = step ∧ v = fun w => step (step w) := by
  have h (i j : Bool) : induce i j u = forward ∧ induce i j v = backward := by
    have inj (g : W → W) (fg : FixedTags g) (rg : Recovers g id) :
        Function.Injective (induce i j g) := by
      intro x y e
      have same := congrArg (world i j) e
      rw [back i j g fg,back i j g fg] at same
      have eq : world i j x = world i j y :=
        (Obelisk.recovery_iff_constant_on_fibres _ _).mp rg _ _ same
      rw [← realizePlace i j x,← realizePlace i j y,eq]
    have ur (x : Place) (e : x = f ∨ x = r) :
        induce i j u x = f ∨ induce i j u x = b := by
      let w := world i j x
      have rw0 : ready w := (labels w).1.mpr (by unfold w; rw [realizePlace]; exact e)
      apply (labels (u w)).2.1.mp
      unfold B
      rw [hu w rw0,q,q,(fu w).1,(fu w).2]
    have vl (x : Place) (e : x = f ∨ x = r) :
        induce i j v x = f ∨ induce i j v x = a := by
      let w := world i j x
      have rw0 : ready w := (labels w).1.mpr (by unfold w; rw [realizePlace]; exact e)
      apply (labels (v w)).2.2.1.mp
      unfold A
      rw [hv w rw0,q,q,(fv w).1,(fv w).2]
    apply square _ _ (inj u fu ru) (inj v fv rv) (ur f (.inl rfl)) (ur r (.inr rfl))
      (vl f (.inl rfl)) (vl r (.inr rfl))
    intro c
    change place (u (world i j (induce i j v c))) =
      place (v (world i j (induce i j u c)))
    rw [back i j v fv,back i j u fu,com]
  have act (w : W) : place (u w) = forward (place w) ∧ place (v w) = backward (place w) := by
    have e := h w.1.2 w.2.2
    have p := congrFun e.1 (place w)
    have t := congrFun e.2 (place w)
    unfold induce at p t
    rw [coordinates] at p t
    exact ⟨p,t⟩
  constructor
  · funext w
    have e := coordinates (u w)
    rw [(fu w).1,(fu w).2,(act w).1,← (labels w).2.2.2.2] at e
    exact e.symm.trans (coordinates (step w))
  · funext w
    have rev (x : Place) : backward x = forward (forward x) := by cases x <;> rfl
    have e := coordinates (v w)
    rw [(fv w).1,(fv w).2,(act w).2,rev,← (labels w).2.2.2.2,
      ← (labels (step w)).2.2.2.2] at e
    exact e.symm.trans (coordinates (step (step w)))

-- An ordered transition of the full active state would distinguish direction.
theorem orderedFull : Recovers (fun c : Case => (c.1.val,tick c.2 c.1.val)) arrow := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  rintro ⟨x,d⟩ ⟨y,k⟩ e
  have eq : x = y := Subtype.ext (Prod.mk.inj e).1
  subst y
  have distinct : step (step x.val) ≠ step x.val :=
    fun h => x.property ((labels _).2.2.2.1.mp (perm.injective h))
  have z : tick d x.val = tick k x.val := (Prod.mk.inj e).2
  cases d <;> cases k
  · rfl
  · exact False.elim (distinct z)
  · exact False.elim (distinct z.symm)
  · rfl

end InternalTime
#print axioms InternalTime.square
#print axioms InternalTime.central
#print axioms InternalTime.autonomous
#print axioms InternalTime.singleJobs
#print axioms InternalTime.orderMatters
#print axioms InternalTime.labels
#print axioms InternalTime.coordinates
#print axioms InternalTime.realizePlace
#print axioms InternalTime.phaseCode
#print axioms InternalTime.visibleLower
#print axioms InternalTime.visibleFails
#print axioms InternalTime.visibleEnough
#print axioms InternalTime.sampleFact
#print axioms InternalTime.sampleInj
#print axioms InternalTime.privateMin
#print axioms InternalTime.indexUnique
#print axioms InternalTime.privateEnough
#print axioms InternalTime.exchange
#print axioms InternalTime.noPreferred
#print axioms InternalTime.stillUnknown
#print axioms InternalTime.twoUnknown
#print axioms InternalTime.directed
#print axioms InternalTime.threeDirected
#print axioms InternalTime.reflectLaw
#print axioms InternalTime.localUnknown
#print axioms InternalTime.arrowMin
#print axioms InternalTime.arrowEnough
#print axioms InternalTime.reduce
#print axioms InternalTime.exactPeriod
#print axioms InternalTime.phaseCount
#print axioms InternalTime.noCount
#print axioms InternalTime.countMin
#print axioms InternalTime.countEnough
#print axioms InternalTime.noIncrease
#print axioms InternalTime.back
#print axioms InternalTime.onWorld
#print axioms InternalTime.orderedFull
