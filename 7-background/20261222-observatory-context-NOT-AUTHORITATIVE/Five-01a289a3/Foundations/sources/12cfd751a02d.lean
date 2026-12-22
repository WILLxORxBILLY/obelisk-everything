import Paired
namespace Visible
abbrev M := Fin 3
def swap (a b t : M) := if t = a then b else if t = b then a else t
theorem rename : ∀ x y z, swap x y (swap x y z) = z := by decide +kernel
theorem fixedPair : ∀ x y u v : M, x ≠ y → u ≠ v →
    swap x y u = v → (u = x ∧ v = y) ∨ (u = y ∧ v = x) := by decide +kernel
-- Only the particular label renaming interchanging the present two names is needed.
theorem twoSlots (f : M → M → M × M)
    (exchange : ∀ x y, f y x = (f x y).swap)
    (names : ∀ x y, f y x =
        (swap x y (f x y).1,swap x y (f x y).2))
    (x y : M) (xy : x ≠ y) (out : (f x y).1 ≠ (f x y).2) :
    f x y = (x,y) ∨ f x y = (y,x) := by
  have e := congrArg Prod.fst ((names x y).symm.trans (exchange x y))
  rcases fixedPair x y _ _ xy out e with h|h
  · exact Or.inl (Prod.ext h.1 h.2)
  · exact Or.inr (Prod.ext h.1 h.2)

-- A single *shared* response is a different interface.
def third (x y : M) : M := if x = y then x else ⟨(6-x.val-y.val)%3,by omega⟩
theorem unique : ∀ x y z, x ≠ y → swap x y z = z → z = third x y := by decide +kernel
theorem shared (f : M → M → M) (comm : ∀ x y, f x y = f y x)
    (names : ∀ x y, swap x y (f x y) = f y x) (x y : M) (h : x ≠ y) :
    f x y = third x y := unique x y _ h ((names x y).trans (comm x y).symm)

-- The supported and unsupported orientations are distinguished by the roles.
def row (a x : M) := third x a
theorem rotated : ∀ x y, x ≠ y →
    row x (row y x) = y ∧ row x (row y y) = third x y ∧
    row x (row y (third x y)) = x := by decide +kernel
end Visible

namespace Cross
open Paired Ports ObeliskV6.Bridges.QuaternionFourClass
set_option maxHeartbeats 16000000
set_option maxRecDepth 5000
-- Only mixed products. No transported history.
abbrev Data := P × P
def traces (s : World) : Data :=
  let (a,b,c) := s.1
  let (d,e,f) := s.2
  ((d ^^ b ^^ c,a ^^ e ^^ c),a ^^ b ^^ f,a ^^ e ^^ f)
def summary (s : World) : Data :=
  (localBits s, s.1.1 ^^ s.2.1, s.1.2.1 ^^ s.2.2.1)
def unlock (r : Data) : Data :=
  let (i,j) := r.1
  let (k,l) := r.2
  let right := i ^^ j ^^ k
  let left := right ^^ i ^^ l
  ((left,right), left ^^ i, left ^^ j)

theorem formula (s : World) : unlock (traces s) = summary s := by
  rcases s with ⟨⟨a,b,c⟩,d,e,f⟩
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> rfl

def read (s : Field × Field) : Data :=
  let x := s.1
  let y := s.2
  ((tri y.a x.b x.c,tri x.a y.b x.c),tri x.a y.c x.b,tri x.a y.b y.c)

theorem mixed : ∀ a b c, v a = 1 → v b = 3 → v c = 2 →
    tri a b c = (p a ^^ p c ^^ p b) := by decide +kernel

theorem genuine (s : Field × Field) : read s = traces (state s) := by
  rcases s with ⟨x,y⟩
  exact Prod.ext (Prod.ext (localBit _ _ _ y.ha x.hb x.hc) (localBit _ _ _ x.ha y.hb x.hc))
    (Prod.ext (mixed _ _ _ x.ha y.hc x.hb) (localBit _ _ _ x.ha y.hb y.hc))

theorem jointRead : Recovers read (fun s => summary (state s)) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y h
  rw [genuine,genuine] at h
  exact (formula _).symm.trans ((congrArg unlock h).trans (formula _))

-- Canonical representative after choosing the two LEFT lifts at A,B as origins.
def applyShift (k : P) (t : T) : T := (t.1 ^^ k.1,t.2.1 ^^ k.2,t.2.2 ^^ (k.1 ^^ k.2))
def shiftBoth (k : P) (s : World) : World := (applyShift k s.1,applyShift k s.2)
def origin (s : World) : P := (s.1.1,s.1.2.1)
def pack (r : Data) (k : P) : World :=
  let (a,b) := k
  let d := a ^^ r.2.1
  let e := b ^^ r.2.2
  ((a,b,r.1.1 ^^ a ^^ b),d,e,r.1.2 ^^ d ^^ e)
theorem unpack (s : World) : pack (summary s) (origin s) = s := by
  rcases s with ⟨⟨a,b,c⟩,d,e,f⟩
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> rfl
theorem invariant (k : P) (s : World) : summary (shiftBoth k s) = summary s := by
  rcases s with ⟨⟨a,b,c⟩,d,e,f⟩
  rcases k with ⟨i,j⟩
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;>
    cases i <;> cases j <;> rfl

theorem same (x y : World) :
    summary x = summary y ↔ ∃ k, shiftBoth k x = y := by
  constructor
  · intro h
    let k := (x.1.1 ^^ y.1.1,x.1.2.1 ^^ y.1.2.1)
    have org : origin (shiftBoth k x) = origin y := by simp [origin,k,shiftBoth,applyShift]
    exact ⟨k,(unpack _).symm.trans (by rw [invariant,h,org,unpack])⟩
  · rintro ⟨k,rfl⟩
    exact invariant k x |>.symm
end Cross

namespace Cross
open Paired Ports ObeliskV6.Bridges.QuaternionFourClass
theorem unchanged (s : World) (k : P) : traces (shiftBoth k s) = traces s := by
  rcases s with ⟨⟨a,b,c⟩,d,e,f⟩
  rcases k with ⟨i,j⟩
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;>
    cases i <;> cases j <;> rfl

-- Every recoverable hidden-bit target, not just the two graph coefficients.
theorem complete {Y : Type} (t : World → Y) :
    Recovers read (fun s => t (state s)) ↔ ∀ s k, t (shiftBoth k s) = t s := by
  unfold Recovers
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h s k
    have he := h (realize (shiftBoth k s)) (realize s) (by
      rw [genuine,genuine,sections,sections,unchanged])
    simpa only [sections] using he
  · intro h x y e
    have eq := (Obelisk.recovery_iff_constant_on_fibres _ _).mp jointRead x y e
    obtain ⟨k,hk⟩ := (same _ _).mp eq
    rw [← hk,h]

def allData : List Data := fourP.flatMap fun u => fourP.map fun v => (u,v)
def canonical : List World := allData.map fun d => pack d zero
theorem bound {D : Type} (f : Field × Field → D) (alphabet : List D)
    (covers : ∀ s, f s ∈ alphabet) (ok : Recovers f (fun s => summary (state s))) :
    16 ≤ alphabet.length := by
  have law := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok
  have sep : canonical.Pairwise (fun s t => summary s ≠ summary t) := by
    unfold canonical
    decide +kernel
  have size : (canonical.map (fun s => f (realize s))).length = 16 := by
    rw [List.length_map]; rfl
  have inj : (canonical.map (fun s => f (realize s))).Nodup := by
    rw [List.Nodup,List.pairwise_map]
    apply sep.imp
    intro s t ne e
    have h := law (realize s) (realize t) e
    rw [sections,sections] at h
    exact ne h
  rw [← size]
  apply inj.length_le_of_subset
  intro v hv
  obtain ⟨s,_,rfl⟩ := List.mem_map.mp hv
  exact covers _

def absGoal (s : Field × Field) := profiles (state s)
theorem noAbsolute : ¬ Recovers read absGoal := by
  intro h
  exact (by decide : profiles (shiftBoth axis (diag zero)) ≠ profiles (diag zero))
    ((complete profiles).mp h (diag zero) axis)

theorem extra_min {D : Type} (f : Field × Field → D) (alphabet : List D)
    (covers : ∀ s, f s ∈ alphabet)
    (ok : Recovers (fun s => (read s,f s)) absGoal) : 4 ≤ alphabet.length := by
  have law := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok
  have sep : diagonal.Pairwise (fun x y => traces x = traces y ∧ profiles x ≠ profiles y) := by
    unfold diagonal
    decide +kernel
  have size : (diagonal.map (fun s => f (realize s))).length = 4 := by rw [List.length_map]; rfl
  have inj : (diagonal.map (fun s => f (realize s))).Nodup := by
    rw [List.Nodup,List.pairwise_map]
    apply sep.imp
    intro s t h e
    have he := law (realize s) (realize t) (Prod.ext (by rw [genuine,genuine,sections,sections,h.1]) e)
    unfold absGoal at he
    rw [sections,sections] at he
    exact h.2 he
  rw [← size]
  apply inj.length_le_of_subset
  intro v hv
  obtain ⟨s,_,rfl⟩ := List.mem_map.mp hv
  exact covers _

theorem extra_enough : Recovers (fun s => (read s,origin (state s))) absGoal := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y h
  have e := (Obelisk.recovery_iff_constant_on_fibres _ _).mp jointRead x y (Prod.mk.inj h).1
  exact congrArg profiles ((unpack _).symm.trans (by rw [e,(Prod.mk.inj h).2,unpack]))

-- Mixed reading with pre-existing triangle results.
def few (s : Field × Field) := (localBits (state s),(read s).1)
theorem few_enough : Recovers few (fun s => summary (state s)) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro s t h
  have computeSummary : ∀ z : World, summary z =
      (localBits z,(localBits z).1 ^^ (traces z).1.1,(localBits z).1 ^^ (traces z).1.2) := by
    rintro ⟨⟨a,b,c⟩,d,e,f⟩
    cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> rfl
  unfold few at h
  rw [genuine,genuine] at h
  rw [computeSummary (state s),computeSummary (state t),(Prod.mk.inj h).1,(Prod.mk.inj h).2]

theorem few_min {D : Type} (f : Field × Field → D) (alphabet : List D)
    (covers : ∀ s, f s ∈ alphabet)
    (ok : Recovers (fun s => (localBits (state s),f s)) (fun s => summary (state s))) :
    4 ≤ alphabet.length := by
  apply lower (fun s => f (realize s)) alphabet (fun _ => covers _) summary localBits
    (fourP.map fun p => (graph zero,graph p)) (by decide +kernel)
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro a b e
  have law := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok (realize a) (realize b)
  rw [sections,sections] at law
  exact law e
end Cross

namespace Orbit
open Paired Ports ObeliskV6.Bridges.QuaternionFourClass Cross
set_option maxHeartbeats 24000000
set_option maxRecDepth 5000

def nextPair (a : G × G) := (a.2,gmul a.1 a.2)
theorem movable : ∀ a b, v a ≠ 0 → v b ≠ 0 → v a ≠ v b →
    v (gmul a b) ≠ v a ∧ v (gmul a b) ≠ v b ∧ v (gmul a b) ≠ 0 ∧
    nextPair (nextPair (nextPair (a,b))) = (a,b) := by
  have check : ∀ a b, v a ≠ 0 → v b ≠ 0 → v a ≠ v b →
    v (gmul a b) ≠ v a ∧ v (gmul a b) ≠ v b ∧ v (gmul a b) ≠ 0 ∧
    gmul b (gmul a b) = a ∧ gmul (gmul a b) a = b := by decide +kernel
  intro a b ha hb ne
  obtain ⟨x,y,z,pairA,pairB⟩ := check a b ha hb ne
  refine ⟨x,y,z,?_⟩
  simp only [nextPair,pairA,pairB]

def masks (k : P) (g : G) :=
  let t := graph k
  match v g with | 1 => t.1 | 2 => t.2.1 | 3 => t.2.2 | _ => false
def change (k : P) (g : G) := if masks k g then gmul 8 g else g
theorem aut (k : P) :
    (∀ x y, change k (gmul x y) = gmul (change k x) (change k y)) ∧
    (∀ x, change k (change k x) = x ∧ v (change k x) = v x ∧ p (change k x) = (p x ^^ masks k x)) := by
  rcases k with ⟨a,b⟩
  cases a <;> cases b <;> decide +kernel
def relabel (k : P) (u : Field) : Field :=
  ⟨change k u.a,change k u.b,change k u.c,((aut k).2 u.a).2.1.trans u.ha,
    ((aut k).2 u.b).2.1.trans u.hb,((aut k).2 u.c).2.1.trans u.hc⟩
theorem acts (k : P) (u : Field) : coords (relabel k u) = applyShift k (coords u) := by
  change (p (change k u.a),p (change k u.b),p (change k u.c)) = _
  rw [((aut k).2 u.a).2.2,((aut k).2 u.b).2.2,((aut k).2 u.c).2.2]
  simp [masks,u.ha,u.hb,u.hc,graph,applyShift,coords]
def both (k : P) (s : Field × Field) := (relabel k s.1,relabel k s.2)
theorem upper {D Z : Type} (f : Field × Field → D)
    (respects : ∀ k s, f (both k s) = f s) (t : World → Z)
    (h : Recovers f (fun s => t (state s))) : Recovers read (fun s => t (state s)) := by
  apply (complete t).mpr
  intro s k
  have sameAnswer := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ (respects k (realize s))
  have move : ∀ w, state (both k w) = shiftBoth k (state w) :=
    fun w => Prod.ext (acts k w.1) (acts k w.2)
  rw [move,sections] at sameAnswer
  exact sameAnswer

-- An unlike encounter does force a cycle if the two roles form overlapping
-- consecutive pairs and every new response differs from both participants.
def fresh (x y : Visible.M) := (y, Visible.third x y)
theorem hinge : ∀ x y z : Visible.M, x ≠ y → z ≠ x → z ≠ y →
    fresh x y = (y,z) ∧ fresh y z = (z,x) ∧ fresh z x = (x,y) := by decide +kernel
end Orbit
#print axioms Visible.twoSlots
#print axioms Visible.shared
#print axioms Visible.rotated
#print axioms Orbit.hinge
#print axioms Orbit.movable
#print axioms Orbit.upper
#print axioms Cross.jointRead
#print axioms Cross.complete
#print axioms Cross.bound
#print axioms Cross.few_min
#print axioms Cross.few_enough
#print axioms Cross.noAbsolute
#print axioms Cross.extra_min
#print axioms Cross.extra_enough

namespace Made
open Paired Ports ObeliskV6.Bridges.QuaternionFourClass Cross
set_option maxHeartbeats 40000000
set_option maxRecDepth 6000

-- No primitive rotation. Each control either multiplies or is silent.
def step (t x : G) :=
  if v t ≠ 0 ∧ v x ≠ 0 ∧ v t ≠ v x then gmul t x else x
def rot (a b x : G) := step a (step b x)
def lin (a b x : G) : Bool :=
  match v x with | 1 => p a | 2 => p b | 3 => p a ^^ p b | _ => false
def bit (a b x : G) := p x ^^ lin a b x
theorem stepLaw : ∀ t x, v (step t x) = turn (v t) (v x) := by decide +kernel
theorem stepProduct : ∀ t x y, step t (gmul x y) = gmul (step t x) (step t y) := by decide +kernel
theorem generated : ∀ a b x, v a = 1 → v b = 2 →
    v (rot a b x) = v (cycle x) ∧ rot a b (rot a b (rot a b x)) = x ∧
    bit a b (rot a b x) = bit a b x ∧
    (p x ^^ p (rot a b x) ^^ p (rot a b (rot a b x))) = bit a b x := by decide +kernel
def relative (u : Field × Field) : World :=
  shiftBoth (p u.1.a,p u.2.b) (state u)
def bothFrame (d : Data) : World :=
  ((false,d.2.2,d.1.1 ^^ d.2.2),(d.2.1,false,d.1.2 ^^ d.2.1))
theorem decoded (u : Field × Field) : bothFrame (unlock (read u)) = relative u := by
  rw [genuine,formula]
  have h : ∀ x : World, bothFrame (summary x) = shiftBoth (x.1.1,x.2.2.1) x := by
    rintro ⟨⟨a,b,c⟩,d,e,f⟩
    cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> rfl
  exact h _
theorem internal : Recovers read relative := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y h
  rw [← decoded,← decoded,h]
#print axioms stepProduct
#print axioms generated
#print axioms internal
end Made
