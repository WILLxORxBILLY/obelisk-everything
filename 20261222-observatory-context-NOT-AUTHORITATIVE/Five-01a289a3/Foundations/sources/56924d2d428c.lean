import Obelisk
import Cancellation

/-! A relational test on the two matched cliques, followed by a separate
    interpretation of otherness as observable order dependence of actions. -/
namespace Transport
open Obelisk.Readings.WitnessExchange
open Substitution Cancellation Complement
variable {I : Type} [DecidableEq I]
abbrev Site (I : Type) := Bool × I

def table (x y : Site I) : Bool :=
  xor (decide (x.1 = y.1)) (decide (x.2 = y.2))

def flip (i j x : I) := if x = i then j else if x = j then i else x

theorem twice (i j x : I) : flip i j (flip i j x) = x := by
  by_cases xi : x = i
  · subst x; by_cases ij : i = j <;> simp_all [flip, Ne.symm]
  by_cases xj : x = j
  · subst x; simp [flip,xi]
  simp [flip,xi,xj]

def change (i j : I) (x : Site I) : Site I := (x.1,flip i j x.2)

theorem preserves (i j : I) (x y : Site I) :
    table (change i j x) (change i j y) = table x y := by
  have iff : flip i j x.2 = flip i j y.2 ↔ x.2 = y.2 :=
    ⟨fun eq => by simpa only [twice] using congrArg (flip i j) eq,congrArg (flip i j)⟩
  exact congrArg (xor (decide (x.1 = y.1))) (decide_eq_decide.mpr iff)

theorem fixed (s : Bool) (i j : I) (x : Site I) :
    change i j x = x ↔ table x (s,i) = table x (s,j) := by
  rcases x with ⟨r,k⟩
  by_cases ij : i = j
  · subst j; simp [change,flip]; split <;> simp_all
  by_cases ki : k = i
  · subst k; cases r <;> cases s <;> simp [change,table,flip,ij,Ne.symm ij]
  by_cases kj : k = j
  · subst k; cases r <;> cases s <;> simp [change,table,flip,ij,ki]
  simp [change,table,flip,ki,kj]

theorem exchange (s : Bool) (i j : I) :
    exactMap table (s,i) (s,j) (change i j) ∧ ∀ x, change i j (change i j x) = x := by
  exact ⟨⟨by simp [change,flip],preserves i j,fun x => (fixed s i j x).mpr⟩,
    fun x => by simp [change,twice]⟩

def MustMove (s : Bool) (i j : I) (w : Site I) :=
  ∀ f : Site I → Site I, f (s,i) = (s,j) → (∀ x y, table (f x) (f y) = table x y) →
    (∀ x, f (f x) = x) → f w ≠ w

theorem forcedMotion (s : Bool) (i j : I) (w : Site I) :
    MustMove s i j w ↔ table w (s,i) ≠ table w (s,j) := by
  constructor
  · intro h eq
    obtain ⟨m,t⟩ := exchange s i j
    exact h _ m.1 m.2.1 t ((fixed s i j w).mpr eq)
  · intro d f send keep _
    exact Obelisk.Readings.WitnessExchange.forced table _ _ f send keep w d

theorem triangle :
    let w : Site (Fin 4) := (true,2)
    table w (false,2) = true ∧ ¬ MustMove false 0 1 w ∧
    MustMove false 0 2 w ∧ MustMove false 1 2 w := by
  simp only [forcedMotion]; decide

/- An implementation is any finite composition, with no fixed order or gate. -/
variable {X : Type}
def Quiet (w u : X → X) := ∀ x, w (u x) = u (w x)
inductive Built (u v : X → X) : (X → X) → Prop where
  | empty : Built u v id
  | first : Built u v u
  | second : Built u v v
  | combine {p r : X → X} : Built u v p → Built u v r → Built u v (p ∘ r)

theorem inheritQuiet {w u v z : X → X} (u0 : Quiet w u) (v0 : Quiet w v)
    (code : Built u v z) : Quiet w z := by
  induction code with
  | empty => exact fun _ => rfl
  | first => exact u0
  | second => exact v0
  | combine _ _ ih ik =>
    intro x
    simp only [Function.comp_apply,ih _,ik _]

def Measured (w : X → X) (p : S → X → X) (q : S → Bool) :=
  ∀ s, six s → (q s = false ↔ Quiet w (p s))

theorem firstBridge {w : X → X} {p : S → X → X} {q : S → Bool}
    (readout : Measured w p q) (seed : Seed q) (code : Built (p a) (p b) (p ab)) :
    q ab = false ∧ q c = true := by
  refine ⟨(readout ab (by unfold six; decide)).mpr ?_,seed.2.2⟩
  exact inheritQuiet ((readout a (by unfold six; decide)).mp seed.1)
    ((readout b (by unfold six; decide)).mp seed.2.1) code

def Local (p : S → X → X) := ∀ x y, legal x y → Built (p x) (p y) (p (add x y))

theorem transported {w : X → X} {p : S → X → X} {q : S → Bool}
    (readout : Measured w p q) (seed : Seed q) (code : Local p) :
    ∀ s, six s → q s = test s := by
  apply on_six q seed
  apply (equivalence q).mp
  intro x y leg hx hy
  exact (readout _ (reverse x y leg).1.2.1).mpr
    (inheritQuiet ((readout _ leg.1).mp hx) ((readout _ leg.2.1).mp hy) (code x y leg))

/- Cost for arbitrary auxiliary alphabets. A future observation can be any
   deterministic function of the live mask, including a whole response profile. -/
def base (x : Live) := row x.val
def withAux {Z : Type} (h : Live → Z) (x : Live) := (base x,h x)

theorem collision : ¬ Decodes base bit := by
  rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
  intro f
  have := f ⟨c,by unfold six; decide⟩ ⟨ab,by unfold six; decide⟩ rfl
  contradiction

theorem sharp {Z : Type} (h : Live → Z) :
    Decodes (withAux h) bit ↔ ∀ u v, base u = base v → u ≠ v → h u ≠ h v := by
  rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro f u v e ne eq
    have par := f u v (Prod.ext e eq)
    have inject : ∀ x y : S, row x = row y → parity x = parity y → x = y := by
      simp only [Prod.forall]; decide
    exact ne (Subtype.ext (inject _ _ e par))
  · intro sep u v e
    have h₁ := (Prod.mk.inj e)
    exact congrArg bit (Classical.byContradiction fun ne => sep u v h₁.1 ne h₁.2)

def decode (r : R × Bool) : S := (xor r.1.2 r.2,xor r.1.1 r.2,r.2)
theorem minimum {w : X → X} {p : S → X → X} {q : S → Bool}
    (readout : Measured w p q) (seed : Seed q) (code : Local p) :
    (∀ s : Live, decode (obs q s) = s.val) ∧
    ∀ (Y : Type) (target : Live → Y), Decodes (obs q) target := by
  have back : ∀ s : Live, decode (obs q s) = s.val := by
    intro s
    unfold obs Cancellation.record
    rw [transported readout seed code _ s.property]
    have ok : ∀ t : S, decode (row t,test t) = t := by simp only [Prod.forall]; decide
    exact ok _
  refine ⟨back,?_⟩
  intro Y target
  rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
  intro u v eq
  exact congrArg target (Subtype.ext ((back u).symm.trans ((congrArg decode eq).trans (back v))))

theorem rival : Seed mirror ∧ ¬ Decodes (obs mirror) bit ∧
    ¬ ∃ (X : Type) (w : X → X) (p : S → X → X), Measured w p mirror ∧ Built (p a) (p b) (p ab) := by
  refine ⟨alternatives.2.1,?_,?_⟩
  · rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
    intro f
    have := f ⟨c,by unfold six; decide⟩ ⟨ab,by unfold six; decide⟩ rfl
    contradiction
  · rintro ⟨X,w,p,h,k⟩
    have := (firstBridge h alternatives.2.1 k).1
    contradiction

/- Any three actions obtained from one another in pairs. -/
def Triple (u v d : X → X) :=
  Built u v d ∧ Built u d v ∧ Built v d u

theorem quietSwap (u v : X → X) : Quiet u v ↔ Quiet v u :=
  ⟨fun e x => (e x).symm,fun e x => (e x).symm⟩

theorem oppositeEnd {w u v d : X → X} (h : Triple u v d)
    (huv : Quiet w u ∨ Quiet w v) :
    Quiet w d ↔ Quiet w u ∧ Quiet w v := by
  constructor
  · intro e
    rcases huv with a0|b0
    · exact ⟨a0,inheritQuiet a0 e h.2.1⟩
    · exact ⟨inheritQuiet b0 e h.2.2,b0⟩
  · exact fun ⟨a0,b0⟩ => inheritQuiet a0 b0 h.1

section CrossTable
omit [DecidableEq I]
variable {L R' : I → X → X}

theorem oneSide (contact : ∀ i k, Quiet (L i) (R' k) ↔ i ≠ k)
    {i j : I} (ij : i ≠ j) {d : X → X} (left : Triple (L i) (L j) d) (k : I) :
    Quiet d (R' k) ↔ i ≠ k ∧ j ≠ k := by
  have h : Quiet (R' k) (L i) ∨ Quiet (R' k) (L j) := by
    rw [quietSwap (R' k) (L i),quietSwap (R' k) (L j),contact,contact]
    by_cases ik : i = k
    · exact .inr (fun e => ij (ik.trans e.symm))
    exact .inl ik
  rw [quietSwap d _,oppositeEnd left h,quietSwap _ (L i),quietSwap _ (L j),contact,contact]

theorem differentPairs (contact : ∀ i k, Quiet (L i) (R' k) ↔ i ≠ k)
    {i j k l : I} (ij : i ≠ j) {d e : X → X}
    (left : Triple (L i) (L j) d) (right : Triple (R' k) (R' l) e)
    (outside : (i ≠ k ∧ j ≠ k) ∨ (i ≠ l ∧ j ≠ l)) :
    Quiet d e ↔ (i ≠ k ∧ j ≠ k) ∧ (i ≠ l ∧ j ≠ l) := by
  have km := oneSide contact ij left k
  have lm := oneSide contact ij left l
  exact (oppositeEnd right (outside.imp km.mpr lm.mpr)).trans (and_congr km lm)
end CrossTable

/- An actual five-mark permutation model for the six triangle masks and W.
   Only the legal, nonzero-row masks occur in the claims. -/
abbrev Mark := Fin 5
def act (s : S) : Mark → Mark :=
  if s = a then flip 0 1 else if s = b then flip 0 2 else if s = c then flip 0 3
  else if s = ab then flip 1 2 else if s = ac then flip 1 3 else flip 2 3

def witness : Mark → Mark := flip 4 3
set_option maxHeartbeats 3000000 in
theorem model :
    Measured witness act test ∧ Seed test ∧ Local act ∧
    (∀ x y, six x → six y → (¬ Quiet (act x) (act y) ↔ legal x y)) ∧
    ∀ x m, act x (act x m) = m := by
  have real : ∀ x y, legal x y → ∀ m, act (add x y) m = act x (act y (act x m)) := by
    unfold legal
    simp only [Prod.forall]; decide +kernel
  refine ⟨?_,⟨rfl,rfl,rfl⟩,?_,?_,?_⟩
  · unfold Measured six Quiet
    simp only [Prod.forall]; decide +kernel
  · intro x y leg
    have eq : act (add x y) = act x ∘ (act y ∘ act x) := funext (real x y leg)
    rw [eq]
    exact .combine .first (.combine .second .first)
  · unfold six Quiet legal
    simp only [Prod.forall]; decide +kernel
  · simp only [Prod.forall]; decide +kernel

theorem agreementWithMotion {w : X → X} {p : S → X → X} {q : S → Bool}
    (readout : Measured w p q) (seed : Seed q) (code : Local p) :
    let other : Site (Fin 4) := (true,2)
    (q ab = true ↔ MustMove false 0 1 other) ∧
    (q ac = true ↔ MustMove false 0 2 other) ∧
    (q bc = true ↔ MustMove false 1 2 other) := by
  have h := transported readout seed code
  simp only [forcedMotion, h ab (by unfold six; decide), h ac (by unfold six; decide),
    h bc (by unfold six; decide)]
  decide

#print axioms quietSwap
#print axioms oppositeEnd
#print axioms oneSide
#print axioms differentPairs
#print axioms model
#print axioms agreementWithMotion

namespace Family
/- Index pairs AB, AC, AD, BC, BD, CD. A slot is a primitive or a pair.
   An inactive copy has the identity change of colours. -/
abbrev PairId := Fin 6
abbrev Slot := Fin 10
abbrev Colour := Fin 3
abbrev Block := Fin 6 × Colour
abbrev BitWord := PairId → Bool
def ends : PairId → Fin 6 × Fin 6
  | 0 => (0,1)
  | 1 => (0,2)
  | 2 => (0,3)
  | 3 => (1,2)
  | 4 => (1,3)
  | _ => (2,3)
def pairId (s : Slot) : PairId := ⟨s.val - 4,by omega⟩
def edge (r : Bool) (s : Slot) : Fin 6 × Fin 6 :=
  if h : s.val < 4 then (if r then 5 else 4, ⟨s.val,by omega⟩) else ends (pairId s)
def pairSlot (i : PairId) : Slot := ⟨i.val+4,by omega⟩
def single (i : Fin 6) : Slot := ⟨i.val,by omega⟩
def markSwap (r : Bool) (s : Slot) (x : Fin 6) :=
  flip (edge r s).1 (edge r s).2 x
def gauge (k : PairId) (b : Bool) (x : Block) : Block :=
  if b then
    if x.1 = (ends k).1 then (x.1,flip 0 1 x.2)
    else if x.1 = (ends k).2 then (x.1,flip 1 2 x.2)
    else x
  else x
def raw (r : Bool) (s : Slot) (x : Block) : Block := (markSwap r s x.1,x.2)
def block (k : PairId) (b r : Bool) (s : Slot) (x : Block) :=
  gauge k (b && r) (raw r s (gauge k (b && r) x))
def perm (h : BitWord) (r : Bool) (s : Slot) (x : PairId × Block) :=
  (x.1,block x.1 (h x.1) r s x.2)
def meet (u v : Fin 6 × Fin 6) : Bool :=
  decide (u.1=v.1 ∨ u.1=v.2 ∨ u.2=v.1 ∨ u.2=v.2)
def ordinary (s t : Slot) : Bool :=
  meet (edge false s) (edge true t) && !(decide (s=t ∧ 4 ≤ s.val))
def cross (h : BitWord) (s t : Slot) : Bool :=
  if s=t ∧ 4 ≤ s.val then h (pairId s) else ordinary s t

theorem gaugeInv (k : PairId) (b : Bool) (x : Block) :
    gauge k b (gauge k b x) = x := by
  have g : ∀ (a₀ : PairId) (b₀ : Bool) (y : Block), gauge a₀ b₀ (gauge a₀ b₀ y) = y := by
    simp only [Prod.forall]; decide +kernel
  exact g k b x

theorem involution (h : BitWord) (r : Bool) (s : Slot) (x : PairId × Block) :
    perm h r s (perm h r s x) = x := by
  have inv (y : Block) : raw r s (raw r s y) = y := by simp [raw,markSwap,twice]
  simp only [perm,block,gaugeInv,inv]

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 12000 in
theorem blockTest : ∀ (k : PairId) (b : Bool) (s t : Slot),
    (∀ x : Block, block k b false s (block k b true t x) =
      block k b true t (block k b false s x)) ↔
    ordinary s t = false ∧ (s = t → 4 ≤ s.val → pairId s = k → b = false) := by
  simp only [Prod.forall]
  decide +kernel

theorem realized (h : BitWord) (s t : Slot) :
    Quiet (perm h false s) (perm h true t) ↔ cross h s t = false := by
  have aux : Quiet (perm h false s) (perm h true t) ↔
      ∀ k, ordinary s t = false ∧ (s = t → 4 ≤ s.val → pairId s = k → h k = false) := by
    constructor
    · intro q k
      exact (blockTest k (h k) s t).mp (fun x => congrArg Prod.snd (q (k,x)))
    · rintro v ⟨k,x⟩
      exact Prod.ext rfl ((blockTest k (h k) s t).mpr (v k) x)
  rw [aux]
  by_cases e : s = t ∧ 4 ≤ s.val
  · rw [cross,ite_eq_left e]
    exact ⟨fun u => (u (pairId s)).2 e.1 e.2 rfl,
      fun a₀ k => ⟨by simp only [ordinary,decide_eq_true e,Bool.not_true,Bool.and_false],fun _ _ eq => eq ▸ a₀⟩⟩
  rw [cross,ite_eq_right e]
  exact ⟨fun u => (u 0).1,fun u _ => ⟨u,fun a₀ b₀ _ => False.elim (e ⟨a₀,b₀⟩)⟩⟩
def sameSide (s t : Slot) : Bool :=
  meet (edge false s) (edge false t) && decide (s ≠ t)

set_option maxHeartbeats 3000000 in
theorem internally (h : BitWord) (r : Bool) (s t : Slot) :
    Quiet (perm h r s) (perm h r t) ↔ sameSide s t = false := by
  have baseTest : ∀ (b : Bool) (u v : Slot),
      (∀ m, markSwap b u (markSwap b v m) = markSwap b v (markSwap b u m)) ↔
        sameSide u v = false := by decide +kernel
  rw [← baseTest r]
  constructor
  · intro hq m
    let x := (m,(0 : Colour))
    have e := congrArg Prod.snd (hq (0,gauge 0 (h 0 && r) x))
    simp only [perm,block,gaugeInv] at e
    have eq := congrArg (gauge 0 (h 0 && r)) e
    simp only [gaugeInv] at eq
    exact congrArg Prod.fst eq
  · rintro km ⟨k,x⟩
    have rwraw (y : Block) : raw r s (raw r t y) = raw r t (raw r s y) :=
      Prod.ext (km y.1) rfl
    simp only [perm,block,gaugeInv,rwraw]

def conjugate (u v : X → X) := u ∘ (v ∘ u)
def lo (i : PairId) := single (ends i).1
def hi (i : PairId) := single (ends i).2

theorem pairCode (h : BitWord) (r : Bool) (i : PairId) :
    Triple (perm h r (lo i)) (perm h r (hi i)) (perm h r (pairSlot i)) := by
  have rawCode : ∀ (b : Bool) (j : PairId) (m : Fin 6),
      markSwap b (pairSlot j) m = markSwap b (lo j) (markSwap b (hi j) (markSwap b (lo j) m)) ∧
      markSwap b (pairSlot j) m = markSwap b (hi j) (markSwap b (lo j) (markSwap b (hi j) m)) := by
    decide +kernel
  have eq (a₀ b₀ : Slot)
      (code : ∀ m, markSwap r (pairSlot i) m =
        markSwap r a₀ (markSwap r b₀ (markSwap r a₀ m))) :
      perm h r (pairSlot i) = conjugate (perm h r a₀) (perm h r b₀) := by
    have lift (y : Block) : raw r (pairSlot i) y =
        raw r a₀ (raw r b₀ (raw r a₀ y)) := Prod.ext (code y.1) rfl
    funext x
    simp only [conjugate,Function.comp_apply,perm,block,gaugeInv,lift]
  have left := eq (lo i) (hi i) (fun m => (rawCode r i m).1)
  have right := eq (hi i) (lo i) (fun m => (rawCode r i m).2)
  have back (u v : Slot) (p : perm h r (pairSlot i) = conjugate (perm h r u) (perm h r v)) :
      Built (perm h r u) (perm h r (pairSlot i)) (perm h r v) := by
    have rev : perm h r v = conjugate (perm h r u) (perm h r (pairSlot i)) := by
      funext x
      simp only [p,conjugate,Function.comp_apply,involution]
    rw [rev]
    exact .combine .first (.combine .second .first)
  refine ⟨?_,back _ _ left,back _ _ right⟩
  rw [left]
  exact .combine .first (.combine .second .first)

def Known := {st : Slot × Slot // ¬ (st.1=st.2 ∧ 4 ≤ st.1.val)}
def initial94 (h : BitWord) (p : Known) := cross h p.val.1 p.val.2
def answers (h : BitWord) := cross h

theorem same94 (h g : BitWord) : initial94 h = initial94 g := by
  funext p
  simp only [initial94,cross,ite_eq_right p.property]

theorem diagonal (h : BitWord) (i : PairId) :
    answers h (pairSlot i) (pairSlot i) = h i := by
  have large : 4 ≤ (pairSlot i).val := by simp [pairSlot]
  have eq : pairId (pairSlot i) = i := by apply Fin.ext; simp [pairSlot,pairId]
  simp [answers,cross,large,eq]

theorem crossLoss : ¬ Decodes initial94 answers := by
  rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
  intro f
  have e := f (fun _ => false) (fun _ => true) (same94 _ _)
  have eq := congrFun (congrFun e (pairSlot 0)) (pairSlot 0)
  rw [diagonal,diagonal] at eq
  contradiction

theorem crossPrice {Z : Type} (extra : BitWord → Z) :
    Decodes (fun h => (initial94 h,extra h)) answers ↔
      ∀ h g, extra h = extra g → h = g := by
  rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro f h g eq
    have e := f h g (Prod.ext (same94 h g) eq)
    funext i
    rw [← diagonal h i,← diagonal g i,e]
  · intro inj h g eq
    exact congrArg answers (inj h g (Prod.mk.inj eq).2)

theorem attain : Decodes (fun h => (initial94 h, fun i => cross h (pairSlot i) (pairSlot i))) answers := by
  apply (crossPrice _).mpr
  intro h g eq
  funext i
  exact (diagonal h i).symm.trans ((congrFun eq i).trans (diagonal g i))

#print axioms internally
#print axioms pairCode
#print axioms same94
#print axioms diagonal
#print axioms crossLoss
#print axioms crossPrice
#print axioms attain

/- Exhaustion of the family for arbitrary endomaps, without a gate on answers. -/
def Primitive (x : Slot) := x.val < 4
def PairsOf (U : Slot → X → X) :=
  ∀ i, Triple (U (lo i)) (U (hi i)) (U (pairSlot i))

theorem alternativesOf (s : Slot) : Primitive s ∨ ∃ i, s = pairSlot i := by
  by_cases h : s.val < 4
  · exact .inl h
  exact .inr ⟨pairId s,by apply Fin.ext; simp [pairId,pairSlot]; omega⟩

theorem boundaries (i : PairId) : Primitive (lo i) ∧ Primitive (hi i) ∧ lo i ≠ hi i := by
  have all : ∀ j, Primitive (lo j) ∧ Primitive (hi j) ∧ lo j ≠ hi j := by
    unfold Primitive; decide +kernel
  exact all i

theorem primalPair {L R' : Slot → X → X}
    (h : ∀ x y, Primitive x → Primitive y → (Quiet (L x) (R' y) ↔ x ≠ y))
    (l : PairsOf L) (i : PairId) (t : Slot) (ht : Primitive t) :
    Quiet (L (pairSlot i)) (R' t) ↔ lo i ≠ t ∧ hi i ≠ t := by
  obtain ⟨a₀,b₀,d⟩ := boundaries i
  have u := (quietSwap _ _).trans (h _ _ a₀ ht)
  have v := (quietSwap _ _).trans (h _ _ b₀ ht)
  rw [quietSwap,oppositeEnd (l i) _,u,v]
  by_cases e : lo i = t
  · exact Or.inr (v.mpr (fun f => d (e.trans f.symm)))
  exact Or.inl (u.mpr e)

set_option maxHeartbeats 3000000 in
theorem exhaustive {L R' : Slot → X → X} {M : Slot → Slot → Bool}
    (h : ∀ x y, Primitive x → Primitive y → (Quiet (L x) (R' y) ↔ x ≠ y))
    (l : PairsOf L) (r : PairsOf R')
    (compare : ∀ x y, Quiet (L x) (R' y) ↔ M x y = false) :
    M = cross (fun i => M (pairSlot i) (pairSlot i)) := by
  let w := fun i => M (pairSlot i) (pairSlot i)
  have p : ∀ s t, Primitive s → Primitive t →
      (s ≠ t ↔ ordinary s t = false) := by unfold Primitive; decide +kernel
  have m : ∀ i t, Primitive t → (lo i ≠ t ∧ hi i ≠ t ↔ ordinary (pairSlot i) t = false) ∧
      (lo i ≠ t ∧ hi i ≠ t ↔ ordinary t (pairSlot i) = false) := by
    unfold Primitive; decide +kernel
  have two : ∀ i j : PairId, i ≠ j →
      let a₀ := lo i ≠ lo j ∧ hi i ≠ lo j
      let b₀ := lo i ≠ hi j ∧ hi i ≠ hi j
      (a₀ ∨ b₀) ∧ (a₀ ∧ b₀ ↔ ordinary (pairSlot i) (pairSlot j) = false) := by
    decide +kernel
  have law (s t : Slot) (ne : ¬(s = t ∧ 4 ≤ s.val)) :
      Quiet (L s) (R' t) ↔ ordinary s t = false := by
    rcases alternativesOf s with hs|⟨i,rfl⟩ <;> rcases alternativesOf t with ht|⟨j,rfl⟩
    · exact (h s t hs ht).trans (p s t hs ht)
    · have rev : ∀ x y, Primitive x → Primitive y → (Quiet (R' x) (L y) ↔ x ≠ y) :=
        fun x y a₀ b₀ => (quietSwap _ _).trans ((h y x b₀ a₀).trans ne_comm)
      exact (quietSwap _ _).trans ((primalPair rev r j s hs).trans (m j s hs).2)
    · exact (primalPair h l i t ht).trans (m i t ht).1
    · have ij : i ≠ j := by
        intro eq; subst j; exact ne ⟨rfl,by simp [pairSlot]⟩
      have a₀ := primalPair h l i _ (boundaries j).1
      have b₀ := primalPair h l i _ (boundaries j).2.1
      have kth := two i j ij
      exact (oppositeEnd (r j) (kth.1.imp a₀.mpr b₀.mpr)).trans
        ((and_congr a₀ b₀).trans kth.2)
  funext s t
  change M s t = cross w s t
  by_cases e : s=t ∧ 4 ≤ s.val
  · have eq : pairSlot (pairId s) = s := by
      apply Fin.ext; simp [pairSlot,pairId]; omega
    rw [cross,ite_eq_left e]
    unfold w
    rw [eq,e.1]
  rw [cross,ite_eq_right e]
  have k := (compare s t).symm.trans (law s t e)
  have unique : ∀ a₀ b₀ : Bool, (a₀ = false ↔ b₀ = false) → a₀ = b₀ := by decide
  exact unique _ _ k

theorem matching (w : BitWord) : ∀ x y, Primitive x → Primitive y →
    (Quiet (perm w false x) (perm w true y) ↔ x ≠ y) := by
  have k : ∀ s t, Primitive s → Primitive t →
      (ordinary s t = false ↔ s ≠ t) := by unfold Primitive; decide +kernel
  intro x y a₀ b₀
  have ne : ¬(x=y ∧ 4 ≤ x.val) := fun e => (Nat.not_le.mpr a₀) e.2
  rw [realized,cross,ite_eq_right ne,k x y a₀ b₀]

#print axioms alternativesOf
#print axioms boundaries
#print axioms primalPair
#print axioms exhaustive
#print axioms matching

theorem classification (M : Slot → Slot → Bool) :
    (∃ (Y : Type) (L R' : Slot → Y → Y),
      (∀ x y, Primitive x → Primitive y → (Quiet (L x) (R' y) ↔ x ≠ y)) ∧
      PairsOf L ∧ PairsOf R' ∧ (∀ x y, Quiet (L x) (R' y) ↔ M x y = false)) ↔
    ∃ w, M = cross w := by
  constructor
  · rintro ⟨Y,L,R',h,l,r,k⟩
    exact ⟨_,exhaustive h l r k⟩
  · rintro ⟨w,rfl⟩
    exact ⟨_,_,_,matching w,pairCode w false,pairCode w true,realized w⟩

/- All the original observations identify the same pair from opposite sides.
   Adding that pair on one side tests the lost distinction. -/
abbrev Item := Bool × Slot
def profile (w : BitWord) (x y : Item) : Bool :=
  if x.1 = y.1 then sameSide x.2 y.2
  else if x.1 then cross w y.2 x.2 else cross w x.2 y.2
def firstEight (w : BitWord) (x : Item) (b : Bool) (i : Fin 4) :=
  profile w x (b,⟨i.val,by omega⟩)
def origin (b : Bool) (s : Slot) := (s,b && decide (s.val < 4))

set_option maxHeartbeats 3000000 in
theorem initialClasses (w : BitWord) (x y : Item) :
    firstEight w x = firstEight w y ↔ origin x.1 x.2 = origin y.1 y.2 := by
  have baseRead : ∀ (v : Item) (r : Bool) (i : Fin 4),
      firstEight w v r i = firstEight (fun _ => false) v r i := by
    rintro ⟨d,s⟩ r i
    let t : Slot := ⟨i.val,by omega⟩
    have hs : ¬(s = t ∧ 4 ≤ s.val) := by
      rintro ⟨rfl,g⟩; exact (Nat.not_le.mpr i.isLt) g
    have ht : ¬(t = s ∧ 4 ≤ t.val) := fun g => (Nat.not_le.mpr i.isLt) g.2
    change profile w (d,s) (r,t) = profile _ (d,s) (r,t)
    simp only [profile,cross,ite_eq_right hs,ite_eq_right ht]
  have tableTest : ∀ a₀ b₀ : Item, (∀ r i, firstEight (fun _ => false) a₀ r i =
      firstEight (fun _ => false) b₀ r i) ↔ origin a₀.1 a₀.2 = origin b₀.1 b₀.2 := by
    simp only [Prod.forall]; decide +kernel
  simp only [funext_iff,baseRead,tableTest]

theorem paired (w : BitWord) (i : PairId) :
    profile w (false,pairSlot i) = profile w (true,pairSlot i) ↔ w i = false := by
  have old : ∀ (j : PairId) (s : Slot),
      sameSide (pairSlot j) s = ordinary (pairSlot j) s ∧
      sameSide (pairSlot j) s = ordinary s (pairSlot j) := by decide +kernel
  have diag : ∀ i, sameSide (pairSlot i) (pairSlot i) = false := by decide +kernel
  constructor
  · intro e
    have a₀ := congrFun e (true,pairSlot i)
    change answers w (pairSlot i) (pairSlot i) = sameSide (pairSlot i) (pairSlot i) at a₀
    rwa [diagonal,diag] at a₀
  · intro silent
    funext y
    obtain ⟨b₀,s⟩ := y
    by_cases e : s = pairSlot i
    · subst s
      have d : cross w (pairSlot i) (pairSlot i) = false := (diagonal w i).trans silent
      cases b₀ <;> simp [profile,d,diag]
    · have h₁ : ¬(pairSlot i = s ∧ 4 ≤ (pairSlot i).val) := fun v => e v.1.symm
      have h₂ : ¬(s = pairSlot i ∧ 4 ≤ s.val) := fun v => e v.1
      cases b₀ <;> simp [profile,cross,h₁,h₂,(old i s).1.symm,(old i s).2.symm]

theorem reusePrice (w : BitWord) {Z : Type} (extra : Item → Z) :
    Decodes (fun x => (firstEight w x,extra x)) (profile w) ↔
      ∀ i, w i = true → extra (false,pairSlot i) ≠ extra (true,pairSlot i) := by
  rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro f i hit e
    have initEq : firstEight w (false,pairSlot i) = firstEight w (true,pairSlot i) := by
      have h₀ : ¬(pairSlot i).val < 4 := by simp [pairSlot]
      rw [initialClasses]; simp [origin,h₀]
    have zero := (paired w i).mp (f _ _ (Prod.ext initEq e))
    rw [hit] at zero; contradiction
  · rintro sep ⟨b₀,s⟩ ⟨c₀,t⟩ e
    obtain ⟨a₀,z⟩ := Prod.mk.inj e
    rw [initialClasses] at a₀
    obtain ⟨rfl,k⟩ := Prod.mk.inj a₀
    rcases alternativesOf s with p|⟨i,rfl⟩
    · unfold Primitive at p
      simp only [decide_eq_true p,Bool.and_true] at k
      rw [k]
    cases b₀ <;> cases c₀
    · rfl
    · apply (paired w i).mpr
      cases bitVal : w i
      · rfl
      · exact (sep i bitVal z).elim
    · apply Eq.symm; apply (paired w i).mpr
      cases bitVal : w i
      · rfl
      · exact (sep i bitVal z.symm).elim
    · rfl

theorem sideAttains (w : BitWord) :
    Decodes (fun x : Item => (firstEight w x,x.1)) (profile w) := by
  apply (reusePrice w Prod.fst).mpr
  intro i _
  exact Bool.false_ne_true

#print axioms classification
#print axioms initialClasses
#print axioms paired
#print axioms reusePrice
#print axioms sideAttains

#print axioms gaugeInv
#print axioms involution
#print axioms blockTest
#print axioms realized
end Family

/- Static representation costs no extra law. Internal generation does. -/
namespace Representation
variable (D₀ : I → I → Bool)
def shape (i j v : I) : Fin 3 → Fin 3 :=
  if D₀ i j then
    if v = i then flip 0 1 else if v = j then flip 1 2 else id
  else id
def action (v : I) (x : I × I × Fin 3) :=
  (x.1,x.2.1,shape D₀ x.1 x.2.1 v x.2.2)
theorem reversed (v : I) (x : I × I × Fin 3) :
    action D₀ v (action D₀ v x) = x := by
  have k (i j : I) (c₀ : Fin 3) : shape D₀ i j v (shape D₀ i j v c₀) = c₀ := by
    unfold shape
    split
    · split
      · exact twice _ _ _
      · split
        · exact twice _ _ _
        · rfl
    · rfl
  simp only [action,k]

theorem represents (sym : ∀ u v, D₀ u v = D₀ v u) (alt : ∀ u, D₀ u u = false) (u v : I) :
    Quiet (action D₀ u) (action D₀ v) ↔ D₀ u v = false := by
  constructor
  · intro q
    by_cases e : u = v
    · exact e ▸ alt u
    cases d : D₀ u v
    · rfl
    · have eq := congrArg (fun x : I × I × Fin 3 => x.2.2) (q (u,v,0))
      simp [action,shape,d,Ne.symm e,flip] at eq
  · rintro h ⟨i,j,c₀⟩
    by_cases uv : u = v
    · subst v; rfl
    have a₀ (t : I) (ni : t ≠ i) (nj : t ≠ j) : shape D₀ i j t = id := by
      simp [shape,ni,nj]
    by_cases d : D₀ i j = true
    · have member : shape D₀ i j u = id ∨ shape D₀ i j v = id := by
        by_cases ui : u = i
        · subst i
          right
          apply a₀ v (Ne.symm uv)
          intro e; subst j; rw [h] at d; contradiction
        by_cases uj : u = j
        · subst j
          right
          apply a₀ v _ (Ne.symm uv)
          intro e; subst i; rw [sym,h] at d; contradiction
        exact .inl (a₀ _ ui uj)
      rcases member with y|y <;> simp [action,y]
    · simp [action,shape,d]
#print axioms reversed
#print axioms represents
end Representation

/- Saying that order is detectable on some preparation gives no monotone clock. -/
def orderView (f g : X → X) (x : X) (b : Bool) :=
  if b then f (g x) else g (f x)
theorem order (f g : X → X) :
    (∃ x, Decodes (orderView f g x) id) ↔ ¬Quiet f g := by
  constructor
  · rintro ⟨x,h⟩ k
    have contra := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h true false (k x)
    contradiction
  · intro h
    have sep : ∃ x, f (g x) ≠ g (f x) := by
      apply Classical.byContradiction
      intro all
      exact h (fun x => Classical.byContradiction (fun bad => all ⟨x,bad⟩))
    obtain ⟨x,ne⟩ := sep
    refine ⟨x,?_⟩
    rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
    intro i j e
    cases i <;> cases j
    · rfl
    · exact (ne e.symm).elim
    · exact (ne e).elim
    · rfl

theorem undo {f g : X → X} (u : ∀ x, f (f x) = x) (v : ∀ x, g (g x) = x) (x : X) :
    (∀ b, orderView f g (orderView f g x b) (!b) = x) ∧
    ¬ ∃ rank : X → Nat, ∀ z b, rank z < rank (orderView f g z b) := by
  have rev : ∀ b, orderView f g (orderView f g x b) (!b) = x := by
    intro b; cases b <;> simp [orderView,u,v]
  refine ⟨rev,?_⟩
  rintro ⟨rank,k⟩
  have e := Nat.lt_trans (k x false) (k _ (!false))
  rw [rev] at e
  exact Nat.lt_irrefl _ e
#print axioms order
#print axioms undo

namespace Spare
/- Count extra operation types in a common library. The code can depend on
   the specified pair of operands. No change of control is free. -/
inductive Word (u v : X → X) (lib : (X → X) → Prop) : (X → X) → Prop where
  | empty : Word u v lib id
  | first : Word u v lib u
  | second : Word u v lib v
  | extra {g : X → X} : lib g → Word u v lib g
  | combine {p r : X → X} : Word u v lib p → Word u v lib r → Word u v lib (p ∘ r)

theorem obstruction {u v d w : X → X} {lib : (X → X) → Prop}
    (a₀ : Quiet w u) (b₀ : Quiet w v) (d₀ : ¬ Quiet w d)
    (word : Word u v lib d) : ∃ g, lib g ∧ ¬ Quiet w g := by
  apply Classical.byContradiction
  intro reject
  apply d₀
  clear d₀
  induction word with
  | empty => exact fun _ => rfl
  | first => exact a₀
  | second => exact b₀
  | extra k => exact Classical.byContradiction (fun ne => reject ⟨_,k,ne⟩)
  | combine _ _ hp hr =>
    intro x
    simp only [Function.comp_apply,hp _,hr _]

theorem necessary {w : X → X} {p : S → X → X} {lib : (X → X) → Prop}
    (readout : Measured w p mirror)
    (word : Word (p a) (p b) lib (p ab)) : ∃ g, lib g ∧ ¬ Quiet w g :=
  obstruction ((readout a (by unfold six; decide)).mp rfl)
    ((readout b (by unfold six; decide)).mp rfl)
    (fun q => Bool.false_ne_true ((readout ab (by unfold six; decide)).mpr q).symm) word

abbrev Cell := Fin 3 × Fin 3
def localSwap (s : S) : Fin 3 → Fin 3 :=
  if row s = row a then flip 0 1 else if row s = row b then flip 0 2 else flip 1 2
def extraGate (x : Cell) : Cell := (x.1,flip 0 1 x.2)
def tester (x : Cell) : Cell := (x.1,flip 1 2 x.2)
def operate (s : S) (x : Cell) : Cell :=
  (localSwap s x.1,if mirror s then flip 0 1 x.2 else x.2)

set_option maxHeartbeats 4000000 in
theorem one :
    Measured tester operate mirror ∧ ¬ Quiet tester extraGate ∧
    (∀ x y, six x → six y → (¬ Quiet (operate x) (operate y) ↔ legal x y)) ∧
    (∀ s x, operate s (operate s x) = x) ∧
    (∀ x, extraGate (extraGate x) = x ∧ tester (tester x) = x) ∧
    ∀ s t, legal s t → Word (operate s) (operate t) (fun g => g = extraGate)
        (operate (add s t)) := by
  have rule : ∀ s t, legal s t → ∀ x, operate (add s t) x =
      operate s (operate t (operate s ((if mirror s then id else extraGate) x))) := by
    unfold legal
    simp only [Prod.forall]; decide +kernel
  refine ⟨?_,?_,?_,?_,?_,?_⟩
  · unfold Measured six Quiet
    simp only [Prod.forall]; decide +kernel
  · unfold Quiet
    simp only [Prod.forall]; decide +kernel
  · unfold Quiet six legal
    simp only [Prod.forall]; decide +kernel
  · simp only [Prod.forall]; decide +kernel
  · simp only [Prod.forall]; decide +kernel
  · intro s t leg
    have e : operate (add s t) = operate s ∘ (operate t ∘
        (operate s ∘ (if mirror s then id else extraGate))) := funext (rule s t leg)
    rw [e]
    refine .combine .first (.combine .second (.combine .first ?_))
    split
    · exact .empty
    · exact .extra rfl

#print axioms obstruction
#print axioms necessary
#print axioms one
end Spare

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.Readings.WitnessExchange.forced
#print axioms twice
#print axioms preserves
#print axioms fixed
#print axioms exchange
#print axioms forcedMotion
#print axioms triangle
#print axioms inheritQuiet
#print axioms firstBridge
#print axioms transported
#print axioms collision
#print axioms sharp
#print axioms minimum
#print axioms rival
end Transport
