import ObeliskV6.Bridges.PairingLoopSemantics
import Obelisk.Readings.Seed
import Obelisk.Recovery
import ObeliskV6.Analysis.Information.TwoPortVisibility
import Obelisk.Readings.PortAxiom
import Mathlib.Data.Rat.Lemmas
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import ObeliskV6.Analysis.Port.Derive


#print axioms Obelisk.recovery_iff_constant_on_fibres

/- Sensor -/
section
open ConfinementClock ConfinementClock.ClockDevice
namespace SwitchRecord
abbrev State := Bool × Bool
def update (s : State) (change : Bool) : State :=
  (s.2, if change then false else s.1)
def read (s : State) : Bool := s.1 || s.2
def run (s : State) (l : List Bool) := l.foldl update s
def changes (b : Bool) : List Bool → List Bool
| [] => []
| c::l => (c != b) :: changes c l
def signals : List Bool → List Bool
| [] => []
| b::l => changes b l
def init : State := (true,true)
lemma suffix (i : V) (b : Bool) (l : List Bool) (s : State) :
    read (run s (changes b l)) = true ↔
    (s.1 = true ∧ walk i (step i b) l) ∨
    (s.2 = true ∧ walk (step i b) (step i b) l) := by
  induction l generalizing i b s with
  | nil =>
    have a : ∀ i b, arc i (step i b) := by decide +kernel
    simp [changes,run,read,walk,a,show ∀ i, arc i i from fun _ => Or.inl rfl]
  | cons c l ih =>
    rw [changes]
    change read (run (update s (c != b)) (changes c l)) = _ ↔ _
    rw [ih (step i b),walk,walk]
    have a : ∀ i b, arc i (step i b) := by decide +kernel
    have g : ∀ i, arc i i := fun _ => Or.inl rfl
    by_cases e : c = b
    · subst c
      simp [back,a,g,update,or_comm]
    · have v : ¬ arc i (step (step i b) c) :=
        (by decide +kernel : ∀ i b c, c ≠ b → ¬ arc i (step (step i b) c)) i b c e
      have z : ¬walk i (step (step i b) c) l := by
        cases l with
        | nil => exact v
        | cons => exact fun h => v h.1
      simp [update,e,z,g]
theorem visibility (w : List Bool) : read (run init (signals w)) = true ↔ covered w := by
  cases w with
  | nil => exact iff_of_true rfl ⟨0,Or.inl rfl⟩
  | cons b l =>
    rw [signals,suffix 0]
    constructor
    · rintro (⟨_,h⟩|⟨_,h⟩)
      · exact ⟨0,Or.inl rfl,h⟩
      · exact ⟨step 0 b,(by decide +kernel : ∀ b, arc (step 0 b) 0) b,h⟩
    · rintro ⟨c,a,h⟩
      have t : arc c (step 0 b) := by
        cases l with
        | nil => exact h
        | cons => exact h.1
      have e : c = 0 ∨ c = step 0 b :=
        (by decide +kernel : ∀ c b, arc c 0 → arc c (step 0 b) → c = 0 ∨ c = step 0 b) c b a t
      rcases e with rfl|rfl
      · exact Or.inl ⟨rfl,h⟩
      · exact Or.inr ⟨rfl,h⟩

def sample (s : State) : List Bool :=
  match s with
  | (true,true) => []
  | (true,false) => [true]
  | (false,true) => [true,false]
  | (false,false) => [true,true]
lemma reaches : ∀ s, run init (sample s) = s := by decide +kernel
def tests (s : State) := (read s,read (update s true),read (update (update s false) true))
lemma separates : ∀ x y : State, tests x = tests y → x = y := by decide +kernel
theorem repair {R : Type} (tag : State → R) :
    (∃ decode : {y // ∃ x, tag x = y} → Bool × Bool × Bool,
      ∀ x, decode ⟨tag x,x,rfl⟩ = tests x) ↔ Function.Injective tag := by
  rw [Obelisk.recovery_iff_constant_on_fibres tag tests]
  exact ⟨fun h x y e => separates x y (h x y e), fun h x y e => congrArg tests (h e)⟩
theorem minimum {R : Type} [Fintype R] (r : R) (next : R → Bool → R) (showBit : R → Bool)
    (correct : ∀ l : List Bool, showBit (l.foldl next r) = read (run init l)) :
    4 ≤ Fintype.card R := by
  let tag := fun s => (sample s).foldl next r
  have h : Function.Injective tag := by
    apply (repair tag).mp
    refine ⟨fun z => (showBit z.val, showBit (next z.val true),
      showBit (next (next z.val false) true)),?_⟩
    intro s
    have z := correct (sample s)
    have u := correct (sample s ++ [true])
    have v := correct (sample s ++ [false,true])
    rw [reaches] at z
    simp only [List.foldl_append,List.foldl_cons,List.foldl_nil,run] at u v
    have t : (sample s).foldl update init = s := reaches s
    rw [t] at u v
    exact Prod.ext z (Prod.ext u v)
  simpa [State] using Fintype.card_le_of_injective tag h
#print axioms suffix
#print axioms visibility
#print axioms reaches
#print axioms separates
#print axioms repair
#print axioms minimum
end SwitchRecord
end

/- Fabric -/
section
open Module LinearMap Submodule ConfinementClock ConfinementClock.ClockDevice
open scoped InnerProductSpace
noncomputable section
namespace Fabric
variable {n : ℕ}
abbrev Word (n : ℕ) := Fin n → Bool
abbrev Bank (n : ℕ) := Word n × Fin (n+2)
abbrev Slot (n : ℕ) := V × Bank n
abbrev H (n : ℕ) := EuclideanSpace ℂ (Slot n)
def color (p : Slot n) : Bool :=
  if h : p.2.2.val < n then p.2.1 ⟨_,h⟩ else decide (n < p.2.2.val)
def tick (p : Slot n) : Slot n :=
  (step p.1 (color p),p.2.1,p.2.2+1)
lemma tickInj : Function.Injective (@tick n) := by
  rintro ⟨i,w,t⟩ ⟨j,u,s⟩ e
  simp only [tick,Prod.mk.injEq,add_left_inj] at e
  obtain ⟨a,rfl,rfl⟩ := e
  have b := congrArg (fun v => step v (color (i,w,t))) a
  change step (step i (color (i,w,t))) (color (i,w,t)) =
    step (step j (color (i,w,t))) (color (i,w,t)) at b
  rw [back,back] at b
  rw [b]
def perm (n : ℕ) : Equiv.Perm (Slot n) :=
  Equiv.ofBijective tick (Finite.injective_iff_bijective.mp tickInj)
lemma phase (p : Slot n) (j : ℕ) : (tick^[j] p).2.2 = p.2.2 + (Fin.ofNat (n+2) j) := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [Function.iterate_succ_apply',tick]
    simp only [ih,add_assoc]
    congr 1;apply Fin.ext;simp [Fin.val_add,Fin.ofNat,Nat.mod_add_mod]
lemma address (p : Slot n) (j : ℕ) : (tick^[j] p).2.1 = p.2.1 := by
  induction j with
  | zero => rfl
  | succ j ih => rw [Function.iterate_succ_apply',tick];exact ih
def pin (i : V) : Op (H n) where
  toFun x := WithLp.toLp 2 fun p => if p.1 = i then x p else 0
  map_add' x y := by
    ext p
    change (if p.1 = i then x p + y p else 0) =
      (if p.1 = i then x p else 0) + (if p.1 = i then y p else 0)
    split <;> simp
  map_smul' a x := by
    ext p
    change (if p.1 = i then a * x p else 0) = a * (if p.1 = i then x p else 0)
    split <;> simp
lemma pinAt (i : V) (x : H n) (p) : pin i x p = if p.1 = i then x p else 0 := rfl

def roll : Op (H n) where
  toFun x := WithLp.toLp 2 fun p => x ((perm n).symm p)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

def part (b : Bool) : Op (H n) where
  toFun x := WithLp.toLp 2 fun p => if color ((perm n).symm p) = b then x ((perm n).symm p) else 0
  map_add' x y := by
    ext p
    let j := (perm n).symm p
    change (if color j = b then x j + y j else 0) =
      (if color j = b then x j else 0) + (if color j = b then y j else 0)
    split <;> simp
  map_smul' a x := by
    ext p
    let j := (perm n).symm p
    change (if color j = b then a * x j else 0) = a * (if color j = b then x j else 0)
    split <;> simp
lemma rollAt (x : H n) (p) : roll x (tick p) = x p := by
  change x ((perm n).symm (perm n p)) = _
  rw [Equiv.symm_apply_apply]
lemma partAt (b : Bool) (x : H n) (p) :
    part b x (tick p) = if color p = b then x p else 0 := by
  change (if color ((perm n).symm (perm n p)) = b then x ((perm n).symm (perm n p)) else 0) = _
  rw [Equiv.symm_apply_apply]
lemma rank (i : V) : finrank ℂ (range (@pin n i)) = Fintype.card (Bank n) := by
  let r : range (@pin n i) →ₗ[ℂ] (Bank n → ℂ) :=
    { toFun := fun x k => x.val (i,k)
      map_add' := by intros;rfl
      map_smul' := by intros;rfl }
  have t : Function.Injective r := by
    rintro ⟨_,x,rfl⟩ ⟨_,y,rfl⟩ e
    apply Subtype.ext
    ext ⟨j,k⟩
    by_cases h : j = i
    · subst j;exact congrFun e k
    · simp [pinAt,h]
  have u : Function.Surjective r := by
    intro x
    let a : H n := WithLp.toLp 2 fun p => x p.2
    refine ⟨⟨pin i a,a,rfl⟩,?_⟩
    funext k
    change pin i a (i,k) = x k
    rw [pinAt,ite_eq_left rfl]
  simpa using (LinearEquiv.ofBijective r ⟨t,u⟩).finrank_eq
lemma leavesEdge (i : V) (b : Bool) (S : Space (H n)) (loc : S ≤ room pin (edge i b))
    (inv : Keeps roll S) : S = ⊥ := by
  apply eq_bot_iff.mpr
  intro x hx
  change x = 0
  ext p
  by_contra ne
  have onEdge (m : ℕ) : edge i b (tick^[m] p).1 := by
    have keep : ∃ y ∈ S, y (tick^[m] p) = x p := by
      induction m with
      | zero => exact ⟨x,hx,rfl⟩
      | succ m ih =>
        obtain ⟨y,hy,e⟩ := ih
        refine ⟨roll y,inv _ hy,?_⟩
        rw [Function.iterate_succ_apply',rollAt,e]
    obtain ⟨y,hy,e⟩ := keep
    by_contra miss
    apply ne
    have z := congrArg (fun a : H n => a (tick^[m] p)) (room_iff.mp (loc hy) _ miss)
    simpa [pinAt,e] using z
  let m := ((⟨n,by omega⟩ : Fin (n+2)) - p.2.2).val
  let q := tick^[m] p
  have t : q.2.2 = ⟨n,by omega⟩ := by
    unfold q m
    have reduce (x : Fin (n+2)) : Fin.ofNat (n+2) x.val = x := by apply Fin.ext;simp [Fin.ofNat];omega
    rw [phase,reduce,add_sub_cancel]
  have a : color q = false := by simp [color,t]
  have u : (tick q).2.2.val = n+1 := by
    change (q.2.2+1).val = _
    rw [t,Fin.val_add_one];simp [Fin.ext_iff]
  have c : color (tick q) = true := by simp [color,u]
  have r : edge i b (step (step q.1 false) true) := by
    have g := onEdge (m+1+1)
    rw [Function.iterate_succ_apply',Function.iterate_succ_apply'] at g
    change edge i b (step (step q.1 (color q)) (color (tick q))) at g
    rwa [a,c] at g
  exact (by decide +kernel : ∀ i b j, edge i b j → ¬edge i b (step (step j false) true)) i b _ (onEdge m) r
def model (n : ℕ) : ClockDevice (H n) (Fintype.card (Bank n)) where
  pos := Fintype.card_pos
  P := pin
  T := part
  U := roll
  uni := by
    apply LinearMap.ext
    intro x
    apply ext_inner_left ℂ
    intro y
    change ⟪y,star roll (roll x)⟫_ℂ = ⟪y,x⟫_ℂ
    rw [star_eq_adjoint,adjoint_inner_right,PiLp.inner_apply,PiLp.inner_apply]
    exact Equiv.sum_comp (perm n).symm (fun i => ⟪y i,x i⟫_ℂ)
  split := by
    intro b x
    ext j
    obtain ⟨p,rfl⟩ := (Finite.injective_iff_surjective.mp (@tickInj n)) j
    simp only [PiLp.add_apply,partAt,rollAt]
    cases b <;> cases color p <;> simp
  sum := by
    intro x
    ext j
    rw [show (∑ i, pin i x) j = ∑ i, pin i x j from map_sum
      (EuclideanSpace.proj j : H n →L[ℂ] ℂ) (fun i => pin i x) Finset.univ]
    simp [pinAt]
  orth := by
    intro i j x
    ext k
    by_cases e : i = j
    · subst j; by_cases h : k.1 = i <;> simp [h,pinAt]
    · by_cases h : k.1 = i <;> simp [pinAt,h,e]
  herm := by
    intro i
    apply (LinearMap.isSymmetric_iff_isSelfAdjoint _).mp
    intro x y
    simp [PiLp.inner_apply,pinAt,apply_ite (starRingEnd ℂ),ite_mul,mul_ite]
  route := by
    intro i b x
    ext j
    obtain ⟨p,rfl⟩ := (Finite.injective_iff_surjective.mp (@tickInj n)) j
    rw [partAt,pinAt,pinAt,partAt]
    by_cases e : color p = b
    · have r : (tick p).1 = step i b ↔ p.1 = i := by
        change step p.1 (color p) = step i b ↔ _
        rw [e]
        exact (Function.LeftInverse.injective (g := fun i => step i b)
          (f := fun i => step i b) (fun i => back i b)).eq_iff
      simp only [ite_eq_left e,r]
    · simp only [ite_eq_right e,ite_self]
  size := rank
  fair := leavesEdge
def ket (p : Slot n) : H n := EuclideanSpace.single p 1
lemma ket_ne (p : Slot n) : ket p ≠ 0 := by
  intro h
  have e := congrArg (fun x : H n => x p) h
  simp [ket] at e
lemma advance (p : Slot n) (b : Bool) : (model n).T b (ket p) =
    if color p = b then ket (tick p) else 0 := by
  ext j
  obtain ⟨q,rfl⟩ := (Finite.injective_iff_surjective.mp (@tickInj n)) j
  change part b (ket p) (tick q) = _
  rw [partAt]
  by_cases e : q = p
  · subst q;split <;> simp [ket]
  · have z : tick q ≠ tick p := fun h => e (tickInj h)
    by_cases u : color p = b <;> simp [u,ket,e,z]

def start (w : Word n) : Slot n := (0,w,0)
def finish (w : Word n) : Slot n := tick^[n] (start w)
def trace (p : Slot n) (m : ℕ) : Word m := fun i => color (tick^[i.val] p)
lemma scripted (w : Word n) : trace (start w) n = w := by
  funext i
  have h : (tick^[i.val] (start w)).2.2.val = i.val := by
    rw [phase];simp [start,Fin.ofNat,Nat.mod_eq_of_lt (show i.val < n+2 by omega)]
  simp only [trace,color,h,address];simp [start]
lemma follows (m : ℕ) (p : Slot n) (v : Word m) :
    (model n).K (List.ofFn v) (ket p) =
      if trace p m = v then ket (tick^[m] p) else 0 := by
  induction m generalizing p with
  | zero =>
    rw [ite_eq_left (Subsingleton.elim _ _), List.ofFn_zero]
    rfl
  | succ m ih =>
    have eq : trace p (m+1) = v ↔ color p = v 0 ∧ trace (tick p) m = fun i => v i.succ := by
      constructor
      · intro e
        refine ⟨congrFun e 0,?_⟩
        funext i
        simpa [trace,Function.iterate_succ_apply] using congrFun e i.succ
      · rintro ⟨h,k⟩
        funext i
        refine Fin.cases h (fun j => ?_) i
        simpa [trace,Function.iterate_succ_apply] using congrFun k j
    rw [List.ofFn_succ,cons,advance,Function.iterate_succ_apply];simp only [eq]
    split
    · rename_i h;rw [ih];simp [h]
    · rename_i h;simp [h]
lemma delta (w v : Word n) :
    ⟪ket (finish w),(model n).K (List.ofFn v) (ket (start w))⟫_ℂ =
    if w = v then 1 else 0 := by
  rw [follows,scripted]
  split
  · simp [finish,ket,inner_self_eq_norm_sq_to_K]
  · simp
#print axioms tickInj
#print axioms phase
#print axioms address
#print axioms pinAt
#print axioms rollAt
#print axioms partAt
#print axioms rank
#print axioms leavesEdge
#print axioms ket_ne
#print axioms advance
#print axioms scripted
#print axioms follows
#print axioms delta
end Fabric
end
end

/- Memory -/
section
open Module LinearMap ConfinementClock ConfinementClock.ClockDevice Fabric SwitchRecord
open scoped InnerProductSpace
noncomputable section
namespace Monitor
variable {X : Type} [NormedAddCommGroup X] [InnerProductSpace ℂ X] [FiniteDimensional ℂ X]
variable {d n : ℕ} (M : ClockDevice X d)
lemma ports (b : Bool) (x y : X) : ⟪M.T b x,M.T (!b) y⟫_ℂ = 0 := by
  rw [← M.sum x,← M.sum y,map_sum,map_sum,sum_inner]
  apply Finset.sum_eq_zero
  intro i _
  rw [inner_sum]
  apply Finset.sum_eq_zero
  intro j _
  have l : M.P i (M.P i x) = M.P i x := by simp [M.orth]
  have r : M.P j (M.P j y) = M.P j y := by simp [M.orth]
  by_cases u : i = j
  · exact M.orthLoc (M.loc l b) (M.loc r (!b))
      ((by decide +kernel : ∀ i j b, i = j → step i b ≠ step j (!b)) i j b u)
  obtain ⟨a,ha,ea,za⟩ := M.liftMove l b
  obtain ⟨c,hc,ec,zc⟩ := M.liftMove r (!b)
  have q := (M.iso a c).trans (M.orthLoc ha hc u)
  rwa [M.split b a,M.split (!b) c,za,zc,add_zero,add_zero,ea,ec] at q
lemma singleStep (x y : X) :
    ⟪M.T true x,M.T true y⟫_ℂ + ⟪M.T false x,M.T false y⟫_ℂ = ⟪x,y⟫_ℂ := by
  have q := M.iso x y
  rw [M.split true x,M.split true y,inner_add_left,inner_add_right,inner_add_right,
    ports M true x y,add_zero] at q
  have h : ⟪M.T false x,M.T true y⟫_ℂ = 0 := ports M false x y
  simpa only [Bool.not_true,h,zero_add] using q
def path (v : Word n) := M.K (List.ofFn v)
def escape (v : Word n) := !(read (run init (signals (List.ofFn v))))
lemma reads (v : Word n) : escape v = true ↔ ¬covered (List.ofFn v) := by
  simp [escape,← visibility]
lemma generated (v : Word n) (b : Bool) (x : X) :
    M.K (List.ofFn v ++ [b]) x = M.T b (path M v x) := M.appendMove _ _ _
lemma isometry (n : ℕ) (x y : X) :
    ∑ w : Word n, ⟪path M w x,path M w y⟫_ℂ = ⟪x,y⟫_ℂ := by
  induction n generalizing x y with
  | zero => simp [Word,path,K]
  | succ n ih =>
    rw [← Equiv.sum_comp (Fin.consEquiv (fun _ : Fin (n+1) => Bool)),Fintype.sum_prod_type]
    have h (b : Bool) (v : Word n) :
        List.ofFn ((Fin.consEquiv (fun _ : Fin (n+1) => Bool)) (b,v)) = b :: List.ofFn v := by
      rw [List.ofFn_succ];simp [Fin.consEquiv]
    simp only [path,h,cons]
    unfold path at ih
    simp only [ih,Fintype.sum_bool]
    exact singleStep M x y
variable {J : Type} [Fintype J]
def gram (B : J → Op X) (x p y q : X) : ℂ :=
  ∑ j, ⟪⟪p,B j x⟫_ℂ,⟪q,B j y⟫_ℂ⟫_ℂ
def select (B : J → Op X) (tag : J → Bool) (accept : Bool → Bool) (j : J) : Op X :=
  if accept (tag j) then B j else 0
structure Exact (n : ℕ) (B : J → Op X) (tag : J → Bool) : Prop where
  pure : ∀ x y, ∑ j, ⟪B j x,B j y⟫_ℂ = ⟪x,y⟫_ℂ
  future : ∀ (accept : Bool → Bool) (x p y q : X),
    gram (select B tag accept) x p y q =
      gram (select (path M : Word n → Op X) escape accept) x p y q
theorem attain (n : ℕ) : Exact M n (path M : Word n → Op X) escape :=
  ⟨isometry M n,fun _ _ _ _ _ => rfl⟩
theorem nativeEffect (n : ℕ) :
    ∑ v : Word n, star (select (path M) escape (_root_.id) v) * select (path M) escape (_root_.id) v =
      M.effect n covered := by
  classical
  unfold effect ClockDevice.tests
  rw [Finset.sum_filter]
  apply Finset.sum_congr rfl
  intro w _
  by_cases h : escape w = true
  · simp [select,h,path,(reads w).mp h]
  · have c : covered (List.ofFn w) := by by_contra e;exact h ((reads w).mpr e)
    simp [select,h,c]
theorem ignore {B : J → Op X} {tag : J → Bool} (h : Exact M n B tag) (x p y q : X) :
    gram B x p y q = gram (path M : Word n → Op X) x p y q := by
  simpa [gram,select] using h.future (fun _ => true) x p y q
theorem continuation {B : J → Op X} {tag : J → Bool} (h : Exact M n B tag)
    (f : Bool → Bool) (A : Op X) (x p y q : X) :
    gram (fun j => A * select B tag f j) x p y q =
      gram (fun w : Word n => A * select (path M) escape f w) x p y q := by
  simpa only [gram,mul_apply_eq_comp,adjoint_inner_left] using
    h.future f x (A.adjoint p) y (A.adjoint q)
lemma count {n : ℕ} (z : Word n → EuclideanSpace ℂ J)
    (h : ∀ w v, ⟪z w,z v⟫_ℂ = if w = v then 1 else 0) :
    2^n ≤ Fintype.card J := by
  have nz (w : Word n) : z w ≠ 0 := by
    intro e
    have t := h w w
    simp [e] at t
  have li : LinearIndependent ℂ z :=
    linearIndependent_of_ne_zero_of_inner_eq_zero nz (fun i j e => by dsimp only;rw [h,ite_eq_right e])
  simpa [Word,Fintype.card_fun] using li.fintype_card_le_finrank
lemma basisGram (w v : Word n) :
    (∑ t : Word n, ⟪(if w = t then 1 else 0 : ℂ),(if v = t then 1 else 0 : ℂ)⟫_ℂ) =
      if w = v then 1 else 0 := by
  rw [Finset.sum_eq_single w]
  · by_cases h : w = v <;> simp [h,Ne.symm]
  · intro b _ ne;simp [Ne.symm ne]
  · simp
theorem forced {B : J → Op (H n)} {tag : J → Bool} (h : Exact (model n) n B tag) :
    2^n ≤ Fintype.card J := by
  let z : Word n → EuclideanSpace ℂ J := fun w =>
    WithLp.toLp 2 fun j => ⟪ket (finish w),B j (ket (start w))⟫_ℂ
  apply count z
  intro w v
  rw [PiLp.inner_apply]
  change gram B (ket (start w)) (ket (finish w)) (ket (start v)) (ket (finish v)) = _
  rw [ignore _ h]
  simp only [gram,path,delta]
  exact basisGram w v
theorem sharp (n : ℕ) :
    (∀ (X : Type) [NormedAddCommGroup X] [InnerProductSpace ℂ X] [FiniteDimensional ℂ X]
        (d : ℕ) (M : ClockDevice X d),
      ∃ (B : Word n → Op X) (tag : Word n → Bool), Exact M n B tag ∧
        Fintype.card (Word n) = 2^n) ∧
    (∀ (J : Type) [Fintype J] (B : J → Op (H n)) (tag : J → Bool),
      Exact (model n) n B tag → 2^n ≤ Fintype.card J) := by
  constructor
  · intro X _ _ _ d M
    exact ⟨path M,escape,attain M n,by simp [Word]⟩
  · intro J _ B tag h;exact forced h
#print axioms ports
#print axioms singleStep
#print axioms reads
#print axioms generated
#print axioms isometry
#print axioms attain
#print axioms nativeEffect
#print axioms ignore
#print axioms continuation
#print axioms count
#print axioms basisGram
#print axioms forced
#print axioms sharp
end Monitor
end
end

/- Ports -/
section
open Module LinearMap ConfinementClock ConfinementClock.ClockDevice Fabric Monitor
open scoped InnerProductSpace
noncomputable section
namespace Ports
variable {X : Type} [NormedAddCommGroup X] [InnerProductSpace ℂ X] [FiniteDimensional ℂ X]
variable {d n : ℕ} (M : ClockDevice X d)
theorem active (b : Bool) : ∃ x, M.T b x ≠ 0 := by
  by_contra! zero
  have live (m : ℕ) (i : V) (x : X) (h : M.P i x = x) :
      x ∈ M.safe (edge i (!b)) m := by
    induction m generalizing i x with
    | zero => exact M.inside h (Or.inl rfl : edge i (!b) i)
    | succ m ih =>
      apply M.succ.mpr
      refine ⟨M.inside h (Or.inl rfl),?_⟩
      intro t
      by_cases e : t = b
      · rw [e,zero];exact Submodule.zero_mem _
      have q : t = !b := by cases b <;> cases t <;> simp_all only [Bool.not_true,Bool.not_false] <;> contradiction
      rw [q]
      have s := ih _ _ (M.loc h (!b))
      rwa [show edge (step i (!b)) (!b) = edge i (!b) by funext j;simp [edge,back,or_comm]] at s
  have bot : range (M.P 0) = ⊥ := by
    apply eq_bot_iff.mpr
    rintro _ ⟨x,rfl⟩
    have s := live (2*d) 0 (M.P 0 x) (by simp [M.orth])
    rwa [M.noEdge] at s
  have size := M.size 0
  rw [bot,finrank_bot] at size
  exact (Nat.ne_of_gt M.pos) size.symm
lemma selector (b : Bool) : ∃ a : X × X, ∀ t : Bool,
    ⟪a.2,M.T t a.1⟫_ℂ = if b = t then 1 else 0 := by
  obtain ⟨x,h⟩ := active M b
  let y := M.T b x
  have k : ⟪y,y⟫_ℂ ≠ 0 := fun e => h (inner_self_eq_zero.mp e)
  refine ⟨((⟪y,y⟫_ℂ)⁻¹ • x,y),?_⟩
  intro t
  simp only [map_smul,inner_smul_right]
  by_cases e : b = t
  · subst t; rw [ite_eq_left rfl];exact inv_mul_cancel₀ k
  have q : t = (!b) := by cases b <;> cases t <;> first | rfl | exact (e rfl).elim
  rw [ite_eq_right e,q]
  exact (congrArg ((⟪y,y⟫_ℂ)⁻¹ * ·) (ports M b x x)).trans (mul_zero _)
abbrev Probe (X : Type) (n : ℕ) := Fin n → X × X
def amp (w : Word n) (a : Probe X n) :=
  ∏ i, ⟪(a i).2,M.T (w i) (a i).1⟫_ℂ
lemma independent (n : ℕ) : ∃ trial : Word n → Probe X n, ∀ w v,
    amp M v (trial w) = if w = v then 1 else 0 := by
  choose a ha using selector M
  refine ⟨fun w i => a (w i),?_⟩
  intro w v
  simp only [amp,ha]
  by_cases h : w = v
  · subst v;simp
  rw [ite_eq_right h]
  obtain ⟨i,e⟩ := Function.ne_iff.mp h
  exact Finset.prod_eq_zero (Finset.mem_univ i) (ite_eq_right e)
variable {J : Type} [Fintype J]
def test (B : J → Probe X n → ℂ) (tag : J → Bool)
    (f : Bool → Bool) (a c : Probe X n) :=
  ∑ j, if f (tag j) then ⟪B j a,B j c⟫_ℂ else 0
def All (B : J → Probe X n → ℂ) (tag : J → Bool) :=
  ∀ f a c, test B tag f a c = test (amp M) escape f a c
theorem lower (B : J → Probe X n → ℂ) (tag : J → Bool) (h : All M B tag) :
    2^n ≤ Fintype.card J := by
  obtain ⟨trial,delta⟩ := independent M n
  apply Monitor.count (fun w : Word n => (WithLp.toLp 2 fun j => B j (trial w) : EuclideanSpace ℂ J))
  intro w v
  have t := h (fun _ => true) (trial w) (trial v)
  simp only [test,ite_true,delta] at t
  rw [PiLp.inner_apply]
  exact t.trans (basisGram w v)
theorem fixedDevice (n : ℕ) :
    (All M (amp M : Word n → Probe X n → ℂ) escape ∧ Fintype.card (Word n) = 2^n) ∧
    ∀ (J : Type) [Fintype J] (B : J → Probe X n → ℂ) (tag : J → Bool),
      All M B tag → 2^n ≤ Fintype.card J :=
  ⟨⟨fun _ _ _ => rfl,by simp [Word]⟩,fun _ _ => lower M⟩
#print axioms active
#print axioms selector
#print axioms independent
#print axioms lower
#print axioms fixedDevice
end Ports
end
end

/- Interference -/
section
open Module ConfinementClock ConfinementClock.ClockDevice Fabric Monitor
open scoped InnerProductSpace
noncomputable section
namespace Interference
def stay : Word 3 := fun _ => false
def go : Word 3 := fun i => decide (i.val = 1)
def source (w : Word 3) := ket (start w)
def u := source stay
def v := source go
def weight (a : Bool) (x : H 3) :=
  ∑ t : Word 3, if escape t = a then ‖path (model 3) t x‖^2 else 0
theorem sharpBit (w : Word 3) (a : Bool) :
    weight a (source w) = if escape w = a then 1 else 0 := by
  unfold weight
  rw [Finset.sum_eq_single w]
  · simp only [source,Monitor.path,follows,scripted];simp [ket]
  · intro t _ e;simp only [source,Monitor.path,follows,scripted,ite_eq_right (Ne.symm e)];simp
  · simp
lemma labels : escape stay = false ∧ escape go = true := by decide +kernel
lemma orth : ⟪u,v⟫_ℂ = 0 := by
  have h : start stay ≠ start go := by
    intro e
    have g := congrArg (fun p : Slot 3 => escape p.2.1) e
    change escape stay = escape go at g
    rw [labels.1,labels.2] at g
    contradiction
  simp [u,v,source,ket,PiLp.inner_apply,h]
def ideal := ((model 3).U)^3
lemma isom (x y : H 3) : ⟪ideal x,ideal y⟫_ℂ = ⟪x,y⟫_ℂ := by
  simp only [ideal,pow_succ,pow_zero,one_mul,mul_apply_eq_comp,iso]
-- The unnormalised minus probe has squared norm 2.
def fringe (x : H 3) : ℝ := ‖⟪ideal (u-v),ideal x⟫_ℂ‖^2
lemma dark : fringe u = 1 ∧ fringe v = 1 ∧ fringe (u+v) = 0 := by
  have r : ⟪v,u⟫_ℂ = 0 := by rw [← inner_conj_symm,orth];simp
  have a : ⟪u,u⟫_ℂ = 1 := by simp [inner_self_eq_norm_sq_to_K,u,source,ket]
  have b : ⟪v,v⟫_ℂ = 1 := by simp [inner_self_eq_norm_sq_to_K,v,source,ket]
  simp only [fringe,isom,inner_add_right,inner_sub_left,orth,r,a,b];simp
variable {Y Z : Type} [NormedAddCommGroup Y] [InnerProductSpace ℂ Y]
  [NormedAddCommGroup Z] [InnerProductSpace ℂ Z]
def faithful (B : Bool → H 3 →ₗ[ℂ] Y) :=
  ∀ a x, ‖B a x‖^2 = weight a x
def score (B : Bool → H 3 →ₗ[ℂ] Y) (R : Bool → Y →ₗ[ℂ] Z) (x : H 3) : ℝ :=
  ‖R false (B false x)‖^2 + ‖R true (B true x)‖^2
theorem loss (B : Bool → H 3 →ₗ[ℂ] Y) (ok : faithful B)
    (R : Bool → Y →ₗ[ℂ] Z) :
    score B R (u+v) = score B R u + score B R v ∧
    score B R (u-v) = score B R (u+v) := by
  have a : B true u = 0 := by
    have t := ok true u
    simp [u,sharpBit,labels.1] at t
    exact t
  have b : B false v = 0 := by
    have t := ok false v
    simp [v,sharpBit,labels.2] at t
    exact t
  simp [score,a,b]
theorem noTransparent (B : Bool → H 3 →ₗ[ℂ] Y) (ok : faithful B)
    (R : Bool → Y →ₗ[ℂ] Z) : ¬∀ x, score B R x = fringe x := by
  intro h
  have g := (loss B ok R).1
  rw [h,h,h,dark.1,dark.2.1,dark.2.2] at g
  norm_num at g
theorem phaseRepair {A : Type} (tag : Bool → A) :
    (∃ dec : {a // ∃ b, tag b = a} → ℝ, ∀ b, dec ⟨tag b,b,rfl⟩ =
      fringe (if b then u+v else u-v)) ↔ tag true ≠ tag false := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  have p : fringe (u-v) = 4 := by
    have r : ⟪v,u⟫_ℂ = 0 := by rw [← inner_conj_symm,orth];simp
    have a : ⟪u,u⟫_ℂ = 1 := by simp [inner_self_eq_norm_sq_to_K,u,source,ket]
    have b : ⟪v,v⟫_ℂ = 1 := by simp [inner_self_eq_norm_sq_to_K,v,source,ket]
    simp only [fringe,isom,inner_sub_right,inner_sub_left,orth,r,a,b];norm_num
  constructor
  · intro h e
    have q := h true false e
    simp [dark.2.2,p] at q
  · intro h x y e
    have eq : Function.Injective tag := by
      intro i j f
      cases i <;> cases j <;> first | rfl | exact (h f).elim | exact (h f.symm).elim
    rw [eq e]
#print axioms sharpBit
#print axioms labels
#print axioms orth
#print axioms isom
#print axioms dark
#print axioms loss
#print axioms noTransparent
#print axioms phaseRepair
end Interference
end
end

/- Seven -/
section
open Module ConfinementClock ConfinementClock.ClockDevice Fabric Monitor SwitchRecord
open scoped InnerProductSpace
noncomputable section
namespace Seven
abbrev Q := Fin 7
def step7 (s : Q) (b : Bool) : Q :=
  if b then ![2,3,2,6,5,5,3] s else ![1,1,4,5,6,5,4] s
def read7 (s : Q) : Bool := decide (s ≠ 5)
def code (b : Bool) (s : State) : Q :=
  match s with
  | (true,true) => if b then 2 else 1
  | (true,false) => if b then 3 else 4
  | (false,true) => 6
  | (false,false) => 5
def live (l : List Bool) := l.foldl step7 0
theorem quotient : ∀ b c s, step7 (code b s) c = code c (update s (c != b)) := by decide +kernel
lemma simulation (b : Bool) (s : State) (l : List Bool) :
    read7 (l.foldl step7 (code b s)) = read (run s (changes b l)) := by
  induction l generalizing b s with
  | nil => exact (by decide +kernel : ∀ b s, read7 (code b s) = read s) b s
  | cons c l ih =>
    rw [List.foldl_cons,quotient,changes]
    exact ih _ _
theorem online (l : List Bool) : read7 (live l) = read (run init (signals l)) := by
  cases l with
  | nil => rfl
  | cons b l =>
    change read7 (l.foldl step7 (step7 0 b)) = _
    rw [(by decide +kernel : ∀ b, step7 0 b = code b init) b]
    exact simulation b init l
theorem monitor (l : List Bool) : read7 (live l) = true ↔ covered l := by
  rw [online,visibility]
def words : Q → List Bool :=
  ![[],[false],[true],[false,true],[true,false],[false,true,false],[false,true,true]]
theorem reached : ∀ s, live (words s) = s := by decide +kernel
def tails : Fin 5 → List Bool := ![[],[false],[true],[false,true],[true,false]]
def answers (s : Q) (i : Fin 5) := read7 ((tails i).foldl step7 s)
lemma distinguish : ∀ s t : Q, s ≠ t → ∃ i, answers s i ≠ answers t i := by
  decide +kernel
theorem repair {R : Type} (tag : Q → R) :
    (∃ decode : {y // ∃ x, tag x = y} → (Fin 5 → Bool),
      ∀ x, decode ⟨tag x,x,rfl⟩ = answers x) ↔ Function.Injective tag := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  refine ⟨?_,fun h x y e => congrArg answers (h e)⟩
  intro h s t e
  by_contra a
  obtain ⟨i,f⟩ := distinguish s t a
  exact f (congrFun (h s t e) i)
theorem onDevice {X : Type} [NormedAddCommGroup X] [InnerProductSpace ℂ X]
    [FiniteDimensional ℂ X] {d : ℕ} (M : ClockDevice X d) (n : ℕ) :
    Exact M n (Monitor.path M : Word n → Op X) (fun v => !(read7 (live (List.ofFn v)))) := by
  simp only [online]
  exact attain M n
variable {Y Z : Type} [NormedAddCommGroup Y] [InnerProductSpace ℂ Y]
  [NormedAddCommGroup Z] [InnerProductSpace ℂ Z]
variable {I T K : Type} [Fintype I] [Fintype K]
-- A mixed memory is given by an ensemble of subnormalised vectors.
-- Each suffix pulls back to two linear branches, including any extra environment.
structure Readable (g : I → T → Bool) (rho : I → K → Y) (D : T → Bool → Y →ₗ[ℂ] Z) : Prop where
  unit : ∀ s, (∑ k, ‖rho s k‖^2) = 1
  iso : ∀ t x y, ⟪D t false x,D t false y⟫_ℂ + ⟪D t true x,D t true y⟫_ℂ = ⟪x,y⟫_ℂ
  exactBit : ∀ s t, (∑ k, ‖D t (!(g s t)) (rho s k)‖^2) = 0
theorem dimension [FiniteDimensional ℂ Y] {g : I → T → Bool} {rho : I → K → Y}
    {D : T → Bool → Y →ₗ[ℂ] Z} (h : Readable g rho D)
    (dist : ∀ i j, i ≠ j → ∃ t, g i t ≠ g j t) :
    Fintype.card I ≤ finrank ℂ Y := by
  have nz (i : I) : ∃ k, rho i k ≠ 0 := by
    by_contra! e
    have f := h.unit i
    simp [e] at f
  choose k hk using nz
  have z (i : I) (t : T) : D t (!(g i t)) (rho i (k i)) = 0 := by
    have e := (Finset.sum_eq_zero_iff_of_nonneg (fun _ _ => sq_nonneg _)).mp (h.exactBit i t)
    simpa using e (k i) (Finset.mem_univ _)
  have ort : Pairwise (fun i j => ⟪rho i (k i),rho j (k j)⟫_ℂ = 0) := by
    intro i j ne
    obtain ⟨t,e⟩ := dist i j ne
    have a := z i t
    have b := z j t
    rw [← h.iso t]
    cases hi : g i t <;> cases hj : g j t <;> simp [hi,hj] at e a b <;> simp [a,b]
  exact (linearIndependent_of_ne_zero_of_inner_eq_zero hk ort).fintype_card_le_finrank
theorem seven [FiniteDimensional ℂ Y] {rho : Q → K → Y} {D : Fin 5 → Bool → Y →ₗ[ℂ] Z}
    (h : Readable answers rho D) : 7 ≤ finrank ℂ Y := by
  simpa [Q] using dimension h distinguish
def mask (g : I → T → Bool) (t : T) (b : Bool) :
    EuclideanSpace ℂ I →ₗ[ℂ] EuclideanSpace ℂ I where
  toFun x := WithLp.toLp 2 fun i => if g i t = b then x i else 0
  map_add' x y := by
    ext i
    change (if g i t = b then x i + y i else 0) =
      (if g i t = b then x i else 0) + (if g i t = b then y i else 0)
    split <;> simp
  map_smul' r x := by
    ext i
    change (if g i t = b then r * x i else 0) = r * (if g i t = b then x i else 0)
    split <;> simp
def basis [DecidableEq I] (i : I) (_ : Unit) : EuclideanSpace ℂ I := EuclideanSpace.single i 1
theorem attains [DecidableEq I] (g : I → T → Bool) : Readable g basis (mask g) := by
  constructor
  · intro i;simp [basis]
  · intro t x y
    simp only [PiLp.inner_apply,← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    cases e : g i t <;> simp [mask,e]
  · intro s t
    have z (k : Unit) : mask g t (!(g s t)) (basis s k) = 0 := by
      ext i
      by_cases h : i = s
      · subst i;cases e : g s t <;> simp [mask,e]
      · simp [mask,basis,h]
    simp [z]
theorem minimum :
    (Readable answers basis (mask answers) ∧ finrank ℂ (EuclideanSpace ℂ Q) = 7) ∧
    (∀ (Y : Type) [NormedAddCommGroup Y] [InnerProductSpace ℂ Y] [FiniteDimensional ℂ Y]
      (Z : Type) [NormedAddCommGroup Z] [InnerProductSpace ℂ Z]
      (K : Type) [Fintype K] (rho : Q → K → Y) (D : Fin 5 → Bool → Y →ₗ[ℂ] Z),
      Readable answers rho D → 7 ≤ finrank ℂ Y) := by
  exact ⟨⟨attains _,by simp [Q]⟩, fun _ _ _ _ _ _ _ _ _ _ _ => seven⟩
def switchTests (s : State) (j : Fin 3) :=
  ![(SwitchRecord.tests s).1,(SwitchRecord.tests s).2.1,(SwitchRecord.tests s).2.2] j
theorem switches [FiniteDimensional ℂ Y] {rho : State → K → Y}
    {D : Fin 3 → Bool → Y →ₗ[ℂ] Z} (h : Readable switchTests rho D) : 4 ≤ finrank ℂ Y := by
  have d : ∀ i j, i ≠ j → ∃ t, switchTests i t ≠ switchTests j t := by decide +kernel
  simpa [State] using dimension h d
#print axioms quotient
#print axioms simulation
#print axioms online
#print axioms monitor
#print axioms reached
#print axioms distinguish
#print axioms repair
#print axioms onDevice
#print axioms dimension
#print axioms seven
#print axioms attains
#print axioms minimum
#print axioms switches
end Seven
end
end

/- Quantum -/
section
open Module LinearMap ConfinementClock ConfinementClock.ClockDevice Fabric Monitor Ports
open scoped InnerProductSpace
noncomputable section
namespace Quantum
variable {X : Type} [NormedAddCommGroup X] [InnerProductSpace ℂ X] [FiniteDimensional ℂ X]
variable {d n : ℕ} (M : ClockDevice X d)
-- A two-port unitary on the direct sum. The second input is initially zero.
def gate : (X × X) →ₗ[ℂ] (X × X) where
  toFun p := (M.T false p.1 + M.T true p.2, M.T true p.1 + M.T false p.2)
  map_add' p q := by ext <;> simp [add_add_add_comm]
  map_smul' a p := by ext <;> simp [smul_add]
def overlap (p q : X × X) := ⟪p.1,q.1⟫_ℂ + ⟪p.2,q.2⟫_ℂ
theorem unitary (p q : X × X) : overlap (gate M p) (gate M q) = overlap p q := by
  have a (x y) : ⟪M.T false x,M.T true y⟫_ℂ = 0 := ports M false x y
  have b (x y) : ⟪M.T true x,M.T false y⟫_ℂ = 0 := ports M true x y
  simp only [overlap,gate,LinearMap.coe_mk,AddHom.coe_mk,inner_add_left,inner_add_right,a,b,
    add_zero,zero_add]
  rw [← singleStep M p.1 q.1,← singleStep M p.2 q.2]
  abel
theorem reversible : Function.Bijective (gate M) := by
  have inj : Function.Injective (gate M) := by
    apply injective_iff_map_eq_zero (gate M) |>.mpr
    intro x e
    have a : ∀ y, overlap x y = 0 := by
      intro y;rw [← unitary M x y,e];simp [overlap]
    have f := a (x.1,0)
    have g := a (0,x.2)
    simp [overlap] at f g
    exact Prod.ext f g
  exact ⟨inj,LinearMap.surjective_of_injective inj⟩
theorem blank (x : X) : gate M (x,0) = (M.T false x,M.T true x) := by simp [gate]
theorem append (w : List Bool) (x : X) :
    gate M (M.K w x,0) = (M.K (w ++ [false]) x,M.K (w ++ [true]) x) := by
  rw [blank,appendMove,appendMove]
-- A reset can force either raw symbol on a fair device.
theorem prepare (b : Bool) :
    ∃ y, y ≠ (0 : X) ∧ M.T (!b) y = 0 ∧ M.U y = M.T b y := by
  obtain ⟨x,h⟩ := active M b
  have ex : ∃ i, M.T b (M.P i x) ≠ 0 := by
    by_contra! e
    apply h
    rw [← M.sum x,map_sum];simp [e]
  obtain ⟨i,hi⟩ := ex
  obtain ⟨y,_,a,z⟩ := M.liftMove (show M.P i (M.P i x) = M.P i x by simp [M.orth]) b
  refine ⟨y,?_,z,by rw [M.split b y,z,add_zero]⟩
  intro e
  apply hi;rw [← a,e,map_zero]
variable {J : Type} [Fintype J]
def response (B : J → Probe X n → ℂ) (a : Probe X n) : EuclideanSpace ℂ J :=
  WithLp.toLp 2 fun j => B j a
-- Squared norms of a coherent pair of trials. Ignore the escape flag completely.
def Statistics (B : J → Probe X n → ℂ) : Prop :=
  ∀ a c (s : ℂ), ‖response B a + s • response B c‖^2 =
    ‖response (amp M) a + s • response (amp M) c‖^2
theorem polarized (B : J → Probe X n → ℂ) (h : Statistics M B) (a c : Probe X n) :
    ⟪response B a,response B c⟫_ℂ = ⟪response (amp M) a,response (amp M) c⟫_ℂ := by
  have eq (s : ℂ) : ‖response B a + s • response B c‖ =
      ‖response (amp M) a + s • response (amp M) c‖ :=
    (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp (h a c s)
  have p := eq 1
  have m := eq (-1)
  have r := eq (RCLike.I : ℂ)
  have l := eq (-(RCLike.I : ℂ))
  simp only [neg_smul,one_smul,← sub_eq_add_neg] at p m l
  rw [inner_eq_sum_norm_sq_div_four,inner_eq_sum_norm_sq_div_four,p,m,r,l]
theorem probabilityBound (B : J → Probe X n → ℂ) (h : Statistics M B) :
    2^n ≤ Fintype.card J := by
  obtain ⟨trial,delta⟩ := independent M n
  apply Monitor.count (fun w => response B (trial w))
  intro w v
  rw [polarized M B h,PiLp.inner_apply]
  simp only [response,WithLp.ofLp_toLp,delta]
  exact basisGram w v
theorem noBounded (B : ∀ n, J → Probe X n → ℂ) :
    ¬ ∀ n, Statistics M (B n) := by
  intro h
  have e := probabilityBound M (B (Fintype.card J)) (h _)
  exact (Nat.lt_two_pow_self).not_ge e
theorem dump {E : Type} [Fintype E] (B : J × E → Probe X n → ℂ) (h : Statistics M B) :
    2^n ≤ Fintype.card J * Fintype.card E := by
  simpa using probabilityBound M B h
#print axioms unitary
#print axioms reversible
#print axioms blank
#print axioms append
#print axioms prepare
#print axioms polarized
#print axioms probabilityBound
#print axioms noBounded
#print axioms dump
end Quantum
end
end

/- Rigidity -/
section
open Module LinearMap ConfinementClock ConfinementClock.ClockDevice Fabric Monitor
open scoped InnerProductSpace
noncomputable section
namespace Rigidity
variable {X : Type} [NormedAddCommGroup X] [InnerProductSpace ℂ X]
variable {J : Type} [Fintype J] (U : Op X) (B : J → Op X)
-- All polarized data tests after ignoring all records.
def Clear := ∀ x p y q, gram B x p y q = ⟪⟪p,U x⟫_ℂ,⟪q,U y⟫_ℂ⟫_ℂ
def env (x p : X) : EuclideanSpace ℂ J := WithLp.toLp 2 fun j => ⟪p,B j x⟫_ℂ
theorem factor (s r : X) (anchor : ⟪r,U s⟫_ℂ = 1) :
    Clear U B ↔ ∃ c : J → ℂ, (∑ j, ⟪c j,c j⟫_ℂ) = 1 ∧ ∀ j, B j = c j • U := by
  constructor
  · intro h
    have dot (x p y q) :
        ⟪env B x p,env B y q⟫_ℂ = ⟪⟪p,U x⟫_ℂ,⟪q,U y⟫_ℂ⟫_ℂ := by
      rw [PiLp.inner_apply];exact h _ _ _ _
    have line (x p : X) : env B x p = ⟪p,U x⟫_ℂ • env B s r := by
      apply sub_eq_zero.mp
      apply (inner_self_eq_zero (𝕜 := ℂ)).mp
      simp only [inner_sub_left,inner_sub_right,inner_smul_left,inner_smul_right,dot,anchor]
      simp only [RCLike.inner_apply,map_one];ring
    refine ⟨fun j => ⟪r,B j s⟫_ℂ,?_,?_⟩
    · have t := h s r s r
      rw [anchor] at t
      simpa [gram] using t
    · intro j
      apply LinearMap.ext
      intro x
      apply ext_inner_left ℂ
      intro p
      have t := congrArg (fun a : EuclideanSpace ℂ J => a j) (line x p)
      change ⟪p,B j x⟫_ℂ = ⟪p,U x⟫_ℂ * ⟪r,B j s⟫_ℂ at t
      rw [LinearMap.smul_apply,inner_smul_right,mul_comm,t]
  · rintro ⟨c,norm,e⟩ x p y q
    have a (j : J) : ⟪⟪p,B j x⟫_ℂ,⟪q,B j y⟫_ℂ⟫_ℂ =
        ⟪c j,c j⟫_ℂ * ⟪⟪p,U x⟫_ℂ,⟪q,U y⟫_ℂ⟫_ℂ := by
      rw [e,LinearMap.smul_apply,LinearMap.smul_apply,inner_smul_right,inner_smul_right]
      simp only [RCLike.inner_apply,map_mul]
      ring
    simp only [gram,a,← Finset.sum_mul,norm,one_mul]
theorem allTimes [FiniteDimensional ℂ X] {d : ℕ} (M : ClockDevice X d) (n : ℕ) :
    Clear (M.U^n) B ↔ ∃ c : J → ℂ, (∑ j, ⟪c j,c j⟫_ℂ) = 1 ∧
      ∀ j, B j = c j • (M.U^n) := by
  obtain ⟨x,h,_,_⟩ := Quantum.prepare M true
  have k : ⟪x,x⟫_ℂ ≠ 0 := fun e => h (inner_self_eq_zero.mp e)
  have t : ⟪(M.U^n) x,(M.U^n) x⟫_ℂ = ⟪x,x⟫_ℂ := by
    induction n with
    | zero => rfl
    | succ n ih => rw [pow_succ',mul_apply_eq_comp,M.iso,ih]
  apply factor _ _ ((⟪x,x⟫_ℂ)⁻¹ • x) ((M.U^n) x)
  rw [map_smul,inner_smul_right,t,inv_mul_cancel₀ k]
#print axioms factor
#print axioms allTimes
end Rigidity
end
end

/- Live -/
section
open Module LinearMap ConfinementClock ConfinementClock.ClockDevice Fabric Monitor Seven
open scoped InnerProductSpace
noncomputable section
namespace Live
variable {X : Type} [NormedAddCommGroup X] [InnerProductSpace ℂ X] [FiniteDimensional ℂ X]
variable {d n : ℕ} (M : ClockDevice X d)
-- Only the seven blocks are live. The port outcome is forgotten after updating the block.
def pull : ℕ → (Q → Op X) → Q → Op X
  | 0, F => F
  | k+1, F => fun s => ∑ b : Bool, star (M.T b) * pull k F (step7 s b) * M.T b
theorem expansion (n : ℕ) (F : Q → Op X) (s : Q) :
    pull M n F s = ∑ w : Word n, star (Monitor.path M w) *
      F ((List.ofFn w).foldl step7 s) * Monitor.path M w := by
  induction n generalizing s with
  | zero => simp [pull,Word,Monitor.path,K]
  | succ k ih =>
    rw [← Equiv.sum_comp (Fin.consEquiv (fun _ : Fin (k+1) => Bool)),Fintype.sum_prod_type]
    have h (b : Bool) (v : Word k) :
        List.ofFn ((Fin.consEquiv (fun _ : Fin (k+1) => Bool)) (b,v)) = b :: List.ofFn v := by
      rw [List.ofFn_succ];simp [Fin.consEquiv]
    simp only [pull,ih,h,Monitor.path,K,List.foldl_cons,star_mul,Finset.mul_sum,Finset.sum_mul,mul_assoc]
def detect (s : Q) : Op X := if read7 s then 0 else 1
theorem noSensor (n : ℕ) : pull M n detect 0 = M.effect n covered := by
  classical
  rw [expansion,effect,ClockDevice.tests,Finset.sum_filter]
  refine Finset.sum_congr rfl ?_
  intro w _
  have eq := monitor (List.ofFn w)
  unfold live at eq
  by_cases h : covered (List.ofFn w)
  · simp [detect,eq.mpr h,h]
  · have q := mt eq.mp h
    simp [detect,q,Monitor.path,h]
-- A state is tested by every possible suffix after resetting the data port.
def demand (l t : List Bool) := read7 (live (l ++ t))
theorem criterion (l t : List Bool) : demand l t = true ↔ covered (l ++ t) :=
  monitor _
theorem realizing : Readable (fun (s : Q) (t : List Bool) => read7 (t.foldl step7 s))
    basis (mask (fun s t => read7 (t.foldl step7 s))) := attains _
variable {Y Z : Type} [NormedAddCommGroup Y] [InnerProductSpace ℂ Y] [FiniteDimensional ℂ Y]
  [NormedAddCommGroup Z] [InnerProductSpace ℂ Z] {K : Type} [Fintype K]
theorem autonomous (rho : List Bool → K → Y) (D : List Bool → Bool → Y →ₗ[ℂ] Z)
    (unit : ∀ l, (∑ k, ‖rho l k‖^2) = 1)
    (iso : ∀ t x y, ⟪D t false x,D t false y⟫_ℂ + ⟪D t true x,D t true y⟫_ℂ = ⟪x,y⟫_ℂ)
    (ok : ∀ l t, (∑ k, ‖D t (!(demand l t)) (rho l k)‖^2) = 0) :
    7 ≤ finrank ℂ Y := by
  apply seven (rho := fun i => rho (words i)) (D := fun i => D (tails i))
  refine ⟨fun i => unit _,fun i => iso _,?_⟩
  intro s t
  have h : demand (words s) (tails t) = answers s t := by
    unfold demand live
    rw [List.foldl_append,show (words s).foldl step7 0 = s from reached s]
    rfl
  rw [← h];exact ok _ _
-- All noninitial residuals occur together at time 3.
abbrev Six := Fin 6
def samples : Six → List Bool :=
  ![[false,false,false],[true,true,true],[false,false,true],[true,true,false],
    [false,true,false],[false,true,true]]
theorem layer : ∀ i, (samples i).length = 3 ∧ live (samples i) = i.succ := by decide +kernel
theorem ticked {rho : Six → K → Y} {D : Fin 5 → Bool → Y →ₗ[ℂ] Z}
    (h : Readable (fun i t => demand (samples i) (tails t)) rho D) :
    6 ≤ finrank ℂ Y := by
  have d : ∀ i j : Six, i ≠ j → ∃ t, demand (samples i) (tails t) ≠ demand (samples j) (tails t) := by
    decide +kernel
  simpa [Six] using dimension h d
def next (s : Six) (b : Bool) : Six :=
  if b then ![2,1,5,4,4,2] s else ![0,3,4,5,4,3] s
theorem reduced : ∀ s b, (next s b).succ = step7 s.succ b := by decide +kernel
theorem sixUpper (s : Six) (l : List Bool) :
    (l.foldl next s).succ = l.foldl step7 s.succ := by
  induction l generalizing s with
  | nil => rfl
  | cons b l ih => rw [List.foldl_cons,List.foldl_cons,ih,reduced]
theorem first (b : Bool) (l : List Bool) :
    (l.foldl next (if b then 1 else 0)).succ = live (b :: l) := by
  rw [sixUpper]
  cases b <;> rfl
#print axioms expansion
#print axioms noSensor
#print axioms criterion
#print axioms realizing
#print axioms autonomous
#print axioms layer
#print axioms ticked
#print axioms reduced
#print axioms sixUpper
#print axioms first
end Live
end
end

/- Scalar -/
section
open Module LinearMap ConfinementClock ConfinementClock.ClockDevice Fabric Monitor Rigidity
open scoped InnerProductSpace
noncomputable section
namespace Scalar
variable {X : Type} [NormedAddCommGroup X] [InnerProductSpace ℂ X] [FiniteDimensional ℂ X]
variable {d : ℕ} (M : ClockDevice X d)
lemma power (n : ℕ) (x y : X) : ⟪(M.U^n) x,(M.U^n) y⟫_ℂ = ⟪x,y⟫_ℂ := by
  induction n with
  | zero => rfl
  | succ n ih => rw [pow_succ',mul_apply_eq_comp,mul_apply_eq_comp,M.iso,ih]
def possible (n : ℕ) (E : Op X) : Prop :=
  ∃ (J : Type) (_ : Fintype J) (B : J → Op X) (tag : J → Bool),
    Clear (M.U^n) B ∧ ∀ x y, (∑ j, if tag j then ⟪B j x,B j y⟫_ℂ else 0) = ⟪x,E y⟫_ℂ
lemma square (z : ℂ) : ⟪z,z⟫_ℂ = ((‖z‖ ^ 2 : ℝ) : ℂ) := by
  simp [inner_self_eq_norm_sq_to_K]
omit [FiniteDimensional ℂ X] in
lemma scaled (z : ℂ) (x y : X) :
    ⟪z • x,z • y⟫_ℂ = ((‖z‖^2 : ℝ) : ℂ) * ⟪x,y⟫_ℂ := by
  rw [← square,inner_smul_left,inner_smul_right,RCLike.inner_apply]
  ring
theorem scalar (n : ℕ) (E : Op X) : possible M n E ↔
    ∃ p : ℝ, 0 ≤ p ∧ p ≤ 1 ∧ E = (p : ℂ) • (1 : Op X) := by
  constructor
  · rintro ⟨J,inst,B,tag,h,f⟩
    obtain ⟨c,norm,e⟩ := (allTimes B M n).mp h
    have unit : (∑ j, ‖c j‖^2) = 1 := by
      apply Complex.ofReal_injective
      simp only [Complex.ofReal_sum,← square,norm,Complex.ofReal_one]
    let p := ∑ j, if tag j then ‖c j‖^2 else (0 : ℝ)
    have pos : 0 ≤ p := by
      apply Finset.sum_nonneg
      intro j _
      split <;> positivity
    have le : p ≤ 1 := by
      rw [← unit]
      apply Finset.sum_le_sum
      intro j _
      split <;> simp
    refine ⟨p,pos,le,?_⟩
    apply LinearMap.ext
    intro y
    apply ext_inner_left ℂ
    intro x
    rw [← f,LinearMap.smul_apply,inner_smul_right]
    unfold p
    rw [Complex.ofReal_sum,Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro j _
    cases h : tag j <;> simp [e,scaled,power]
  · rintro ⟨p,pos,le,rfl⟩
    let c : Bool → ℂ := fun b => if b then Real.sqrt p else Real.sqrt (1-p)
    have a : ‖c true‖^2 = p := by simp [c,Real.sq_sqrt pos]
    have b : ‖c false‖^2 = 1-p := by
      simp [c,Real.sq_sqrt (sub_nonneg.mpr le)]
    refine ⟨Bool,inferInstance,fun j => c j • (M.U^n),fun j => j,?_,?_⟩
    · apply (allTimes _ M n).mpr
      refine ⟨c,?_,fun _ => rfl⟩
      rw [Fintype.sum_bool,square,square,a,b]
      simp
    · intro x y
      rw [Fintype.sum_bool]
      simp only [ite_true,Bool.false_eq_true,ite_false,add_zero,LinearMap.smul_apply]
      rw [scaled,power,a,inner_smul_right]
      rfl
theorem escape_iff (n : ℕ) : possible M n (M.effect n covered) ↔
    ∃ p : ℝ, 0 ≤ p ∧ p ≤ 1 ∧ M.effect n covered = (p : ℂ) • (1 : Op X) :=
  scalar M n _
#print axioms power
#print axioms square
#print axioms scaled
#print axioms scalar
#print axioms escape_iff
end Scalar
end
end

/- Centers -/
section
open ConfinementClock ConfinementClock.ClockDevice Seven
namespace Centers
abbrev Triple := Bool × Bool × Bool
def update (s : Triple) (b : Bool) : Triple :=
  if b then (s.2.2,false,s.1) else (false,s.2.2,s.2.1)
def full : Triple := (true,true,true)
def record (l : List Bool) := l.foldl update full
def any (s : Triple) := s.1 || s.2.1 || s.2.2
def holds (s : Triple) (i c : V) :=
  (s.1 = true ∧ c = step i true) ∨ (s.2.1 = true ∧ c = step i false) ∨
  (s.2.2 = true ∧ c = i)
instance (s : Triple) (i c : V) : Decidable (holds s i c) := by unfold holds; infer_instance
theorem intersect : ∀ s i c b, holds (update s b) (step i b) c ↔
    holds s i c ∧ arc c (step i b) := by decide +kernel
theorem centers (l : List Bool) (i c : V) (s : Triple) :
    holds (l.foldl update s) (l.foldl step i) c ↔ holds s i c ∧ walk c i l := by
  induction l generalizing i s with
  | nil =>
    have k : ∀ s i c, holds s i c → arc c i := by decide +kernel
    simp [walk];exact k s i c
  | cons b l ih =>
    have k : ∀ s i c, holds s i c → arc c i := by decide +kernel
    have q (j : V) : walk c j l → arc c j := by
      cases l <;> simp [walk];exact fun f _ => f
    rw [List.foldl_cons,List.foldl_cons,ih,intersect,walk]
    exact ⟨fun h => ⟨h.1.1,k s i c h.1.1,h.2⟩,fun h => ⟨⟨h.1,q _ h.2.2⟩,h.2.2⟩⟩
theorem native (l : List Bool) (i c : V) :
    holds (record l) (l.foldl step i) c ↔ walk c i l := by
  rw [record,centers]
  have a : ∀ i c, arc c i → holds full i c := by decide +kernel
  exact ⟨And.right,fun h => ⟨a i c (by cases l <;> simp [walk] at h <;> first | exact h | exact h.1),h⟩⟩
def tests (l : List Bool) : Triple :=
  (read7 (live (l++[true,false])),read7 (live (l++[false,true])),
    read7 (live (l++[true,true,false])))
def view (s : Q) : Triple :=
  (read7 (step7 (step7 s true) false),read7 (step7 (step7 s false) true),
    read7 (step7 (step7 (step7 s true) true) false))
lemma action : ∀ s b, view (step7 s b) = update (view s) b := by decide +kernel
theorem predict (l : List Bool) : record l = view (live l) := by
  induction l using List.reverseRecOn with
  | nil => rfl
  | append_singleton l b ih =>
    unfold record live at *
    simp only [List.foldl_append,List.foldl_cons,List.foldl_nil,ih,action]
theorem threeProbes (l : List Bool) : record l = tests l := by
  rw [predict]
  unfold tests live
  simp only [List.foldl_append,List.foldl_cons,List.foldl_nil]
  rfl
theorem detection (l : List Bool) : any (record l) = true ↔ covered l := by
  rw [predict,(by decide +kernel : ∀ s, any (view s) = read7 s) (live l),monitor]
theorem image (s : Triple) : (∃ l, record l = s) ↔ s ≠ (true,true,false) := by
  have k : ∀ t, (∃ i, view i = t) ↔ t ≠ (true,true,false) := by decide +kernel
  rw [← k]
  constructor
  · rintro ⟨l,rfl⟩
    exact ⟨live l,(predict l).symm⟩
  · rintro ⟨i,rfl⟩
    exact ⟨words i,by rw [predict,reached]⟩
theorem repair {R : Type} (tag : List Bool → R) :
    (∃ decode : {y // ∃ l, tag l = y} → (List Bool → Bool),
      ∀ l, decode ⟨tag l,l,rfl⟩ = Live.demand l) ↔
    ∀ l v, tag l = tag v → record l = record v := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h l v eq
    rw [threeProbes,threeProbes]
    exact Prod.ext (congrFun (h l v eq) _) (Prod.ext (congrFun (h l v eq) _) (congrFun (h l v eq) _))
  · intro h l v eq
    have k : ∀ i j, view i = view j → i = j := by decide +kernel
    have g := h l v eq
    rw [predict,predict] at g
    have f := k _ _ g
    funext t
    unfold Live.demand live
    rw [List.foldl_append,List.foldl_append]
    unfold live at f
    rw [f]
#print axioms intersect
#print axioms centers
#print axioms native
#print axioms action
#print axioms predict
#print axioms threeProbes
#print axioms detection
#print axioms image
#print axioms repair
end Centers
end


/- Loops -/
section
open ObeliskV6.Bridges.PairingLoopSemantics ConfinementClock ConfinementClock.ClockDevice Seven
namespace Return
def pairing (b : Bool) : PerfectMatching 6 where
  mate i := step i b
  involutive i := back i b
  noFixed i := (by decide +kernel : ∀ i b, step i b ≠ i) i b
theorem distinct : (pairing false).mate ≠ (pairing true).mate := by
  intro h
  exact (by decide +kernel : step 0 false ≠ step 0 true) (congrFun h 0)
-- The registered port sentence itself admits both actions on two ports.
theorem seedCases : (∀ i, Obelisk.One.Axiom (Seed.rule i)) ∧
    (∀ x, Obelisk.One.s (Seed.rule false) false true x = x) ∧
    (∀ x, Obelisk.One.s (Seed.rule true) false true x ≠ x) := by
  refine ⟨Seed.both,?_,?_⟩
  · intro x;simp [Obelisk.One.s,Seed.rule]
  · intro x;simp [Obelisk.One.s,Seed.rule]
def loops : Q → List Bool :=
  ![[],[false,false,false,false,false,false],[true,true,true,true,true,true],
    [true,false,false,false,false,true],[false,false,false,true,true,false],
    [false,false,true,false,false,true],[false,false,false,false,true,true]]
theorem allStates : ∀ i, live (loops i) = i := by decide +kernel
theorem sameAge : ∀ i : Fin 6, (loops i.succ).length = 6 := by decide +kernel
theorem recovers : ∀ i j, Centers.record (loops i) = Centers.record (loops j) → i = j := by
  intro i j
  rw [Centers.predict,Centers.predict,allStates,allStates]
  exact (by decide +kernel : ∀ i j, Centers.view i = Centers.view j → i = j) i j
variable {X : Type}
def action (F : Bool → X → X) (w : List Bool) : X → X :=
  fun x => w.foldl (fun y b => F b y) x
def involutions (F : Bool → X → X) := ∀ b, Function.Involutive (F b)
theorem cancel (F : Bool → X → X) (h : involutions F) (i : Q) :
    action F (loops i) = id := by
  funext x
  fin_cases i <;> simp [action,loops,h false _,h true _]
theorem anyPair {n : ℕ} (F : Bool → PerfectMatching n) (i : Q) :
    action (fun b => (F b).mate) (loops i) = id :=
  cancel _ (fun b => (F b).involutive) i
def solve {A B C : Type} (r : A → B) (t : A → C) :=
  ∃ decode : {z // ∃ a, r a = z} → C, ∀ a, decode ⟨r a,a,rfl⟩ = t a
theorem allLost (F : Bool → X → X) (h : involutions F) {Y : Type} (r : Q → Y) :
    solve (fun i => (action F (loops i),r i)) (fun i => Live.demand (loops i)) ↔
    Function.Injective r := by
  unfold solve
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro t i j e
    apply recovers
    apply (Centers.repair Live.demand).mp
    · exact ⟨fun z => z.val,fun _ => rfl⟩
    · exact t i j (Prod.ext ((cancel F h i).trans (cancel F h j).symm) e)
  · intro inj i j e;exact congrArg (fun k => Live.demand (loops k)) (inj (congrArg Prod.snd e))
theorem sameTime (F : Bool → X → X) (h : involutions F) {Y : Type} (r : Fin 6 → Y) :
    solve (fun i => (action F (loops i.succ),(loops i.succ).length,r i))
      (fun i => Live.demand (loops i.succ)) ↔ Function.Injective r := by
  unfold solve
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro t i j e
    apply Fin.succ_injective
    apply recovers
    apply (Centers.repair Live.demand).mp
    · exact ⟨fun z => z.val,fun _ => rfl⟩
    · exact t i j (by simp only [cancel F h,sameAge,e])
  · intro inj i j e;exact congrArg (fun k => Live.demand (loops k.succ))
      (inj (congrArg (fun p => p.2.2) e))
theorem minimum (F : Bool → X → X) (h : involutions F) {Y : Type} [Fintype Y]
    (r : List Bool → Y) (ok : solve (fun l => (action F l,r l)) Live.demand) :
    7 ≤ Fintype.card Y := by
  have k := (allLost F h (fun i => r (loops i))).mp
  obtain ⟨g,hg⟩ := ok
  have inj := k ⟨fun z => g ⟨z.val,by obtain ⟨i,hi⟩ := z.property;exact ⟨loops i,hi⟩⟩,
    fun i => hg (loops i)⟩
  have z : Fintype.card (Fin 7) ≤ Fintype.card Y := Fintype.card_le_of_injective _ inj
  rwa [Fintype.card_fin] at z
theorem attained (F : Bool → X → X) :
    solve (fun l => (action F l,live l)) Live.demand := by
  unfold solve
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro u v e
  have k : live u = live v := congrArg Prod.snd e
  funext t
  unfold Live.demand live
  rw [List.foldl_append,List.foldl_append]
  unfold live at k
  rw [k]
theorem noProjection (F : Bool → X → X) (h : involutions F)
    (r : X → Centers.Triple) (law : ∀ b x, r (F b x) = Centers.update (r x) b)
    (x : X) : r x = (false,false,false) := by
  let L : List Bool := [false,true,false,false,true,false]
  have loop : action F L x = x := by simp [L,action,h false _,h true _]
  have k : r (action F L x) = (false,false,false) := by
    simp only [L,action,List.foldl_cons,List.foldl_nil,law]
    rfl
  rwa [loop] at k
theorem short (n : ℕ) (lt : n < 6) (w : Fin n → Bool)
    (same : action (fun b => (pairing b).mate) (List.ofFn w) 0 = 0) :
    read7 (live (List.ofFn w)) = true := by
  revert w
  interval_cases n <;> decide +kernel
-- audit lines
#print axioms distinct
#print axioms seedCases
#print axioms allStates
#print axioms sameAge
#print axioms recovers
#print axioms cancel
#print axioms anyPair
#print axioms allLost
#print axioms sameTime
#print axioms minimum
#print axioms attained
#print axioms noProjection
#print axioms short
end Return
end

/- Age -/
section
open Module
open scoped InnerProductSpace
noncomputable section
namespace Age
variable {X Z : Type} [NormedAddCommGroup X] [InnerProductSpace ℂ X]
  [NormedAddCommGroup Z] [InnerProductSpace ℂ Z]
variable {N t : ℕ}
-- An autonomy hypothesis. The same unitary is applied at each step.
def vec (U : X ≃ₗᵢ[ℂ] X) (x : X) (i : ℕ) := (⇑U)^[i] x
lemma succ (U : X ≃ₗᵢ[ℂ] X) (x : X) (i : ℕ) :
    vec U x (i+1) = U (vec U x i) := Function.iterate_succ_apply' _ _ _
lemma shift (U : X ≃ₗᵢ[ℂ] X) (x : X) (i j k : ℕ) :
    ⟪vec U x (k+i),vec U x (k+j)⟫_ℂ = ⟪vec U x i,vec U x j⟫_ℂ := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.succ_add,Nat.succ_add,succ,succ,U.inner_map_map,ih]
structure Mark (N t : ℕ) (U : X ≃ₗᵢ[ℂ] X) (x : X) (D : Bool → X →ₗ[ℂ] Z) : Prop where
  pos : 0 < t
  seen : t ≤ N
  unit : ‖x‖ = 1
  read : ∀ p q, ⟪D false p,D false q⟫_ℂ + ⟪D true p,D true q⟫_ℂ = ⟪p,q⟫_ℂ
  before : ∀ i, i < t → D true (vec U x i) = 0
  after : ∀ j, t ≤ j → j ≤ N → D false (vec U x j) = 0
variable {U : X ≃ₗᵢ[ℂ] X} {x : X} {D : Bool → X →ₗ[ℂ] Z}
lemma across (m : Mark N t U x D) (i j : ℕ) (a : i < t) (b : t ≤ j) (c : j ≤ N) :
    ⟪vec U x i,vec U x j⟫_ℂ = 0 := by
  rw [← m.read,m.before i a,m.after j b c];simp
theorem lag (m : Mark N t U x D) {k : ℕ} (p : 0 < k) (r : k ≤ N) :
    ⟪vec U x 0,vec U x k⟫_ℂ = 0 := by
  have a := m.pos
  have b := m.seen
  rw [← shift U x 0 k (t-k)]
  exact across m _ _ (by omega) (by omega) (by omega)
lemma later (m : Mark N t U x D) {i j : ℕ} (e : i < j) (c : j ≤ N) :
    ⟪vec U x i,vec U x j⟫_ℂ = 0 := by
  simpa only [Nat.add_zero,Nat.add_sub_of_le e.le] using
    (shift U x 0 (j-i) i).trans (lag m (by omega) (by omega))
theorem ages (m : Mark N t U x D) :
    Pairwise fun i j : Fin (N+1) => ⟪vec U x i.val,vec U x j.val⟫_ℂ = 0 := by
  intro i j ne
  rcases lt_or_gt_of_ne ne with l|g
  · exact later m l (by omega)
  · exact inner_eq_zero_symm.mp (later m g (by omega))
lemma norm (U : X ≃ₗᵢ[ℂ] X) (x : X) (i : ℕ) : ‖vec U x i‖ = ‖x‖ := by
  induction i with
  | zero => rfl
  | succ i ih => rw [succ,U.norm_map,ih]
theorem lower [FiniteDimensional ℂ X] (m : Mark N t U x D) :
    N+1 ≤ finrank ℂ X := by
  have nz (i : Fin (N+1)) : vec U x i.val ≠ 0 := by
    intro e
    have k := (norm U x i.val).trans m.unit
    simp [e] at k
  have l := (linearIndependent_of_ne_zero_of_inner_eq_zero nz (ages m)).fintype_card_le_finrank
  simpa only [Fintype.card_fin] using l
abbrev H (N : ℕ) := EuclideanSpace ℂ (Fin (N+1))
def rot (N : ℕ) : H N ≃ₗᵢ[ℂ] H N :=
  LinearIsometryEquiv.piLpCongrLeft 2 ℂ ℂ (Equiv.addRight 1)
def start (N : ℕ) : H N := EuclideanSpace.single 0 1
lemma tick (i : ℕ) (hi : i ≤ N) :
    vec (rot N) (start N) i = EuclideanSpace.single (⟨i,by omega⟩ : Fin (N+1)) 1 := by
  induction i with
  | zero => rfl
  | succ i ih =>
    rw [succ,ih (by omega)]
    unfold rot
    rw [EuclideanSpace.piLpCongrLeft_single]
    congr 1
    apply Fin.ext
    change ((⟨i,by omega⟩ : Fin (N+1)) + 1).val = _
    rw [Fin.val_add_one]
    simp [Fin.ext_iff,show i ≠ N by omega]
def test (N t : ℕ) : Bool → H N →ₗ[ℂ] H N :=
  Seven.mask (fun i (_ : Unit) => decide (t ≤ i.val)) ()
lemma right (i : ℕ) (hi : i ≤ N) (b : Bool) (wrong : decide (t ≤ i) ≠ b) :
    test N t b (vec (rot N) (start N) i) = 0 := by
  rw [tick i hi]
  ext j
  by_cases e : j = (⟨i,by omega⟩ : Fin (N+1))
  · subst j;simp [test,Seven.mask,wrong]
  · simp [test,Seven.mask,e]
theorem upper (p : 0 < t) (b : t ≤ N) :
    Mark N t (rot N) (start N) (test N t) ∧ finrank ℂ (H N) = N+1 := by
  refine ⟨⟨p,b,by simp [start],?_,?_,?_⟩,by simp [H]⟩
  · exact (Seven.attains (fun i : Fin (N+1) => fun _ : Unit => decide (t ≤ i.val))).iso ()
  · intro i hi;exact right i (by omega) true (by simp [hi])
  · intro i hi h;exact right i h false (by simp [hi])
theorem impossible [FiniteDimensional ℂ X] (e : 0 < t) :
    ¬∀ n, t ≤ n → Mark n t U x D := by
  intro h
  have k := lower (h (t + finrank ℂ X) (by omega))
  omega
-- audit lines
#print axioms succ
#print axioms shift
#print axioms across
#print axioms lag
#print axioms later
#print axioms ages
#print axioms norm
#print axioms lower
#print axioms tick
#print axioms right
#print axioms upper
#print axioms impossible
end Age
end
end

/- Recurrence -/
section
open Module Filter
noncomputable section
namespace Again
variable {X : Type} [MetricSpace X]
def Homogeneous (v : ℕ → X) := ∀ i j k, dist (v (i+k)) (v (j+k)) = dist (v i) (v j)
theorem returns {v : ℕ → X} (h : Homogeneous v) {C : Set X} (compact : IsCompact C)
    (bound : ∀ i, v i ∈ C) (t L : ℕ) (ε : ℝ) (pos : 0 < ε) :
    ∃ j ≥ L, dist (v j) (v t) < ε := by
  obtain ⟨y,_,f,inc,lim⟩ := compact.tendsto_subseq bound
  obtain ⟨n,b⟩ := Metric.tendsto_atTop.mp lim (ε/2) (by linarith)
  let a := f n
  let z := f (n+a+L)
  have big : a+L ≤ z := by
    have p := inc.id_le (n+a+L)
    change n+a+L ≤ z at p
    omega
  have u : dist (v a) y < ε/2 := b n le_rfl
  have w : dist (v z) y < ε/2 := b (n+a+L) (by omega)
  have d : dist (v z) (v a) < ε := by
    have j := dist_triangle (v z) y (v a)
    rw [dist_comm y] at j
    linarith
  refine ⟨z-a+t,by omega,?_⟩
  have eq := h (z-a) 0 a
  rw [Nat.sub_add_cancel (by omega),zero_add] at eq
  have q := h (z-a) 0 t
  rw [zero_add] at q
  rwa [q,← eq]
theorem noGap {v : ℕ → X} (h : Homogeneous v) {C : Set X} (compact : IsCompact C)
    (bound : ∀ i, v i ∈ C) (f : X → ℝ) (cont : Continuous f)
    (t L : ℕ) (b : ℝ) (large : ∀ j ≥ L, b ≤ f (v j)) : b ≤ f (v t) := by
  by_contra! lt
  obtain ⟨δ,pos,d⟩ := Metric.continuous_iff.mp cont (v t) (b-f (v t)) (by linarith)
  obtain ⟨j,jL,near⟩ := returns h compact bound t L δ pos
  have e := d (v j) near
  rw [Real.dist_eq] at e
  linarith [(abs_lt.mp e).2,large j jL]
theorem constant {v : ℕ → X} (h : Homogeneous v) {C : Set X} (compact : IsCompact C)
    (bound : ∀ i, v i ∈ C) (f : X → ℝ) (cont : Continuous f)
    (mono : Monotone (fun i => f (v i))) (i j : ℕ) : f (v i) = f (v j) :=
  le_antisymm (noGap h compact bound f cont j i _ (fun _ a => mono a))
    (noGap h compact bound f cont i j _ (fun _ a => mono a))
section quantum
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
variable (U : H ≃ₗᵢ[ℂ] H) (x : H)
lemma invariant : Homogeneous (Age.vec U x) := by
  intro i j k
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [← Nat.add_assoc,← Nat.add_assoc,Age.succ,Age.succ,U.isometry.dist_eq,ih]
lemma bounded (i : ℕ) : Age.vec U x i ∈ Metric.closedBall 0 ‖x‖ := by
  rw [Metric.mem_closedBall,dist_zero_right,Age.norm]
variable [FiniteDimensional ℂ H]
theorem noDurableBias (D : H →ₗ[ℂ] H) (t L : ℕ) (p : ℝ)
    (strong : ∀ j ≥ L, p ≤ ‖D (Age.vec U x j)‖^2) : p ≤ ‖D (Age.vec U x t)‖^2 :=
  noGap (invariant U x) (isCompact_closedBall 0 ‖x‖) (bounded U x)
    (fun y => ‖D y‖^2) (D.continuous_of_finiteDimensional.norm.pow 2) t L p strong
theorem noArrow (D : H →ₗ[ℂ] H)
    (mono : Monotone (fun n => ‖D (Age.vec U x n)‖^2)) (i j : ℕ) :
    ‖D (Age.vec U x i)‖^2 = ‖D (Age.vec U x j)‖^2 :=
  constant (invariant U x) (isCompact_closedBall 0 ‖x‖) (bounded U x)
    (fun y => ‖D y‖^2) (D.continuous_of_finiteDimensional.norm.pow 2) mono i j
end quantum
-- audit lines
#print axioms returns
#print axioms noGap
#print axioms constant
#print axioms invariant
#print axioms bounded
#print axioms noDurableBias
#print axioms noArrow
end Again
end
end

/- Origin -/
section
open ConfinementClock Centers
namespace Origin
abbrev Signal := Option Bool
def move (q : Triple) (s : Signal) := match s with
  | none => q
  | some b => update q b
def route (i : V) (s : Signal) := match s with
  | none => i
  | some b => step i b
def swap (q : Triple) : Triple := (q.2.1,q.1,q.2.2)
def mirror (i : V) : V := -i
def Flip (s : Signal) := s.map Bool.not
theorem covariant : (∀ i s, mirror (route i s) = route (mirror i) (Flip s)) ∧
    (∀ q s, swap (move q s) = move (swap q) (Flip s)) := by decide +kernel
def Policy := V → Triple → Signal
def equivariant (f : Policy) := ∀ i q, f (mirror i) (swap q) = Flip (f i q)
theorem silence (f : Policy) (h : equivariant f) : f 0 full = none := by
  have a := h 0 full
  rw [show mirror 0 = 0 by rfl,show swap full = full by rfl] at a
  exact (by decide +kernel : ∀ s, s = Flip s → s = none) _ a
def advance (f : Policy) (z : V × Triple) :=
  (route z.1 (f z.1 z.2),move z.2 (f z.1 z.2))
theorem dormant (f : Policy) (h : f 0 full = none) (n : ℕ) :
    (advance f)^[n] (0,full) = (0,full) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply',ih]
    simp [advance,h,route,move]
theorem still : equivariant (fun _ _ => none) := by intro i q;rfl
theorem first (q : Triple) (s : Signal) : move q s = full ↔ q = full ∧ s = none :=
  (by decide +kernel : ∀ q s, move q s = full ↔ q = full ∧ s = none) q s
def active (f : Policy) : Bool := (f 0 full).isSome
theorem alternatives (f : Policy) :
    (∀ n, (advance f)^[n] (0,full) = (0,full)) ∨
    (∀ n, ((advance f)^[n+1] (0,full)).2 ≠ full) := by
  cases h : f 0 full with
  | none => exact .inl (dormant f h)
  | some b =>
    right
    intro n
    induction n with
    | zero =>
      change move full (f 0 full) ≠ full
      simp [first,h]
    | succ n ih =>
      rw [Function.iterate_succ_apply']
      intro e
      exact ih ((first _ _).mp e).1
-- Same two nondegenerate pairings and same initial preparation.
def physical (_ : Policy) := (Return.pairing, (0 : V),full)
theorem decision {A : Type} (r : Policy → A) :
    Return.solve (fun f => (physical f,r f)) active ↔
      ∀ f g, r f = r g → active f = active g := by
  unfold Return.solve
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h f g e => h f g (Prod.ext rfl e),
    fun h f g e => h f g (congrArg Prod.snd e)⟩
def constant (s : Signal) : Policy := fun _ _ => s
theorem uncertified : ¬ Return.solve physical active := by
  unfold Return.solve
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro e
  exact Bool.false_ne_true (e (constant none) (constant (some false)) rfl)
theorem bit {A : Type} [Fintype A] (r : Policy → A)
    (h : Return.solve (fun f => (physical f,r f)) active) : 2 ≤ Fintype.card A := by
  let f : Bool → Policy := fun b => constant (if b then some false else none)
  have a (b) : active (f b) = b := by cases b <;> rfl
  have inj : Function.Injective (fun b => r (f b)) := by
    intro b c v
    exact (a b).symm.trans (((decision r).mp h _ _ v).trans (a c))
  simpa using Fintype.card_le_of_injective _ inj
theorem oneBit : Return.solve (fun f => (physical f,active f)) active :=
  (decision _).mpr (fun _ _ h => h)
theorem portRead (b : Bool) : (move full (some b)).1 = b := by cases b <;> rfl
theorem exchange {A : Type} (r : Bool → A) :
    Return.solve r (fun b => move full (some b)) ↔ Function.Injective r := by
  unfold Return.solve
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h i j e => (portRead i).symm.trans
    ((congrArg Prod.fst (h i j e)).trans (portRead j)),fun h _ _ e => congrArg (fun b => move full (some b)) (h e)⟩
-- No clock or external label in this transition system.
structure Device (X : Type) where
  run : X → X
  send : X → Signal
  site : X → V
  view : X → Triple
  sites : ∀ x, site (run x) = route (site x) (send x)
  record : ∀ x, view (run x) = move (view x) (send x)
def rank (q : Triple) : ℕ := q.1.toNat + q.2.1.toNat + q.2.2.toNat
theorem drop : ∀ q s, rank (move q s) ≤ rank q := by decide +kernel
theorem irreversible {X : Type} (M : Device X) (x : X) (n : ℕ)
    (h : M.send x ≠ none) : M.view (M.run^[n+1] x) ≠ full := by
  induction n with
  | zero =>
    change M.view (M.run x) ≠ full
    rw [M.record];exact fun e => h ((first _ _).mp e).2
  | succ n ih =>
    rw [Function.iterate_succ_apply',M.record]
    exact fun e => ih ((first _ _).mp e).1
theorem closed {X : Type} [Fintype X] (M : Device X) (rev : Function.Bijective M.run)
    (x : X) : rank (M.view (M.run x)) = rank (M.view x) := by
  let a := fun y => rank (M.view y)
  have sum : ∑ y, a (M.run y) = ∑ y, a y := Equiv.sum_comp (Equiv.ofBijective M.run rev) a
  have le (y) : a (M.run y) ≤ a y := by dsimp [a];rw [M.record];apply drop
  exact (Finset.sum_eq_sum_iff_of_le (fun y _ => le y)).mp sum x (Finset.mem_univ _)
theorem noStart {X : Type} [Fintype X] (M : Device X) (rev : Function.Bijective M.run)
    (x : X) (h : M.view x = full) : M.send x = none := by
  have a := closed M rev x
  rw [M.record,h] at a
  exact (by decide +kernel : ∀ s, rank (move full s) = rank full → s = none) _ a
def runner : Device V where
  run i := step i false
  send _ := some false
  site i := i
  view _ := (false,true,true)
  sites _ := rfl
  record _ := rfl
theorem motion : Function.Bijective runner.run ∧
    ∀ i, runner.run i ≠ i ∧ runner.view (runner.run i) = runner.view i ∧
      Centers.any (runner.view i) = true :=
  ⟨(show Function.Involutive runner.run from (Return.pairing false).involutive).bijective,
    fun i => ⟨(Return.pairing false).noFixed i,rfl,rfl⟩⟩
-- audit lines
#print axioms covariant
#print axioms silence
#print axioms dormant
#print axioms still
#print axioms first
#print axioms alternatives
#print axioms decision
#print axioms uncertified
#print axioms bit
#print axioms oneBit
#print axioms portRead
#print axioms exchange
#print axioms drop
#print axioms irreversible
#print axioms closed
#print axioms noStart
#print axioms motion
end Origin
end

/- Line -/
section
open ConfinementClock Centers Origin
namespace Line
abbrev X := ℤ × Bool
def pair (b : Bool) (x : X) : X := ((if b then 1 else 0)-x.1,!x.2)
theorem perfect (b : Bool) : Function.Involutive (pair b) ∧ ∀ x, pair b x ≠ x := by
  constructor
  · rintro ⟨m,c⟩;simp [pair]
  · rintro ⟨m,c⟩;simp [pair]
def roll (x : X) := pair true (pair false x)
theorem shift (x : X) : roll x = (x.1+1,x.2) := by
  rcases x with ⟨m,c⟩;simp [roll,pair];ring
theorem reversible : Function.Bijective roll :=
  (perfect true).1.bijective.comp (perfect false).1.bijective
def sign (n : ℤ) (c : Bool) := if c then -n else n
def trans (n : ℤ) (x : X) : X := (x.1 + sign n x.2, x.2)
def flip (x : X) : X := (x.1,!x.2)
def sym (u : X → X) : Prop :=
  Function.Bijective u ∧ ∀ b x, u (pair b x) = pair b (u x)
theorem translation (n : ℤ) : sym (trans n) := by
  have inv (k : ℤ) : Function.LeftInverse (trans (-k)) (trans k) := by
    rintro ⟨m,c⟩;cases c <;> simp [trans,sign]
  constructor
  · exact ⟨(inv n).injective,(show Function.RightInverse (trans (-n)) (trans n) by
       intro x;simpa using inv (-n) x).surjective⟩
  · rintro b ⟨m,c⟩;cases c <;> simp [pair,trans,sign] <;> omega
theorem reflects : sym flip := by
  have h : Function.Involutive flip := by intro x;simp [flip]
  exact ⟨h.bijective,fun _ _ => rfl⟩
theorem noOrigin {Y : Type} (r : X → Y) (natural : ∀ u, sym u → ∀ x, r (u x) = r x)
    (x y : X) : r x = r y := by
  have a (z : X) : r z = r (0,false) := by
    rcases z with ⟨m,c⟩
    have v := natural _ (translation m) (0,false)
    change r (0 + m,false) = _ at v
    rw [zero_add] at v
    cases c
    · exact v
    · exact (natural _ reflects (m,false)).trans v
  exact (a x).trans (a y).symm
-- Marking chooses the cut between -1 and 0. The formulas supply no time input.
def signal (x : X) : Signal := if x.1 < -1 then none else some x.2
def mark (x : X) : Triple := if x.1 < 0 then full else update full x.2
def location (x : X) : V := if x.1 < 0 ∨ x.1 % 2 = 1 then 0 else step 0 x.2
theorem sites (x : X) : location (roll x) = route (location x) (signal x) := by
  rcases x with ⟨m,c⟩
  rw [shift]
  by_cases a : m < -1
  · simp [signal,location,a,show m < 0 by omega,show m+1 < 0 by omega,route]
  by_cases b : m < 0
  · have eq : m = -1 := by omega
    subst m;simp [signal,location,route]
  have z : ¬m+1 < 0 := by omega
  by_cases d : m % 2 = 1
  · simp [location,signal,a,b,z,d,show (m+1)%2 ≠ 1 by omega,route]
  · simp [location,signal,a,b,z,d,show (m+1)%2 = 1 by omega,route,back]
theorem writes (x : X) : mark (roll x) = move (mark x) (signal x) := by
  rcases x with ⟨m,c⟩
  rw [shift]
  by_cases a : m < -1
  · simp [signal,mark,a,show m < 0 by omega,show m+1 < 0 by omega,move]
  by_cases b : m < 0
  · have eq : m = -1 := by omega
    subst m;simp [signal,mark,move]
  · cases c <;> simp [signal,mark,move,a,b,show ¬m+1 < 0 by omega] <;> rfl
def system : Device X := ⟨roll,signal,location,mark,sites,writes⟩
def quiet : Device X := ⟨roll,fun _ => none,fun _ => 0,fun _ => full,fun _ => rfl,fun _ => rfl⟩
theorem moving : ∀ x, quiet.run x ≠ x ∧ quiet.view x = full := by
  intro x
  refine ⟨?_,rfl⟩
  change roll x ≠ x
  rw [shift];intro e
  have h : x.1+1 = x.1 := congrArg Prod.fst e
  omega
def birth (k : ℕ) (c : Bool) : X := (-(k:ℤ),c)
theorem orbit (i : ℕ) (x : X) : roll^[i] x = (x.1+i,x.2) := by
  induction i with
  | zero => simp
  | succ n ih =>
    rw [Function.iterate_succ_apply',shift,ih]
    simp [add_assoc]
theorem program (k i : ℕ) (c : Bool) :
    system.view (system.run^[i] (birth k c)) = if i < k then full else update full c := by
  change mark (roll^[i] (birth k c)) = _
  rw [orbit]
  simp only [mark,birth]
  simp only [show (-(k:ℤ) + i < 0) ↔ i < k by omega]
def profile (k i : ℕ) := system.view (system.run^[i] (birth (k+1) false))
theorem unchanged (k : ℕ) : location (birth (k+1) false) = 0 ∧ profile k 0 = full := by
  unfold profile;rw [program]
  exact ⟨ite_eq_left (Or.inl (by simp [birth];omega)),by simp⟩
theorem separates : Function.Injective profile := by
  have diff (k l : ℕ) (h : k < l) : profile k ≠ profile l := by
    intro e
    have g := congrFun e (k+1)
    unfold profile at g
    rw [program,program,ite_eq_right (by omega),ite_eq_left (by omega)] at g
    exact (by decide +kernel : update full false ≠ full) g
  intro i j e
  exact le_antisymm (le_of_not_gt (fun h => diff j i h e.symm)) (le_of_not_gt (fun h => diff i j h e))
theorem forecast {Y : Type} (tag : ℕ → Y) :
    Return.solve (fun k => (location (birth (k+1) false),profile k 0,tag k)) profile ↔
    Function.Injective tag := by
  unfold Return.solve
  rw [Obelisk.recovery_iff_constant_on_fibres]
  refine ⟨?_,fun inj _ _ e => congrArg profile (by exact inj (congrArg (fun z => z.2.2) e))⟩
  intro h k l e
  apply separates
  apply h
  rw [(unchanged k).1,(unchanged k).2,(unchanged l).1,(unchanged l).2,e]
theorem unbounded {Y : Type} [Finite Y] (tag : ℕ → Y) :
    ¬ Return.solve (fun k => (location (birth (k+1) false),profile k 0,tag k)) profile :=
  fun h => not_injective_infinite_finite tag ((forecast tag).mp h)
theorem sufficient : Return.solve (fun k => (location (birth (k+1) false),profile k 0,k)) profile :=
  (forecast id).mpr Function.injective_id
-- audit lines
#print axioms perfect
#print axioms shift
#print axioms reversible
#print axioms translation
#print axioms reflects
#print axioms noOrigin
#print axioms sites
#print axioms writes
#print axioms moving
#print axioms orbit
#print axioms program
#print axioms unchanged
#print axioms separates
#print axioms forecast
#print axioms unbounded
#print axioms sufficient
end Line
end

/- Event -/
section
open Module Centers Origin
open scoped InnerProductSpace
namespace Event
variable {X : Type} (M : Device X) (a : X)
def blank (i : ℕ) := M.view (M.run^[i] a) = full
def writes (k : ℕ) := blank M a k ∧ M.send (M.run^[k] a) ≠ none
lemma backwards {k i : ℕ} (b : blank M a k) (le : i ≤ k) : blank M a i := by
  induction k with
  | zero => rwa [show i = 0 by omega]
  | succ k ih =>
    by_cases e : i = k+1
    · exact e.symm ▸ b
    apply ih _ (by omega)
    unfold blank at b
    rw [Function.iterate_succ_apply',M.record] at b
    exact ((Origin.first _ _).mp b).1
theorem threshold {k : ℕ} (e : writes M a k) (i : ℕ) :
    blank M a i ↔ i < k+1 := by
  refine ⟨?_,fun le => backwards M a e.1 (by omega)⟩
  intro b
  by_contra! ge
  have n := irreversible M (M.run^[k] a) (i-k-1) e.2
  rw [← Function.iterate_add_apply,show i-k-1+1+k = i by omega] at n
  exact n b
theorem unique {k l : ℕ} (u : writes M a k) (v : writes M a l) : k = l := by
  have h := (threshold M a u l).mp v.1
  have g := (threshold M a v k).mp u.1
  omega
theorem scheduled (k : ℕ) (b : Bool) :
    writes Line.system (Line.birth (k+1) b) k := by
  constructor
  · unfold blank;rw [Line.program,ite_eq_left (by omega)]
  · change Line.signal (Line.roll^[k] (Line.birth (k+1) b)) ≠ none
    rw [Line.orbit]
    simp [Line.signal,Line.birth]
theorem undecided (k : ℕ) (b : Bool) :
    Line.quiet.run = Line.system.run ∧
    (∀ n, blank Line.quiet (Line.birth (k+1) b) n) ∧
    (∀ i, blank Line.system (Line.birth (k+1) b) i ↔ i < k+1) :=
  ⟨rfl,fun _ => rfl,threshold _ _ (scheduled k b)⟩
section quantum
variable {H Z : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
  [NormedAddCommGroup Z] [InnerProductSpace ℂ Z]
structure Exact (N : ℕ) (U : H ≃ₗᵢ[ℂ] H) (x : H) (D : Bool → H →ₗ[ℂ] Z) : Prop where
  unit : ‖x‖ = 1
  read : ∀ p q, ⟪D false p,D false q⟫_ℂ + ⟪D true p,D true q⟫_ℂ = ⟪p,q⟫_ℂ
  blankPort : ∀ i, i ≤ N → blank M a i → D true (Age.vec U x i) = 0
  usedPort : ∀ i, i ≤ N → ¬ blank M a i → D false (Age.vec U x i) = 0
variable {U : H ≃ₗᵢ[ℂ] H} {x : H} {D : Bool → H →ₗ[ℂ] Z} {N k : ℕ}
theorem equivalence (e : writes M a k) (seen : k < N) :
    Exact M a N U x D ↔ Age.Mark N (k+1) U x D := by
  constructor
  · intro h
    refine ⟨by omega,seen,h.unit,h.read,?_,?_⟩
    · intro i b;exact h.blankPort i (by omega) ((threshold M a e i).mpr b)
    · intro i b c;exact h.usedPort i c (fun p => by have := (threshold M a e i).mp p;omega)
  · intro h
    refine ⟨h.unit,h.read,?_,?_⟩
    · intro i _ p;exact h.before i ((threshold M a e i).mp p)
    · intro i c p
      rw [threshold M a e] at p
      exact h.after i (by omega) c
theorem minimum [FiniteDimensional ℂ H] (e : writes M a k) (seen : k < N)
    (h : Exact M a N U x D) : N+1 ≤ finrank ℂ H :=
  Age.lower ((equivalence M a e seen).mp h)
theorem realize (e : writes M a k) (seen : k < N) :
    Exact M a N (Age.rot N) (Age.start N) (Age.test N (k+1)) ∧
      finrank ℂ (Age.H N) = N+1 := by
  rw [equivalence M a e seen]
  exact Age.upper (by omega) seen
theorem allDepths [FiniteDimensional ℂ H] (e : writes M a k) :
    ¬∀ n, Exact M a n U x D := by
  intro all
  have h := minimum M a e (show k < k + finrank ℂ H + 1 by omega) (all _)
  omega
end quantum
-- audit lines
#print axioms backwards
#print axioms threshold
#print axioms unique
#print axioms scheduled
#print axioms undecided
#print axioms equivalence
#print axioms minimum
#print axioms realize
#print axioms allDepths
end Event
end

/- PairCost -/
section
open Module Age Origin Centers
open scoped InnerProductSpace
noncomputable section
namespace PairCost
variable {X Z : Type} [NormedAddCommGroup X] [InnerProductSpace ℂ X]
  [NormedAddCommGroup Z] [InnerProductSpace ℂ Z]
-- Two possible internal signs, a common time-independent evolution, and fixed probes.
-- A and B ask whether the register is used and whether its first coordinate is 1.
structure Shows (N k : ℕ) (U : X ≃ₗᵢ[ℂ] X) (x : Bool → X)
    (A B : Bool → X →ₗ[ℂ] Z) : Prop where
  seen : k < N
  flag : ∀ b, Event.Exact Line.system (Line.birth (k+1) b) N U (x b) A
  read : ∀ p q, ⟪B false p,B false q⟫_ℂ + ⟪B true p,B true q⟫_ℂ = ⟪p,q⟫_ℂ
  first : ∀ b i, i ≤ N →
    B (!(Line.system.view (Line.system.run^[i] (Line.birth (k+1) b))).1) (vec U (x b) i) = 0
variable {U : X ≃ₗᵢ[ℂ] X} {x : Bool → X} {A B : Bool → X →ₗ[ℂ] Z} {N k : ℕ}
lemma translated (U : X ≃ₗᵢ[ℂ] X) (x y : X) (i j n : ℕ) :
    ⟪vec U x (i+n),vec U y (j+n)⟫_ℂ = ⟪vec U x i,vec U y j⟫_ℂ := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [← Nat.add_assoc,← Nat.add_assoc,Age.succ,Age.succ,U.inner_map_map,ih]
lemma elapsed (h : Shows N k U x A B) (b : Bool) : Mark N (k+1) U (x b) A :=
  (Event.equivalence _ _ (Event.scheduled k b) h.seen).mp (h.flag b)
lemma cross (h : Shows N k U x A B) (b c : Bool) (i j : ℕ) (a : i < j) (e : j ≤ N) :
    ⟪vec U (x b) i,vec U (x c) j⟫_ℂ = 0 := by
  have seen := h.seen
  let r := k+1-(j-i)
  have z : ⟪vec U (x b) (0+r),vec U (x c) (j-i+r)⟫_ℂ = 0 := by
    rw [← (h.flag b).read]
    rw [(elapsed h b).before _ (by unfold r;omega),(elapsed h c).after _ (by unfold r;omega)
      (by unfold r;omega)];simp
  rw [translated] at z
  have w := translated U (x b) (x c) 0 (j-i) i
  rw [zero_add,Nat.sub_add_cancel a.le] at w
  exact w.trans z
lemma distinguish (h : Shows N k U x A B) (b c : Bool) (ne : b ≠ c) (i : ℕ) :
    ⟪vec U (x b) i,vec U (x c) i⟫_ℂ = 0 := by
  have z (a : Bool) : B (!a) (vec U (x a) (k+1)) = 0 := by
    have g := h.first a (k+1) h.seen
    rw [Line.program,ite_eq_right (lt_irrefl _),show (update full a).1 = a by cases a <;> rfl] at g
    exact g
  have zz : ⟪vec U (x b) (k+1),vec U (x c) (k+1)⟫_ℂ = 0 := by
    rw [← h.read]
    cases b <;> cases c <;> first | exact (ne rfl).elim | simp [show B true (vec U (x false) (k+1)) = 0 from z false,show B false (vec U (x true) (k+1)) = 0 from z true]
  have eq (n) : ⟪vec U (x b) n,vec U (x c) n⟫_ℂ = ⟪x b,x c⟫_ℂ := by
    simpa only [zero_add,vec,Function.iterate_zero_apply] using translated U (x b) (x c) 0 0 n
  exact (eq i).trans ((eq (k+1)).symm.trans zz)
abbrev Slot (N : ℕ) := Bool × Fin (N+1)
theorem lower [FiniteDimensional ℂ X] (h : Shows N k U x A B) :
    2*(N+1) ≤ finrank ℂ X := by
  let u : Slot N → X := fun s => vec U (x s.1) s.2.val
  have nz (s) : u s ≠ 0 := by
    intro e
    have a := (Age.norm U (x s.1) s.2.val).trans (h.flag s.1).unit
    change ‖u s‖ = 1 at a
    simp [e] at a
  have o : Pairwise fun i j => ⟪u i,u j⟫_ℂ = 0 := by
    rintro ⟨b,i⟩ ⟨c,j⟩ ne
    rcases lt_trichotomy i j with a|a|a
    · exact cross h b c i j a (by omega)
    · subst j;exact distinguish h b c (fun e => ne (by rw [e])) i
    · exact inner_eq_zero_symm.mp (cross h c b j i a (by omega))
  simpa [Slot] using (linearIndependent_of_ne_zero_of_inner_eq_zero nz o).fintype_card_le_finrank
abbrev Space (N : ℕ) := EuclideanSpace ℂ (Slot N)
def turn (N : ℕ) : Space N ≃ₗᵢ[ℂ] Space N :=
  LinearIsometryEquiv.piLpCongrLeft 2 ℂ ℂ (Equiv.prodCongr (Equiv.refl Bool) (Equiv.addRight 1))
def input (N : ℕ) (b : Bool) : Space N := EuclideanSpace.single (b,0) 1
lemma turnStep (b : Bool) (i : ℕ) (hi : i ≤ N) :
    vec (turn N) (input N b) i = EuclideanSpace.single ((b,⟨i,by omega⟩) : Slot N) 1 := by
  induction i with
  | zero => rfl
  | succ i ih =>
    rw [Age.succ,ih (by omega)]
    unfold turn
    rw [EuclideanSpace.piLpCongrLeft_single]
    congr 1
    apply Prod.ext
    · rfl
    apply Fin.ext
    change ((⟨i,by omega⟩ : Fin (N+1)) + 1).val = _
    rw [Fin.val_add_one]
    simp [Fin.ext_iff,show i ≠ N by omega]
def query (g : Slot N → Bool) := Seven.mask (fun s (_ : Unit) => g s) ()
lemma maskZero (g : Slot N → Bool) (b : Bool) (i : ℕ) (hi : i ≤ N)
    (a : Bool) (e : g (b,⟨i,by omega⟩) ≠ a) :
    query g a (vec (turn N) (input N b) i) = 0 := by
  rw [turnStep b i hi]
  ext j
  by_cases q : j = ((b,⟨i,by omega⟩) : Slot N)
  · subst j;simp [query,Seven.mask,e]
  · simp [query,Seven.mask,q]
def used (k : ℕ) (s : Slot N) := decide (k < s.2.val)
def sign (k : ℕ) (s : Slot N) := if k < s.2.val then s.1 else true
theorem upper (seen : k < N) :
    Shows N k (turn N) (input N) (query (used k)) (query (sign k)) ∧
      finrank ℂ (Space N) = 2*(N+1) := by
  refine ⟨⟨seen,?_,?_,?_⟩,by simp [Space,Slot]⟩
  · intro b
    rw [Event.equivalence _ _ (Event.scheduled k b) seen]
    refine ⟨by omega,seen,by simp [input],?_,?_,?_⟩
    · exact (Seven.attains (fun s : Slot N => fun _ : Unit => used k s)).iso ()
    · intro i h
      apply maskZero _ _ _ (by omega)
      simp [used];omega
    · intro i h h'
      apply maskZero _ _ _ h'
      simp [used];omega
  · exact (Seven.attains (fun s : Slot N => fun _ : Unit => sign k s)).iso ()
  · intro b i h
    apply maskZero _ _ _ h
    rw [Line.program]
    by_cases e : k < i
    · cases b <;> simp [sign,e,show ¬ i < k+1 by omega,update,full]
    · simp [sign,e,show i < k+1 by omega,full]
-- audit lines
#print axioms translated
#print axioms elapsed
#print axioms cross
#print axioms distinguish
#print axioms lower
#print axioms turnStep
#print axioms maskZero
#print axioms upper
end PairCost
end
end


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


section
namespace Direction
variable {X : Type} (P : X → Prop)
def safe (g : X → X) := ∀ x, P x → P (g x)
def writes (g : X → X) := ∃ x, ¬P x ∧ P (g x)
def arrow (g : X → X) := safe P g ∧ writes P g
def resets (j : X → X) (x : X) := P x ∧ ¬P (j x)
lemma powers {g : X → X} (h : safe P g) (n : ℕ) : safe P (g^[n]) := by
  induction n with
  | zero => exact fun _ p => p
  | succ n ih =>
    intro x e
    rw [Function.iterate_succ_apply'];exact h _ (ih x e)
lemma free (g : X → X) (bij : Function.Bijective g) (y : X)
    (np : ∀ n : ℕ, 0 < n → g^[n] y ≠ y) :
    Function.Injective (fun n : ℕ => g^[n] y) := by
  have e (i k : ℕ) (a : i < k) : g^[i] y ≠ g^[k] y := by
    intro h
    apply np (k-i) (by omega)
    apply bij.1.iterate i
    rw [← Function.iterate_add_apply,show i+(k-i)=k by omega,h]
  intro i k h
  exact le_antisymm (le_of_not_gt (fun a => e k i a h.symm))
    (le_of_not_gt (fun a => e i k a h))
-- The obstruction is uniform over every reversor, including both atomic pairings.
theorem infinity (g J : X → X) (bij : Function.Bijective g)
    (inv : Function.Involutive J) (mirror : ∀ x, g (J (g x)) = J x)
    (a : arrow P g) :
    ∃ y, Function.Injective (fun n : ℕ => g^[n] y) ∧
      ∀ n : ℕ, resets P J (g^[n] y) := by
  obtain ⟨h,x,old,new⟩ := a
  have flip (n : ℕ) (u : X) : g^[n] (J (g^[n] u)) = J u := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [Function.iterate_succ_apply,Function.iterate_succ_apply',mirror,ih]
  have used (n : ℕ) (pos : 0 < n) : P (g^[n] x) := by
    cases n with
    | zero => omega
    | succ i => rw [Function.iterate_succ_apply];exact powers P h i _ new
  have once (n : ℕ) (pos : 0 < n) : g^[n] x ≠ x := fun e => old (e ▸ used n pos)
  by_cases v : P (J x)
  · refine ⟨J x,free g bij _ ?_,?_⟩
    · intro n hn r
      have k := flip n (J x)
      rw [r,inv] at k;exact once n hn k
    · intro n
      refine ⟨powers P h n _ v,?_⟩
      intro b
      have q := powers P h n _ b
      rw [flip,inv] at q;exact old q
  · refine ⟨g x,free g bij _ ?_,?_⟩
    · intro n hn r
      apply once n hn
      apply bij.1
      rw [← Function.iterate_succ_apply' (f:=g),Function.iterate_succ_apply,r]
    · intro n
      rw [← Function.iterate_succ_apply]
      refine ⟨used _ (by omega),?_⟩
      intro b
      have q := powers P h (n+1) _ b
      rw [flip] at q;exact v q
theorem pairings (F : Bool → X → X) (h : Return.involutions F)
    (a : arrow P (Encounter.turn F)) (b : Bool) :
    ∃ y, Function.Injective (fun n : ℕ => (Encounter.turn F)^[n] y) ∧
      ∀ n, resets P (F b) ((Encounter.turn F)^[n] y) :=
  infinity P _ _ (Encounter.bijective F h) (h b) (fun x => Encounter.reflect F h x b) a
-- No reset as a consequence of robustness against a declared set of continuations.
variable (A : (X → X) → Prop)
def core (x : X) := ∀ f, A f → P (f x)
theorem invariant (close : ∀ f g, A f → A g → A (f ∘ g)) (u : X → X) (h : A u) :
    safe (core P A) u :=
  fun _ a f b => a _ (close f u b h)
theorem largest (has : A id) (Q : X → Prop) (contained : ∀ x, Q x → P x)
    (keep : ∀ f, A f → safe Q f) :
    (∀ x, Q x → core P A x) ∧ (∀ x, core P A x → P x) :=
  ⟨fun x a f b => contained _ (keep f b x a),fun _ a => a id has⟩
theorem asymmetric (close : ∀ f g, A f → A g → A (f ∘ g)) (has : A id)
    (f : X → X) (_hf : A f) (x : X) :
    (∃ Q, (∀ g, A g → safe Q g) ∧ ¬Q x ∧ Q (f x)) ↔
      ¬∃ g, A g ∧ g (f x) = x := by
  constructor
  · rintro ⟨Q,h,b,c⟩ ⟨g,a,e⟩
    exact b (e ▸ h g a _ c)
  · intro ne
    let Q (z : X) := ∃ g, A g ∧ g (f x) = z
    refine ⟨Q,?_,ne,⟨id,has,rfl⟩⟩
    rintro g a z ⟨k,b,rfl⟩
    exact ⟨g ∘ k,close _ _ a b,rfl⟩
#print axioms powers
#print axioms free
#print axioms infinity
#print axioms pairings
#print axioms invariant
#print axioms largest
#print axioms asymmetric
end Direction
end

section
namespace Dihedral
open Direction
variable {X : Type}
abbrev Perm (X : Type) := Equiv.Perm X
def holds (P : X → Prop) (g : Perm X) (k : ℤ) := safe P ⇑(g^k)
lemma identity (P : X → Prop) (g : Perm X) : holds P g 0 := by
  unfold holds;rw [zpow_zero];exact fun _ p => p
lemma add {P : X → Prop} {g : Perm X} {a b : ℤ}
    (ha : holds P g a) (hb : holds P g b) : holds P g (a+b) := by
  unfold holds;rw [zpow_add]
  exact fun _ h => ha _ (hb _ h)
lemma scale {P : X → Prop} {g : Perm X} {k : ℤ} (h : holds P g k) (n : ℕ) :
    holds P g ((n:ℤ)*k) := by
  induction n with
  | zero => simpa using identity P g
  | succ n ih => rw [Nat.cast_succ,add_mul,one_mul];exact add ih h
theorem signed {P : X → Prop} {g : Perm X} {k d : ℤ} (a : holds P g k)
    (w : writes P ⇑(g^k)) (b : holds P g d) (opposite : k*d < 0) : False := by
  have back : holds P g (-k) := by
    by_cases pos : 0 < k
    · have m : d < 0 := lt_of_not_ge (fun e => (not_lt_of_ge (mul_nonneg pos.le e)) opposite)
      have t := add (scale a (-d-1).toNat) (scale b k.toNat)
      rw [Int.toNat_of_nonneg (by omega : 0 ≤ -d-1),Int.toNat_of_nonneg pos.le,
        show (-d-1)*k+k*d = -k by ring] at t
      exact t
    · have m : 0 < d := lt_of_not_ge (fun e => (not_lt_of_ge
        (mul_nonneg_of_nonpos_of_nonpos (le_of_not_gt pos) e)) opposite)
      have t := add (scale a (d-1).toNat) (scale b (-k).toNat)
      rw [Int.toNat_of_nonneg (by omega : 0 ≤ d-1),Int.toNat_of_nonneg (by omega : 0 ≤ -k),
        show (d-1)*k+-k*d = -k by ring] at t
      exact t
  obtain ⟨x,l,r⟩ := w
  have q := back _ r
  rw [zpow_neg] at q
  change P ((g ^ k).symm ((g ^ k) x)) at q
  rw [Equiv.symm_apply_apply] at q
  exact l q
theorem positive {P : X → Prop} {g : Perm X} (h : arrow P g) (k : ℤ) :
    holds P g k ↔ 0 ≤ k := by
  have e : holds P g 1 := by unfold holds;rw [zpow_one];exact h.1
  constructor
  · intro a;by_contra! b
    exact signed e (by rw [zpow_one];exact h.2) a (by simpa using b)
  · intro a;simpa [Int.toNat_of_nonneg a] using scale e k.toNat
def port (F : Bool → X → X) (h : Return.involutions F) (b : Bool) : Perm X :=
  ⟨F b,F b,h b,h b⟩
variable (F : Bool → X → X) (h : Return.involutions F)
def rot := port F h true * port F h false
def odd (k : ℤ) := (rot F h)^k * port F h false
def eval : List Bool → Perm X
  | [] => 1
  | b::w => port F h b * eval w
lemma reflection (b : Bool) (k : ℤ) :
    port F h b * rot F h ^ k = rot F h ^ (-k) * port F h b := by
  have e : SemiconjBy (port F h b) (rot F h) (rot F h)⁻¹ := by
    apply Equiv.ext;intro x
    change F b (F true (F false x)) = F false (F true (F b x))
    cases b <;> simp [h true _]
  rw [zpow_neg,← inv_zpow];exact e.zpow_right k
lemma invol (b : Bool) : port F h b * port F h b = 1 := Equiv.ext (h b)
lemma normal (w : List Bool) : (∃ k : ℤ, eval F h w = rot F h ^ k) ∨
    (∃ k, eval F h w = odd F h k) := by
  induction w with
  | nil => left;exact ⟨0,by rw [eval,zpow_zero]⟩
  | cons b w ih =>
    have head : ∃ d : ℤ, port F h b = rot F h ^ d * port F h false := by
      cases b
      · exact ⟨0,by rw [zpow_zero,one_mul]⟩
      · exact ⟨1,by rw [zpow_one,rot,mul_assoc,invol,mul_one]⟩
    obtain ⟨d,t⟩ := head
    rcases ih with ⟨k,hk⟩|⟨k,hk⟩
    · right;refine ⟨d + -k,?_⟩
      rw [eval,hk,t,mul_assoc,reflection,← mul_assoc,← zpow_add];rfl
    · left;refine ⟨d + -k,?_⟩
      rw [eval,hk,odd,t,← mul_assoc,mul_assoc _ (port F h false),reflection,← mul_assoc,
        mul_assoc,invol,mul_one,zpow_add]
theorem oddInvolution (k : ℤ) : Function.Involutive (odd F h k) := by
  have eq : odd F h k * odd F h k = 1 := by
    unfold odd
    rw [← mul_assoc,mul_assoc _ (port F h false),reflection,← mul_assoc,
      mul_assoc,invol,mul_one,← zpow_add,add_neg_cancel,zpow_zero]
  exact fun u => DFunLike.congr_fun eq u
lemma reverses (k z : ℤ) (x : X) :
    (rot F h ^ z) (odd F h k ((rot F h ^ z) x)) = odd F h k x := by
  have eq : rot F h ^ z * odd F h k * rot F h ^ z = odd F h k := by
    unfold odd
    rw [mul_assoc, mul_assoc,reflection,← mul_assoc,← mul_assoc,← zpow_add,← zpow_add,
      show z+k+ -z=k by omega]
  exact DFunLike.congr_fun eq x
theorem everyReflection (P : X → Prop) (z : ℤ) (a : arrow P ⇑(rot F h ^ z)) (k : ℤ) :
    ∃ y, Function.Injective (fun n : ℕ => (⇑(rot F h ^ z))^[n] y) ∧
      ∀ n, resets P (odd F h k) ((⇑(rot F h ^ z))^[n] y) :=
  infinity P _ _ (rot F h ^ z).bijective (oddInvolution F h k) (reverses F h k z) a
theorem exactMenu (P : X → Prop) (a : arrow P (rot F h)) (w : List Bool) :
    safe P (eval F h w) ↔ ∃ k : ℤ, 0 ≤ k ∧ eval F h w = rot F h ^ k := by
  constructor
  · intro p
    rcases normal F h w with ⟨k,e⟩ | ⟨k,e⟩
    · rw [e] at p;exact ⟨k,(positive a k).mp p,e⟩
    · obtain ⟨y,_,reset⟩ := everyReflection F h P 1 (by rw [zpow_one];exact a) k
      rw [e] at p
      exact ((reset 0).2 (p _ (reset 0).1)).elim
  · rintro ⟨k,e,t⟩;rw [t];exact (positive a k).mpr e
#print axioms identity
#print axioms add
#print axioms scale
#print axioms signed
#print axioms positive
#print axioms reflection
#print axioms invol
#print axioms normal
#print axioms oddInvolution
#print axioms reverses
#print axioms everyReflection
#print axioms exactMenu
end Dihedral
end

section
namespace Register
open Twin Extension
abbrev H := Line.X
abbrev State := H × Registers
def hot : Registers := (1,1)
lemma distinct : hot ≠ blank := by decide +kernel
def J (b : Bool) (p : State) : State :=
  if p.2 = blank then (Line.pair b p.1,p.2) else (Line.flip p.1,p.2)
theorem perfect (b : Bool) : Function.Involutive (J b) ∧ ∀ p, J b p ≠ p := by
  constructor
  · rintro ⟨z,p⟩
    by_cases e : p = blank
    · simp [J,e,(Line.perfect b).1 _]
    · rcases z with ⟨m,c⟩;simp [J,e,Line.flip]
  · rintro ⟨z,p⟩
    by_cases e : p = blank
    · simp [J,e,(Line.perfect b).2 z]
    · rcases z with ⟨m,c⟩;simp [J,e,Line.flip]
def shift (k : ℤ) (z : H) : H := (z.1+k,z.2)
def move (k : ℤ) (p : State) : State :=
  if p.2 = blank then (shift k p.1,p.2) else p
theorem zero (x : State) : move 0 x = x := by simp [move,shift]
theorem sum (k j : ℤ) (x : State) : move (k+j) x = move j (move k x) := by
  by_cases e : x.2 = blank
  · simp [move,shift,e,add_assoc]
  · simp [move,e]
theorem motion (x : State) : Encounter.turn J x = move 1 x := by
  by_cases e : x.2 = blank
  · have a := Line.shift x.1
    unfold Line.roll at a
    simp [Encounter.turn,J,e,move,a,shift]
  · simp [Encounter.turn,J,move,e,Line.flip]
def rotor : Equiv.Perm State := Dihedral.rot J (fun b => (perfect b).1)
theorem physical (k : ℤ) (x : State) : (rotor ^ k) x = move k x := by
  have pos (n : ℕ) (u : State) : (rotor ^ n) u = move n u := by
    induction n with
    | zero => simp [zero]
    | succ n ih =>
      rw [pow_succ',Equiv.Perm.mul_apply,ih,Nat.cast_succ,sum]
      exact motion _
  cases k with
  | ofNat n => exact (congrArg (fun r : Equiv.Perm State => r x) (zpow_natCast rotor n)).trans (pos _ _)
  | negSucc n =>
    rw [zpow_negSucc]
    apply (rotor ^ (n+1 : ℕ)).injective
    change (rotor^(n+1 : ℕ)) ((rotor^(n+1 : ℕ)).symm x) = _
    rw [Equiv.apply_symm_apply,pos,← sum,show Int.negSucc n+((n+1:ℕ):ℤ)=0 by omega,zero]
def ink (S : ℤ → Prop) [DecidablePred S] (z : H) :=
  if S z.1 then hot else blank
def chart (S : ℤ → Prop) [DecidablePred S] (p : State) : State :=
  (p.1,if S p.1.1 then Equiv.swap blank hot p.2 else p.2)
variable (S : ℤ → Prop) [DecidablePred S]
theorem twice : Function.Involutive (chart S) := by
  intro p;by_cases s : S p.1.1 <;> simp [chart,s]
lemma moving (z : H) : chart S (z,blank) = (z,ink S z) := by simp [chart,ink]
def run (k : ℤ) (p : State) := chart S (move k (chart S p))
theorem actual (k : ℤ) (p : State) : run S k p = chart S ((rotor ^ k) (chart S p)) := by
  rw [physical];rfl
theorem reversible (k : ℤ) : Function.Bijective (run S k) := by
  have rev : Function.LeftInverse (run S (-k)) (run S k) := by
    intro x;unfold run;rw [twice S _,← sum,add_neg_cancel,zero,twice S _]
  have r : Function.RightInverse (run S (-k)) (run S k) := by
    intro x;unfold run;rw [twice S _,← sum,neg_add_cancel,zero,twice S _]
  exact ⟨rev.injective,r.surjective⟩
theorem onLine (k : ℤ) (z : H) :
    run S k (z,ink S z) = (shift k z,ink S (shift k z)) := by
  rw [← moving,run,twice S _]
  have m : move k (z,blank) = (shift k z,blank) := by simp [move]
  rw [m,moving]
theorem still (k : ℤ) (p : State) (h : p.2 ≠ ink S p.1) : run S k p = p := by
  have e : (chart S p).2 ≠ blank := by
    intro a
    have g : chart S p = (p.1,blank) := Prod.ext rfl a
    have t := congrArg (chart S) g
    rw [twice S _,moving] at t
    exact h (congrArg Prod.snd t)
  rw [run,move,ite_eq_right e,twice S _]
def closed (k : ℤ) := ∀ t, S t → S (t+k)
def safe (k : ℤ) := ∀ p, (run S k p).2 = blank → p.2 = blank
def native (k : ℤ) := ∀ p, ∃ s, (run S k p).2 = gate s p.2
theorem safeIff (k : ℤ) : safe S k ↔ closed S k := by
  constructor
  · intro a t h
    by_contra e
    have bad := a ((t,false),ink S (t,false)) (by rw [onLine];simp [ink,shift,e])
    simp [ink,h,distinct] at bad
  · intro c p h
    by_cases a : p.2 = ink S p.1
    · have eq : p = (p.1,ink S p.1) := Prod.ext rfl a
      have f (z : H) : (run S k (z,ink S z)).2 = blank → ink S z = blank := by
        rw [onLine];by_cases g : S z.1
        · simp [ink,shift,g,c _ g,distinct]
        · simp [ink,g]
      exact a.trans (f _ (by simpa only [← eq] using h))
    · rwa [still S k p a] at h
theorem nativeIff (k : ℤ) : native S k ↔ closed S k := by
  constructor
  · intro n;apply (safeIff S k).mp
    intro p e
    obtain ⟨s,h⟩ := n p
    rw [h] at e
    exact Prod.ext (blankPreimage _ _ (Prod.mk.inj e).1).1 (blankPreimage _ _ (Prod.mk.inj e).2).1
  · intro c p
    by_cases a : p.2 = ink S p.1
    · have eq : p = (p.1,ink S p.1) := Prod.ext rfl a
      have f (z : H) : ∃ s, (run S k (z,ink S z)).2 = gate s (ink S z) := by
        rw [onLine]
        by_cases h : S z.1
        · exact ⟨none,by simp [ink,h,shift,c _ h];rfl⟩
        by_cases v : S (z.1+k)
        · exact ⟨some false,by simp [ink,h,shift,v];rfl⟩
        · exact ⟨none,by simp [ink,h,shift,v];rfl⟩
      rw [eq];exact f _
    · exact ⟨none,by rw [still S k p a];rfl⟩
#print axioms distinct
#print axioms perfect
#print axioms zero
#print axioms sum
#print axioms motion
#print axioms physical
#print axioms twice
#print axioms moving
#print axioms actual
#print axioms reversible
#print axioms onLine
#print axioms still
#print axioms safeIff
#print axioms nativeIff
end Register
end

section
namespace Spectrum
open Register Extension
variable (S : ℤ → Prop) [DecidablePred S]
def F (k : ℤ) := baseMap (run S k)
theorem stopped (k : ℤ) (z : H) (s : S z.1) :
    run S k (z,blank) = (z,blank) :=
  still S k _ (by simp [ink,s,Ne.symm distinct])
theorem moved (k : ℤ) (z : H) (s : ¬S z.1) :
    run S k (z,blank) = (shift k z,ink S (shift k z)) := by
  simpa only [show ink S z = blank by simp [ink,s]] using onLine S k z
theorem project (k : ℤ) (z : H) :
    F S k z = if S z.1 then z else shift k z := by
  unfold F baseMap
  by_cases s : S z.1
  · rw [stopped S k z s,ite_eq_left s]
  · rw [moved S k z s,ite_eq_right s]
theorem event (k : ℤ) (z : H) :
    marked (run S k) z ↔ ¬ S z.1 ∧ S (z.1+k) := by
  unfold marked;by_cases s : S z.1
  · rw [stopped S k z s];simp [s]
  · rw [moved S k z s];by_cases e : S (z.1+k) <;> simp [s,ink,shift,e,distinct]
-- A collision detects a write even on a boundary where resets elsewhere are possible.
theorem clash (k : ℤ) :
    ¬Function.Injective (F S k) ↔ ∃ t, ¬ S t ∧ S (t+k) := by
  constructor
  · intro ne
    by_contra! a
    apply ne
    intro z w e
    rw [project,project] at e
    split at e <;> split at e
    · exact e
    · rename_i h n
      subst z;exact (a _ n h).elim
    · rename_i h n
      subst w;exact (a _ h n).elim
    · rcases z with ⟨x,b⟩;rcases w with ⟨y,c⟩;simpa [shift] using e
  · rintro ⟨t,h,s⟩ inj
    have e : F S k (t,false) = F S k (t+k,false) := by simp [project,shift,h,s]
    have q : t = t+k := (Prod.mk.inj (inj e)).1
    exact h (q.symm ▸ s)
theorem balance (k : ℤ) : safe S k ↔ Function.Injective (F S (-k)) := by
  rw [safeIff,(show Function.Injective (F S (-k)) ↔ ¬¬Function.Injective (F S (-k)) from not_not.symm),clash]
  constructor
  · rintro a ⟨t,h,e⟩
    exact h (by simpa using a _ e)
  · intro h t a;by_contra e
    exact h ⟨t+k,e,by simpa using a⟩
def bit (k : ℤ) (z : H) := decide ((run S k (z,blank)).2.1 ≠ 0)
theorem bitIff (k : ℤ) (z : H) : bit S k z = true ↔ marked (run S k) z := by
  rw [event,bit]
  by_cases s : S z.1
  · rw [stopped S k z s];simp [s]
  · rw [moved S k z s];by_cases e : S (z.1+k) <;> simp [s,ink,shift,e,hot,blank]
theorem repair (k : ℤ) :
    Return.solve (fun z => (F S k z,bit S k z)) id ∧
    (Return.solve (F S k) id ↔ safe S (-k)) := by
  unfold Return.solve
  rw [Obelisk.recovery_iff_constant_on_fibres,Obelisk.recovery_iff_constant_on_fibres,
      balance,neg_neg]
  refine ⟨?_,Iff.rfl⟩
  intro x y same
  obtain ⟨e,h⟩ := Prod.mk.inj same
  have sep (z : H) :
      (run S k (z,blank)).2 = if bit S k z then hot else blank := by
    simp only [bitIff,event]
    by_cases s : S z.1
    · rw [stopped S k z s];simp [s]
    · rw [moved S k z s];by_cases d : S (z.1+k) <;> simp [ink,shift,s,d]
  have a : run S k (x,blank) = run S k (y,blank) := Prod.ext e (by rw [sep,sep,h])
  exact (Prod.mk.inj ((reversible S k).1 a)).1
structure Additive (K : ℤ → Prop) : Prop where
  zero : K 0
  add : ∀ {i j}, K i → K j → K (i+j)
theorem realise (h : Additive S) (k : ℤ) :
    (safe S k ↔ S k) ∧ (native S k ↔ S k) ∧
    (Function.Injective (F S k) ↔ S (-k)) := by
  have t (d : ℤ) : closed S d ↔ S d :=
    ⟨fun q => by simpa using q 0 h.zero,fun a _ b => h.add b a⟩
  refine ⟨(safeIff S k).trans (t k),(nativeIff S k).trans (t k),?_⟩
  have b := balance S (-k)
  rw [neg_neg] at b
  exact b.symm.trans ((safeIff _ _).trans (t _))
theorem universal {X : Type} (P : X → Prop) (g : Dihedral.Perm X) :
    Additive (Dihedral.holds P g) :=
  ⟨Dihedral.identity P g,fun a b => Dihedral.add a b⟩
-- Same physical initial state, first encounter and hidden collision for every one-sided K.
def z (t : ℤ) : H := (t,false)
theorem sameFirst (h : S 0) (n : ¬ S (-1)) :
    chart S (z (-1),blank) = (z (-1),blank) ∧
    run S 1 (z (-1),blank) = (z 0,hot) ∧
    run S 1 (z 0,blank) = (z 0,blank) ∧
    ¬Return.solve (F S 1) id := by
  have eq : run S 1 (z (-1),blank) = (z 0,hot) := by
    rw [moved S 1 _ n];simp [shift,z,ink,h]
  have b := stopped S 1 (z 0) h
  refine ⟨by rw [moving];simp [ink,z,n],eq,b,?_⟩
  unfold Return.solve
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro a
  have bad := a (z (-1)) (z 0) (by unfold F baseMap;rw [eq,b])
  simp [z] at bad
-- The entire classification, on a fixed pair of physical perfect matchings.
theorem classification :
    (∃ P : State → Prop, ∀ k : ℤ, Dihedral.holds P rotor k ↔ S k) ↔ Additive S := by
  constructor
  · rintro ⟨P,e⟩
    have c := universal P rotor
    exact ⟨(e 0).mp c.zero,fun {i j} a b => (e _).mp (c.add ((e i).mpr a) ((e j).mpr b))⟩
  · intro h
    let P (p : State) := (chart S p).2 ≠ blank
    refine ⟨P,fun k => ?_⟩
    rw [← (realise S h k).1]
    constructor
    · intro d p b
      by_contra e
      have u : P (chart S p) := by unfold P;rw [twice S p];exact e
      have j := d _ u
      rw [actual] at b
      exact j b
    · intro d p b c
      have y : (run S k (chart S p)).2 = blank := by
        rw [actual,twice S p];exact c
      exact b (d _ y)
#print axioms stopped
#print axioms moved
#print axioms project
#print axioms event
#print axioms clash
#print axioms balance
#print axioms bitIff
#print axioms repair
#print axioms realise
#print axioms universal
#print axioms sameFirst
#print axioms classification
end Spectrum
end

section
namespace Freedom
open Register Spectrum Extension
abbrev Vector (m : ℕ) := Fin m → Bool
variable {m : ℕ}
def slot (i : Fin m) : ℤ := m+1+(i.val : ℤ)
def K (v : Vector m) (t : ℤ) :=
  t = 0 ∨ 2*(m:ℤ)+1 ≤ t ∨ ∃ i : Fin m, t = slot i ∧ v i = true
instance (v : Vector m) : DecidablePred (K v) := by intro t;unfold K;infer_instance
lemma rangeK (v : Vector m) (t : ℤ) (h : K v t) : t = 0 ∨ (m:ℤ)+1 ≤ t := by
  rcases h with e|e|⟨i,rfl,_⟩
  · exact Or.inl e
  · omega
  · unfold slot;omega
theorem monoid (v : Vector m) : Spectrum.Additive (K v) := by
  refine ⟨Or.inl rfl,?_⟩
  intro a b h g
  rcases rangeK v a h with rfl|u
  · simpa using g
  rcases rangeK v b g with rfl|j
  · simpa using h
  exact Or.inr (Or.inl (by omega))
lemma atSlot (v : Vector m) (i : Fin m) : K v (slot i) ↔ v i = true := by
  constructor
  · rintro (a|a|⟨j,e,h⟩)
    · unfold slot at a;omega
    · unfold slot at a;omega
    · have eq : i = j := by apply Fin.ext;unfold slot at e;omega
      exact eq.symm ▸ h
  · exact fun h => Or.inr (Or.inr ⟨i,rfl,h⟩)
theorem first (v : Vector m) :
    run (K v) 1 (z (-1),blank) = (z 0,hot) ∧
    run (K v) 1 (z 0,blank) = (z 0,blank) ∧
    ¬Return.solve (F (K v) 1) id :=
  (sameFirst (K v) (monoid v).zero (fun e => by have := rangeK v _ e;omega)).2
theorem fixedCollisions (v : Vector m) (k : ℤ) (pos : 0 < k) :
    ¬Return.solve (F (K v) k) id ∧
      Return.solve (fun y => (F (K v) k y,bit (K v) k y)) id := by
  have j := repair (K v) k
  rw [j.2,(realise _ (monoid v) _).1]
  exact ⟨fun a => by have := rangeK v _ a;omega,j.1⟩
theorem choice (v : Vector m) (i : Fin m) :
    (native (K v) (slot i) ↔ v i = true) ∧
    (safe (K v) (slot i) ↔ v i = true) :=
  ⟨(realise _ (monoid v) _).2.1.trans (atSlot v i),(realise _ (monoid v) _).1.trans (atSlot v i)⟩
def snapshot (v : Vector m) (k : ℤ) := run (K v) k (z (-1),blank)
lemma path (v : Vector m) (k : ℤ) :
    snapshot v k = (z (k-1),if K v (k-1) then hot else blank) := by
  have h : ¬K v (-1) := fun a => by have := rangeK v _ a;omega
  rw [snapshot,moved _ _ _ h]
  simp [ink,shift,z,show -1+k=k-1 by omega]
def Outside (m : ℕ) := {k : ℤ // k ≤ (m:ℤ)+1 ∨ 2*(m:ℤ)+2 ≤ k}
def visible (v : Vector m) (k : Outside m) := snapshot v k.val
theorem agreement (v w : Vector m) : visible v = visible w := by
  funext k
  have e (u : Vector m) : K u (k.val-1) ↔ k.val-1=0 ∨ 2*(m:ℤ)+1 ≤ k.val-1 := by
    have t := k.property
    constructor
    · rintro (h|h|⟨i,h,_⟩)
      · exact Or.inl h
      · exact Or.inr h
      · unfold slot at h;omega
    · rintro (h|h)
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
  unfold visible;rw [path,path];simp only [e]
def profile (v : Vector m) (k : ℤ) := native (K v) k
theorem different : Function.Injective (profile (m:=m)) := by
  intro v w eq;funext i
  exact Bool.eq_iff_iff.mpr (((choice v i).1).symm.trans
    ((iff_of_eq (congrFun eq (slot i))).trans (choice w i).1))
theorem cost {Y : Type} (tag : Vector m → Y) :
    Return.solve (fun v => (visible v,tag v)) profile ↔ Function.Injective tag := by
  unfold Return.solve
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h a b e => different (h a b (Prod.ext (agreement a b) e)),
    fun h a b e => congrArg profile (h (Prod.mk.inj e).2)⟩
theorem bound {Y : Type} [Fintype Y] (tag : Vector m → Y)
    (h : Return.solve (fun v => (visible v,tag v)) profile) : 2^m ≤ Fintype.card Y := by
  simpa [Vector] using Fintype.card_le_of_injective _ ((cost tag).mp h)
theorem exactCost (m : ℕ) : Fintype.card (Vector m) = 2^m ∧
    Return.solve (fun v : Vector m => (visible v,v)) profile :=
  ⟨by simp [Vector],(cost id).mpr Function.injective_id⟩
def answer (v : Vector m) (k : ℤ) := decide (K v k)
theorem answers (v : Vector m) (k : ℤ) : answer v k = true ↔ profile v k := by
  rw [answer,decide_eq_true_eq,profile,(realise _ (monoid v) _).2.1]
theorem separating (a b : Vector m) (ne : a ≠ b) : ∃ k, answer a k ≠ answer b k := by
  by_contra! h
  exact ne (different (by funext k;exact propext ((answers a k).symm.trans
    ((iff_of_eq (congrArg (fun t => t=true) (h k))).trans (answers b k)))))
open Module
variable {Y Z T : Type} [NormedAddCommGroup Y] [InnerProductSpace ℂ Y]
  [NormedAddCommGroup Z] [InnerProductSpace ℂ Z] [Fintype T]
theorem quantum [FiniteDimensional ℂ Y] {rho : Vector m → T → Y} {D : ℤ → Bool → Y →ₗ[ℂ] Z}
    (h : Seven.Readable answer rho D) : 2^m ≤ finrank ℂ Y := by
  simpa [Vector] using Seven.dimension h separating
theorem quantumAttain (m : ℕ) :
    Seven.Readable (answer (m:=m)) Seven.basis (Seven.mask answer) ∧
      finrank ℂ (EuclideanSpace ℂ (Vector m)) = 2^m :=
  ⟨Seven.attains _,by simp [Vector]⟩
#print axioms rangeK
#print axioms monoid
#print axioms atSlot
#print axioms first
#print axioms fixedCollisions
#print axioms choice
#print axioms path
#print axioms agreement
#print axioms different
#print axioms cost
#print axioms bound
#print axioms exactCost
#print axioms answers
#print axioms separating
#print axioms quantum
#print axioms quantumAttain
end Freedom
end

section
namespace Cut
open Register Spectrum Extension
variable (S : ℤ → Prop)
def tight := ∀ a b c : ℤ, a ≤ b → b ≤ c → (S a ↔ S c) → (S a ↔ S b)
def up := ∀ a b : ℤ, a ≤ b → S a → S b
def down := ∀ a b : ℤ, a ≤ b → S b → S a
def nontrivial := ∃ x y, S x ∧ ¬S y
-- Unit variation on a binary label, with no preferred direction.
noncomputable def distance (a b : Prop) : ℕ := by classical exact if a ↔ b then 0 else 1
theorem triangle (a b c : Prop) :
    distance a c = distance a b + distance b c ↔ ((a ↔ c) → (a ↔ b)) := by
  by_cases ha : a <;> by_cases hb : b <;> by_cases hc : c <;> simp [distance,ha,hb,hc]
theorem cost :
    (∀ a b c : ℤ, a ≤ b → b ≤ c →
      distance (S a) (S c) = distance (S a) (S b) + distance (S b) (S c)) ↔ tight S := by
  simp only [triangle,tight]
theorem straight : tight S ↔ up S ∨ down S := by
  constructor
  · intro h
    by_cases a : up S
    · exact Or.inl a
    right
    unfold up at a
    push Not at a
    obtain ⟨i,j,le,u,v⟩ := a
    intro r s b e
    by_contra d
    by_cases k : r ≤ i
    · by_cases l : j ≤ s
      · exact v ((h i j s le l (iff_of_true u e)).mp u)
      · exact d ((h r i j k le (iff_of_false d v)).mpr u)
    · by_cases l : s ≤ j
      · exact d ((h i r s (by omega) b (iff_of_true u e)).mp u)
      · exact v ((h i j s le (by omega) (iff_of_true u e)).mp u)
  · rintro (a|a) i j k l r e
    · exact ⟨a i j l,fun g => e.mpr (a j k r g)⟩
    · exact ⟨fun g => a j k r (e.mp g),a i j l⟩
theorem ascend : up S ↔ closed S 1 := by
  constructor
  · exact fun a t => a t _ (by omega)
  · intro c i j h p
    have t (n : ℕ) : S (i+n) := by
      induction n with
      | zero => simpa using p
      | succ n ih => rw [Nat.cast_succ,← add_assoc];exact c _ ih
    simpa [Int.toNat_of_nonneg (by omega : 0 ≤ j-i)] using t (j-i).toNat
theorem descend : down S ↔ closed S (-1) := by
  constructor
  · exact fun a t => a _ t (by omega)
  · intro c i j h p
    have t (n : ℕ) : S (j-n) := by
      induction n with
      | zero => simpa using p
      | succ n ih =>
        rw [Nat.cast_succ,show j-((n:ℤ)+1)=j-n+ -1 by omega];exact c _ ih
    simpa [Int.toNat_of_nonneg (by omega : 0 ≤ j-i)] using t (j-i).toNat
variable [DecidablePred S]
theorem derive :
    tight S ↔ safe S 1 ∨ safe S (-1) := by
  rw [straight,ascend,descend,safeIff,safeIff]
theorem forced (u : tight S) (v : nontrivial S) :
    (native S 1 ∧ ¬Return.solve (F S 1) id ∧ Function.Injective (F S (-1))) ∨
    (native S (-1) ∧ ¬Return.solve (F S (-1)) id ∧ Function.Injective (F S 1)) := by
  obtain ⟨i,j,a,b⟩ := v
  have ne (p : up S) (q : down S) : False := by
    rcases le_total i j with e|e
    · exact b (p i j e a)
    · exact b (q j i e a)
  have t := balance S (-1)
  rw [neg_neg] at t
  rw [(repair _ _).2,(repair _ (-1)).2,neg_neg,nativeIff,nativeIff,← t,
      ← balance S 1,safeIff,safeIff,← ascend,← descend]
  rcases (straight S).mp u with p|q
  · exact Or.inl ⟨p,ne p,p⟩
  · exact Or.inr ⟨q,fun p => ne p q,q⟩
omit [DecidablePred S] in
theorem unique (h : tight S) (x : ℤ) (l : ¬S (x-1)) (r : S x) :
    ∀ t, S t ↔ x ≤ t := by
  have a : up S := ((straight S).mp h).resolve_right (fun d => l (d _ _ (by omega) r))
  exact fun t => ⟨fun e => by exact le_of_not_gt (fun n => l (a t _ (by omega) e)), fun q => a x t q r⟩
theorem allDelays (h : tight S) (x : ℤ) (l : ¬S (x-1)) (r : S x) (k : ℤ) :
    (native S k ↔ 0 ≤ k) ∧ (safe S k ↔ 0 ≤ k) ∧
    (Function.Injective (F S k) ↔ k ≤ 0) := by
  have c (d : ℤ) : closed S d ↔ 0 ≤ d := by
    constructor
    · intro a;have := (unique S h x l r _).mp (a _ r);omega
    · intro e t p;rw [unique S h x l r] at p ⊢;omega
  have j := balance S (-k)
  rw [neg_neg] at j
  rw [nativeIff,← j,safeIff,safeIff,c,c]
  simp
-- Two individual observations at infinity need not determine the position of the cut.
def ray (a : ℤ) (t : ℤ) := a ≤ t
instance (a : ℤ) : DecidablePred (ray a) := fun t => inferInstanceAs (Decidable (a ≤ t))
theorem minimal (a : ℤ) : tight (ray a) ∧ nontrivial (ray a) :=
  ⟨(straight _).mpr (Or.inl (by unfold up ray;intros;omega)),
    ⟨a,a-1,le_rfl,by unfold ray;omega⟩⟩
theorem phase {Y : Type} (tag : ℤ → Y) :
    Return.solve (fun a => (J,tag a)) ray ↔ Function.Injective tag := by
  unfold Return.solve
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h i j e
    have u := h i j (Prod.ext rfl e)
    have k := congrFun u i
    have t := congrFun u j
    exact le_antisymm ((iff_of_eq t).mpr le_rfl) ((iff_of_eq k).mp le_rfl)
  · exact fun h _ _ e => congrArg _ (h (Prod.mk.inj e).2)
theorem timeless :
    safe (fun _ => False) 1 ∧ Function.Injective (F (fun _ => False) 1) ∧
    ¬∃ y, marked (run (fun _ => False) 1) y := by
  have s (k) : safe (fun _ => False) k := (safeIff _ _).mpr fun _ a => a
  have h := (balance _ (-1)).mp (s (-1));rw [neg_neg] at h
  exact ⟨s _,h,by rintro ⟨z,e⟩;exact ((event _ _ _).mp e).2⟩
theorem blink : ¬safe (fun t => t=0) 1 ∧
    run (fun t => t=0) 1 (z (-1),blank) = (z 0,hot) ∧
    ¬Return.solve (F (fun t => t=0) 1) id := by
  have g := sameFirst (fun t => t=0) rfl (by decide +kernel)
  refine ⟨?_,g.2.1,g.2.2.2⟩
  intro h;exact (by decide +kernel : (0:ℤ)+1≠0) ((safeIff _ _).mp h 0 rfl)
#print axioms triangle
#print axioms cost
#print axioms straight
#print axioms ascend
#print axioms descend
#print axioms derive
#print axioms forced
#print axioms unique
#print axioms allDelays
#print axioms minimal
#print axioms phase
#print axioms timeless
#print axioms blink
end Cut
end

section
namespace Flow
open Dihedral Direction
variable {X : Type} (F : Bool → X → X) (h : Return.involutions F)
    (free : ∀ b x, F b x ≠ x)
lemma express (b : Bool) : port F h b = rot F h ^ (if b then (1:ℤ) else 0) * port F h false := by
  cases b
  · simp
  · simp only [ite_true,zpow_one,rot,mul_assoc,invol,mul_one]
include free in
theorem noOddFixed (k : ℤ) (x : X) : odd F h k x ≠ x := by
  have par : ∃ (m : ℤ) (b : Bool), k = m+m+(if b then 1 else 0) := by
    by_cases e : k%2=0
    · exact ⟨k/2,false,by simp;omega⟩
    · exact ⟨k/2,true,by simp;omega⟩
  obtain ⟨m,b,e⟩ := par
  have eq : odd F h k * rot F h ^ m = rot F h ^ m * port F h b := by
    rw [odd,mul_assoc,reflection,← mul_assoc,← zpow_add,express F h b,← mul_assoc,← zpow_add,
      show k + -m = m + (if b then 1 else 0) by omega]
  intro bad
  obtain ⟨y,rfl⟩ := (rot F h ^ m).surjective x
  have a : odd F h k ((rot F h ^ m) y) = (rot F h ^ m) (F b y) := DFunLike.congr_fun eq y
  exact free b y ((rot F h ^ m).injective (a.symm.trans bad))
def track (z x : X) := ∃ k : ℤ, (rot F h ^ k) z = x
lemma shift (z x : X) (j : ℤ) : track F h z ((rot F h ^ j) x) ↔ track F h z x := by
  constructor
  · rintro ⟨k,e⟩
    refine ⟨-j+k,?_⟩
    rw [zpow_add,Equiv.Perm.mul_apply,e,← Equiv.Perm.mul_apply,← zpow_add,neg_add_cancel,zpow_zero];rfl
  · rintro ⟨k,rfl⟩
    exact ⟨j+k,by rw [zpow_add];rfl⟩
lemma cross (z x : X) (b : Bool) : track F h z (F b x) ↔ track F h z (F false x) := by
  change track F h z (port F h b x) ↔ _
  rw [express F h b,Equiv.Perm.mul_apply,shift];rfl
include free in
lemma separate (z x : X) (s : track F h z x) : ¬track F h z (F false x) := by
  rintro ⟨k,e⟩
  obtain ⟨i,rfl⟩ := s
  apply noOddFixed F h free (-k + -i) z
  -- The opposite sheet would give a reflection fixing z.
  have a : (rot F h ^ (-i)) (F false z) = (rot F h ^ k) z :=
    (DFunLike.congr_fun (reflection F h false i).symm z).trans e.symm
  have t := congrArg (⇑(rot F h ^ (-k))) a
  simp only [← Equiv.Perm.mul_apply,← zpow_add,neg_add_cancel,zpow_zero,Equiv.Perm.one_apply] at t
  exact t
noncomputable def slide (z : X) (i : ℤ) (x : X) : X := by
  classical
  exact if track F h z x then (rot F h ^ i) x
    else if track F h z (F false x) then (rot F h ^ (-i)) x else x
lemma reflectApply (b : Bool) (x : X) (i : ℤ) :
    F b ((rot F h ^ i) x) = (rot F h ^ (-i)) (F b x) :=
  DFunLike.congr_fun (reflection F h b i) x
lemma undo (z : X) (i : ℤ) (x : X) : slide F h z (-i) (slide F h z i x) = x := by
  classical
  by_cases a : track F h z x
  · simp only [slide,a,ite_true,shift]
    rw [← Equiv.Perm.mul_apply,← zpow_add,neg_add_cancel,zpow_zero];rfl
  by_cases b : track F h z (F false x)
  · simp only [slide,a,ite_false,b,ite_true,shift,reflectApply,neg_neg]
    rw [← Equiv.Perm.mul_apply,← zpow_add,add_neg_cancel,zpow_zero];rfl
  · simp [slide,a,b]
include free in
theorem symmetry (z : X) (i : ℤ) :
    Function.Bijective (slide F h z i) ∧ ∀ b x, slide F h z i (F b x) = F b (slide F h z i x) := by
  classical
  have left : Function.LeftInverse (slide F h z (-i)) (slide F h z i) := undo F h z i
  have right : Function.RightInverse (slide F h z (-i)) (slide F h z i) :=
    fun x => by simpa using undo F h z (-i) x
  refine ⟨⟨left.injective,right.surjective⟩,?_⟩
  intro b x
  have t : track F h z (F false (F b x)) ↔ track F h z x :=
    (cross F h z (F b x) b).symm.trans (by rw [h b _])
  by_cases a : track F h z x
  · have d := separate F h free z x a
    simp only [slide,t,cross F h z x b,a,d,ite_false,ite_true,reflectApply]
  · by_cases d : track F h z (F false x) <;>
      simp only [slide,t,cross F h z x b,a,d,ite_false,ite_true,reflectApply,neg_neg]
def intrinsic (P : X → Prop) := ∀ u : X → X, Function.Bijective u →
  (∀ b x, u (F b x) = F b (u x)) → ∀ x, P (u x) ↔ P x
include free
theorem blind (P : X → Prop) (p : intrinsic F P) (z : X) (i : ℤ) :
    P ((rot F h ^ i) z) ↔ P z := by
  have a := symmetry F h free z i
  have t : track F h z z := ⟨0,by rw [zpow_zero];rfl⟩
  simpa [slide,t] using p _ a.1 a.2 z
theorem impossible (P : X → Prop) (p : intrinsic F P) (w : List Bool) :
    ¬arrow P (eval F h w) := by
  rintro ⟨ok,x,a,b⟩
  rcases normal F h w with ⟨k,e⟩|⟨k,e⟩
  · rw [e] at b;exact a ((blind F h free P p x k).mp b)
  · have v := ok _ b
    rw [e,oddInvolution F h k x] at v;exact a v
#print axioms express
#print axioms noOddFixed
#print axioms shift
#print axioms cross
#print axioms separate
#print axioms reflectApply
#print axioms undo
#print axioms symmetry
#print axioms blind
#print axioms impossible
end Flow
end

section
namespace Anonymity
open Dihedral Flow
variable {X : Type} (F : Bool → X → X) (h : Return.involutions F)
    (free : ∀ b x, F b x ≠ x)
lemma join (w v : List Bool) (x : X) :
    eval F h (w++v) x = eval F h w (eval F h v x) := by
  induction w with
  | nil => rfl
  | cons b w ih =>
    change F b (eval F h (w++v) x) = F b (eval F h w (eval F h v x))
    rw [ih]
lemma inv (w : List Bool) (x : X) :
    eval F h w.reverse (eval F h w x) = x := by
  induction w with
  | nil => rfl
  | cons b w ih =>
    rw [List.reverse_cons,join]
    change eval F h w.reverse (F b (F b (eval F h w x))) = x
    rw [h b _,ih]
include free in
theorem stabilizer (w : List Bool) (z : X) (a : eval F h w z = z) (b : Bool) :
    eval F h w (F b z) = F b z := by
  rcases normal F h w with ⟨k,e⟩|⟨k,e⟩
  · rw [e] at a ⊢
    have t := reflectApply F h b z k
    rw [a] at t
    have u := congrArg (⇑(rot F h ^ k)) t
    rw [← Equiv.Perm.mul_apply,← zpow_add,add_neg_cancel,zpow_zero] at u
    exact u
  · rw [e] at a
    exact (noOddFixed F h free k z a).elim
def link (z : X) (b : Bool) (x y : X) :=
  ∃ w : List Bool, eval F h w z = x ∧ eval F h w (F b z) = y
lemma swap (z : X) (b : Bool) {x y : X} (a : link F h z b x y) :
    link F h z b y x := by
  obtain ⟨w,rfl,rfl⟩ := a
  refine ⟨w++[b],join F h w [b] z,?_⟩
  rw [join]
  change eval F h w (F b (F b z)) = _
  rw [h b _]
lemma carry (z : X) (b c : Bool) {x y : X} (a : link F h z b x y) :
    link F h z b (F c x) (F c y) := by
  obtain ⟨w,rfl,rfl⟩ := a
  exact ⟨c::w,rfl,rfl⟩
include free in
lemma single (z : X) (b : Bool) {x y u : X} (a : link F h z b x y) (j : link F h z b x u) :
    y = u := by
  obtain ⟨w,rfl,rfl⟩ := a
  obtain ⟨v,t,rfl⟩ := j
  have r : eval F h (v.reverse++w) z = z := by rw [join,← t,inv]
  have e := stabilizer F h free _ _ r b
  rw [join] at e
  apply (eval F h v.reverse).injective
  rw [e,inv]
noncomputable def exchange (z : X) (b : Bool) (x : X) : X := by
  classical
  exact if a : ∃ y, link F h z b x y then Classical.choose a else x
lemma outside (z : X) (b : Bool) (x : X) (a : ¬∃ y, link F h z b x y) :
    exchange F h z b x = x := by simp [exchange,a]
include free
lemma inside (z : X) (b : Bool) {x y : X} (a : link F h z b x y) :
    exchange F h z b x = y := by
  have e : ∃ y, link F h z b x y := ⟨y,a⟩
  unfold exchange
  simp only [e,↓reduceDIte]
  exact single F h free _ _ (Classical.choose_spec e) a
theorem symmetry (z : X) (b : Bool) :
    Function.Involutive (exchange F h z b) ∧
    (∀ c x, exchange F h z b (F c x) = F c (exchange F h z b x)) ∧
    exchange F h z b z = F b z := by
  refine ⟨?_,?_,inside F h free _ _ ⟨[],rfl,rfl⟩⟩
  · intro x
    by_cases a : ∃ y, link F h z b x y
    · obtain ⟨y,t⟩ := a
      rw [inside F h free _ _ t,inside F h free _ _ (swap F h _ _ t)]
    · rw [outside F h z b x a,outside F h z b x a]
  · intro c x
    by_cases a : ∃ y, link F h z b x y
    · obtain ⟨y,t⟩ := a
      rw [inside F h free _ _ t,inside F h free _ _ (carry F h _ _ c t)]
    · rw [outside F h z b x a]
      apply outside
      rintro ⟨y,e⟩
      have k := carry F h _ _ c e
      rw [h c _] at k;exact a ⟨_,k⟩
theorem constant (P : X → Prop) (p : intrinsic F P) (w : List Bool) (x : X) :
    P (eval F h w x) ↔ P x := by
  induction w with
  | nil => rfl
  | cons b w ih =>
    obtain ⟨a,e,t⟩ := symmetry F h free (eval F h w x) b
    have s := p _ a.bijective e (eval F h w x)
    rw [t] at s
    exact s.trans ih
theorem adaptive (P : X → Prop) (p : intrinsic F P) (T : X → X)
    (reachable : ∀ x, ∃ w, eval F h w x = T x) (x : X) : P (T x) ↔ P x := by
  obtain ⟨w,u⟩ := reachable x
  rw [← u];exact constant F h free P p w x
#print axioms join
#print axioms inv
#print axioms stabilizer
#print axioms swap
#print axioms carry
#print axioms single
#print axioms outside
#print axioms inside
#print axioms symmetry
#print axioms constant
#print axioms adaptive
end Anonymity
end

section
namespace Rigidity
open Twin Extension Dihedral
variable {H : Type} (F : Bool → H × Registers → H × Registers)
  (h : Return.involutions F) (free : ∀ b x, F b x ≠ x)
def empty (x : H × Registers) := x.2 = blank
-- With any choice of finite path per state, no intrinsic blank can be lost.
include free in
theorem noBoundary (T : H × Registers → H × Registers)
    (r : Function.Bijective T) (reach : ∀ x, ∃ w, eval F h w x = T x)
    (intr : Flow.intrinsic F empty) :
    (∀ p, (T p).2 = blank ↔ p.2 = blank) ∧
    (¬∃ z, marked T z) ∧ Function.Bijective (baseMap T) ∧ Return.solve (baseMap T) id := by
  have law := Anonymity.adaptive F h free empty intr T reach
  have back (p) : (T p).2 = blank → p.2 = blank := (law p).mp
  have no : ¬∃ z, marked T z := by
    rintro ⟨z,a⟩;exact a ((law _).mpr rfl)
  have inj := not_not.mp (mt (feedback T r back).mpr no)
  have onto : Function.Surjective (baseMap T) := by
    intro y
    obtain ⟨x,⟨e,_⟩,_⟩ := oneBlank T r back y
    exact ⟨x,e⟩
  refine ⟨law,no,⟨inj,onto⟩,?_⟩
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres];exact inj
-- If the completed turn writes irreversibly, each individual pairing resets infinitely often.
include h in
theorem price (safe : ∀ p, (Encounter.turn F p).2 = blank → p.2 = blank)
    (loss : ¬Return.solve (baseMap (Encounter.turn F)) id) (b : Bool) :
    ∃ y, Function.Injective (fun n : ℕ => (Encounter.turn F)^[n] y) ∧
      ∀ n, let p := (Encounter.turn F)^[n] y
           p.2 ≠ blank ∧ (F b p).2 = blank := by
  unfold Return.solve at loss
  rw [Obelisk.recovery_iff_constant_on_fibres] at loss
  obtain ⟨z,e⟩ := (feedback _ (Encounter.bijective F h) safe).mpr loss
  let P : H × Registers → Prop := fun x => x.2 ≠ blank
  have a : Direction.arrow P (Encounter.turn F) :=
    ⟨fun p r g => r (safe p g),⟨(z,blank),fun c => c rfl,e⟩⟩
  obtain ⟨y,i,t⟩ := Direction.pairings P F h a b
  exact ⟨y,i,fun n => ⟨(t n).1,not_not.mp (t n).2⟩⟩
theorem realised (b : Bool) :
    ∃ y, Function.Injective (fun n : ℕ => system^[n] y) ∧
      ∀ n, let p := system^[n] y
           p.2 ≠ blank ∧ (lift b p).2 = blank := by
  have r : ∀ x, (system x).2 = blank → x.2 = blank :=
    origin system send send (fun x => lawful x)
  have loss : ¬ Return.solve (baseMap system) id := by
    unfold Return.solve
    rw [Obelisk.recovery_iff_constant_on_fibres]
    exact (feedback system reversible r).mp ⟨_,concrete.1⟩
  exact price lift (fun c => (pairing c).1) r loss b
theorem notIntrinsic : ¬ Flow.intrinsic lift empty := by
  intro i
  have a := noBoundary lift (fun c => (pairing c).1) (fun c => (pairing c).2)
    system reversible (fun x => ⟨[true,false],rfl⟩) i
  exact a.2.1 ⟨_,concrete.1⟩
-- The colour-blind port axiom already has both guarded two-port interpretations.
theorem portControl : (∀ b, Obelisk.One.Axiom (Seed.rule b)) ∧
    (∀ x, Obelisk.One.s (Seed.rule false) false true x = x) ∧
    (∀ x, Obelisk.One.s (Seed.rule true) false true x ≠ x) := Return.seedCases
#print axioms noBoundary
#print axioms price
#print axioms realised
#print axioms notIntrinsic
#print axioms portControl
end Rigidity
end


section
namespace RelationLine
open Dihedral
-- The only coordinates are integers parametrising reduced words.
def idx (c : Bool) (z : ℤ) : ℤ := if c then 1+2*z else -2*z
def step (b : Bool) (z : ℤ) : ℤ := if b then -z else -1-z
theorem inv : Return.involutions step := by
  intro b z;cases b <;> simp [step]
def face (c b : Bool) := if b then c else !c
theorem flip (b c : Bool) (z : ℤ) :
    idx c (step b z) = 2*(if face c b then 1 else 0) - idx c z := by
  cases b <;> cases c <;> simp [idx,step,face] <;> omega
theorem indexUnique {c d : Bool} {z t : ℤ} (e : idx c z = idx d t) : c=d ∧ z=t := by
  cases c <;> cases d <;> simp [idx] at * <;> omega
theorem indexFull (r : ℤ) : ∃ c z, idx c z = r := by
  by_cases h : r%2=0
  · exact ⟨false,-(r/2),by simp [idx];omega⟩
  · exact ⟨true,r/2,by simp [idx];omega⟩
def depth (z : ℤ) : ℕ := if z < 0 then (-2*z-1).toNat else (2*z).toNat
theorem levels (z : ℤ) :
    (depth z : ℤ) = if z < 0 then -2*z-1 else 2*z := by
  unfold depth;split <;> omega
theorem decode (n : ℕ) : ∃! z, depth z = n := by
  have ex : ∃ z, depth z = n := by
    by_cases h : n%2=0
    · refine ⟨(n:ℤ)/2,?_⟩;have := levels ((n:ℤ)/2);split at this <;> omega
    · refine ⟨-((n:ℤ)/2)-1,?_⟩;have := levels (-((n:ℤ)/2)-1);split at this <;> omega
  obtain ⟨z,r⟩ := ex
  refine ⟨z,r,fun y t => ?_⟩
  have a := levels z;have b := levels y;split at a <;> split at b <;> omega
theorem root (z : ℤ) : depth z = 0 ↔ z=0 := by
  have a := levels z;split at a <;> omega
theorem geometry (z : ℤ) :
    (depth (step false z) = depth z + 1 ↔ 0 ≤ z) ∧
    (depth (step true z) = depth z + 1 ↔ z < 0) ∧
    (depth (step true z) = depth z ↔ z=0) ∧
    (depth z % 2 = 0 ↔ 0 ≤ z) := by
  simp only [step, Bool.false_eq_true, ite_false, ite_true]
  have a := levels z;have b := levels (-1-z);have c := levels (-z)
  split at a <;> split at b <;> split at c <;> omega
theorem forward (z : ℤ) : rot step inv z = z+1 := by
  change -(-1-z) = _;omega
theorem power (k z : ℤ) : (rot step inv ^ k) z = z+k := by
  induction k using Int.induction_on with
  | zero => simp
  | succ i h =>
    rw [add_comm (i:ℤ) 1,zpow_add,zpow_one,Equiv.Perm.mul_apply,h,forward];omega
  | pred i h =>
    apply (rot step inv).injective
    have law (t : ℤ) : rot step inv * rot step inv ^ t = rot step inv ^ (1+t) := by
      rw [zpow_add,zpow_one]
    rw [← Equiv.Perm.mul_apply,law]
    rw [show 1+(-(i:ℤ)-1) = -(i:ℤ) by omega,forward,h];omega
theorem reflectionAction (i z : ℤ) : odd step inv i z = i-1-z := by
  rw [odd,Equiv.Perm.mul_apply,power];change -1-z+i = _;omega
#print axioms inv
#print axioms flip
#print axioms indexUnique
#print axioms indexFull
#print axioms levels
#print axioms decode
#print axioms root
#print axioms geometry
#print axioms forward
#print axioms power
#print axioms reflectionAction
end RelationLine
end

section
namespace Endpoint
open Dihedral RelationLine
variable {X : Type} (F : Bool → X → X) (h : Return.involutions F)
def infiniteTrack := ∀ x : X, Function.Injective (fun n : ℤ => (rot F h ^ n) x)
def mate (x : X) (c : Bool) (z : ℤ) := odd F h (idx c z) x
theorem exchange (x : X) (c : Bool) (z : ℤ) : mate F h (mate F h x c z) c z = x :=
  oddInvolution F h _ x
theorem unique (p : infiniteTrack F h) {x : X} {c d : Bool} {z t : ℤ}
    (e : mate F h x c z = mate F h x d t) : c=d ∧ z=t :=
  indexUnique (p (F false x) e)
theorem adjacent (x : X) (c : Bool) : mate F h x c 0 = F c x := by
  change _ = port F h c x
  rw [Flow.express];cases c <;> simp [mate,idx,odd]
theorem contact (p : infiniteTrack F h) (x : X) (c : Bool) (z : ℤ) :
    (∃ b, mate F h x c z = F b x) ↔ z=0 := by
  constructor
  · rintro ⟨b,q⟩;exact (unique F h p (q.trans (adjacent F h x b).symm)).2
  · rintro rfl;exact ⟨c,adjacent F h x c⟩
theorem conjugate (b : Bool) (r : ℤ) :
    port F h b * odd F h r = odd F h (2*(if b then 1 else 0)-r) * port F h b := by
  rw [odd,odd,← mul_assoc,reflection,Flow.express F h b]
  let i : ℤ := if b then 1 else 0
  let g := rot F h
  let a := port F h false
  change g ^ (-r) * (g ^ i * a) * a = g ^ (2*i-r) * a * (g ^ i * a)
  have h₁ : a*a = 1 := invol F h false
  have h₂ : a * g ^ i = g ^ (-i) * a := reflection F h false i
  rw [mul_assoc,mul_assoc,h₁,mul_one,← zpow_add,mul_assoc,← mul_assoc a,h₂,
      mul_assoc,h₁,mul_one,← zpow_add]
  congr 1;omega
theorem sync (x : X) (c b : Bool) (z : ℤ) :
    F (face c b) (mate F h x c z) = mate F h (F (face c b) x) c (step b z) := by
  unfold mate;rw [RelationLine.flip];exact DFunLike.congr_fun (conjugate F h (face c b) (idx c z)) x
def swap (b : Bool) := F (!b)
include h in
theorem swapInv : Return.involutions (swap F) := fun b => h (!b)
theorem swapMate (c : Bool) (z : ℤ) (x : X) :
    mate (swap F) (swapInv F h) x (!c) z = mate F h x c z := by
  have e : rot (swap F) (swapInv F h) = (rot F h)⁻¹ := by
    apply Equiv.ext;intro y;rfl
  have a : port (swap F) (swapInv F h) false = rot F h * port F h false := by
    apply Equiv.ext;intro y
    change F true y = F true (F false (F false y))
    rw [h false y]
  unfold mate odd
  rw [e,a,inv_zpow,← zpow_neg,← mul_assoc]
  have j (i : ℤ) : rot F h ^ i * rot F h = rot F h ^ (i+1) := by rw [zpow_add,zpow_one]
  rw [j,show -idx (!c) z + 1 = idx c z by cases c <;> simp [idx]; omega]
theorem natural (u : X → X) (l : ∀ b x, u (F b x) = F b (u x))
    (x : X) (c : Bool) (z : ℤ) : u (mate F h x c z) = mate F h (u x) c z := by
  have j (i : ℤ) (a : X) : u ((rot F h ^ i) a) = (rot F h ^ i) (u a) := by
    induction i using Int.induction_on generalizing a with
    | zero => simp
    | succ n ih =>
      rw [zpow_add,zpow_one,Equiv.Perm.mul_apply,Equiv.Perm.mul_apply,ih]
      have g : u (rot F h a) = rot F h (u a) := (l _ _).trans (congrArg (F true) (l _ _))
      rw [g]
    | pred n ih =>
      rw [sub_eq_add_neg,zpow_add,zpow_neg (rot F h) 1,zpow_one,Equiv.Perm.mul_apply,Equiv.Perm.mul_apply,ih]
      have g : u ((rot F h)⁻¹ a) = (rot F h)⁻¹ (u a) := (l _ _).trans (congrArg (F false) (l _ _))
      rw [g]
  unfold mate odd
  rw [Equiv.Perm.mul_apply,Equiv.Perm.mul_apply,j]
  exact congrArg (⇑(rot F h ^ idx c z)) (l false _)
abbrev Config (Y : Type) := Y × Bool × ℤ
def view (p : Config X) := (p.1,mate F h p.1 p.2.1 p.2.2)
def lift (b : Bool) (p : Config X) : Config X :=
  (F (face p.2.1 b) p.1,p.2.1,step b p.2.2)
theorem embedded (p : infiniteTrack F h) : Function.Injective (view F h) := by
  rintro ⟨x,c,z⟩ ⟨y,d,w⟩ s
  obtain ⟨e,t⟩ := Prod.mk.inj s
  change x=y at e
  subst y
  obtain ⟨rfl,rfl⟩ := unique F h p (x:=x) (c:=c) (d:=d) (z:=z) (t:=w) t
  rfl
theorem honest (b : Bool) (p : Config X) :
    view F h (lift F b p) = (F (face p.2.1 b) (view F h p).1,F (face p.2.1 b) (view F h p).2) :=
  Prod.ext rfl (sync F h p.1 p.2.1 b p.2.2).symm
include h in
theorem liftInv : Return.involutions (lift F) := by
  rintro b ⟨x,c,z⟩
  exact Prod.ext (h (face c b) x) (Prod.ext rfl (inv b z))
theorem perfect (free : ∀ b x, F b x ≠ x) (b : Bool) (p : Config X) : lift F b p ≠ p :=
  fun e => free (face p.2.1 b) _ (congrArg Prod.fst e)
def code (p : Config X) := p.2.2
theorem words (p : Config X) (w : List Bool) :
    code (eval (lift F) (liftInv F h) w p) = eval step inv w (code p) := by
  induction w with
  | nil => rfl
  | cons b w ih =>
    change step b (code (eval (lift F) (liftInv F h) w p)) = step b (eval step inv w (code p))
    rw [ih]
#print axioms exchange
#print axioms unique
#print axioms adjacent
#print axioms contact
#print axioms conjugate
#print axioms sync
#print axioms swapInv
#print axioms swapMate
#print axioms natural
#print axioms embedded
#print axioms honest
#print axioms liftInv
#print axioms perfect
#print axioms words
end Endpoint
end

section
namespace Selection
open RelationLine
-- All bijective choices of a common atomic pairing at each relational class.
def picks (f : ℤ → ℤ) := ∀ z, f z = step false z ∨ f z = step true z
theorem dichotomy (f : ℤ → ℤ) (p : picks f) (b : Function.Bijective f) :
    f = step false ∨ f = step true := by
  have next (z : ℤ) : f z = -z ↔ f (z+1) = -(z+1) := by
    constructor
    · intro h
      obtain ⟨t,e⟩ := b.2 (-z-1)
      rcases p t with j|j
      · change f t = -1-t at j
        have : t=z := by omega
        subst t;omega
      · change f t = -t at j
        have : t=z+1 := by omega
        rw [← this];exact j
    · intro h
      rcases p z with a|a
      · change f z = -1-z at a
        have := b.1 (show f z = f (z+1) by omega)
        omega
      · exact a
  have fixed (z : ℤ) : f z = -z ↔ f 0 = -0 := by
    induction z using Int.induction_on with
    | zero => rfl
    | succ n h => exact (next n).symm.trans h
    | pred n h =>
      have j := next (-(n:ℤ)-1)
      rw [sub_add_cancel] at j;exact j.trans h
  by_cases q : f 0 = -0
  · exact Or.inr (funext fun z => (fixed z).mpr q)
  · exact Or.inl (funext fun z => (p z).resolve_right (mt (fixed z).mp q))
theorem onlyFree (f : ℤ → ℤ) (p : picks f) (b : Function.Bijective f) :
    (∀ z, f z ≠ z) ↔ f = step false := by
  constructor
  · intro a;exact (dichotomy f p b).resolve_right (fun h => a 0 (by rw [h];rfl))
  · rintro rfl z;change -1-z ≠ z;omega
theorem backtrack (f : ℤ → ℤ) (p : picks f) (b : Function.Bijective f) :
    Function.Involutive f := by
  rcases dichotomy f p b with rfl|rfl
  · exact inv false
  · exact inv true
#print axioms dichotomy
#print axioms onlyFree
#print axioms backtrack
end Selection
end

section
namespace Factor
open Dihedral Direction RelationLine
variable {Y : Type} (R : ℤ → Y)
def descends (u : ℤ → ℤ) := Return.solve R (R ∘ u)
theorem fibres (u : ℤ → ℤ) :
    descends R u ↔ ∀ x y, R x = R y → R (u x) = R (u y) :=
  Obelisk.recovery_iff_constant_on_fibres _ _
def shift (i : ℤ) (x : ℤ) := x+i
def forwardOnly := descends R (shift 1) ∧ ¬descends R (shift (-1))
def broken (a b : ℤ) := a < b ∧ R a ≠ R b ∧ R (a+1) = R (b+1)
theorem collision :
    ¬descends R (shift (-1)) ↔ ∃ a b, broken R a b := by
  rw [fibres]
  constructor
  · intro t
    push Not at t
    obtain ⟨x,y,e,f⟩ := t
    by_cases h : x<y
    · exact ⟨x+ -1,y+ -1,by omega,f,by simp [e]⟩
    · have k : x ≠ y := fun l => f (congrArg _ (congrArg _ l))
      exact ⟨y+ -1,x+ -1,by omega,Ne.symm f,by simp [e]⟩
  · rintro ⟨a,b,_,ne,e⟩ h
    apply ne;simpa [shift] using h _ _ e
theorem carry (h : descends R (shift 1)) {x y : ℤ} (e : R x = R y)
    (t : ℤ) (p : 0 ≤ t) : R (x+t) = R (y+t) := by
  have go (n : ℕ) : R (x+n) = R (y+n) := by
    induction n with
    | zero => simpa using e
    | succ n ih =>
      rw [Nat.cast_succ,← add_assoc,← add_assoc]
      exact (fibres _ _).mp h _ _ ih
  simpa [Int.toNat_of_nonneg p] using go t.toNat
theorem moves (h : forwardOnly R) (k : ℤ) : descends R (shift k) ↔ 0 ≤ k := by
  constructor
  · intro d;by_contra! neg
    apply h.2;rw [fibres]
    intro x y e
    have a := carry R h.1 ((fibres _ _).mp d x y e) (-1-k) (by omega)
    change R (x+k+(-1-k)) = R (y+k+(-1-k)) at a
    rwa [show x+k+(-1-k)=shift (-1) x by unfold shift;omega,
      show y+k+(-1-k)=shift (-1) y by unfold shift;omega] at a
  · exact fun a => (fibres _ _).mpr fun _ _ e => carry R h.1 e k a
theorem menu (h : forwardOnly R) (w : List Bool) :
    descends R (eval step inv w) ↔ ∃ k : ℤ, 0 ≤ k ∧ eval step inv w = rot step inv ^ k := by
  have p (k : ℤ) : ⇑(rot step inv ^ k) = shift k := funext (power k)
  constructor
  · intro d
    rcases normal step inv w with ⟨k,e⟩|⟨k,e⟩
    · rw [e,p] at d;exact ⟨k,(moves R h k).mp d,e⟩
    · rw [e,fibres] at d
      exfalso;apply h.2;rw [fibres]
      intro x y a
      have u := d _ _ ((fibres _ _).mp h.1 _ _ (d _ _ a))
      simp only [shift,reflectionAction] at u ⊢
      rwa [show k-1-(k-1-x+1)=x+ -1 by omega,
           show k-1-(k-1-y+1)=y+ -1 by omega] at u
  · rintro ⟨k,a,e⟩;rw [e,p];exact (moves R h k).mpr a
-- A collision repeats forever to its right. Earlier collisions with different predecessors are impossible.
theorem tail (h : descends R (shift 1)) {a b : ℤ} (j : broken R a b)
    {s t : ℤ} (u : a < s) (v : a < t) (e : R (s+1) = R (t+1)) : R s = R t := by
  have r (x : ℤ) (l : a < x) : R x = R (x+1+(b-a-1)) := by
    have q := carry R h j.2.2 (x-a-1) (by omega)
    rwa [show a+1+(x-a-1)=x by omega,show b+1+(x-a-1)=x+1+(b-a-1) by omega] at q
  rw [r s u,r t v]
  exact carry R h e _ (by have := j.1;omega)
theorem oneMerge (h : descends R (shift 1)) {a b s t : ℤ}
    (j : broken R a b) (k : broken R s t) : a=s ∧ R b = R t := by
  have n : ¬a<s := fun f => k.2.1 (tail R h j f (lt_trans f k.1) k.2.2)
  have m : ¬s<a := fun f => j.2.1 (tail R h k f (lt_trans f j.1) j.2.2)
  have eq : a=s := by omega
  subst s
  exact ⟨rfl,tail R h j j.1 k.1 (j.2.2.symm.trans k.2.2)⟩
theorem split (h : descends R (shift 1)) {a b : ℤ} (j : broken R a b)
    (x y : ℤ) (e : R (x+1) = R (y+1)) (ne : R x ≠ R y) :
    (x=a ∧ R y = R b) ∨ (y=a ∧ R x = R b) := by
  rcases lt_trichotomy x y with p|p|p
  · exact Or.inl (oneMerge R h ⟨p,ne,e⟩ j)
  · exact (ne (congrArg R p)).elim
  · exact Or.inr (oneMerge R h ⟨p,Ne.symm ne,e.symm⟩ j)
theorem repairIff (h : descends R (shift 1)) {a b : ℤ} (j : broken R a b)
    {L : Type} (tag : Y → L) :
    Return.solve (fun x => (R (x+1),tag (R x))) R ↔ tag (R a) ≠ tag (R b) := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun f e => j.2.1 (f a b (Prod.ext j.2.2 e))
  · intro n x y eq
    obtain ⟨p,q⟩ := Prod.mk.inj eq
    by_contra ne
    rcases split R h j x y p ne with ⟨rfl,g⟩|⟨rfl,g⟩
    · exact n (q.trans (congrArg _ g))
    · exact n (q.symm.trans (congrArg _ g))
theorem oneBit (h : forwardOnly R) :
    (¬Return.solve (fun x => R (x+1)) R) ∧
      ∃ tag : Y → Bool, Return.solve (fun x => (R (x+1),tag (R x))) R := by
  classical
  obtain ⟨a,b,j⟩ := (collision R).mp h.2
  constructor
  · unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
    exact fun e => j.2.1 (e a b j.2.2)
  · refine ⟨fun y => decide (y=R b), (repairIff R h.1 j (fun y => decide (y=R b))).mpr ?_⟩
    simp [j.2.1]
-- Recurrence is stated using only equality of the record along future completions.
def recurrent (x : ℤ) := ∃ d : ℤ, 0 < d ∧ R x = R (x+d)
theorem start (h : descends R (shift 1)) {a b : ℤ} (j : broken R a b)
    (x : ℤ) : recurrent R x ↔ a < x := by
  constructor
  · rintro ⟨d,p,e⟩
    by_contra! v
    have u (s : ℤ) (l : x ≤ s) : R s = R (s+d) := by
      have g := carry R h e (s-x) (by omega)
      rwa [show x+(s-x)=s by omega,show x+d+(s-x)=s+d by omega] at g
    have r := carry R h j.2.2 (d-1) (by omega)
    rw [show a+1+(d-1)=a+d by omega,show b+1+(d-1)=b+d by omega] at r
    exact j.2.1 ((u a v).trans (r.trans (u b (le_trans v j.1.le)).symm))
  · intro l
    refine ⟨b-a,by have := j.1;omega,?_⟩
    have e := carry R h j.2.2 (x-a-1) (by omega)
    rwa [show a+1+(x-a-1)=x by omega,show b+1+(x-a-1)=x+(b-a) by omega] at e
theorem readable (h : descends R (shift 1)) : Return.solve R (recurrent R) := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  exact propext ⟨fun ⟨d,p,u⟩ => ⟨d,p,e.symm.trans (u.trans (carry R h e d p.le))⟩,
    fun ⟨d,p,u⟩ => ⟨d,p,e.trans (u.trans (carry R h e.symm d p.le))⟩⟩
theorem endogenous (h : forwardOnly R) :
    Return.solve R (recurrent R) ∧ arrow (recurrent R) (shift 1) ∧
    ∃! a, ¬recurrent R a ∧ recurrent R (a+1) := by
  obtain ⟨a,b,j⟩ := (collision R).mp h.2
  have t := start R h.1 j
  refine ⟨readable R h.1,⟨fun x => ?_,a,?_,?_⟩,a,?_,?_⟩
  · rw [t,t];unfold shift;omega
  · rw [t];omega
  · rw [t];unfold shift;omega
  · change ¬recurrent R a ∧ recurrent R (a+1);rw [t,t];omega
  · intro x e;change ¬recurrent R x ∧ recurrent R (x+1) at e;rw [t,t] at e;omega
theorem zeroReset (h : forwardOnly R) (w : List Bool) :
    descends R (eval step inv w) ↔ safe (recurrent R) (eval step inv w) := by
  have q : arrow (recurrent R) (rot step inv) := by
    rw [show ⇑(rot step inv) = shift 1 from funext forward]
    exact (endogenous R h).2.1
  rw [menu R h,exactMenu step inv _ q]
theorem unbounded (h : forwardOnly R) :
    ∃ f : ℕ → ℤ, Function.Injective (R ∘ f) := by
  obtain ⟨a,b,j⟩ := (collision R).mp h.2
  refine ⟨fun n => a-(n:ℤ),?_⟩
  have sep (s t : ℤ) (u : s ≤ a) (v : s < t) (e : R s = R t) : False := by
    apply (not_lt.mpr u) ((start R h.1 j s).mp _)
    exact ⟨t-s,by omega,by rwa [show s+(t-s)=t by omega]⟩
  intro m n e
  change R (a-(m:ℤ)) = R (a-(n:ℤ)) at e
  rcases lt_trichotomy m n with p|p|p
  · exact (sep _ _ (by omega) (by omega) e.symm).elim
  · exact p
  · exact (sep _ _ (by omega) (by omega) e).elim
theorem finiteImpossible [Finite Y] : ¬forwardOnly R := by
  intro h;obtain ⟨f,t⟩ := unbounded R h
  have : Finite ℕ := Finite.of_injective _ t
  exact not_finite ℕ
-- A refinement allowing both directions must retain the full relation.
def orbitProfile (x : ℤ) (i : ℤ) := R (x+i)
theorem separates (h : forwardOnly R) : Function.Injective (orbitProfile R) := by
  obtain ⟨a,b,j⟩ := (collision R).mp h.2
  have p (x y : ℤ) (e : orbitProfile R x = orbitProfile R y) : y ≤ x := by
    by_contra! l
    have s : R (x+(a-x)) = R (y+(a-x)) := congrFun e (a-x)
    rw [show x+(a-x)=a by omega,show y+(a-x)=a+(y-x) by omega] at s
    exact lt_irrefl a ((start R h.1 j a).mp ⟨y-x,by omega,s⟩)
  exact fun _ _ e => le_antisymm (p _ _ e.symm) (p _ _ e)
theorem complete (h : forwardOnly R) {L : Type} (read : ℤ → L) :
    Return.solve read (orbitProfile R) ↔ Function.Injective read := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun t _ _ e => separates R h (t _ _ e),fun t _ _ e => congrArg _ (t e)⟩
#print axioms fibres
#print axioms collision
#print axioms carry
#print axioms moves
#print axioms menu
#print axioms tail
#print axioms oneMerge
#print axioms split
#print axioms repairIff
#print axioms oneBit
#print axioms start
#print axioms readable
#print axioms endogenous
#print axioms zeroReset
#print axioms unbounded
#print axioms finiteImpossible
#print axioms separates
#print axioms complete
end Factor
end

section
namespace Boundary
open Direction Dihedral RelationLine Factor
-- Static read made directly from the unlabeled relational depth.
def read (z : ℤ) : ℕ := (1-z).toNat
def byDepth (d : ℕ) : ℕ := if d=0 then 1 else if d%2 = 0 then 0 else d/2+2
def asks (z : ℤ) (n : ℕ) := z+n=0
theorem static (z : ℤ) : byDepth (depth z) = read z := by
  have a := levels z;unfold byDepth read;split at a <;> split_ifs <;> omega
theorem profile (x y : ℤ) : read x = read y ↔ asks x = asks y := by
  unfold read asks
  constructor
  · intro e;funext i;apply propext;omega
  · intro t
    have a := iff_of_eq (congrFun t (-x).toNat)
    have b := iff_of_eq (congrFun t (-y).toNat)
    omega
theorem contact (z : ℤ) : read z = 1 ↔ z = 0 := by unfold read;omega
theorem countdown (z : ℤ) : read (z+1) = read z - 1 := by unfold read;omega
theorem induced : forwardOnly read := by
  refine ⟨(fibres _ _).mpr ?_, (collision _).mpr ⟨0,1,by unfold broken read;omega⟩⟩
  intro x y e;unfold shift;rw [countdown,countdown,e]
theorem permanent (z : ℤ) : recurrent read z ↔ read z = 0 := by
  have j : broken read 0 1 := by unfold broken read;omega
  rw [start read induced.1 j];unfold read;omega
theorem lost (z : ℤ) :
    (read z = 0 ↔ ∀ i : ℕ, ¬asks z i) ∧ (read z = 0 ↔ 0 < z) := by
  unfold read asks
  refine ⟨⟨fun a i => by omega,fun a => ?_⟩,by omega⟩
  have := a (-z).toNat;omega
theorem forbidden : read 1 = read 2 ∧ read (1-1) ≠ read (2-1) := by decide +kernel
theorem reverse : ¬Return.solve read (fun z => read (z-1)) := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => forbidden.2 (h 1 2 forbidden.1)
theorem anyWord (w : List Bool) :
    descends read (eval step inv w) ↔ ∃ i : ℤ, 0 ≤ i ∧ ∀ z, eval step inv w z = z+i := by
  rw [menu _ induced]
  exact ⟨fun ⟨i,p,e⟩ => ⟨i,p,fun z => by rw [e,power]⟩,
    fun ⟨i,p,e⟩ => ⟨i,p,Equiv.ext fun z => (e z).trans (power i z).symm⟩⟩
variable {Y : Type} (R : ℤ → Y)
def knows := Return.solve R (fun z => z=0)
theorem least :
    Return.solve R read ↔ Return.solve R asks := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h x y e => (profile x y).mp (h x y e),fun h x y e => (profile x y).mpr (h x y e)⟩
theorem minimal (p : knows R) (d : descends R (shift 1)) : Return.solve R read := by
  unfold knows Return.solve at p;rw [Obelisk.recovery_iff_constant_on_fibres] at p
  rw [least];unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y e;funext i
  exact p _ _ (carry R d e i (by omega))
theorem both (p : knows R) (d : descends R (shift 1)) :
    descends R (shift (-1)) ↔ Function.Injective R := by
  constructor
  · intro b
    have q := minimal R p d
    unfold Return.solve at q;rw [Obelisk.recovery_iff_constant_on_fibres] at q
    have eq (x y : ℤ) (e : R x = R y) (n : ℕ) : R (x-n) = R (y-n) := by
      induction n with
      | zero => simpa using e
      | succ n ih =>
        rw [Nat.cast_succ,← sub_sub,← sub_sub]
        simpa [shift,sub_eq_add_neg] using (fibres R _).mp b _ _ ih
    intro x y e
    have a := q _ _ (eq x y e (max x y).toNat)
    unfold read at a;omega
  · exact fun i => (fibres _ _).mpr fun _ _ e => congrArg (fun z => R (shift (-1) z)) (i e)
theorem forced (p : knows R) (d : descends R (shift 1)) (loss : ¬Function.Injective R) :
    (∃! a, ¬recurrent R a ∧ recurrent R (a+1)) ∧
    (∀ w, descends R (eval step inv w) ↔ safe (recurrent R) (eval step inv w)) ∧
    (∀ w, descends R (eval step inv w) ↔ descends read (eval step inv w)) := by
  have h : forwardOnly R := ⟨d,mt (both R p d).mp loss⟩
  exact ⟨(endogenous R h).2.2,zeroReset R h,fun w => (menu R h w).trans (menu read induced w).symm⟩
-- The opposite order admits an equally small mirror reading.
def opposite (z : ℤ) := read (-z)
theorem twin :
    knows read ∧ knows opposite ∧ descends opposite (shift (-1)) ∧
    ¬descends opposite (shift 1) ∧ Function.Injective (fun z => (read z,opposite z)) := by
  unfold knows Return.solve
  rw [Obelisk.recovery_iff_constant_on_fibres,Obelisk.recovery_iff_constant_on_fibres,
    fibres,fibres]
  unfold opposite read shift
  refine ⟨fun _ _ e => propext (by omega),fun _ _ e => propext (by omega),
    fun _ _ e => by omega,fun h => ?_,fun x y e => ?_⟩
  · have := h (-1) (-2) (by decide +kernel);omega
  · obtain ⟨a,b⟩ := Prod.mk.inj e;omega
theorem allFinite [Finite Y] (p : knows R) : ¬descends R (shift 1) := by
  intro d
  have j : Function.Injective R := (both R p d).mp (by
    by_contra n;exact finiteImpossible R ⟨d,n⟩)
  have : Finite ℤ := Finite.of_injective _ j
  exact not_finite ℤ
-- An invariant state constraint on a complete path cannot forbid its own retracing.
theorem retrace {X : Type} (F : Bool → X → X) (q : Return.involutions F)
    (u v : X) (w : List Bool) (e : eval F q w u = v) : eval F q w.reverse v = u := by
  subst v;exact Anonymity.inv F q w u
#print axioms static
#print axioms profile
#print axioms contact
#print axioms countdown
#print axioms induced
#print axioms permanent
#print axioms lost
#print axioms forbidden
#print axioms reverse
#print axioms anyWord
#print axioms least
#print axioms minimal
#print axioms both
#print axioms forced
#print axioms twin
#print axioms allFinite
#print axioms retrace
end Boundary
end

section
namespace Budget
open Boundary
abbrev Window (n : ℕ) := {k : ℤ // -(n:ℤ) ≤ k}
def requests (n : ℕ) (z : ℤ) (k : Window n) := Boundary.read (z+k.1)
def tag (n : ℕ) (z : ℤ) : Fin (n+1) :=
  ⟨min (z-1).toNat n,by omega⟩
def sample {n : ℕ} (i : Fin (n+1)) := (i.val : ℤ)+1
def atLimit (n : ℕ) : Window n := ⟨-(n:ℤ),le_rfl⟩
theorem same {n : ℕ} (i : Fin (n+1)) : Boundary.read (sample i) = 0 := by
  unfold Boundary.read sample;omega
theorem separate {n : ℕ} (i j : Fin (n+1)) (e : requests n (sample i) = requests n (sample j)) :
    i=j := by
  have a := congrFun e (atLimit n)
  simp only [requests,atLimit,sample,Boundary.read] at a
  apply Fin.ext;omega
theorem lower {n : ℕ} {Y : Type} (r : ℤ → Y)
    (h : Return.solve (fun z => (Boundary.read z,r z)) (requests n)) :
    Function.Injective (fun i : Fin (n+1) => r (sample i)) := by
  unfold Return.solve at h;rw [Obelisk.recovery_iff_constant_on_fibres] at h
  intro i j e
  exact separate i j (h _ _ (Prod.ext ((same i).trans (same j).symm) e))
theorem cost {n : ℕ} {Y : Type} [Fintype Y] (r : ℤ → Y)
    (h : Return.solve (fun z => (Boundary.read z,r z)) (requests n)) :
    n+1 ≤ Fintype.card Y := by simpa using Fintype.card_le_of_injective _ (lower r h)
theorem exact (n : ℕ) :
    Return.solve (fun z => (Boundary.read z,tag n z)) (requests n) := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y e;obtain ⟨a,b⟩ := Prod.mk.inj e
  have v := congrArg Fin.val b
  simp only [tag] at v
  funext k;have := k.property
  unfold requests Boundary.read;unfold Boundary.read at a
  omega
-- The binary tests ask whether there is direct contact after j backward turns.
def question {n : ℕ} (i : Fin (n+1)) (j : Fin (n+1)) := decide (sample i - (j.val:ℤ) = 0)
theorem distinguish {n : ℕ} (i j : Fin (n+1)) (a : i ≠ j) :
    ∃ k, question i k ≠ question j k := by
  have ne : i.val ≠ j.val := mt Fin.ext a
  rcases lt_or_gt_of_ne ne with h|h
  · refine ⟨⟨i.val+1,by omega⟩,?_⟩
    simp [question,sample];omega
  · refine ⟨⟨j.val+1,by omega⟩,?_⟩
    simp [question,sample];omega
theorem faithful (n : ℕ) (z : ℤ) (v : Boundary.read z = 0) (j : Fin (n+1)) :
    question (tag n z) j = true ↔ z-(j.val:ℤ)=0 := by
  simp [question,sample,tag]
  unfold Boundary.read at v;omega
open Module
variable {Y Z T : Type} [NormedAddCommGroup Y] [InnerProductSpace ℂ Y]
  [NormedAddCommGroup Z] [InnerProductSpace ℂ Z] [Fintype T]
theorem quantum {n : ℕ} [FiniteDimensional ℂ Y] {rho : Fin (n+1) → T → Y}
    {D : Fin (n+1) → Bool → Y →ₗ[ℂ] Z} (h : Seven.Readable question rho D) :
    n+1 ≤ finrank ℂ Y := by
  simpa using Seven.dimension h distinguish
theorem attains (n : ℕ) :
    Seven.Readable (question (n:=n)) Seven.basis (Seven.mask question) ∧
      finrank ℂ (EuclideanSpace ℂ (Fin (n+1))) = n+1 :=
  ⟨Seven.attains _,by simp⟩
#print axioms same
#print axioms separate
#print axioms lower
#print axioms cost
#print axioms exact
#print axioms distinguish
#print axioms faithful
#print axioms quantum
#print axioms attains
end Budget
end

section
namespace Realization
open RelationLine Endpoint Dihedral Factor Twin Extension
theorem instanceInv : Return.involutions Line.pair := fun b => (Line.perfect b).1
theorem exampleTrack : infiniteTrack Line.pair instanceInv := by
  let g := rot Line.pair instanceInv
  have add (x : Line.X) : g x = (x.1+1,x.2) := Line.shift x
  have sub (x : Line.X) : g⁻¹ x = (x.1-1,x.2) := by
    apply g.injective;rw [show g (g⁻¹ x) = x from g.apply_symm_apply x,add,sub_add_cancel]
  have formula (i : ℤ) (x : Line.X) : (g ^ i) x = (x.1+i,x.2) := by
    induction i using Int.induction_on generalizing x with
    | zero => simp
    | succ i e =>
      rw [zpow_add,zpow_one,Equiv.Perm.mul_apply,e,add]
      apply Prod.ext
      · dsimp;omega
      · rfl
    | pred i e =>
      rw [sub_eq_add_neg,zpow_add,zpow_neg g 1,zpow_one,Equiv.Perm.mul_apply,e,sub]
      apply Prod.ext
      · dsimp;omega
      · rfl
  intro x a b e
  change (g ^ a) x = (g ^ b) x at e
  rw [formula,formula] at e
  exact add_left_cancel (Prod.mk.inj e).1
variable {X : Type} (F : Bool → X → X) (h : Return.involutions F)
def record (p : Config X) := Boundary.read (code p)
def mark (p : Config X) := record p = 0
def display (p : Config X) : Registers := if record p = 0 then Register.hot else blank
def pulse (p : Config X) : Sensor.S := if record p = 1 then some false else none
def turn (p : Config X) := lift F true (lift F false p)
theorem coordinate (p : Config X) : code (turn F p) = code p + 1 := forward _
theorem tick (p : Config X) : record (turn F p) = record p - 1 := by
  rw [record,coordinate,Boundary.countdown];rfl
theorem monitors (p : Config X) : display (turn F p) = gate (pulse p) (display p) := by
  unfold display pulse
  rw [tick]
  by_cases u : record p = 0
  · rw [u];rfl
  by_cases t : record p = 1
  · rw [t];rfl
  rw [ite_eq_right (show record p - 1 ≠ 0 by omega),ite_eq_right u,ite_eq_right t];rfl
theorem first (p : Config X) (l : infiniteTrack F h) :
    (¬mark p ∧ mark (turn F p)) ↔ ∃ b, (view F h p).2 = F b (view F h p).1 := by
  rw [show (∃ b, (view F h p).2 = F b (view F h p).1) ↔ code p = 0 from
    contact F h l p.1 p.2.1 p.2.2,← Boundary.contact]
  unfold mark;rw [tick];unfold record;omega
theorem neverReset (p : Config X) : mark p → mark (turn F p) := by
  unfold mark;rw [tick];omega
theorem full (x : X) (w : List Bool) :
    descends Boundary.read (eval step inv w) ↔
    Return.solve (record (X:=X)) (record ∘ eval (lift F) (liftInv F h) w) := by
  rw [fibres];unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro d p q e
    simp only [Function.comp_apply,record];rw [Endpoint.words F h,Endpoint.words F h];exact d _ _ e
  · intro d i j e
    have a := d (x,false,i) (x,false,j) e
    simp only [Function.comp_apply,record] at a;rw [Endpoint.words F h,Endpoint.words F h] at a
    exact a
theorem only (x : X) (w : List Bool) :
    Return.solve (record (X:=X)) (record ∘ eval (lift F) (liftInv F h) w) ↔
      ∃ k : ℤ, 0 ≤ k ∧ ∀ z, eval step inv w z = z+k :=
  (full F h x w).symm.trans (Boundary.anyWord w)
theorem generated (x : X) :
    ∃ p q : Config X, turn F p = q ∧
      record p = 1 ∧ record q = 0 ∧
      ¬Return.solve (record (X:=X)) (record ∘ eval (lift F) (liftInv F h) [false,true]) := by
  let p : Config X := (x,false,0)
  refine ⟨p,turn F p,rfl,rfl,by rw [tick];rfl,?_⟩
  rw [← full F h x,fibres]
  exact fun f => Boundary.forbidden.2 (f 1 2 Boundary.forbidden.1)
theorem physical :
    (∀ b, Function.Involutive (lift Line.pair b) ∧ ∀ p, lift Line.pair b p ≠ p) ∧
    Function.Injective (view Line.pair instanceInv) ∧
    (∀ b p, view Line.pair instanceInv (lift Line.pair b p) =
      (Line.pair (face p.2.1 b) (view Line.pair instanceInv p).1,
       Line.pair (face p.2.1 b) (view Line.pair instanceInv p).2)) :=
  ⟨fun b => ⟨liftInv Line.pair instanceInv b,perfect Line.pair (fun a => (Line.perfect a).2) b⟩,
   embedded _ _ exampleTrack,honest _ _⟩
-- The order of the two primitive operations costs one bit at contact.
def bothOrders (b : Bool) (z : ℤ) := step (!b) (step b z)
theorem orders (z : ℤ) :
    bothOrders false z = z+1 ∧ bothOrders true z = z-1 := by
  unfold bothOrders;change -(-1-z) = _ ∧ -1- -z = _;omega
theorem selection (b : Bool) : step b 0 ≠ 0 ↔ b=false := by cases b <;> decide +kernel
theorem timing {K : Type} (r : Bool → K) :
    Return.solve (fun b => (Boundary.read 0,r b)) (fun b => Boundary.read (bothOrders b 0)) ↔
      r false ≠ r true := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro f e;exact (by decide +kernel : Boundary.read (bothOrders false 0) ≠
      Boundary.read (bothOrders true 0)) (f _ _ (Prod.ext rfl e))
  · intro ne a b e
    have t := (Prod.mk.inj e).2
    have g : a=b := by cases a <;> cases b <;> first | rfl | exact (ne t).elim | exact (ne t.symm).elim
    rw [g]
theorem orderBit :
    Return.solve (fun b => (Boundary.read 0,b)) (fun b => Boundary.read (bothOrders b 0)) :=
  (timing id).mpr (by decide +kernel)
-- Stability of the domain of states alone never excludes the reverse path.
inductive Path {W : Type} (U : Bool → W → W) (P : W → Prop) : W → W → Prop where
  | nil (x) : P x → Path U P x x
  | edge (b) (x) : P x → P (U b x) → Path U P x (U b x)
  | join {x y z} : Path U P x y → Path U P y z → Path U P x z
theorem symmetric {W : Type} (U : Bool → W → W) (j : Return.involutions U) (P : W → Prop)
    {x y : W} (p : Path U P x y) : Path U P y x := by
  induction p with
  | nil x e => exact .nil x e
  | edge b x a c =>
    have t := Path.edge (U:=U) (P:=P) b (U b x) c (by rwa [j b x])
    rwa [j b x] at t
  | join _ _ i k => exact .join k i
-- Every nonconstant change of relationship in a reversible atomic selector
-- has the same order when the first selector must move direct contact.
theorem blockUnique (f g : ℤ → ℤ) (a : Selection.picks f) (b : Selection.picks g)
    (p : Function.Bijective f) (q : Function.Bijective g)
    (start : f 0 ≠ 0) (distinct : f ≠ g) : ∀ z, g (f z) = z+1 := by
  have firstChoice : f = step false := (Selection.dichotomy f a p).resolve_right
    (fun e => start (by rw [e];rfl))
  have secondChoice : g = step true := (Selection.dichotomy g b q).resolve_left
    (fun e => distinct (firstChoice.trans e.symm))
  rw [firstChoice,secondChoice]
  exact forward
theorem strict (x : X) (l : infiniteTrack F h) :
    ∃ p : Config X, (∃ b, (view F h p).2 = F b (view F h p).1) ∧
      display p = blank ∧ display (turn F p) = Register.hot ∧
      (∀ n : ℕ, mark ((turn F)^[n] (turn F p))) ∧
      ¬Return.solve (record (X:=X)) (record ∘ eval (lift F) (liftInv F h) [false,true]) := by
  obtain ⟨p,r,rfl,a,b,c⟩ := generated F h x
  have t : mark (turn F p) := b
  refine ⟨p,(first F h p l).mp ⟨fun u => by unfold mark at u;omega,t⟩,
    by unfold display;rw [a];rfl,by unfold display;rw [b];rfl,?_,c⟩
  exact fun n => Direction.powers mark (neverReset F) n _ t
#print axioms instanceInv
#print axioms exampleTrack
#print axioms coordinate
#print axioms tick
#print axioms monitors
#print axioms first
#print axioms neverReset
#print axioms full
#print axioms only
#print axioms generated
#print axioms physical
#print axioms orders
#print axioms selection
#print axioms timing
#print axioms orderBit
#print axioms symmetric
#print axioms blockUnique
#print axioms strict
end Realization
end


section
namespace Domino
abbrev Site := ℤ × Bool
def pair (b : Bool) (x : Site) : Site :=
  (if b then x.1 else if x.2 then x.1+1 else x.1-1, !x.2)
theorem inv : Return.involutions pair := by
  rintro b ⟨i,t⟩;cases b <;> cases t <;> simp [pair]
theorem perfect (b : Bool) (x : Site) : pair b x ≠ x := by
  rcases x with ⟨i,t⟩;cases t <;> simp [pair]
def mirror (z : ℤ) (x : Site) : Site := (-1-2*z-x.1,!x.2)
theorem refl (z : ℤ) : Function.Involutive (mirror z) := by
  rintro ⟨i,t⟩;simp [mirror]
theorem commute (z : ℤ) (b : Bool) (x : Site) :
    pair b (mirror z x) = mirror z (pair b x) := by
  rcases x with ⟨i,t⟩;cases b <;> cases t <;> simp [pair,mirror] <;> omega
def test (a : Option Bool) (x : Site) : Site :=
  match a with
  | none => x
  | some b => pair b x
theorem localFixed (z : ℤ) (a : Option Bool) (x y : Site) :
    test a (mirror z x) = mirror z y ↔ test a x = y := by
  cases a with
  | none => exact (refl z).injective.eq_iff
  | some b => simp only [test,commute,(refl z).injective.eq_iff]
theorem reciprocal (a : Option Bool) (x y : Site) : test a x = y ↔ test a y = x := by
  have h : Function.Involutive (test a) := by cases a with
    | none => exact fun _ => rfl
    | some b => exact inv b
  exact ⟨fun e => e ▸ h x, fun e => e ▸ h y⟩
def leftRoot : Site := (0,false)
def rightRoot (z : ℤ) := mirror z leftRoot
theorem contact (z : ℤ) : (∃ b, pair b leftRoot = rightRoot z) ↔ z=0 := by
  constructor
  · rintro ⟨b,e⟩;cases b <;> simp [pair,leftRoot,rightRoot,mirror] at e <;> omega
  · rintro rfl;exact ⟨false,rfl⟩
def heads (z : ℤ) := (leftRoot,rightRoot z)
def common (b : Bool) (p : Site × Site) := (pair b p.1,pair b p.2)
def slide (i : ℤ) (x : Site) : Site := (x.1+i,x.2)
theorem sliding (i : ℤ) :
    Function.Bijective (slide i) ∧ ∀ b x, slide i (pair b x) = pair b (slide i x) := by
  have a (j : ℤ) (x : Site) : slide (-j) (slide j x) = x := by simp [slide]
  refine ⟨⟨(show Function.LeftInverse (slide (-i)) (slide i) from a i).injective,
    fun x => ⟨slide (-i) x,by simpa using a (-i) x⟩⟩,?_⟩
  rintro b ⟨k,t⟩;cases b <;> cases t <;> simp [slide,pair] <;> omega
theorem moving (z : ℤ) (b : Bool) :
    common (!b) (heads z) = Prod.map (slide (if b then -2*z else -1-2*z))
      (slide (if b then -2*z else -1-2*z)) ((heads (RelationLine.step b z)).swap) := by
  cases b <;> simp [common,heads,leftRoot,rightRoot,mirror,slide,pair,RelationLine.step,Prod.map] <;> omega
theorem trim (z : ℤ) (x : Site) :
    mirror z (slide 1 x) = slide 1 (mirror (z+1) x) := by
  simp [mirror,slide];omega
theorem turn (z : ℤ) :
    common false (common true (heads z)) =
      Prod.map (slide 1) (slide 1) (heads (z+1)) := by
  simp [common,heads,leftRoot,rightRoot,mirror,slide,pair,Prod.map];omega
#print axioms inv
#print axioms perfect
#print axioms refl
#print axioms commute
#print axioms localFixed
#print axioms reciprocal
#print axioms contact
#print axioms sliding
#print axioms moving
#print axioms trim
#print axioms turn
end Domino
end

section
namespace Incidence
open Domino
abbrev Domain := ℤ → Prop
def hasRay (P : Domain) := ∀ i, 0 ≤ i → P i
def room (P : Domain) (x : Site) := P x.1
-- The two internal tables never depend on z. Include them anyway.
def chart (P Q : Domain) (z : ℤ) (side : Bool) (x : Site) :=
  if side then (Q x.1, mirror z x) else (P x.1, x)
def whole (P Q : Domain) (z : ℤ) (s t : Bool) (x y : Site) (a : Option Bool) :=
  (chart P Q z s x).1 ∧ (chart P Q z t y).1 ∧ test a (chart P Q z s x).2 = (chart P Q z t y).2
def sees (P Q : Domain) (z : ℤ) :=
  ∃ i j : ℤ, P i ∧ Q j ∧ -2 ≤ 2*z+i+j ∧ 2*z+i+j ≤ 0
theorem window (z : ℤ) (i j : ℤ) :
    (∃ s t a, test a (i,s) = mirror z (j,t)) ↔ -2 ≤ 2*z+i+j ∧ 2*z+i+j ≤ 0 := by
  constructor
  · rintro ⟨s,t,_|b,e⟩
    · simp [test,mirror] at e;omega
    · cases b <;> cases s <;> simp [test,pair,mirror] at e <;> omega
  · intro h
    by_cases q : 2*z+i+j=0
    · exact ⟨false,false,some false,by simp [test,pair,mirror];omega⟩
    by_cases r : 2*z+i+j= -1
    · exact ⟨false,true,none,by simp [test,mirror];omega⟩
    exact ⟨true,true,some false,by simp [test,pair,mirror];omega⟩
theorem cross (P Q : Domain) (z : ℤ) :
    sees P Q z ↔ ∃ x y a, whole P Q z false true x y a := by
  constructor
  · rintro ⟨i,j,l,r,g⟩
    obtain ⟨s,t,a,e⟩ := (window z i j).mpr g
    exact ⟨(i,s),(j,t),a,l,r,e⟩
  · rintro ⟨⟨i,s⟩,⟨j,t⟩,a,l,r,e⟩
    exact ⟨i,j,l,r,(window z i j).mp ⟨s,t,a,e⟩⟩
theorem pin {P Q : Domain} {z w : ℤ} (e : whole P Q z = whole P Q w)
    (p : sees P Q z) : z=w := by
  obtain ⟨x,y,a,l⟩ := (cross P Q z).mp p
  have g := l.2.2
  rw [e] at l
  have r := l.2.2
  change test a x = mirror z y at g
  change test a x = mirror w y at r
  have j := congrArg Prod.fst (g.symm.trans r)
  simp only [mirror] at j;omega
theorem silent {P Q : Domain} {z : ℤ} (p : ¬sees P Q z) (x y : Site) (a : Option Bool) :
    ¬whole P Q z true false x y a :=
  fun ⟨l,r,e⟩ => p ((cross P Q z).mpr ⟨y,x,a,r,l,(reciprocal _ _ _).mp e⟩)
theorem fibres (P Q : Domain) (z w : ℤ) :
    whole P Q z = whole P Q w ↔ z=w ∨ (¬sees P Q z ∧ ¬sees P Q w) := by
  constructor
  · intro e;by_cases p : z=w
    · exact Or.inl p
    · exact Or.inr ⟨fun l => p (pin e l),fun l => p (pin e.symm l).symm⟩
  · rintro (rfl|⟨p,q⟩)
    · rfl
    funext s t x y a;apply propext
    cases s <;> cases t
    · rfl
    · exact iff_of_false (fun h => p ((cross _ _ _).mpr ⟨x,y,a,h⟩))
        (fun h => q ((cross _ _ _).mpr ⟨x,y,a,h⟩))
    · exact iff_of_false (silent p _ _ _) (silent q _ _ _)
    · simp only [whole,chart,ite_true,localFixed]
#print axioms window
#print axioms cross
#print axioms pin
#print axioms silent
#print axioms fibres
end Incidence
end

section
namespace Separation
open Incidence
def bounded (P : Domain) := ∃ k : ℤ, ∀ i, P i → k ≤ i
def throughout (P : Domain) := ∀ i, P i
def connected (P : Domain) := ∀ a b c, P a → a ≤ b → b ≤ c → P c → P b
def split (P Q : Domain) := ∃ z, ¬sees P Q z
variable (P Q : Domain)
theorem noCross (z : ℤ) (p : ¬sees P Q z) :
    ¬∃ x y a, whole P Q z false true x y a := mt (cross _ _ _).mpr p
theorem swap (z : ℤ) : sees P Q z ↔ sees Q P z := by
  constructor <;> rintro ⟨i,j,u,v,l,h⟩ <;> exact ⟨j,i,v,u,by omega,by omega⟩
theorem anchored (q : hasRay Q) (z : ℤ) (s : ¬sees P Q z) :
    ∀ i, P i → -2*z < i := by
  intro i a
  by_contra! e
  exact s ⟨i,-2*z-i,a,q _ (by omega),by omega,by omega⟩
theorem far (p : bounded P) (q : bounded Q) :
    ∃ k : ℤ, ∀ z, k ≤ z → ¬sees P Q z := by
  obtain ⟨a,u⟩ := p;obtain ⟨b,v⟩ := q
  refine ⟨max 0 (1-a-b),?_⟩
  rintro z t ⟨i,j,l,r,_,g⟩
  have := u i l;have := v j r;omega
theorem equivalent (p : hasRay P) (q : hasRay Q) :
    split P Q ↔ bounded P ∧ bounded Q := by
  constructor
  · rintro ⟨z,e⟩
    exact ⟨⟨-2*z,fun i h => (anchored P Q q z e i h).le⟩,
      ⟨-2*z,fun i h => (anchored Q P p z (mt (swap P Q z).mpr e) i h).le⟩⟩
  · rintro ⟨a,b⟩
    obtain ⟨k,t⟩ := far P Q a b;exact ⟨k,t k le_rfl⟩
theorem infiniteFibre (p : hasRay P) (q : hasRay Q) (s : split P Q) :
    ∃ k : ℤ, ∀ i j : ℕ, whole P Q (k+i) = whole P Q (k+j) := by
  obtain ⟨a,b⟩ := (equivalent P Q p q).mp s
  obtain ⟨k,t⟩ := far P Q a b
  exact ⟨k,fun i j => (fibres _ _ _ _).mpr (Or.inr ⟨t _ (by omega),t _ (by omega)⟩)⟩
theorem recovery (p : hasRay P) (q : hasRay Q) :
    Return.solve (whole P Q) id ↔ ¬split P Q := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro r a
    obtain ⟨k,e⟩ := infiniteFibre P Q p q a
    have x : k+(0:ℕ) = k+(1:ℕ) := r _ _ (e 0 1)
    omega
  · intro a z w e
    exact pin e (by by_contra n;exact a ⟨z,n⟩)
theorem proper (p : hasRay P) (u : connected P) :
    bounded P ↔ ¬throughout P := by
  constructor
  · rintro ⟨i,h⟩ e;have := h (i-1) (e _);omega
  · intro h
    unfold throughout at h;push Not at h
    obtain ⟨i,b⟩ := h
    refine ⟨i,fun k r => ?_⟩
    by_contra! j
    exact b (u k i (max i 0) r j.le (by omega) (p _ (by omega)))
theorem complete (p : hasRay P) (q : hasRay Q) (u : connected P) (v : connected Q) :
    Return.solve (whole P Q) id ↔ throughout P ∨ throughout Q := by
  rw [recovery P Q p q,equivalent P Q p q,proper P p u,proper Q q v]
  tauto
theorem anyDecoder {Y : Type} (p : hasRay P) (q : hasRay Q) (s : split P Q)
    (r : ℤ → Y) (legit : Return.solve (whole P Q) r) :
    ¬Return.solve r id := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at legit ⊢
  intro f
  apply (recovery P Q p q).mp _ s
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  exact fun _ _ e => f _ _ (legit _ _ e)
theorem repair {Y : Type} (r : ℤ → Y) :
    Return.solve (fun z => (whole P Q z,r z)) id ↔
    ∀ z w, ¬sees P Q z → ¬sees P Q w → r z = r w → z=w := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h z w a b e => h _ _ (Prod.ext ((fibres _ _ _ _).mpr (Or.inr ⟨a,b⟩)) e)
  · intro h z w e
    obtain ⟨m,g⟩ := Prod.mk.inj e
    rcases (fibres _ _ _ _).mp m with l|⟨l,t⟩
    · exact l
    · exact h _ _ l t g
theorem noFiniteRepair {Y : Type} [Finite Y] (p : hasRay P) (q : hasRay Q)
    (s : split P Q) (r : ℤ → Y) : ¬Return.solve (fun z => (whole P Q z,r z)) id := by
  intro f
  obtain ⟨k,e⟩ := infiniteFibre P Q p q s
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at f
  have h : Function.Injective (fun i : ℕ => r (k+i)) := by
    intro i j a
    have l : k+i=k+j := f _ _ (Prod.ext (e i j) a)
    omega
  have : Finite ℕ := Finite.of_injective _ h
  exact not_finite ℕ
theorem countableRepair : Return.solve (fun z => (whole P Q z,z)) id :=
  (repair P Q id).mpr fun _ _ _ _ e => e
#print axioms noCross
#print axioms swap
#print axioms anchored
#print axioms far
#print axioms equivalent
#print axioms infiniteFibre
#print axioms recovery
#print axioms proper
#print axioms complete
#print axioms anyDecoder
#print axioms repair
#print axioms noFiniteRepair
#print axioms countableRepair
end Separation
end

section
namespace Interval
open Incidence Separation Factor
def rooted (P : Domain) := P 0 ∧ connected P
def up (P : Domain) := ∀ k, ∃ i, P i ∧ k ≤ i
def down (P : Domain) := ∀ k, ∃ i, P i ∧ i ≤ k
variable {P Q : Domain}
theorem towards (p : rooted P) {i t : ℤ} (x : P i)
    (a : min 0 i ≤ t) (b : t ≤ max 0 i) : P t := by
  by_cases h : i ≤ 0
  · exact p.2 i t 0 x (by omega) (by omega) p.1
  · exact p.2 0 t i p.1 (by omega) (by omega) x
theorem interpolate (p : rooted P) (q : rooted Q) {i j t : ℤ} (x : P i) (y : Q j)
    (a : min 0 (i+j) ≤ t) (b : t ≤ max 0 (i+j)) : ∃ u v, P u ∧ Q v ∧ u+v=t := by
  let u := max (min 0 i) (t-max 0 j)
  exact ⟨u,t-u,towards p x (by unfold u;omega) (by unfold u;omega),
    towards q y (by unfold u;omega) (by unfold u;omega),by omega⟩
theorem above (p : rooted P) (q : rooted Q) (z : ℤ) (h : 0 ≤ z) :
    sees P Q z ↔ ∃ i j, P i ∧ Q j ∧ i+j ≤ -2*z := by
  constructor
  · rintro ⟨i,j,x,y,_,t⟩;exact ⟨i,j,x,y,by omega⟩
  · rintro ⟨i,j,x,y,t⟩
    obtain ⟨u,v,w,d,e⟩ := interpolate (t:= -2*z) p q x y (by omega) (by omega)
    exact ⟨u,v,w,d,by omega,by omega⟩
theorem below (p : rooted P) (q : rooted Q) (z : ℤ) (h : z < 0) :
    sees P Q z ↔ ∃ i j, P i ∧ Q j ∧ -2*z-2 ≤ i+j := by
  constructor
  · rintro ⟨i,j,x,y,t,_⟩;exact ⟨i,j,x,y,by omega⟩
  · rintro ⟨i,j,x,y,t⟩
    obtain ⟨u,v,w,d,e⟩ := interpolate (t:= -2*z-2) p q x y (by omega) (by omega)
    exact ⟨u,v,w,d,by omega,by omega⟩
theorem rightAll (p : rooted P) (q : rooted Q) (h : down P ∨ down Q)
    (z : ℤ) (t : 0 ≤ z) : sees P Q z := by
  rw [above p q z t]
  rcases h with a|b
  · obtain ⟨i,l,e⟩ := a (-2*z);exact ⟨i,0,l,q.1,by omega⟩
  · obtain ⟨i,l,e⟩ := b (-2*z);exact ⟨0,i,p.1,l,by omega⟩
theorem leftAll (p : rooted P) (q : rooted Q) (h : up P ∨ up Q)
    (z : ℤ) (t : z < 0) : sees P Q z := by
  rw [below p q z t]
  rcases h with a|b
  · obtain ⟨i,l,e⟩ := a (-2*z);exact ⟨i,0,l,q.1,by omega⟩
  · obtain ⟨i,l,e⟩ := b (-2*z);exact ⟨0,i,p.1,l,by omega⟩
theorem lowerFail (h : ¬(down P ∨ down Q)) :
    ∃ k : ℤ, 0 ≤ k ∧ ∀ z, k ≤ z → ¬sees P Q z := by
  unfold down at h;push Not at h
  obtain ⟨⟨a,u⟩,⟨b,v⟩⟩ := h
  refine ⟨max 0 (1-a-b),by omega,?_⟩
  rintro z e ⟨i,j,x,y,_,r⟩
  have := u i x;have := v j y;omega
theorem upperFail (h : ¬(up P ∨ up Q)) :
    ∃ k : ℤ, 0 ≤ k ∧ ∀ z, z ≤ -k → ¬sees P Q z := by
  unfold up at h;push Not at h
  obtain ⟨⟨a,u⟩,⟨b,v⟩⟩ := h
  refine ⟨max 0 (3+a+b),by omega,?_⟩
  rintro z e ⟨i,j,x,y,r,_⟩
  have := u i x;have := v j y;omega
theorem knows (p : rooted P) (q : rooted Q) : Boundary.knows (whole P Q) := by
  have t : sees P Q 0 := ⟨0,0,p.1,q.1,by decide +kernel,by decide +kernel⟩
  unfold Boundary.knows Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y e;apply propext
  constructor
  · rintro rfl;exact (pin e t).symm
  · rintro rfl;exact (pin e.symm t).symm
theorem towardsRight (p : rooted P) (q : rooted Q) :
    descends (whole P Q) (shift 1) ↔ up P ∨ up Q := by
  constructor
  · intro d;by_contra n
    obtain ⟨k,h,t⟩ := upperFail n
    have e := (Incidence.fibres P Q (-k) (-k-1)).mpr (Or.inr ⟨t _ le_rfl,t _ (by omega)⟩)
    have u := carry _ d e k h
    rw [neg_add_cancel,show -k-1+k= -1 by omega] at u
    have g := pin u ⟨0,0,p.1,q.1,by decide +kernel,by decide +kernel⟩
    omega
  · intro d;rw [Factor.fibres]
    have m (z : ℤ) (b : ¬sees P Q z) : ¬sees P Q (shift 1 z) := by
      have k : 0 ≤ z := le_of_not_gt (fun t => b (leftAll p q d z t))
      unfold shift;rw [above p q _ (by omega)];rw [above p q _ k] at b
      rintro ⟨i,j,x,y,e⟩;exact b ⟨i,j,x,y,by omega⟩
    intro x y e
    rcases (Incidence.fibres _ _ _ _).mp e with rfl|⟨a,b⟩
    · rfl
    · exact (Incidence.fibres _ _ _ _).mpr (Or.inr ⟨m _ a,m _ b⟩)
theorem towardsLeft (p : rooted P) (q : rooted Q) :
    descends (whole P Q) (shift (-1)) ↔ down P ∨ down Q := by
  constructor
  · intro d;by_contra n
    obtain ⟨k,h,t⟩ := lowerFail n
    have e := (Incidence.fibres P Q k (k+1)).mpr (Or.inr ⟨t _ le_rfl,t _ (by omega)⟩)
    have l (n : ℕ) : whole P Q (k-n) = whole P Q (k+1-n) := by
      induction n with
      | zero => simpa using e
      | succ n ih =>
        rw [Nat.cast_succ,← sub_sub,← sub_sub]
        simpa [shift,sub_eq_add_neg] using (Factor.fibres _ _).mp d _ _ ih
    have u := l k.toNat
    rw [Int.toNat_of_nonneg h,sub_self,show k+1-k=1 by omega] at u
    have g := pin u ⟨0,0,p.1,q.1,by decide +kernel,by decide +kernel⟩
    omega
  · intro d;rw [Factor.fibres]
    have m (z : ℤ) (b : ¬sees P Q z) : ¬sees P Q (shift (-1) z) := by
      have k : z < 0 := lt_of_not_ge (fun t => b (rightAll p q d z t))
      unfold shift;rw [below p q _ (by omega)];rw [below p q _ k] at b
      rintro ⟨i,j,x,y,e⟩;exact b ⟨i,j,x,y,by omega⟩
    intro x y e
    rcases (Incidence.fibres _ _ _ _).mp e with rfl|⟨a,b⟩
    · rfl
    · exact (Incidence.fibres _ _ _ _).mpr (Or.inr ⟨m _ a,m _ b⟩)
theorem retention (p : rooted P) (q : rooted Q) :
    Return.solve (whole P Q) id ↔ (up P ∨ up Q) ∧ (down P ∨ down Q) := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro d
    have i : Function.Injective (whole P Q) := d
    have g (k : ℤ) : descends (whole P Q) (shift k) :=
      (Factor.fibres _ _).mpr fun _ _ e => congrArg (fun z => whole P Q (shift k z)) (i e)
    exact ⟨(towardsRight p q).mp (g 1),(towardsLeft p q).mp (g (-1))⟩
  · rintro ⟨r,l⟩ z w e
    rcases le_or_gt 0 z with h|h
    · exact pin e (rightAll p q l _ h)
    · exact pin e (leftAll p q r _ h)
theorem full (p : rooted P) : throughout P ↔ up P ∧ down P := by
  constructor
  · exact fun g => ⟨fun z => ⟨z,g _,le_rfl⟩,fun z => ⟨z,g _,le_rfl⟩⟩
  · rintro ⟨r,l⟩ z
    obtain ⟨i,a,b⟩ := l z;obtain ⟨j,c,d⟩ := r z
    exact p.2 i z j a b d c
theorem identical (p : rooted P) : Return.solve (whole P P) id ↔ throughout P := by
  rw [retention p p,full p];simp
theorem distinctViews (p : rooted P) (q : rooted Q)
    (a : ¬throughout P) (b : ¬throughout Q) :
    Return.solve (whole P Q) id ↔ (up P ∧ down Q) ∨ (up Q ∧ down P) := by
  rw [retention p q];rw [full p] at a;rw [full q] at b;tauto
theorem twins (p : rooted P) (a : ¬throughout P) :
    ∃ g : ℕ → ℤ, Function.Injective g ∧ ∀ i j, whole P P (g i) = whole P P (g j) := by
  by_cases h : down P
  · have fail : ¬(up P ∨ up P) := fun d => a ((full p).mpr ⟨d.elim id id,h⟩)
    obtain ⟨k,_,t⟩ := upperFail fail
    refine ⟨fun i => -k-(i:ℤ),?_,?_⟩
    · intro i j e;dsimp at e;omega
    · exact fun i j => (Incidence.fibres _ _ _ _).mpr (Or.inr ⟨t _ (by dsimp;omega),t _ (by dsimp;omega)⟩)
  · obtain ⟨k,_,t⟩ := lowerFail (show ¬(down P ∨ down P) from fun d => d.elim h h)
    refine ⟨fun i => k+(i:ℤ),?_,?_⟩
    · intro i j e;dsimp at e;omega
    · exact fun i j => (Incidence.fibres _ _ _ _).mpr (Or.inr ⟨t _ (by dsimp;omega),t _ (by dsimp;omega)⟩)
theorem unlimited {Y : Type} [Finite Y] (p : rooted P) (a : ¬throughout P)
    (tag : ℤ → Y) : ¬Return.solve (fun z => (whole P P z,tag z)) id := by
  intro s;rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at s
  obtain ⟨g,b,e⟩ := twins p a
  have j : Function.Injective (tag ∘ g) := fun i k h => b (s _ _ (Prod.ext (e i k) h))
  have : Finite ℕ := Finite.of_injective _ j
  exact not_finite ℕ
#print axioms towards
#print axioms interpolate
#print axioms above
#print axioms below
#print axioms rightAll
#print axioms leftAll
#print axioms lowerFail
#print axioms upperFail
#print axioms knows
#print axioms towardsRight
#print axioms towardsLeft
#print axioms retention
#print axioms full
#print axioms identical
#print axioms distinctViews
#print axioms twins
#print axioms unlimited
end Interval
end

section
namespace Persistence
open Incidence Separation Interval Factor RelationLine Dihedral
def region (a i : ℤ) := -a ≤ i
def cap (a b : ℤ) := (a+b)/2
def read (a b : ℤ) := whole (region a) (region b)
theorem outward {a : ℤ} (h : 0 ≤ a) : rooted (region a) ∧ up (region a) ∧ ¬down (region a) := by
  refine ⟨⟨by unfold region;omega,fun i j k u l _ _ => le_trans u l⟩,?_,?_⟩
  · exact fun z => ⟨max z (-a),by unfold region;omega,by omega⟩
  · intro t;obtain ⟨i,c,d⟩ := t (-a-1);unfold region at c;omega
theorem aperture (a b z : ℤ) :
    sees (region a) (region b) z ↔ z ≤ cap a b := by
  unfold region cap sees
  constructor
  · rintro ⟨i,j,x,y,_,h⟩;omega
  · intro h;exact ⟨-a,a-2*z,le_rfl,by omega,by omega,by omega⟩
def label (a b z : ℤ) := Boundary.read (z-cap a b)
theorem labels (a b x y : ℤ) : read a b x = read a b y ↔ label a b x = label a b y := by
  rw [read,Incidence.fibres,aperture,aperture];unfold label Boundary.read;omega
theorem lag (a b z : ℤ) : label a b (z+1) = label a b z - 1 := by
  unfold label Boundary.read;omega
theorem forward (a b : ℤ) : descends (read a b) (shift 1) := by
  rw [Factor.fibres];intro x y e;unfold shift
  rw [labels,lag,lag,(labels _ _ _ _).mp e]
theorem clash (a b : ℤ) : broken (read a b) (cap a b) (cap a b + 1) := by
  unfold broken Ne;rw [labels,labels];unfold label Boundary.read;omega
theorem strict (a b : ℤ) : forwardOnly (read a b) :=
  ⟨forward a b,(collision _).mpr ⟨_,_,clash a b⟩⟩
theorem onset (a b z : ℤ) :
    recurrent (read a b) z ↔ ¬sees (region a) (region b) z := by
  rw [start _ (forward a b) (clash a b),aperture];omega
theorem menuLaw (a b : ℤ) (w : List Bool) :
    (descends (read a b) (eval step inv w) ↔
       Direction.safe (fun z => ¬sees (region a) (region b) z) (eval step inv w)) ∧
    (descends (read a b) (eval step inv w) ↔
       ∃ k : ℤ, 0 ≤ k ∧ eval step inv w = rot step inv ^ k) := by
  have same : recurrent (read a b) = fun z => ¬sees (region a) (region b) z :=
    funext fun z => propext (onset a b z)
  rw [← same];exact ⟨zeroReset _ (strict _ _) _,Factor.menu _ (strict _ _) _⟩
theorem atRoot (z w : ℤ) : read 0 0 z = read 0 0 w ↔ Boundary.read z = Boundary.read w := by
  rw [labels];simp [label,cap]
theorem canonical (z w : ℤ) :
    read 0 0 z = read 0 0 w ↔ Boundary.asks z = Boundary.asks w :=
  (atRoot z w).trans (Boundary.profile z w)
theorem minimal {Y : Type} (r : ℤ → Y) (p : Boundary.knows r) (d : descends r (shift 1)) :
    Return.solve r (read 0 0) := by
  have u := Boundary.minimal r p d
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at u ⊢
  exact fun x y e => (atRoot x y).mpr (u _ _ e)
-- No access to any extra datum beyond the full induced table.
theorem squeeze {Y : Type} (r : ℤ → Y) (legit : Return.solve (read 0 0) r)
    (p : Boundary.knows r) (d : descends r (shift 1)) :
    (∀ z w, r z = r w ↔ Boundary.read z = Boundary.read w) ∧
    forwardOnly r ∧ (∀ z, recurrent r z ↔ 0 < z) := by
  have l := minimal r p d
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at legit l
  have g (x y : ℤ) : r x = r y ↔ Boundary.read x = Boundary.read y :=
    ⟨fun a => (atRoot x y).mp (l x y a),fun a => legit x y ((atRoot x y).mpr a)⟩
  have h : broken r 0 1 := by unfold broken Ne;rw [g,g];unfold Boundary.read;omega
  exact ⟨g,⟨d,(collision _).mpr ⟨0,1,h⟩⟩,start r d h⟩
-- Two proper views with opposite extensions can retain the entire displacement.
def inward (i : ℤ) := i ≤ 0
theorem rival :
    ¬throughout (region 0) ∧ ¬throughout inward ∧
      Return.solve (whole (region 0) inward) id := by
  have t := outward (a:=0) (by decide +kernel)
  have s : rooted inward := ⟨le_refl _,fun _ _ _ _ _ a b => le_trans a b⟩
  refine ⟨fun h => ?_,fun h => ?_,(retention t.1 s).mpr ⟨Or.inl t.2.1,Or.inr ?_⟩⟩
  · have := h (-1);unfold region at this;omega
  · have := h 1;unfold inward at this;omega
  · exact fun k => ⟨min k 0,by unfold inward;omega,by omega⟩
theorem orientation {P : Domain} (p : rooted P) (a : ¬throughout P)
    (d : descends (whole P P) (shift 1)) :
    forwardOnly (whole P P) ∧ ∃! z, ¬recurrent (whole P P) z ∧ recurrent (whole P P) (z+1) := by
  have h : forwardOnly (whole P P) :=
    ⟨d,fun r => a ((identical p).mp ((retention p p).mpr
      ⟨(towardsRight p p).mp d,(towardsLeft p p).mp r⟩))⟩
  exact ⟨h,(endogenous _ h).2.2⟩
#print axioms outward
#print axioms aperture
#print axioms labels
#print axioms lag
#print axioms forward
#print axioms clash
#print axioms strict
#print axioms onset
#print axioms menuLaw
#print axioms atRoot
#print axioms canonical
#print axioms minimal
#print axioms squeeze
#print axioms rival
#print axioms orientation
end Persistence
end

section
namespace Defect
open Incidence Interval Persistence Separation Factor
-- Internal closure under both mates would recover every integer position.
def sealedView (P : Domain) := ∀ x : Domino.Site, P x.1 → ∀ b, P (Domino.pair b x).1
theorem closed {P : Domain} (h : P 0) :
    sealedView P ↔ throughout P := by
  refine ⟨fun s => ?_,fun p x _ b => p _⟩
  intro i;induction i using Int.induction_on with
  | zero => exact h
  | succ n ih => exact s (n,true) ih false
  | pred n ih => exact s (-(n:ℤ),false) ih false
-- Only the interface at the root lacks its A partner inside this system.
def onePort (P : Domain) := P 0 ∧ ∀ x : Domino.Site, P x.1 →
    (P (Domino.pair false x).1 ↔ x ≠ Domino.leftRoot)
theorem cut {P : Domain} (c : connected P) : onePort P ↔ P=region 0 := by
  constructor
  · rintro ⟨e,t⟩
    have r : ¬P (-1) := fun a => (t Domino.leftRoot e).mp a rfl
    have l (i : ℕ) : P i := by
      induction i with
      | zero => simpa using e
      | succ i ih =>
        rw [Nat.cast_succ]
        exact (t (i,true) ih).mpr (by simp [Domino.leftRoot])
    funext i;apply propext
    unfold region
    constructor
    · intro j;by_contra! a
      exact r (c i (-1) 0 j (by omega) (by omega) e)
    · intro a;simpa [Int.toNat_of_nonneg (show 0 ≤ i by omega)] using l i.toNat
  · rintro rfl
    refine ⟨by unfold region;omega,?_⟩
    rintro ⟨i,b⟩ h
    change -0 ≤ i at h
    cases b <;> simp [Domino.pair,region,Domino.leftRoot] <;> omega
theorem inhabited : onePort (region 0) :=
  (cut (outward (a:=0) (by decide +kernel)).1.2).mpr rfl
theorem force {P Q : Domain} (p : connected P) (q : connected Q)
    (l : onePort P) (r : onePort Q) :
    ¬Return.solve (whole P Q) id ∧ forwardOnly (whole P Q) ∧
      (∀ z w, whole P Q z = whole P Q w ↔ Boundary.asks z = Boundary.asks w) ∧
      (∀ z, recurrent (whole P Q) z ↔ 0 < z) := by
  rw [(cut p).mp l,(cut q).mp r]
  refine ⟨?_,strict 0 0,canonical,?_⟩
  · rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
    intro j;exact (by decide +kernel : (1:ℤ) ≠ 2) (j _ _ ((atRoot 1 2).mpr Boundary.forbidden.1))
  · exact start _ (forward 0 0) (clash 0 0)
def extra (i : ℤ) := 0 ≤ i ∨ i= -6
theorem single (z : ℤ) : sees extra (region 0) z ↔ z ≤ 3 := by
  unfold sees extra region
  constructor
  · rintro ⟨i,j,h,g,_,e⟩;omega
  · intro h;exact ⟨-6,6-2*z,Or.inr rfl,by omega,by omega,by omega⟩
theorem alone : descends (whole extra (region 0)) (shift 1) ∧
    descends (whole (region 0) extra) (shift 1) := by
  rw [Factor.fibres,Factor.fibres]
  constructor <;> intro x y e <;> rw [Incidence.fibres] at e ⊢
  · simp only [single,shift] at e ⊢;omega
  · simp only [Separation.swap (region 0) extra,single,shift] at e ⊢;omega
theorem together : whole extra extra 4 = whole extra extra 7 ∧
    whole extra extra 5 ≠ whole extra extra 8 ∧
    ¬descends (whole extra extra) (shift 1) := by
  have m : whole extra extra 4 = whole extra extra 7 := by
    rw [Incidence.fibres];right
    unfold sees extra;constructor <;> rintro ⟨i,j,a,b,l,r⟩ <;> omega
  have k : whole extra extra 5 ≠ whole extra extra 8 := by
    intro g
    have := pin g ⟨-6,-6,Or.inr rfl,Or.inr rfl,by decide +kernel,by decide +kernel⟩
    omega
  exact ⟨m,k,fun d => k ((Factor.fibres _ _).mp d _ _ m)⟩
#print axioms closed
#print axioms cut
#print axioms inhabited
#print axioms force
#print axioms single
#print axioms alone
#print axioms together
end Defect
end

section
namespace Capacity
open Persistence
def request (a b : ℤ) (n : ℕ) (z : ℤ) (i : Budget.Window n) := read a b (z+i.val)
def classOf (a b : ℤ) (n : ℕ) (z : ℤ) := Budget.tag n (z-cap a b)
theorem minimum (a b : ℤ) (n : ℕ) {Y : Type} [Fintype Y] (r : ℤ → Y)
    (h : Return.solve (fun z => (read a b z,r z)) (request a b n)) :
    n+1 ≤ Fintype.card Y := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at h
  apply Budget.cost (n:=n) (fun t => r (t+cap a b))
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro x y e;obtain ⟨u,v⟩ := Prod.mk.inj e
  have g : read a b (x+cap a b) = read a b (y+cap a b) := by
    rw [labels];simpa [label] using u
  funext i
  have q := congrFun (h _ _ (Prod.ext g v)) i
  unfold request at q;rw [labels] at q
  unfold label at q;unfold Budget.requests
  rwa [show x+cap a b+i.val-cap a b=x+i.val by omega,
    show y+cap a b+i.val-cap a b=y+i.val by omega] at q
theorem attains (a b : ℤ) (n : ℕ) :
    Return.solve (fun z => (read a b z,classOf a b n z)) (request a b n) := by
  have h := Budget.exact n
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at h ⊢
  intro x y e;obtain ⟨u,v⟩ := Prod.mk.inj e
  rw [labels] at u;unfold label at u
  funext i
  have t := congrFun (h _ _ (Prod.ext u v)) i
  unfold request;rw [labels];unfold label
  unfold Budget.requests at t
  rwa [show x-cap a b+i.val=x+i.val-cap a b by omega,
    show y-cap a b+i.val=y+i.val-cap a b by omega] at t
theorem distributed (a b p q : ℤ) (n : ℕ) :
    Return.solve (read p q) (request a b n) ↔ cap a b+n ≤ cap p q := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    have t : read p q (cap p q+1) = read p q (cap p q+2) := by
      rw [labels];unfold label Boundary.read;omega
    have g := congrFun (h _ _ t) (Budget.atLimit n)
    unfold request at g;rw [labels] at g
    unfold label Boundary.read Budget.atLimit at g;dsimp only at g;omega
  · intro h x y e;funext i;unfold request
    rw [labels] at e ⊢
    have := i.property
    unfold label Boundary.read at e ⊢;omega
theorem allocation (p q : ℤ) (n : ℕ) :
    Return.solve (read p q) (request 0 0 n) ↔ 2*(n:ℤ) ≤ p+q := by
  rw [distributed];unfold cap;omega
#print axioms minimum
#print axioms attains
#print axioms distributed
#print axioms allocation
end Capacity
end

section
namespace Universal
open Dihedral Domino Incidence
variable {X : Type} (F : Bool → X → X) (h : Return.involutions F) (x : X)
def base (i : ℤ) := (rot F h ^ (-i)) x
def place (v : Site) := if v.2 then F true (base F h x v.1) else base F h x v.1
theorem horizontal (i : ℤ) :
    base F h x (i-1) = F true (F false (base F h x i)) := by
  unfold base
  rw [show -(i-1)=1+ -i by omega,zpow_add,zpow_one,Equiv.Perm.mul_apply];rfl
theorem edge (b : Bool) (v : Site) : place F h x (pair b v) = F b (place F h x v) := by
  rcases v with ⟨i,c⟩
  cases b <;> cases c
  · change F true (base F h x (i-1)) = F false (base F h x i)
    rw [horizontal,h true _]
  · change base F h x (i+1) = F false (F true (base F h x i))
    have a := horizontal F h x (i+1)
    rw [show i+1-1=i by omega] at a
    rw [a,h true _,h false _]
  · rfl
  · exact (h true _).symm
theorem ordered (p : Endpoint.infiniteTrack F h) : Function.Injective (base F h x) := by
  intro i j e
  have a : -i = -j := p x e
  omega
theorem embedded (f : ∀ b v, F b v ≠ v) (p : Endpoint.infiniteTrack F h) :
    Function.Injective (place F h x) := by
  have disjoint (i j : ℤ) : F true (base F h x i) ≠ base F h x j := by
    intro e
    apply Flow.separate F h f x (base F h x i) ⟨-i,rfl⟩
    apply (Flow.cross F h x _ true).mp
    exact ⟨-j,e.symm⟩
  rintro ⟨i,b⟩ ⟨j,c⟩ e
  cases b <;> cases c
  · exact Prod.ext (ordered F h x p e) rfl
  · exact (disjoint j i e.symm).elim
  · exact (disjoint i j e).elim
  · exact Prod.ext (ordered F h x p ((h true).injective e)) rfl
theorem rooted (z : ℤ) : place F h x leftRoot = x ∧
    place F h x (rightRoot z) = Endpoint.mate F h x false z := by
  constructor
  · change (rot F h ^ (-(0:ℤ))) x = x;simp
  · change F true ((rot F h ^ (-(-1-2*z-0))) x) = (rot F h ^ (-2*z)) (F false x)
    rw [show -(-1-2*z-0)=1+2*z by omega,zpow_add,zpow_one,Equiv.Perm.mul_apply]
    change F true (F true (F false ((rot F h ^ (2*z)) x))) = _
    rw [h true _,Flow.reflectApply F h false,neg_mul]
theorem rightChart (z : ℤ) (v : Site) :
    place F h x (mirror z v) = place F h (place F h x (rightRoot z)) v := by
  let root := place F h x (rightRoot z)
  have i (n : ℤ) : place F h x (mirror z (n,false)) = base F h root n := by
    change F true ((rot F h ^ (-(-1-2*z-n))) x) = (rot F h ^ (-n)) (F true ((rot F h ^ (-(-1-2*z-0))) x))
    rw [show -(-1-2*z-n)=n+ -(-1-2*z-0) by omega,zpow_add,Equiv.Perm.mul_apply,Flow.reflectApply F h true]
  rcases v with ⟨n,c⟩
  cases c
  · exact i n
  · change place F h x (mirror z (pair true (n,false))) = F true (base F h root n)
    rw [← commute,edge,i]
def raw (P Q : Domain) (z : ℤ) (s t : Bool) (u v : Site) (a : Option Bool) :=
  let i := chart P Q z s u
  let j := chart P Q z t v
  i.1 ∧ j.1 ∧
    (match a with
     | none => place F h x i.2
     | some b => F b (place F h x i.2)) = place F h x j.2
theorem table (f : ∀ b v, F b v ≠ v) (p : Endpoint.infiniteTrack F h)
    (P Q : Domain) : raw F h x P Q = whole P Q := by
  funext z s t u v a
  have j := embedded F h x f p
  cases a <;> simp only [raw,whole,test,← edge F h x,j.eq_iff]
theorem twoProper (f : ∀ b v, F b v ≠ v) (p : Endpoint.infiniteTrack F h)
    (P : Domain) (r : Interval.rooted P) :
    Return.solve (raw F h x P P) id ↔ Separation.throughout P := by
  rw [table F h x f p];exact Interval.identical r
theorem enforced (f : ∀ b v, F b v ≠ v) (p : Endpoint.infiniteTrack F h)
    {P Q : Domain} (s : Separation.connected P) (t : Separation.connected Q)
    (l : Defect.onePort P) (r : Defect.onePort Q) :
    ¬Return.solve (raw F h x P Q) id ∧ Factor.forwardOnly (raw F h x P Q) ∧
    (∀ z w, raw F h x P Q z = raw F h x P Q w ↔ Boundary.asks z = Boundary.asks w) ∧
    (∀ z, Factor.recurrent (raw F h x P Q) z ↔ 0 < z) := by
  rw [table F h x f p];exact Defect.force s t l r
theorem witness :
    let D := raw Line.pair Realization.instanceInv (0,false) (Persistence.region 0) (Persistence.region 0)
    D 1 = D 2 ∧ D 0 ≠ D 1 ∧ Factor.forwardOnly D := by
  dsimp only
  rw [table Line.pair Realization.instanceInv (0,false) (fun b => (Line.perfect b).2) Realization.exampleTrack]
  exact ⟨(Persistence.atRoot _ _).mpr Boundary.forbidden.1,
    (Persistence.clash 0 0).2.1,Persistence.strict 0 0⟩
#print axioms horizontal
#print axioms edge
#print axioms ordered
#print axioms embedded
#print axioms rooted
#print axioms rightChart
#print axioms table
#print axioms twoProper
#print axioms enforced
#print axioms witness
end Universal
end

section
namespace Shape
open Interval Incidence Separation Factor Direction
def oriented {Y : Type} (r : ℤ → Y) (b : Bool) (z : ℤ) := r (if b then -z else z)
theorem flip {Y : Type} (r : ℤ → Y) (k : ℤ) :
    descends (oriented r true) (shift k) ↔ descends r (shift (-k)) := by
  rw [Factor.fibres,Factor.fibres]
  simp only [oriented,ite_true,shift]
  constructor
  · intro h x y e
    have t := h (-x) (-y) (by simpa using e)
    rwa [show -(-x+k)=x+ -k by omega,show -(-y+k)=y+ -k by omega] at t
  · intro h x y e
    rw [show -(x+k)= -x+ -k by omega,show -(y+k)= -y+ -k by omega]
    exact h _ _ e
def distinguished {Y : Type} (r : ℤ → Y) :=
  forwardOnly r ∧ Return.solve r (recurrent r) ∧ arrow (recurrent r) (shift 1) ∧
    ∃! a, ¬recurrent r a ∧ recurrent r (a+1)
theorem criterion {Y : Type} (r : ℤ → Y) : distinguished r ↔ forwardOnly r :=
  ⟨fun a => a.1,fun h => ⟨h,endogenous _ h⟩⟩
theorem unique {P : Domain} (p : rooted P) (a : ¬throughout P) (i : up P ∨ down P) :
    ∃! b, distinguished (oriented (whole P P) b) := by
  have u : distinguished (oriented (whole P P) false) ↔ up P ∧ ¬down P := by
    change distinguished (whole P P) ↔ _
    rw [criterion,forwardOnly,towardsRight p p,towardsLeft p p];tauto
  have d : distinguished (oriented (whole P P) true) ↔ down P ∧ ¬up P := by
    rw [criterion,forwardOnly,flip,flip,neg_neg,towardsRight p p,towardsLeft p p];tauto
  rw [full p] at a
  rcases i with h|h
  · refine ⟨false,u.mpr (by tauto),?_⟩
    rintro (_|_) e
    · rfl
    · exact ((d.mp e).2 h).elim
  · refine ⟨true,d.mpr (by tauto),?_⟩
    rintro (_|_) e
    · exact ((u.mp e).2 h).elim
    · rfl
theorem intrinsic {X : Type} (F : Bool → X → X) (h : Return.involutions F) (x : X)
    (f : ∀ b v, F b v ≠ v) (t : Endpoint.infiniteTrack F h)
    {P : Domain} (p : rooted P) (a : ¬throughout P) (i : up P ∨ down P) :
    ¬Return.solve (Universal.raw F h x P P) id ∧
    ∃! b, distinguished (oriented (Universal.raw F h x P P) b) := by
  rw [Universal.table F h x f t,Interval.identical p]
  exact ⟨a,unique p a i⟩
#print axioms flip
#print axioms criterion
#print axioms unique
#print axioms intrinsic
end Shape
end

section
namespace Gate
open Domino Persistence Incidence Factor
abbrev View := Site → Prop
-- Only the two involutions, a root and a set of internally available endpoints.
inductive Walk (L : View) : Site → Prop
  | start : L leftRoot → Walk L leftRoot
  | hop {x : Site} (b : Bool) : Walk L x → L (pair b x) → Walk L (pair b x)
def internal (L : View) := L leftRoot ∧ ∀ x, L x → Walk L x
def separate (L : View) := ¬L (pair false leftRoot)
def outer (x : Site) := 0 ≤ x.1
theorem crossing {x : Site} (h : outer x) (b : Bool) :
    outer (pair b x) ∨ pair b x = pair false leftRoot := by
  rcases x with ⟨i,s⟩
  cases s <;> cases b <;> simp [outer,pair,leftRoot] at h ⊢ <;> omega
theorem bound {L : View} (s : separate L) {x : Site} (w : Walk L x) : outer x := by
  induction w with
  | start _ => exact le_rfl
  | hop b _ e ih =>
    rcases crossing ih b with a|a
    · exact a
    · rw [a] at e;exact (s e).elim
theorem largest : internal outer ∧ separate outer ∧
    ∀ L : View, internal L → separate L → ∀ x, L x → outer x := by
  refine ⟨⟨le_rfl,?_⟩,by simp [separate,outer,pair,leftRoot],
    fun _ l s x e => bound s (l.2 x e)⟩
  have k (n : ℕ) : Walk outer (n,false) := by
    induction n with
    | zero => exact Walk.start le_rfl
    | succ n ih =>
      rw [Nat.cast_succ]
      exact Walk.hop false (Walk.hop true ih (by simp [outer,pair])) (by simp [outer,pair];omega)
  rintro ⟨i,s⟩ h
  have t := k i.toNat
  rw [Int.toNat_of_nonneg (show 0 ≤ i from h)] at t
  cases s
  · exact t
  · exact Walk.hop true t h
def apart (L R : View) := ∀ x y, L x → R y → x ≠ mirror 0 y
theorem exclusion {L R : View} (l : internal L) (r : internal R) :
    apart L R ↔ separate L ∧ separate R := by
  have k : mirror 0 leftRoot = pair false leftRoot := by simp [mirror,leftRoot,pair]
  constructor
  · intro d
    refine ⟨fun a => d _ _ a r.1 k.symm,fun a => d _ _ l.1 a ?_⟩
    rw [← k,refl 0 leftRoot]
  · rintro ⟨u,v⟩ x y i j e
    have a := bound u (l.2 _ i)
    have b := bound v (r.2 _ j)
    rw [e] at a;unfold outer at a b;simp only [mirror] at a;omega
def active (L R : View) (b : Bool) (x : Site) := if b then R x else L x
def atSide (z : ℤ) (b : Bool) (x : Site) := if b then mirror z x else x
def joint (L R : View) (z : ℤ) (s t : Bool) (x y : Site) (a : Option Bool) :=
  active L R s x ∧ active L R t y ∧ test a (atSide z s x) = atSide z t y
theorem ceiling {L R : View} (l : internal L) (r : internal R) (d : apart L R) :
    Return.solve (read 0 0) (joint L R) := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  obtain ⟨u,v⟩ := (exclusion l r).mp d
  have k (b : Bool) (x : Site) (a : active L R b x) (z : ℤ) :
      (chart (region 0) (region 0) z b x).1 := by
    cases b
    · simpa [chart,region] using (show 0 ≤ x.1 from bound u (l.2 x a))
    · simpa [chart,region] using (show 0 ≤ x.1 from bound v (r.2 x a))
  have m (z : ℤ) (s t : Bool) (x y : Site) (a : Option Bool) :
      joint L R z s t x y a ↔ active L R s x ∧ active L R t y ∧ read 0 0 z s t x y a := by
    have f (b : Bool) (w : Site) : (chart (region 0) (region 0) z b w).2 = atSide z b w := by
      cases b <;> rfl
    unfold joint Persistence.read whole;rw [f,f]
    exact ⟨fun ⟨i,j,e⟩ => ⟨i,j,k _ _ i _,k _ _ j _,e⟩,fun ⟨i,j,_,_,e⟩ => ⟨i,j,e⟩⟩
  intro z w e;funext s t x y a;apply propext;rw [m,m,e]
theorem contact {L R : View} (l : internal L) (r : internal R) :
    Boundary.knows (joint L R) := by
  have k (z : ℤ) : joint L R z false true leftRoot leftRoot (some false) ↔ z=0 := by
    change L leftRoot ∧ R leftRoot ∧ pair false leftRoot = mirror z leftRoot ↔ z=0
    simp only [l.1,r.1,true_and];simp [pair,leftRoot,mirror];omega
  rw [Boundary.knows,Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro z w e;rw [← k,← k,e]
theorem collapse {L R : View} (l : internal L) (r : internal R) (d : apart L R) :
    (∀ z w : ℤ, 0 < z → 0 < w → joint L R z = joint L R w) ∧
    joint L R 0 ≠ joint L R 1 ∧ ¬descends (joint L R) (shift (-1)) := by
  have a := ceiling l r d
  have c := contact l r
  rw [Boundary.knows] at c
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at a c
  have t (z w : ℤ) (i : 0 < z) (j : 0 < w) : joint L R z = joint L R w := by
    apply a;rw [atRoot];unfold Boundary.read;omega
  have h : joint L R 0 ≠ joint L R 1 := fun e => by have := c _ _ e;simp at this
  refine ⟨t,h,?_⟩
  rw [Factor.fibres]
  intro u
  have y := u 1 2 (t 1 2 (by omega) (by omega))
  rw [shift,shift,show (1:ℤ)+ -1=0 by omega,show (2:ℤ)+ -1=1 by omega] at y
  exact h y
theorem exactRecord {L R : View} (l : internal L) (r : internal R) (d : apart L R)
    (u : descends (joint L R) (shift 1)) :
    (∀ z w, joint L R z = joint L R w ↔ Boundary.read z = Boundary.read w) ∧
    forwardOnly (joint L R) ∧ (∀ z, recurrent (joint L R) z ↔ 0 < z) :=
  squeeze _ (ceiling l r d) (contact l r) u
theorem tight : apart outer outer ∧ joint outer outer = read 0 0 := by
  refine ⟨(exclusion largest.1 largest.1).mpr ⟨largest.2.1,largest.2.1⟩,?_⟩
  funext z s t x y a
  cases s <;> cases t <;> simp [joint,active,outer,atSide,Persistence.read,whole,chart,region]
theorem noFinite {L R : View} (l : internal L) (r : internal R) (d : apart L R)
    {Y : Type} [Finite Y] (tag : ℤ → Y) :
    ¬Return.solve (fun z => (joint L R z,tag z)) id := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have j : Function.Injective (fun n : ℕ => tag (n+1)) := by
    intro a b e
    have k : (a:ℤ)+1=(b:ℤ)+1 := h _ _ (Prod.ext ((collapse l r d).1 _ _ (by omega) (by omega)) e)
    omega
  have : Finite ℕ := Finite.of_injective _ j
  exact not_finite ℕ
-- Express both charts independently using their own actual roots.
variable {X : Type} (F : Bool → X → X) (h : Return.involutions F) (x : X)
def pointAt (z : ℤ) (s : Bool) (u : Site) :=
  Universal.place F h (if s then Endpoint.mate F h x false z else x) u
theorem align (z : ℤ) (s : Bool) (u : Site) :
    pointAt F h x z s u = Universal.place F h x (atSide z s u) := by
  cases s
  · rfl
  · simp only [pointAt,atSide,ite_true,Universal.rightChart,(Universal.rooted F h x z).2]
def actual (L R : View) (z : ℤ) (s t : Bool) (u v : Site) (a : Option Bool) :=
  active L R s u ∧ active L R t v ∧
  (match a with
   | none => pointAt F h x z s u
   | some b => F b (pointAt F h x z s u)) = pointAt F h x z t v
def independent (L R : View) :=
  ∀ u v, L u → R v → pointAt F h x 0 false u ≠ pointAt F h x 0 true v
theorem actualTable (f : ∀ b v, F b v ≠ v) (p : Endpoint.infiniteTrack F h) (L R : View) :
    actual F h x L R = joint L R := by
  funext z s t u v a
  have j := Universal.embedded F h x f p
  cases a <;> simp only [actual,joint,align,test,← Universal.edge F h x,j.eq_iff]
theorem consequence (f : ∀ b v, F b v ≠ v) (p : Endpoint.infiniteTrack F h)
    {L R : View} (l : internal L) (r : internal R) (d : independent F h x L R) :
    let T := actual F h x L R
    (∀ z w : ℤ, 0 < z → 0 < w → T z = T w) ∧
    T 0 ≠ T 1 ∧ ¬descends T (shift (-1)) ∧
    (∀ (Y : Type) [Finite Y] (tag : ℤ → Y), ¬Return.solve (fun z => (T z,tag z)) id) ∧
    (descends T (shift 1) → ∀ z w, T z = T w ↔ Boundary.asks z = Boundary.asks w) := by
  dsimp only
  rw [actualTable F h x f p]
  have a : apart L R := by
    intro u v i j e
    apply d u v i j
    simp only [align,atSide,ite_true,Bool.false_eq_true,ite_false,e]
  have c := collapse l r a
  exact ⟨c.1,c.2.1,c.2.2,fun _ _ tag => noFinite l r a tag,
    fun k z w => ((exactRecord l r a k).1 z w).trans (Boundary.profile z w)⟩
#print axioms crossing
#print axioms bound
#print axioms largest
#print axioms exclusion
#print axioms ceiling
#print axioms contact
#print axioms collapse
#print axioms exactRecord
#print axioms tight
#print axioms noFinite
#print axioms align
#print axioms actualTable
#print axioms consequence
end Gate
end

section
namespace Partition
open Incidence Separation Interval Persistence Domino
def disjoint (P Q : Domain) (z : ℤ) := ∀ i j, P i → Q j → i+j ≠ -1-2*z
def divide (P : Domain) (z : ℤ) := ∀ i, P i ↔ ¬P (-1-2*z-i)
def near (z i : ℤ) := if 0 ≤ z then -z ≤ i else i < -z
def table (P Q : ℤ → Domain) (z : ℤ) := whole (P z) (Q z) z
theorem root (z : ℤ) : rooted (near z) := by
  constructor
  · unfold near;split <;> omega
  · intro i j k a b c d
    by_cases e : 0 ≤ z <;> simp [near,e] at a d ⊢ <;> omega
theorem covers (z : ℤ) : divide (near z) z := by
  intro i;unfold near;split <;> omega
theorem privateSides {P : Domain} {z : ℤ} (d : divide P z) : disjoint P P z := by
  intro i j x y e;apply (d i).mp x;rwa [show -1-2*z-i=j by omega]
theorem unique {P : Domain} {z : ℤ} (p : rooted P) (d : divide P z) : P=near z := by
  have m (i : ℤ) (e : P i) : near z i := by
    by_cases h : 0 ≤ z
    · simp only [near,h,ite_true];by_contra! k
      have a := p.2 i (-z-1) 0 e (by omega) (by omega) p.1
      have b := p.2 i (-z) 0 e (by omega) (by omega) p.1
      exact privateSides d _ _ a b (by omega)
    · simp only [near,h,ite_false];by_contra! k
      have a := p.2 0 (-z-1) i p.1 (by omega) (by omega) e
      have b := p.2 0 (-z) i p.1 (by omega) (by omega) e
      exact privateSides d _ _ a b (by omega)
  funext i;apply propext
  exact ⟨m i,fun h => (d i).mpr (fun a => (covers z i).mp h (m _ a))⟩
theorem recovered : Return.solve (table near near) id := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro z w h
  have k : sees (near z) (near z) z := by
    by_cases e : 0 ≤ z
    · exact ⟨-z,-z,by simp [near,e],by simp [near,e],by omega,by omega⟩
    · exact ⟨-z-1,-z-1,by simp [near,e],by simp [near,e],by omega,by omega⟩
  obtain ⟨x,y,a,g⟩ := (cross _ _ _).mp k
  change table near near z false true x y a at g
  have u := g.2.2
  rw [h] at g
  have v := g.2.2
  change test a x = mirror z y at u
  change test a x = mirror w y at v
  have j := congrArg Prod.fst (u.symm.trans v)
  simp only [mirror] at j;change z=w;omega
-- Disjoint support plus a mixed comparison pins the placement for this shape.
theorem gap {P Q : Domain} (p : rooted P) (q : rooted Q) {z : ℤ} (e : 0 ≤ z)
    (d : disjoint P Q z) {i j : ℤ} (a : P i) (b : Q j) : -2*z ≤ i+j := by
  by_contra! k
  obtain ⟨u,v,l,r,t⟩ := interpolate (t:= -1-2*z) p q a b (by omega) (by omega)
  exact d _ _ l r t
theorem binary {P Q : Domain} (p : rooted P) (q : rooted Q) {z w : ℤ} (e : 0 ≤ z) (f : 0 ≤ w)
    (d : disjoint P Q z) (g : disjoint P Q w) (b : sees P Q z ↔ sees P Q w) :
    whole P Q z = whole P Q w := by
  rw [Incidence.fibres]
  by_cases t : sees P Q z
  · obtain ⟨i,j,l,r,_,u⟩ := b.mp t
    obtain ⟨m,n,h,k,_,v⟩ := t
    have := gap p q e d l r
    have := gap p q f g h k
    left;omega
  · exact Or.inr ⟨t,mt b.mpr t⟩
variable {n : ℕ} {S : Type}
def adaptive (L R : S → Domain) (a : Fin n → S) (i : Fin n) :=
  whole (L (a i)) (R (a i)) i.val
theorem minimum [Fintype S] (L R : S → Domain) (a : Fin n → S)
    (l : ∀ s, rooted (L s)) (r : ∀ s, rooted (R s))
    (d : ∀ i, disjoint (L (a i)) (R (a i)) i.val)
    (h : Return.solve (adaptive L R a) id) : (n+1)/2 ≤ Fintype.card S := by
  classical
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at h
  let code := fun i : Fin n => (a i,decide (sees (L (a i)) (R (a i)) i.val))
  have k : Function.Injective code := by
    intro i j e;apply h
    obtain ⟨u,v⟩ := Prod.mk.inj e
    have m := d i
    unfold adaptive
    rw [u] at m v ⊢
    apply binary (l _) (r _) (by omega) (by omega) m (d j)
    simpa using v
  have t := Fintype.card_le_of_injective code k
  simp only [Fintype.card_fin,Fintype.card_prod,Fintype.card_bool] at t;omega
def shape (n : ℕ) (s : Fin ((n+1)/2)) := region (2*s.val)
def choose (i : Fin n) : Fin ((n+1)/2) := ⟨i.val/2,by omega⟩
theorem optimal (n : ℕ) :
    (∀ s, rooted (shape n s)) ∧
    (∀ i : Fin n, disjoint (shape n (choose i)) (shape n (choose i)) i.val) ∧
    Return.solve (adaptive (shape n) (shape n) choose) id := by
  refine ⟨fun s => (outward (a:=2*(s.val:ℤ)) (by omega)).1,?_,?_⟩
  · intro i u v a b;unfold shape choose region at a b;dsimp only at a b;omega
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro i j e
  have own (k : Fin n) (t : ℤ) :
      adaptive (shape n) (shape n) choose k false false (t,false) (t,false) none ↔
      -(2*((k.val/2:ℕ):ℤ)) ≤ t := by
    simp [adaptive,whole,chart,shape,choose,region,test]
  have same (t : ℤ) := (own i t).symm.trans ((congrFun (congrFun (congrFun
    (congrFun (congrFun e false) false) (t,false)) (t,false)) none).to_iff.trans (own j t))
  have c := same (-(2*((i.val/2:ℕ):ℤ)))
  have g := same (-(2*((j.val/2:ℕ):ℤ)))
  have k : choose i = choose j := Fin.ext (by simp only [choose];omega)
  unfold adaptive at e;rw [k] at e
  rw [Incidence.fibres] at e
  change i=j
  apply Fin.ext
  rcases e with b|⟨b,t⟩
  · omega
  · unfold shape at b t;rw [aperture] at b t;unfold cap choose at b t;dsimp only at b t;omega
#print axioms root
#print axioms covers
#print axioms privateSides
#print axioms unique
#print axioms recovered
#print axioms gap
#print axioms binary
#print axioms minimum
#print axioms optimal
end Partition
end

section
namespace Search
open Incidence Interval Partition Persistence
abbrev Rule := ℕ → ℕ → Domain
def history (L R : Rule) (t z : ℕ) := fun i : Fin t => whole (L i.val z) (R i.val z) z
def legal (L R : Rule) :=
  (∀ t z, rooted (L t z) ∧ rooted (R t z) ∧ disjoint (L t z) (R t z) z) ∧
  ∀ t, Return.solve (history L R t) (fun z => (L t z,R t z))
theorem later {P Q : Domain} (p : rooted P) (q : rooted Q) {t z : ℕ}
    (d : disjoint P Q t) (e : t < z) : ¬sees P Q z := by
  rintro ⟨i,j,a,b,_,k⟩
  have := gap p q (by omega) d a b
  omega
theorem indistinguishable {L R : Rule} (h : legal L R) (t : ℕ) :
    ∀ z w, t ≤ z → t ≤ w → history L R t z = history L R t w := by
  induction t with
  | zero => intro z w _ _;funext i;exact Fin.elim0 i
  | succ t ih =>
    intro z w hz hw
    have c := h.2 t
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at c
    obtain ⟨a,b⟩ := Prod.mk.inj (c z t (ih z t (by omega) le_rfl))
    obtain ⟨u,v⟩ := Prod.mk.inj (c w t (ih w t (by omega) le_rfl))
    obtain ⟨p,q,d⟩ := h.1 t t
    funext i
    by_cases j : i.val < t
    · exact congrFun (ih z w (by omega) (by omega)) ⟨i.val,j⟩
    unfold history
    rw [show i.val=t by omega,a,b,u,v,Incidence.fibres]
    exact Or.inr ⟨later p q d hz,later p q d hw⟩
theorem lower {L R : Rule} (h : legal L R) {t n : ℕ}
    (s : Return.solve (history L R t) (fun z => min n z)) : n ≤ t := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at s
  have k := s _ _ (indistinguishable h t t (t+1) le_rfl (by omega))
  omega
def scan (i z : ℕ) := region (↑(min i z : ℕ))
theorem resolves (n : ℕ) : Return.solve (history scan scan n) (fun z => min n z) := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  have k (z w : ℕ) (a : z < n) (b : z < w) (e : history scan scan n z = history scan scan n w) :
      False := by
    have r := congrFun e ⟨z,a⟩
    change Persistence.read (↑(min z z : ℕ)) (↑(min z z : ℕ)) z = Persistence.read (↑(min z w : ℕ)) (↑(min z w : ℕ)) w at r
    rw [min_self,min_eq_left b.le,labels] at r
    unfold label cap Boundary.read at r;omega
  intro z w e
  by_cases a : z < n ∧ z < w
  · exact (k z w a.1 a.2 e).elim
  by_cases b : w < n ∧ w < z
  · exact (k w z b.1 b.2 e.symm).elim
  omega
theorem causal : legal scan scan := by
  constructor
  · intro t z
    have r : rooted (scan t z) := (outward (a:=↑(min t z)) (by omega)).1
    refine ⟨r,r,?_⟩
    intro i j a b;unfold scan region at a b;omega
  · intro t
    have k := resolves t
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k ⊢
    intro z w e
    unfold scan;rw [k z w e]
theorem exactTime (n t : ℕ) :
    (∃ L R, legal L R ∧ Return.solve (history L R t) (fun z => min n z)) ↔ n ≤ t := by
  constructor
  · rintro ⟨_,_,h,s⟩;exact lower h s
  · intro u
    refine ⟨scan,scan,causal,?_⟩
    have h := resolves t
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at h ⊢
    intro z w e;have := h z w e;omega
#print axioms later
#print axioms indistinguishable
#print axioms lower
#print axioms resolves
#print axioms causal
#print axioms exactTime
end Search
end

section
namespace Interleave
open Incidence Interval Partition
def evenCells (i : ℤ) := i % 2 = 0
theorem rival :
    evenCells 0 ∧ ¬Separation.connected evenCells ∧
    (∀ z, divide evenCells z) ∧ (∀ z, disjoint evenCells evenCells z) ∧
    Return.solve (whole evenCells evenCells) id := by
  have d (z : ℤ) : divide evenCells z := by
    intro i;unfold evenCells;omega
  refine ⟨by unfold evenCells;omega,?_,d,fun z => privateSides (d z),?_⟩
  · intro c
    have k := c 0 1 2 (by unfold evenCells;omega) (by omega) (by omega) (by unfold evenCells;omega)
    unfold evenCells at k;omega
  · rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
    intro z w h
    change z=w
    exact Incidence.pin (z:=z) (w:=w) (P:=evenCells) (Q:=evenCells) h ⟨0,-2*z,by unfold evenCells;omega,by unfold evenCells;omega,by omega,by omega⟩
#print axioms rival
end Interleave
end


namespace RationalPorts
noncomputable section
open Obelisk.One
abbrev Pt := Option ℚ
def det : Pt → Pt → ℚ
  | none, none => 0
  | none, some _ => 1
  | some _, none => -1
  | some x, some y => x-y
def form (a b x y : Pt) := det a x * det b y + det a y * det b x
def good (e : Pt ≃ Pt) := ∀ a b x y, form (e a) (e b) (e x) (e y) = 0 ↔ form a b x y = 0
theorem compose {e f : Pt ≃ Pt} (a : good e) (b : good f) : good (e.trans f) :=
  fun x y z t => (b _ _ _ _).trans (a x y z t)
theorem undo {e : Pt ≃ Pt} (a : good e) : good e.symm := by
  intro w x y z
  simpa only [Equiv.apply_symm_apply] using (a (e.symm w) (e.symm x) (e.symm y) (e.symm z)).symm
def tr (t : ℚ) : Pt ≃ Pt :=
  ⟨Option.map (fun z => z-t),Option.map (fun z => z+t),
    by rintro (_|x) <;> simp,by rintro (_|x) <;> simp⟩
theorem translated (t : ℚ) : good (tr t) := by
  have d (x y : Pt) : det (tr t x) (tr t y) = det x y := by
    cases x <;> cases y <;> simp [det,tr]
  intro a b x y;simp only [form,d]
def neg : Pt ≃ Pt :=
  ⟨Option.map Neg.neg,Option.map Neg.neg,by rintro (_|x) <;> simp,by rintro (_|x) <;> simp⟩
def flip : Pt → Pt
  | none => some 0
  | some x => if x=0 then none else some x⁻¹
theorem twice (x : Pt) : flip (flip x) = x := by
  rcases x with _|x
  · simp [flip]
  · by_cases e : x=0 <;> simp [flip,e]
def inversion : Pt ≃ Pt := ⟨flip,flip,twice,twice⟩
def scale : Pt → ℚ
  | none => 1
  | some x => if x=0 then 1 else x
theorem nz (x : Pt) : scale x ≠ 0 := by
  cases x with
  | none => exact one_ne_zero
  | some x => by_cases h : x=0 <;> simp [scale,h]
theorem flipDet (x y : Pt) :
    det (inversion x) (inversion y) * (scale x * scale y) = -det x y := by
  change det (flip x) (flip y) * _ = _
  rcases x with _|x <;> rcases y with _|y
  · simp [flip,scale,det]
  · by_cases e : y=0 <;> simp [flip,scale,det,e]
  · by_cases e : x=0 <;> simp [flip,scale,det,e]
  · by_cases e : x=0 <;> by_cases f : y=0 <;> simp [flip,scale,det,e,f]
    field_simp
theorem inverted : good inversion := by
  intro a b x y
  have h : form (inversion a) (inversion b) (inversion x) (inversion y) *
      (scale a*scale b*scale x*scale y) = form a b x y := by
    calc
      _ = (det (inversion a) (inversion x) * (scale a * scale x)) *
          (det (inversion b) (inversion y) * (scale b * scale y)) +
          (det (inversion a) (inversion y) * (scale a * scale y)) *
          (det (inversion b) (inversion x) * (scale b * scale x)) := by unfold form;ring
      _ = _ := by simp only [flipDet,neg_mul_neg,form]
  rw [← h,mul_eq_zero]
  simp only [mul_eq_zero,nz,or_false]
def sign : Pt → ℚ
  | none => -1
  | some _ => 1
theorem reflected : good neg := by
  have d (x y : Pt) : det (neg x) (neg y) = -det x y * sign x * sign y := by
    cases x <;> cases y <;> simp [det,neg,sign];ring
  have k (x : Pt) : sign x ≠ 0 := by cases x <;> simp [sign]
  intro a b x y
  have f : form (neg a) (neg b) (neg x) (neg y) =
      form a b x y * (sign a*sign b*sign x*sign y) := by
    simp only [form,d];ring
  rw [f];simp only [mul_eq_zero,k,or_false]
theorem normal {a b : Pt} (ab : a ≠ b) :
    ∃ e : Pt ≃ Pt, good e ∧ e a = none ∧ e b = some 0 := by
  obtain ⟨f,k,f0⟩ : ∃ f : Pt ≃ Pt, good f ∧ f a = none := by
    rcases a with _|a
    · exact ⟨Equiv.refl _,fun _ _ _ _ => Iff.rfl,rfl⟩
    · exact ⟨(tr a).trans inversion,compose (translated _) inverted,by simp [tr,inversion,flip]⟩
  cases fb : f b with
  | none => exact (ab (f.injective (f0.trans fb.symm))).elim
  | some t => exact ⟨f.trans (tr t),compose k (translated _),by simp [f0,tr],by simp [fb,tr]⟩
def frame (a b : Pt) : Pt ≃ Pt :=
  if h : a=b then Equiv.refl _ else (normal h).choose
theorem frameSpec {a b : Pt} (h : a ≠ b) :
    good (frame a b) ∧ frame a b a = none ∧ frame a b b = some 0 := by
  rw [frame,dite_eq_right h];exact (normal h).choose_spec
def op : Op Pt := fun a b x => (frame a b).symm (neg (frame a b x))
theorem harmonic {a b : Pt} (ab : a ≠ b) (x y : Pt) :
    s op a b x = y ↔ form a b x y = 0 := by
  have f := frameSpec ab
  rw [s,ite_eq_right ab,← (frame a b).injective.eq_iff,← f.1 a b x y,f.2.1,f.2.2]
  unfold op;rw [Equiv.apply_symm_apply]
  generalize frame a b x = i;generalize frame a b y = j
  rcases i with _|u <;> rcases j with _|v <;> simp [neg,form,det];constructor <;> intro h <;> linarith
theorem natural {e : Pt ≃ Pt} (g : good e) (a b x : Pt) :
    e (s op a b x) = s op (e a) (e b) (e x) := by
  by_cases h : a=b
  · simp [h]
  symm;rw [harmonic (e.injective.ne h),g,← harmonic h]
theorem symmetry (a b x : Pt) : s op a b x = s op b a x := by
  by_cases h : a=b
  · rw [h]
  rw [harmonic h,show ∀ y, form a b x y = form b a x y from fun _ => by unfold form;ring,
    ← harmonic (Ne.symm h)]
theorem motion (a b : Pt) : ∃ e : Pt ≃ Pt, good e ∧ ∀ x, s op a b x = e x := by
  by_cases h : a=b
  · exact ⟨Equiv.refl _,fun _ _ _ _ => Iff.rfl,by simp [h]⟩
  have f := (frameSpec h).1
  refine ⟨((frame a b).trans neg).trans (frame a b).symm,
    compose (compose f reflected) (undo f),?_⟩
  intro x;rw [s,ite_eq_right h];rfl
theorem affine (a z : ℚ) : s op none (some a) (some z) = some (2*a-z) := by
  rw [harmonic (by simp)]
  simp only [form,det];ring
theorem pole (a : ℚ) : s op none (some a) none = none := by
  rw [harmonic (by simp)];simp [form,det]
theorem midpoint (p : ℚ) (n : p ≠ 0) : s op (some 0) (some p) none = some (p/2) := by
  rw [harmonic (by simp [Ne.symm n])]
  simp only [form,det];ring
theorem normalSample {t : ℚ} {u : Pt}
    (k : sample op none (some 0) (s op none (some 0)) (s op none (some t)) u) :
    ∃ p : ℚ, u = some p ∧ 0 ≤ p*t ∧ (t=0 → p=0) := by
  rcases k with rfl|⟨n,v,i,j,e⟩
  · exact ⟨0,rfl,by simp,fun _ => rfl⟩
  rcases u with _|p
  · exact (n rfl).elim
  rcases v with _|x
  · exact (i rfl).elim
  have nx : x ≠ 0 := fun g => j (congrArg some g)
  have sep : some x ≠ some (-x) := by intro h;apply nx;linarith [Option.some.inj h]
  rw [affine,affine,show (2:ℚ)*0-x= -x by ring,sub_zero,harmonic sep] at e
  simp only [form,det] at e
  refine ⟨p,rfl,?_,?_⟩
  · nlinarith [sq_nonneg x]
  · intro h;subst t;exfalso;nlinarith [sq_pos_of_ne_zero nx]
theorem moving (p z : ℚ) :
    pull op none (some 0) (some p) (some z) = some (z-p) ∧
    push op none (some 0) (some p) (some z) = some (z+p) := by
  by_cases n : p=0
  · simp [n,pull,push]
  simp only [pull,push,Option.some.injEq,n,ite_false,midpoint p n,affine]
  constructor <;> ring
theorem fixed (p : ℚ) :
    pull op none (some 0) (some p) none = none ∧ push op none (some 0) (some p) none = none := by
  by_cases n : p=0
  · simp [n,pull,push]
  simp [pull,push,n,midpoint p n,pole]
theorem normalTest (t : ℚ) {p q : Pt}
    (i : sample op none (some 0) (s op none (some 0)) (s op none (some t)) p)
    (j : sample op none (some 0) (s op none (some 0)) (s op none (some t)) q) (z : Pt) :
    s op none (some 0) (s op none (some t) (pull op none (some 0) p z)) =
      push op none (some 0) q z ↔ some (0:ℚ) = some t ∨ z=none := by
  obtain ⟨x,rfl,u,v⟩ := normalSample i
  obtain ⟨y,rfl,w,k⟩ := normalSample j
  rcases z with _|z
  · simp [(fixed x).1,(fixed y).2,pole]
  rw [(moving x z).1,(moving y z).2,affine,affine]
  simp only [Option.some.injEq,reduceCtorEq,or_false]
  constructor
  · intro e
    by_contra r
    nlinarith only [u,w,congrArg (fun a : ℚ => a*t) e,sq_pos_of_ne_zero (Ne.symm r)]
  · intro e;rw [v e.symm,k e.symm,← e];ring
theorem transportSample {e : Pt ≃ Pt} (g : good e) {a b c p : Pt}
    (k : sample op a b (s op a b) (s op a c) p) :
    sample op (e a) (e b) (s op (e a) (e b)) (s op (e a) (e c)) (e p) := by
  rcases k with rfl|⟨n,t,i,j,rfl⟩
  · exact Or.inl rfl
  · exact Or.inr ⟨e.injective.ne n,e t,e.injective.ne i,e.injective.ne j,
      by simp only [natural g]⟩
theorem reduced {a b c p q : Pt} (ab : a ≠ b) (ac : a ≠ c)
    (i : sample op a b (s op a b) (s op a c) p)
    (j : sample op a b (s op a b) (s op a c) q) (z : Pt) :
    s op a b (s op a c (pull op a b p z)) = push op a b q z ↔ b=c ∨ z=a := by
  obtain ⟨e,g,u,v⟩ := normal ab
  have x := transportSample g i
  have y := transportSample g j
  have f : e (pull op a b p z) = pull op (e a) (e b) (e p) (e z) := by
    by_cases k : p=b <;> simp [pull,k,natural g]
  have k : e (push op a b q z) = push op (e a) (e b) (e q) (e z) := by
    by_cases l : q=b <;> simp [push,l,natural g]
  rw [← e.injective.eq_iff,← e.injective.eq_iff (a:=b) (b:=c),
      ← e.injective.eq_iff (a:=z) (b:=a),natural g,natural g,f,k]
  cases w : e c with
  | none => exact (ac (e.injective (u.trans w.symm))).elim
  | some t =>
    rw [u,v] at x y ⊢
    rw [w] at x y
    exact normalTest t x y _
theorem sentence : Axiom op := by
  apply (axiom_iff _).mpr
  intro a b c ab ac f g hf hg p q hp hq x y z
  have select (u : Pt) (l : Pt → Pt) (k : atPair op a u l) : l = s op a u := by
    rcases k with rfl|rfl
    · rfl
    · exact funext (symmetry _ _)
  rw [select _ _ hf,select _ _ hg] at hp hq ⊢
  have law (r t i : Pt) : s op a b (s op r t i) =
      s op (s op a b r) (s op a b t) (s op a b i) := by
    obtain ⟨e,G,F⟩ := motion a b
    simp only [F,natural G]
  obtain ⟨e,_,F⟩ := motion (s op a b x) (s op a b y)
  rw [law,F,F,e.injective.eq_iff]
  exact reduced ab ac hp hq z

end
end RationalPorts
#print axioms RationalPorts.compose
#print axioms RationalPorts.undo
#print axioms RationalPorts.translated
#print axioms RationalPorts.twice
#print axioms RationalPorts.nz
#print axioms RationalPorts.flipDet
#print axioms RationalPorts.inverted
#print axioms RationalPorts.reflected
#print axioms RationalPorts.normal
#print axioms RationalPorts.frameSpec
#print axioms RationalPorts.harmonic
#print axioms RationalPorts.natural
#print axioms RationalPorts.symmetry
#print axioms RationalPorts.motion
#print axioms RationalPorts.affine
#print axioms RationalPorts.pole
#print axioms RationalPorts.midpoint
#print axioms RationalPorts.normalSample
#print axioms RationalPorts.moving
#print axioms RationalPorts.fixed
#print axioms RationalPorts.normalTest
#print axioms RationalPorts.transportSample
#print axioms RationalPorts.reduced
#print axioms RationalPorts.sentence



#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms Obelisk.One.Law.free
#print axioms Interleave.rival
#print axioms Gate.consequence

namespace Native
open Obelisk.One
noncomputable section
variable {P : Type} {H : Op P}

-- A comparison has no privileged names if simultaneous exchanges preserve it.
def blind {Y : Type} (H : Op P) (r : P → P → Y) :=
  ∀ u v a b, r (s H u v a) (s H u v b) = r a b

def support (H : Op P) (D : P → P → Prop) :=
  (∀ x, D x x) ∧ blind H D

theorem exchange (h : Axiom H) (m : Room P) {a b c : P} (ab : a ≠ b) (ac : a ≠ c) :
    ∃ t, s H a t a = a ∧ s H a t b = c := by
  let L := ((axiom_iff _).mp h).exchange m
  obtain ⟨t,⟨ne,k⟩,_⟩ := L.center (o:=a) (x:=b) (y:=c) ab.symm ac.symm
  exact ⟨t, (L.fixed _ _ ne.symm _).mpr (Or.inl rfl),k⟩

theorem transit (h : Axiom H) (m : Room P) (a b : P) : ∃ u v, s H u v a = b := by
  by_cases ab : a=b
  · exact ⟨a,a,by simp [ab]⟩
  obtain ⟨c,e,f⟩ := m a b ab
  obtain ⟨t,_,k⟩ := exchange h m e.symm f.symm
  exact ⟨c,t,k⟩

theorem diagonal {Y : Type} (h : Axiom H) (m : Room P)
    {r : P → P → Y} (e : blind H r) (a b c d : P) (k : a=b ↔ c=d) : r a b = r c d := by
  obtain ⟨u,v,f⟩ := transit h m a c
  rw [← e u v a b,f]
  by_cases t : a=b
  · rw [← t,f,← k.mp t]
  have j : c ≠ s H u v b := by
    rw [← f]
    exact (show Function.Involutive (s H u v) from ((axiom_iff _).mp h).twice u v).injective.ne t
  obtain ⟨w,l,g⟩ := exchange h m j (mt k.mpr t)
  rw [← e c w c (s H u v b),l,g]

theorem dichotomy (h : Axiom H) (m : Room P) {D : P → P → Prop} (d : support H D) :
    (∀ x y, D x y ↔ x=y) ∨ ∀ x y, D x y := by
  by_cases f : ∀ x y, D x y
  · exact Or.inr f
  push Not at f
  obtain ⟨a,b,k⟩ := f
  have ab : a ≠ b := fun z => k (z ▸ d.1 a)
  left;intro x y
  by_cases t : x=y
  · subst y;simp [d.1 x]
  rw [diagonal h m d.2 x y a b (iff_of_false t ab)]
  exact iff_of_false k t

def distinct (D : P → P → Prop) := ∃ x y, D x ≠ D y

theorem atom (h : Axiom H) (m : Room P) {D : P → P → Prop}
    (d : support H D) (a : distinct D) : ∀ x y, D x y ↔ x=y := by
  rcases dichotomy h m d with k|k
  · exact k
  obtain ⟨x,y,e⟩ := a
  apply False.elim;apply e;funext z
  exact propext (iff_of_true (k x z) (k y z))

def path (H : Op P) (D : P → P → Prop) :=
  ∀ x y, D x y → y=x ∨ ∃ a b, D x a ∧ D x b ∧ s H a b x = y
def exclusive (D : P → P → Prop) := ∀ x y, x ≠ y → ∀ z, D x z → ¬D y z

theorem reachable (h : Axiom H) (m : Room P) {D : P → P → Prop} (d : support H D) :
    path H D := by
  intro x y e
  rcases dichotomy h m d with a|a
  · exact Or.inl ((a x y).mp e).symm
  obtain ⟨u,v,k⟩ := transit h m x y
  exact Or.inr ⟨u,v,a x u,a x v,k⟩

theorem separate (h : Axiom H) (m : Room P) {D : P → P → Prop}
    (d : support H D) (a : distinct D) : exclusive D := by
  intro x y k z b c
  exact k (((atom h m d a x z).mp b).trans ((atom h m d a y z).mp c).symm)

theorem fullRival {H : Op P} {x y : P} (a : x ≠ y) :
    support H (fun _ _ => True) ∧ ¬exclusive (P:=P) (fun _ _ => True) :=
  ⟨⟨fun _ => trivial, fun _ _ _ _ => rfl⟩,fun g => g x y a x trivial trivial⟩
theorem minimalPort :
    Axiom (Seed.rule true) ∧ support (Seed.rule true) (fun _ _ => True) ∧
      ¬exclusive (P:=Bool) (fun _ _ => True) :=
  ⟨Seed.both true,fullRival (show false ≠ true by decide)⟩

-- A single lost distinction in an exchange-compatible code forces all of them to disappear.
def respects {Y : Type} (H : Op P) (r : P → Y) :=
  ∀ u v, Return.solve r (fun x => r (s H u v x))
theorem rigid {Y : Type} (h : Axiom H) (m : Room P) {r : P → Y} (e : respects H r) :
    Function.Injective r ∨ ∀ x y, r x = r y := by
  have d : support H (fun a b => r a = r b) := by
    refine ⟨fun _ => rfl,?_⟩
    intro u v a b;apply propext
    have k := e u v
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k
    constructor
    · intro t
      have j := k _ _ t
      rwa [((axiom_iff _).mp h).twice,((axiom_iff _).mp h).twice] at j
    · exact k a b
  exact (dichotomy h m d).imp (fun k _ _ => (k _ _).mp) id

theorem fullMemory {H : Op P} : respects H id := by
  intro u v
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro a b e;exact congrArg (s H u v) e

theorem collisionMove {Y : Type} (h : Axiom H) (m : Room P)
    {r : P → Y} (e : ¬Function.Injective r) (d : ¬∀ x y, r x = r y) :
    ∃ u v x y, r x = r y ∧ r (s H u v x) ≠ r (s H u v y) := by
  by_contra! k
  have j : respects H r := by
    intro u v;rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
    exact k u v
  exact (rigid h m j).elim e d

theorem cellBan (h : Axiom H) (m : Room P) {D : P → P → Prop} (d : support H D)
    {x y z : P} (a : x ≠ y) (i : D x y) (j : ¬D x z) : False :=
  (dichotomy h m d).elim (fun k => a ((k x y).mp i)) (fun k => j (k x z))

end
end Native
#print axioms Native.exchange
#print axioms Native.transit
#print axioms Native.diagonal
#print axioms Native.dichotomy
#print axioms Native.atom
#print axioms Native.reachable
#print axioms Native.separate
#print axioms Native.fullRival
#print axioms Native.minimalPort
#print axioms Native.rigid
#print axioms Native.fullMemory
#print axioms Native.collisionMove
#print axioms Native.cellBan

namespace Coordinates
open Obelisk.One Forcing.Progression
noncomputable section
-- Transfer and name adapted from the frozen forcing/axiom/Unbounded.lean.
variable {P Q : Type}

def transfer (E : Q ≃ P) (H : Op P) : Op Q :=
  fun a b x => E.symm (s H (E a) (E b) (E x))

theorem transfer_s (E : Q ≃ P) (H : Op P) (a b x) :
    E (s (transfer E H) a b x) = s H (E a) (E b) (E x) := by
  by_cases d : a = b
  · simp [d]
  rw [s,ite_eq_right d]
  exact E.apply_symm_apply _

def conjugated (E : Q ≃ P) (f : Q → Q) (u : P) := E (f (E.symm u))

@[simp] theorem at_image (E : Q ≃ P) (f : Q → Q) (u : Q) :
    conjugated E f (E u) = E (f u) := by simp [conjugated]

theorem transfer_law (E : Q ≃ P) {H : Op P} (h : Law H) : Law (transfer E H) := by
  have pair {a b : Q} {f} (k : atPair (transfer E H) a b f) :
      atPair H (E a) (E b) (conjugated E f) := by
    rcases k with rfl | rfl
    · left; funext x; simp [conjugated,transfer_s]
    · right; funext x; simp [conjugated,transfer_s]
  intro a b c ab ac f g hf hg p q hp hq x y z
  have read {w} (k : sample (transfer E H) a b f g w) :
      sample H (E a) (E b) (conjugated E f) (conjugated E g) (E w) := by
    rcases k with rfl | ⟨wa,t,ta,tb,rfl⟩
    · exact .inl rfl
    · exact .inr ⟨E.injective.ne wa,E t,E.injective.ne ta,E.injective.ne tb,
        by simp only [at_image,transfer_s]⟩
  have l : E (pull (transfer E H) a b p z) = pull H (E a) (E b) (E p) (E z) := by
    by_cases e : p = b <;> simp [pull,e,transfer_s]
  have r : E (push (transfer E H) a b q z) = push H (E a) (E b) (E q) (E z) := by
    by_cases e : q = b <;> simp [push,e,transfer_s]
  have v := h _ _ _ (E.injective.ne ab) (E.injective.ne ac) _ _
    (pair hf) (pair hg) _ _ (read hp) (read hq) (E x) (E y) (E z)
  rw [← l,← r,at_image,← transfer_s,at_image,at_image,at_image,← transfer_s] at v
  simpa only [E.injective.eq_iff] using v

/-- Name one arbitrary port by none. No enlargement of the carrier. -/
def name (a : P) : Option {x : P // x ≠ a} ≃ P := by
  classical
  refine ⟨fun x => match x with | none => a | some y => y.val,
    fun x => if h : x = a then none else some ⟨x,h⟩, ?_,?_⟩
  · rintro (_|⟨x,h⟩)
    · simp
    · simp [h]
  · intro x
    by_cases e : x = a <;> simp [e]

-- The increment is one finite word of the raw ternary exchange table.
def step (H : Op P) (a b c x : P) := s H a (s H b c a) (s H a b x)
def seq (H : Op P) (a b c : P) (n : ℕ) := (step H a b c)^[n] b
theorem covariant {H : Op P} (h : Axiom H) (u v a b c : P) (n : ℕ) :
    seq H (s H u v a) (s H u v b) (s H u v c) n = s H u v (seq H a b c n) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    unfold seq at ih ⊢
    rw [Function.iterate_succ_apply',Function.iterate_succ_apply',ih]
    simp only [step,((axiom_iff H).mp h).carry u v]

theorem transport (E : Q ≃ P) (H : Op P) (a b c : Q) (n : ℕ) :
    E (seq (transfer E H) a b c n) = seq H (E a) (E b) (E c) n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    unfold seq at ih ⊢
    rw [Function.iterate_succ_apply',Function.iterate_succ_apply']
    simp only [step,transfer_s,ih]

theorem expand {A : Type} [Zero A] {J : Op (Option A)} (k : Law J) {e : A}
    (he : e ≠ 0) (n : ℕ) :
    seq J none (some 0) (some e) n = some (N (k.exchange (room he)).T n e) := by
  let L := k.exchange (room he)
  have center : s J (some 0) (some e) none = some (L.mid e) := by
    apply L.reciprocal (show none ≠ some (L.mid e) by simp)
      (show some (0:A) ≠ some e from fun q => he (Option.some.inj q.symm))
    rw [L.point,L.mid_spec]
  induction n with
  | zero => rfl
  | succ n ih =>
    unfold seq at ih ⊢
    rw [Function.iterate_succ_apply',ih,step,center]
    change L.U e (some (N L.T n e)) = some (N L.T (n+1) e)
    rw [L.up,Forcing.Progression.succ (T:=L.T)]

variable {H : Op P} {a b c : P}
theorem infinite (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    Function.Injective (seq H a b c) ∧ seq H a b c 1 = c ∧ ∀ n, seq H a b c n ≠ a := by
  let A := {x : P // x ≠ a}
  let _ : Zero A := ⟨⟨b,ab.symm⟩⟩
  let e : A := ⟨c,ac.symm⟩
  have ne : e ≠ 0 := fun j => bc (congrArg Subtype.val j.symm)
  let k := transfer_law (name a) ((axiom_iff H).mp h)
  let L := k.exchange (room ne)
  have f (n : ℕ) : seq H a b c n = (N L.T n e).val := by
    have r := transport (name a) H none (some (0:A)) (some e) n
    rw [expand k ne] at r
    exact r.symm
  refine ⟨fun i j t => ?_,?_,fun n => ?_⟩
  · rw [f,f] at t
    exact index_injective L.generated e (k.free e ne) (Subtype.ext t)
  · rw [f,Forcing.Progression.one L.generated]
  · rw [f];exact (N L.T n e).property

def far (H : Op P) (a b c : P) (n : ℕ) := seq H a b c (n+2)
def four (a b c d : P) := a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ a ≠ d ∧ b ≠ d ∧ c ≠ d
theorem disjoint (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) (n : ℕ) :
    four a b c (far H a b c n) := by
  obtain ⟨j,u,v⟩ := infinite h ab ac bc
  refine ⟨ab,ac,bc,(v _).symm,?_,?_⟩
  · exact j.ne (show 0 ≠ n+2 by omega)
  · intro t;have q : 1=n+2 := j (u.trans t);omega

theorem farInjective (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    Function.Injective (far H a b c) := by
  intro i j e
  have g : i+2 = j+2 := (infinite h ab ac bc).1 e
  omega

end
end Coordinates
#print axioms Coordinates.transfer_s
#print axioms Coordinates.transfer_law
#print axioms Coordinates.covariant
#print axioms Coordinates.transport
#print axioms Coordinates.expand
#print axioms Coordinates.infinite
#print axioms Coordinates.disjoint
#print axioms Coordinates.farInjective

namespace Correlation
open Native Coordinates Obelisk.One
noncomputable section
variable {P : Type} {H : Op P} {a b c : P}
-- The complete internal record of a pair up to simultaneous relabelling.
def profile (H : Op P) (a b : P) (r : {f : P → P → Prop // blind H f}) := r.val a b
theorem anonymous (H : Op P) : blind H (profile H) := by
  intro u v a b;funext r;exact r.property u v a b

def localPair (H : Op P) (a b c : P) (n : ℕ) :=
  (profile H a b,profile H c (far H a b c n))
def comparison (H : Op P) (a b c d : P) (n : ℕ) := far H a b c n = d
theorem invariant (h : Axiom H) (u v a b c d : P) :
    comparison H (s H u v a) (s H u v b) (s H u v c) (s H u v d) =
      comparison H a b c d := by
  funext n;apply propext
  unfold comparison far
  rw [covariant h]
  exact (show Function.Involutive (s H u v) from ((axiom_iff _).mp h).twice u v).injective.eq_iff
def globalPair (H : Op P) (a b c : P) (n : ℕ) := comparison H a b c (far H a b c n)

variable (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
include h ab ac bc
theorem indist (n m : ℕ) : localPair H a b c n = localPair H a b c m := by
  have l (i) : c ≠ far H a b c i := (disjoint h ab ac bc i).2.2.2.2.2
  exact Prod.ext rfl (diagonal h (of_triple ab ac bc) (anonymous H) _ _ _ _ (iff_of_false (l n) (l m)))

theorem spike (n m : ℕ) : globalPair H a b c n m ↔ m=n :=
  (farInjective h ab ac bc).eq_iff
theorem distinguishes : Function.Injective (globalPair H a b c) := by
  intro n m e
  have k : globalPair H a b c n n := rfl
  rw [e] at k
  exact (spike h ab ac bc m n).mp k
theorem genuine :
    ¬Return.solve (localPair H a b c) (globalPair H a b c) ∧
    ∀ n, four a b c (far H a b c n) := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun g => (by decide : (0:ℕ) ≠ 1)
    (distinguishes h ab ac bc (g _ _ (indist h ab ac bc 0 1))),disjoint h ab ac bc⟩

theorem exactTag {I Y : Type} (f : I → ℕ) (j : Function.Injective f) (tag : I → Y) :
    Return.solve (fun i => (localPair H a b c (f i),tag i))
        (fun i => globalPair H a b c (f i)) ↔ Function.Injective tag := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  refine ⟨fun k i l e => j (distinguishes h ab ac bc
    (k i l (Prod.ext (indist h ab ac bc _ _) e))),?_⟩
  intro k i l e
  exact congrArg (fun t => globalPair H a b c (f t)) (k (Prod.mk.inj e).2)

theorem minimum {n : ℕ} {Y : Type} [Fintype Y] (tag : Fin n → Y)
    (k : Return.solve (fun i => (localPair H a b c i.val,tag i))
      (fun i => globalPair H a b c i.val)) : n ≤ Fintype.card Y := by
  simpa using Fintype.card_le_of_injective tag
    ((exactTag h ab ac bc Fin.val Fin.val_injective tag).mp k)

theorem attains (n : ℕ) :
    Return.solve (fun i : Fin n => (localPair H a b c i.val,i))
      (fun i => globalPair H a b c i.val) :=
  (exactTag h ab ac bc Fin.val Fin.val_injective id).mpr Function.injective_id

theorem unbounded {Y : Type} [Finite Y] (tag : ℕ → Y) :
    ¬Return.solve (fun i => (localPair H a b c i,tag i)) (globalPair H a b c) := by
  intro k
  have j : Function.Injective tag := (exactTag h ab ac bc id Function.injective_id tag).mp k
  have : Finite ℕ := Finite.of_injective tag j
  exact not_finite ℕ

theorem countable :
    Return.solve (fun i => (localPair H a b c i,i)) (globalPair H a b c) :=
  (exactTag h ab ac bc id Function.injective_id id).mpr Function.injective_id

-- Relaying further isolated invariant outputs cannot refine an equal pair of local profiles.
theorem noMessage {Y : Type} (read : ℕ → Y)
    (k : Return.solve (localPair H a b c) read) :
    ¬Return.solve read (globalPair H a b c) := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k ⊢
  intro j
  exact (by decide : (0:ℕ) ≠ 1)
    (distinguishes h ab ac bc (j _ _ (k _ _ (indist h ab ac bc 0 1))))

end
end Correlation
#print axioms Correlation.anonymous
#print axioms Correlation.invariant
#print axioms Correlation.indist
#print axioms Correlation.spike
#print axioms Correlation.distinguishes
#print axioms Correlation.genuine
#print axioms Correlation.exactTag
#print axioms Correlation.minimum
#print axioms Correlation.attains
#print axioms Correlation.unbounded
#print axioms Correlation.countable
#print axioms Correlation.noMessage

namespace OrbitLoss
open Native Coordinates Correlation Obelisk.One
noncomputable section
variable {P : Type} {H : Op P} {a b c : P}
abbrev Pairing (P : Type) := (P × P) × (P × P)
abbrev ReadOrder := Bool × Bool × Bool
def rev (i : Bool) (p : P × P) := if i then p.swap else p
def order (v : Pairing P) (t : ReadOrder) : Pairing P :=
  let x := rev t.1 v
  (rev t.2.1 x.1,rev t.2.2 x.2)
def valid (v : Pairing P) := four v.1.1 v.1.2 v.2.1 v.2.2
def hit (H : Op P) (v : Pairing P) := comparison H v.1.1 v.1.2 v.2.1 v.2.2
def spectrum (H : Op P) (v : Pairing P) (n : ℕ) := ∃ t, hit H (order v t) n
def fam (H : Op P) (a b c : P) (n : ℕ) : Pairing P := ((a,b),(c,far H a b c n))

theorem reorders (t : ReadOrder) :
    Function.Surjective (fun u : ReadOrder => (t.1 ^^ u.1,
      (if u.1 then t.2.2 else t.2.1) ^^ u.2.1,
      (if u.1 then t.2.1 else t.2.2) ^^ u.2.2)) := by
  rintro ⟨i,j,k⟩
  refine ⟨(t.1 ^^ i, (if t.1 ^^ i then t.2.2 else t.2.1) ^^ j,
    (if t.1 ^^ i then t.2.1 else t.2.2) ^^ k),?_⟩
  simp
theorem unsigned (H : Op P) (v : Pairing P) (t : ReadOrder) :
    spectrum H (order v t) = spectrum H v := by
  have law (u : ReadOrder) : order (order v t) u = order v (t.1 ^^ u.1,
      (if u.1 then t.2.2 else t.2.1) ^^ u.2.1,
      (if u.1 then t.2.1 else t.2.2) ^^ u.2.2) := by
    rcases t with ⟨i,j,k⟩;rcases u with ⟨l,m,n⟩
    cases i <;> cases j <;> cases k <;> cases l <;> cases m <;> cases n <;> rfl
  funext n;apply propext
  constructor
  · rintro ⟨u,e⟩;rw [law] at e;exact ⟨_,e⟩
  · rintro ⟨u,e⟩;obtain ⟨w,g⟩ := reorders t u
    dsimp only at g
    exact ⟨w,by rw [law,g];exact e⟩

def act (g : P → P) (v : Pairing P) : Pairing P :=
  ((g v.1.1,g v.1.2),(g v.2.1,g v.2.2))
theorem invariantJoint (h : Axiom H) (v : Pairing P) (u w : P) :
    spectrum H (act (s H u w) v) = spectrum H v := by
  have k (t : ReadOrder) : order (act (s H u w) v) t = act (s H u w) (order v t) := by
    rcases t with ⟨i,j,l⟩;cases i <;> cases j <;> cases l <;> rfl
  funext n;apply propext
  simp only [spectrum,k]
  simp only [hit,act,invariant h]
theorem permute {v : Pairing P} (f : valid v) (t : ReadOrder) : valid (order v t) := by
  rcases v with ⟨⟨i,j⟩,⟨l,m⟩⟩
  rcases t with ⟨x,y,z⟩
  cases x <;> cases y <;> cases z <;> simp [valid,order,rev,four] at f ⊢ <;> grind
theorem one (h : Axiom H) {v : Pairing P} (f : valid v) {i j}
    (a : hit H v i) (b : hit H v j) : i=j :=
  farInjective h f.1 f.2.1 f.2.2.1 (a.trans b.symm)
theorem contains (H : Op P) (a b c : P) (n : ℕ) : spectrum H (fam H a b c n) n :=
  ⟨(false,false,false),rfl⟩

variable (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
include h ab ac bc
-- Each distinct pooled response is compatible with at most eight members of the family.
theorem atMostEight {I : Type} (f : I → ℕ) (j : Function.Injective f) {z : ℕ}
    (k : ∀ i, spectrum H (fam H a b c (f i)) = spectrum H (fam H a b c z)) :
    ∃ r : I → ReadOrder, Function.Injective r := by
  have l (i : I) := contains H a b c (f i)
  have e (i : I) : spectrum H (fam H a b c z) (f i) := by rw [← k i];exact l i
  unfold spectrum at e
  choose r m using e
  refine ⟨r,fun x y t => j ?_⟩
  have q := m x;rw [t] at q
  have v : valid (fam H a b c z) := disjoint h ab ac bc z
  exact one h (permute v _) q (m y)
theorem lower {I Y : Type} [Fintype I] [Fintype Y] (f : I → ℕ) (j : Function.Injective f)
    (tag : I → Y) (k : Return.solve (fun i => (localPair H a b c (f i),tag i))
      (fun i => spectrum H (fam H a b c (f i)))) : Fintype.card I ≤ 8 * Fintype.card Y := by
  classical
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k
  let S := Set.range tag
  have get (y : S) := Classical.choose_spec y.property
  let rep (y : S) := Classical.choose y.property
  let img (i : I) : S := ⟨tag i,i,rfl⟩
  have e (i : I) : spectrum H (fam H a b c (f (rep (img i)))) (f i) := by
    have a1 : tag (rep (img i)) = tag i := get (img i)
    rw [k _ i (Prod.ext (indist h ab ac bc _ _) a1)]
    exact contains _ _ _ _ _
  unfold spectrum at e
  choose r m using e
  have bnd : Function.Injective (fun i => (r i,tag i)) := by
    intro x y v;obtain ⟨u,w⟩ := Prod.mk.inj v
    have g : img x=img y := Subtype.ext w
    have q := m x;rw [u,g] at q
    have p : valid (fam H a b c (f (rep (img y)))) := disjoint h ab ac bc _
    exact j (one h (permute p _) q (m y))
  have v := Fintype.card_le_of_injective _ bnd
  simpa [ReadOrder,Fintype.card_prod] using v
theorem noFinite {Y : Type} [Fintype Y] (tag : ℕ → Y) :
    ¬Return.solve (fun i => (localPair H a b c i,tag i))
      (fun i => spectrum H (fam H a b c i)) := by
  intro k
  let n := 8 * Fintype.card Y + 1
  have f : Return.solve (fun i : Fin n => (localPair H a b c i.val,tag i.val))
      (fun i => spectrum H (fam H a b c i.val)) := by
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k ⊢
    exact fun i j => k i.val j.val
  have m := lower h ab ac bc Fin.val Fin.val_injective _ f
  rw [Fintype.card_fin] at m;unfold n at m;omega
end
end OrbitLoss
#print axioms OrbitLoss.reorders
#print axioms OrbitLoss.unsigned
#print axioms OrbitLoss.invariantJoint
#print axioms OrbitLoss.permute
#print axioms OrbitLoss.one
#print axioms OrbitLoss.contains
#print axioms OrbitLoss.atMostEight
#print axioms OrbitLoss.lower
#print axioms OrbitLoss.noFinite

namespace Anchors
open Native Coordinates Obelisk.One
noncomputable section
variable {P : Type} {H : Op P} {a b c : P}
def generated (H : Op P) (a b x : P) := ∃ t, Seed.eval H a b t = x
theorem hull (h : Axiom H) (ab : a ≠ b) (x : P) :
    generated H a b x ↔ x=a ∨ x=b := by
  constructor
  · rintro ⟨t,rfl⟩;exact Seed.closed h ab t
  · rintro (rfl|rfl)
    · exact ⟨.left,rfl⟩
    · exact ⟨.right,rfl⟩
theorem still (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    {x y z} (u : generated H a b x) (v : generated H a b y) (w : generated H a b z) :
    s H x y z = z :=
  Seed.onlyPair h ab c ac bc _ _ _ ((hull h ab x).mp u)
    ((hull h ab y).mp v) ((hull h ab z).mp w)
theorem separation (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    (n : ℕ) (x : P) (k : generated H a b x) : ¬generated H c (far H a b c n) x := by
  obtain ⟨_,_,_,ad,bd,cd⟩ := disjoint h ab ac bc n
  rw [hull h cd]
  rcases (hull h ab x).mp k with rfl|rfl
  · exact not_or.mpr ⟨ac,ad⟩
  · exact not_or.mpr ⟨bc,bd⟩
-- Giving permission to reference the other pair is exactly what changes the generated set.
theorem singleton (H : Op P) (a : P) (x : P) : generated H a a x ↔ x=a := by
  have e (t) : Seed.eval H a a t = a := by
    induction t with
    | left | right => rfl
    | act _ _ _ i j k => simp [Seed.eval,i,j,k]
  constructor
  · rintro ⟨t,rfl⟩;exact e t
  · rintro rfl;exact ⟨.left,rfl⟩
end
end Anchors
#print axioms Anchors.hull
#print axioms Anchors.still
#print axioms Anchors.separation
#print axioms Anchors.singleton

namespace FrameTest
open Native Obelisk.One Domino Incidence Interleave
noncomputable section

-- Simultaneous disjoint and exhaustive WHOLE cells for the marked two-generator sector.
def partitions (P Q : Domain) := ∀ z i : ℤ, P i ↔ ¬Q (-1-2*z-i)
theorem unique (P Q : Domain) (l : P 0) (r : Q 0) :
    partitions P Q ↔ P = evenCells ∧ Q = evenCells := by
  constructor
  · intro p
    have m (i : ℤ) (e : i%2 ≠ 0) : ¬Q i := by
      have k := (p ((-1-i)/2) 0).mp l
      rwa [show -1-2*((-1-i)/2)-0=i by omega] at k
    have E : P = evenCells := by
      funext i;apply propext
      constructor
      · intro g;unfold evenCells;by_contra j
        have k := (p ((-1-i)/2) i).mp g
        rw [show -1-2*((-1-i)/2)-i=0 by omega] at k
        exact k r
      · intro g;unfold evenCells at g
        exact (p 0 i).mpr (m _ (by omega))
    refine ⟨E,?_⟩
    funext i;apply propext
    constructor
    · intro g;unfold evenCells;by_contra j;exact m i j g
    · intro j;unfold evenCells at j
      have k := p 0 (-1-i)
      rw [E,show -1-2*0-(-1-i)=i by omega] at k
      by_contra u
      have t := k.mpr u;unfold evenCells at t;omega
  · rintro ⟨rfl,rfl⟩;exact Interleave.rival.2.2.1

-- No shared origins or labels are needed for this interleave when A and B are supplied.
def parity (x y : Site) := x.1%2=y.1%2
theorem switch (b : Bool) (x y : Site) : parity (pair b x) y ↔
    if b then parity x y else ¬parity x y := by
  rcases x with ⟨i,c⟩
  cases b <;> cases c <;> simp [parity,pair] <;> omega
theorem reach (x : Site) (D : Site → Prop) (h : D x)
    (k : ∀ b y, D y → D (pair b y)) : ∀ y, D y := by
  have j := (Defect.closed (P:=fun i => D (i+x.1,false))
    (by simpa using (show D (x.1,false) from by
      rcases x with ⟨i,c⟩;cases c;exact h;exact k true _ h))).mp
  have t : ∀ i : ℤ, D (i+x.1,false) := by
    apply j
    rintro ⟨i,c⟩ e b
    change D (i+x.1,false) at e
    cases b
    · cases c
      · have s := k true _ (k false _ e)
        simpa [pair,sub_add_eq_add_sub] using s
      · have s := k false _ (k true _ e)
        simpa [pair,add_right_comm i 1 x.1] using s
    · exact e
  rintro ⟨i,c⟩
  have g := t (i-x.1);rw [sub_add_cancel] at g
  cases c;exact g;exact k true _ g
theorem intrinsic (f : Site → Site) (h : ∀ b x, f (pair b x) = pair b (f x)) (x y : Site) :
    parity (f x) (f y) ↔ parity x y := by
  refine reach y (fun z => parity (f z) (f y) ↔ parity z y) (by simp [parity]) ?_ x
  intro b z p;rw [h,switch,switch,p]

theorem actualExclusion (x : Site) (D : Site → Site → Prop)
    {H : Op Site} (h : Axiom H) (m : Room Site) (d : support H D) (a : distinct D) :
    Gate.internal (D leftRoot) ∧ exclusive D ∧
    (∀ x y, D x y ↔ x=y) ∧ D x ≠ parity x := by
  have t := atom h m d a
  refine ⟨⟨d.1 _,fun y e => ?_⟩,separate h m d a,t,?_⟩
  · rw [← (t _ _).mp e];exact Gate.Walk.start (d.1 _)
  · intro g
    have u : D x (pair true x) := by rw [g];exact (switch true x x).mpr (by simp [parity])
    exact perfect _ _ ((t _ _).mp u).symm
end
end FrameTest
#print axioms FrameTest.unique
#print axioms FrameTest.switch
#print axioms FrameTest.reach
#print axioms FrameTest.intrinsic
#print axioms FrameTest.actualExclusion

namespace TripleLoss
open RationalPorts Obelisk.One Coordinates Correlation
noncomputable section
def dilate (t : ℚ) (e : t ≠ 0) : Pt ≃ Pt :=
  ⟨Option.map (fun x => x/t),Option.map (fun x => x*t),
   by rintro (_|x) <;> simp [e],by rintro (_|x) <;> simp [e]⟩
def weight (t : ℚ) : Pt → ℚ
  | none => t
  | some _ => 1
theorem dilation (t : ℚ) (e : t ≠ 0) : good (dilate t e) := by
  have d (x y : Pt) : det (dilate t e x) (dilate t e y) * t =
      det x y * weight t x * weight t y := by
    cases x <;> cases y <;> simp [det,weight,dilate]; field_simp
  have k (x : Pt) : weight t x ≠ 0 := by cases x <;> simp [weight,e]
  intro a b x y
  have h : form (dilate t e a) (dilate t e b) (dilate t e x) (dilate t e y) * (t*t) =
      form a b x y * (weight t a * weight t b * weight t x * weight t y) := by
    generalize f : dilate t e = q at d ⊢
    calc
      _ = (det (q a) (q x)*t)*(det (q b) (q y)*t) +
          (det (q a) (q y)*t)*(det (q b) (q x)*t) := by unfold form;ring
      _ = _ := by simp only [d,form];ring
  have l := congrArg (fun x : ℚ => x=0) h
  simpa only [mul_eq_zero,e,k,or_false] using l.to_iff
theorem normalize {a b c : Pt} (u : a ≠ b) (v : a ≠ c) (w : b ≠ c) :
    ∃ g : Pt ≃ Pt, good g ∧ g a=none ∧ g b=some 0 ∧ g c=some 1 := by
  obtain ⟨g,k,i,j⟩ := normal u
  cases x : g c with
  | none => exact (v (g.injective (i.trans x.symm))).elim
  | some t =>
    have e : t ≠ 0 := by intro eq;subst t;exact w (g.injective (j.trans x.symm))
    exact ⟨g.trans (dilate t e),compose k (dilation t e),by simp [dilate,i],
      by simp [dilate,j],by simp [dilate,x,e]⟩

def homogeneous (r : Pt → Pt → Pt → Prop) :=
  ∀ g : Pt ≃ Pt, (∀ x y z, g (s op x y z) = s op (g x) (g y) (g z)) →
    ∀ a b c, r (g a) (g b) (g c) = r a b c
def allThree (a b c : Pt) (r : {f // homogeneous f}) := r.val a b c
theorem fewer {a b c : Pt} (u : a ≠ b) (v : a ≠ c) (w : b ≠ c) :
    allThree a b c = allThree none (some 0) (some 1) := by
  obtain ⟨g,k,i,j,l⟩ := normalize u v w
  funext f
  have t := f.property g (natural k) a b c
  rw [i,j,l] at t;exact t.symm
def deck (a b c d : Pt) :=
  (allThree a b c,allThree a b d,allThree a c d,allThree b c d)
def hand (n : ℕ) := deck none (some 0) (some 1) (far op none (some 0) (some 1) n)
def answer (n : ℕ) := globalPair op none (some 0) (some 1) n
theorem pre : (none : Pt) ≠ some 0 ∧ (none : Pt) ≠ some 1 ∧ (some 0 : Pt) ≠ some 1 := by simp
theorem flat (i j : ℕ) : hand i=hand j := by
  obtain ⟨l,r,b⟩ := pre
  have f (n : ℕ) : hand n = deck none (some 0) (some 1) (far op none (some 0) (some 1) 0) := by
    have a := Coordinates.disjoint sentence l r b n
    have c := Coordinates.disjoint sentence l r b 0
    unfold hand deck
    rw [fewer l a.2.2.2.1 a.2.2.2.2.1,fewer r a.2.2.2.1 a.2.2.2.2.2,
      fewer b a.2.2.2.2.1 a.2.2.2.2.2,fewer l c.2.2.2.1 c.2.2.2.2.1,
      fewer r c.2.2.2.1 c.2.2.2.2.2,fewer b c.2.2.2.2.1 c.2.2.2.2.2]
  exact (f i).trans (f j).symm
theorem relational {e : Pt ≃ Pt} (k : ∀ a b x, e (s op a b x) = s op (e a) (e b) (e x))
    (a b c d : Pt) : comparison op (e a) (e b) (e c) (e d) = comparison op a b c d := by
  have f (n : ℕ) : seq op (e a) (e b) (e c) n = e (seq op a b c n) := by
    induction n with
    | zero => rfl
    | succ n ih =>
      unfold seq at ih ⊢
      rw [Function.iterate_succ_apply',Function.iterate_succ_apply',ih]
      simp only [step,k]
  funext n;apply propext
  unfold comparison far;rw [f,e.injective.eq_iff]
theorem complete : Function.Injective answer :=
  distinguishes sentence pre.1 pre.2.1 pre.2.2
theorem obstruction : Axiom op ∧ (∀ i j, hand i = hand j) ∧
    Function.Injective answer ∧ ¬Return.solve hand answer := by
  refine ⟨sentence,flat,complete,?_⟩
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  exact fun g => (by decide : (0:ℕ) ≠ 1) (complete (g _ _ (flat 0 1)))
theorem repair {I Y : Type} (f : I → ℕ) (j : Function.Injective f) (tag : I → Y) :
    Return.solve (fun i => (hand (f i),tag i)) (answer ∘ f) ↔ Function.Injective tag := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun g i k e => j (complete (g i k (Prod.ext (flat _ _) e))),
    fun g _ _ e => congrArg _ (g (Prod.mk.inj e).2)⟩
end
end TripleLoss
#print axioms TripleLoss.dilation
#print axioms TripleLoss.normalize
#print axioms TripleLoss.fewer
#print axioms TripleLoss.pre
#print axioms TripleLoss.flat
#print axioms TripleLoss.relational
#print axioms TripleLoss.complete
#print axioms TripleLoss.obstruction
#print axioms TripleLoss.repair

namespace Concrete
open RationalPorts Obelisk.One Native Domino Gate FrameTest
noncomputable section
def idx (x : Site) : ℤ := if x.2 then 3-4*x.1 else 4*x.1+1
def embed (x : Site) : Pt := some (idx x : ℚ)
def centre (b : Bool) : ℚ := if b then 2 else 4
theorem faithful : Function.Injective embed := by
  rintro ⟨i,c⟩ ⟨j,d⟩ e
  have h := Option.some.inj e
  have k : idx (i,c) = idx (j,d) := Int.cast_injective (α:=ℚ) h
  cases c <;> cases d <;> simp [idx] at k ⊢ <;> omega
theorem matching (b : Bool) (x : Site) :
    s op none (some (centre b)) (embed x) = embed (pair b x) := by
  rcases x with ⟨i,c⟩
  unfold embed;rw [affine];apply congrArg some
  cases b <;> cases c <;> simp [idx,centre,pair] <;> ring
theorem action : Axiom op ∧ Function.Injective embed ∧
    (∀ b x, s op none (some (centre b)) (embed x) = embed (pair b x)) ∧
    (∀ b, Function.Involutive (pair b) ∧ ∀ x, pair b x ≠ x) :=
  ⟨sentence,faithful,matching,fun b => ⟨Domino.inv b,perfect b⟩⟩
theorem roomPt : Room Pt := of_triple TripleLoss.pre.1 TripleLoss.pre.2.1 TripleLoss.pre.2.2

-- D is selected in the raw language. Two particular matchings are then used to compare.
def view (D : Pt → Pt → Prop) (g : Site → Site) (u : Site) :=
  D (embed (g leftRoot)) (embed (g u))
def record (D : Pt → Pt → Prop) (z : ℤ) := joint (view D id) (view D (mirror z)) z
def single (x : Site) := leftRoot = x
theorem singleInternal : internal single :=
  ⟨rfl,fun x e => by change leftRoot=x at e;rw [← e];exact Walk.start rfl⟩
theorem singleApart : apart single single := by
  apply (exclusion singleInternal singleInternal).mpr
  have h : Gate.separate single := fun e => perfect false leftRoot (Eq.symm e)
  exact ⟨h,h⟩
variable {D : Pt → Pt → Prop}
theorem restrict (h : support op D) (t : distinct D) (g : Site → Site) (k : Function.Injective g) :
    view D g = single := by
  funext x;apply propext
  rw [view,atom sentence roomPt h t,faithful.eq_iff,k.eq_iff];rfl
theorem reduction (h : support op D) (t : distinct D) :
    record D = joint single single := by
  funext z;unfold record
  rw [restrict h t id Function.injective_id,restrict h t _ (Domino.refl z).injective]
theorem forced (h : support op D) (t : distinct D) :
    exclusive D ∧ internal (view D id) ∧ (∀ z, internal (view D (mirror z))) ∧
    (∀ z w, 0 < z → 0 < w → record D z = record D w) ∧
    record D 0 ≠ record D 1 ∧ ¬Factor.descends (record D) (Factor.shift (-1)) ∧
    (∀ (Y : Type) [Finite Y] (tag : ℤ → Y), ¬Return.solve (fun z => (record D z,tag z)) id) := by
  rw [reduction h t,restrict h t id Function.injective_id]
  have r := collapse singleInternal singleInternal singleApart
  refine ⟨Native.separate sentence roomPt h t,singleInternal,?_,r.1,r.2.1,r.2.2,
    fun _ _ tag => Gate.noFinite singleInternal singleInternal singleApart tag⟩
  intro z;rw [restrict h t _ (Domino.refl z).injective];exact singleInternal

theorem full : Return.solve (record (fun _ _ => True)) id := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro z w e
  have j : record (fun _ _ => True) z false true (mirror z leftRoot) leftRoot none :=
    ⟨trivial,trivial,rfl⟩
  rw [e] at j
  have k : mirror z leftRoot = mirror w leftRoot := j.2.2
  have v := congrArg Prod.fst k
  simp only [mirror] at v;change z=w;omega
theorem exactLaw (h : support op D) :
    Return.solve (record D) id ↔ ∀ a b, D a b := by
  constructor
  · intro k
    rcases dichotomy sentence roomPt h with l|l
    · have t : distinct D := by
        refine ⟨none,some 0,fun e => ?_⟩
        have p := h.1 none;rw [e] at p
        exact TripleLoss.pre.1 ((l _ _).mp p).symm
      have j := (forced h t).2.2.2.1 1 2 (by omega) (by omega)
      rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k
      exact ((by decide : (1:ℤ) ≠ 2) (k _ _ j)).elim
    · exact l
  · intro g
    have q : D = fun _ _ => True := funext fun x => funext fun y => propext (iff_true_intro (g x y))
    rw [q];exact full
theorem inhabited : support op Eq ∧ distinct (P:=Pt) Eq := by
  refine ⟨⟨fun _ => rfl,?_⟩,none,some 0,?_⟩
  · intro u v x y
    exact propext ((show Function.Involutive (s op u v) from
      ((axiom_iff _).mp sentence).twice u v).injective.eq_iff)
  · intro k;exact TripleLoss.pre.1 (Eq.mp (congrFun k (some 0)).symm rfl)
theorem forbidden (h : support op D) :
    ¬∀ x y, D (embed x) (embed y) ↔ parity x y := by
  intro p
  apply cellBan (z:=embed (pair false leftRoot)) sentence roomPt h (faithful.ne (Ne.symm (perfect true leftRoot)))
    ((p _ _).mpr (by simp [parity,leftRoot,pair]))
  rw [p];simp [parity,leftRoot,pair]
theorem stepQ (p x : ℚ) (j : p ≠ 0) :
    Coordinates.step op none (some 0) (some p) (some x) = some (x+p) := by
  unfold Coordinates.step
  rw [midpoint p j,affine,affine]
  congr 1;ring
theorem digits (p : ℚ) (j : p ≠ 0) (n : ℕ) :
    Coordinates.seq op none (some 0) (some p) n = some (n*p) := by
  induction n with
  | zero => simp [Coordinates.seq]
  | succ n ih =>
    unfold Coordinates.seq at *
    rw [Function.iterate_succ_apply',ih,stepQ p _ j]
    simp [add_mul]
end
end Concrete
#print axioms Concrete.faithful
#print axioms Concrete.matching
#print axioms Concrete.action
#print axioms Concrete.roomPt
#print axioms Concrete.singleInternal
#print axioms Concrete.singleApart
#print axioms Concrete.restrict
#print axioms Concrete.reduction
#print axioms Concrete.forced
#print axioms Concrete.full
#print axioms Concrete.exactLaw
#print axioms Concrete.inhabited
#print axioms Concrete.forbidden
#print axioms Concrete.stepQ
#print axioms Concrete.digits

namespace FourPorts
open RationalPorts Obelisk.One Coordinates TripleLoss OrbitLoss Correlation
noncomputable section

def ratio (a b c d : Pt) (k : ℚ) :=
  det a c * det b d = k * (det a d * det b c)
theorem shift (t : ℚ) (a b c d : Pt) (k : ℚ) :
    ratio (tr t a) (tr t b) (tr t c) (tr t d) k ↔ ratio a b c d k := by
  have eq (x y : Pt) : det (tr t x) (tr t y) = det x y := by
    cases x <;> cases y <;> simp [tr,det]
  simp only [ratio,eq]
theorem invert (a b c d : Pt) (k : ℚ) :
    ratio (inversion a) (inversion b) (inversion c) (inversion d) k ↔ ratio a b c d k := by
  have E (x y z w : Pt) :
      det (inversion x) (inversion z) * det (inversion y) (inversion w) *
      (scale x * scale y * scale z * scale w) = det x z * det y w := by
    calc
      _ = (det (inversion x) (inversion z) * (scale x * scale z)) *
          (det (inversion y) (inversion w) * (scale y * scale w)) := by ring
      _ = _ := by rw [flipDet,flipDet,neg_mul_neg]
  have e := E a b d c
  rw [show scale a * scale b * scale d * scale c =
      scale a * scale b * scale c * scale d by ring] at e
  have h : scale a * scale b * scale c * scale d ≠ 0 := by simp [nz]
  unfold ratio
  rw [← mul_left_inj' h,E,mul_assoc k,e]

theorem fromPole {b c d : Pt} (u : (none : Pt) ≠ b) (v : none ≠ c) (w : b ≠ c)
    (n : ℕ) (l : comparison op none b c d n) : ratio none b c d (n+2 : ℚ) := by
  obtain _|b := b
  · exact (u rfl).elim
  obtain _|c := c
  · exact (v rfl).elim
  have g : c-b ≠ 0 := sub_ne_zero.mpr (fun e => w (congrArg some e.symm))
  rw [← relational (natural (translated b))] at l
  apply (shift b _ _ _ _ _).mp
  simp only [tr,Equiv.coe_fn_mk,Option.map_none,Option.map_some,sub_self] at l ⊢
  unfold comparison far at l
  rw [Concrete.digits _ g] at l
  rw [← l]
  simp [ratio,det];ring
theorem fromTest {a b c d : Pt} (u : a ≠ b) (v : a ≠ c) (w : b ≠ c)
    (n : ℕ) (l : comparison op a b c d n) : ratio a b c d (n+2 : ℚ) := by
  cases a with
  | none => exact fromPole u v w n l
  | some a =>
    let f := (tr a).trans inversion
    have i : f (some a) = none := by simp [f,tr,inversion,RationalPorts.flip]
    have x := f.injective.ne u
    have y := f.injective.ne v
    rw [i] at x y
    rw [← relational (natural (compose (translated a) inverted))] at l
    change comparison op (f (some a)) (f b) (f c) (f d) n at l
    rw [i] at l
    have t := fromPole x y (f.injective.ne w) n l
    rw [← i] at t
    exact (shift a _ _ _ _ _).mp ((invert _ _ _ _ _).mp t)

def sample4 (q : ℚ) : Pairing Pt := ((none,some 0),(some 1,some q))
theorem options (q k : ℚ) (t : ReadOrder) (l :
    ratio (order (sample4 q) t).1.1 (order (sample4 q) t).1.2
    (order (sample4 q) t).2.1 (order (sample4 q) t).2.2 k) :
    q=k ∨ k*q=1 := by
  rcases t with ⟨a,b,c⟩
  cases a <;> cases b <;> cases c <;>
    simp [sample4,order,rev,ratio,det] at l <;> first | left;linarith | right;linarith
def response (n : ℕ) := spectrum op (fam op none (some 0) (some 1) n)
theorem spike8 (n k : ℕ) : response n k ↔ k = n := by
  constructor
  · rintro ⟨t,j⟩
    have hv : valid (fam op none (some 0) (some 1) n) :=
      Coordinates.disjoint sentence pre.1 pre.2.1 pre.2.2 n
    have v := permute hv t
    have u := fromTest v.1 v.2.1 v.2.2.1 k j
    have e : fam op none (some 0) (some 1) n = sample4 (n+2 : ℚ) := by
      simp [fam,sample4,far,Concrete.digits _ one_ne_zero]
    rw [e] at u
    rcases options _ _ _ u with eq|eq
    · exact_mod_cast (add_right_cancel eq).symm
    · have a : (0:ℚ) ≤ n := by exact_mod_cast Nat.zero_le n
      have b : (0:ℚ) ≤ k := by exact_mod_cast Nat.zero_le k
      nlinarith [mul_nonneg b a]
  · rintro rfl;exact contains _ _ _ _ _
theorem separates : Function.Injective response := by
  intro n m e
  have u := (spike8 n n).mpr rfl
  rw [e] at u
  exact (spike8 m n).mp u
theorem exactCost {I Y : Type} (f : I → ℕ) (j : Function.Injective f) (tag : I → Y) :
    Return.solve (fun i => (hand (f i),tag i)) (response ∘ f) ↔ Function.Injective tag := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun g i k e => j (separates (g i k (Prod.ext (flat _ _) e))),
    fun g _ _ e => congrArg _ (g (Prod.mk.inj e).2)⟩
end
end FourPorts
#print axioms FourPorts.shift
#print axioms FourPorts.invert
#print axioms FourPorts.fromPole
#print axioms FourPorts.fromTest
#print axioms FourPorts.options
#print axioms FourPorts.spike8
#print axioms FourPorts.separates
#print axioms FourPorts.exactCost

namespace Capacity
open Obelisk.One
noncomputable section
variable {P Y Z : Type} {H : Op P}

-- Every finite collection of ports can be avoided.
theorem fresh (j : ℕ → P) (k : Function.Injective j) {F : Set P} (u : F.Finite) :
    ∃ x, x ∉ F := by
  by_contra! g
  let f := fun n => (⟨j n,g (j n)⟩ : F)
  have i : Function.Injective f := fun _ _ t => k (congrArg Subtype.val t)
  have := u.to_subtype
  have : Finite ℕ := Finite.of_injective f i
  exact not_finite ℕ
theorem smallSupport (h : Axiom H) (j : ℕ → P) (k : Function.Injective j)
    (f : P → P) (i : Function.Injective f)
    (pres : ∀ a b x, f (s H a b x) = s H (f a) (f b) (f x))
    {F : Set P} (u : F.Finite) (same : ∀ x, x ∉ F → f x = x) (y : P) : f y = y := by
  have L := (axiom_iff H).mp h
  obtain ⟨o,oF⟩ := fresh j k (u.insert y)
  have oy : o ≠ y := fun t => oF (Or.inl t)
  have O := same o (fun t => oF (Or.inr t))
  have m : Function.Involutive (s H o y) := L.twice o y
  obtain ⟨x,xF⟩ := fresh j k ((u.union (u.preimage m.injective.injOn)).insert o)
  have xo : x ≠ o := fun t => xF (Or.inl t)
  have X := same x (fun t => xF (Or.inr (Or.inl t)))
  have M := same (s H o y x) (fun t => xF (Or.inr (Or.inr t)))
  rw [pres,O,X] at M
  have ofy : o ≠ f y := by rw [← O];exact i.ne oy
  have g : s H o (f y) (s H o y x) = x := by rw [← M,L.twice]
  exact ((L.contact ofy oy (.inl rfl) (.inl rfl) x).mp g).resolve_right xo

structure Edge (P : Type) where
  a : P
  b : P
  ne : a ≠ b
def ends (p : Edge P) : Set P := {p.a,p.b}
def act (H : Op P) (p : Edge P) := s H p.a p.b
def apart (p q : Edge P) := q.a ∉ ends p ∧ q.b ∉ ends p
def answer (H : Op P) (p q : Edge P) := act H p q.a = q.b
def keeps (r : Edge P → Y) := ∀ p q, r p = r q → ends p = ends q

theorem apartFlip {p q : Edge P} (e : apart p q) : apart q p := by
  simp only [apart,ends,Set.mem_insert_iff,Set.mem_singleton_iff,not_or] at e ⊢
  exact ⟨⟨Ne.symm e.1.1,Ne.symm e.2.1⟩,Ne.symm e.1.2,Ne.symm e.2.2⟩

theorem reciprocal (h : Axiom H) (m : Room P) (p q : Edge P) :
    answer H p q ↔ answer H q p := by
  let L := ((axiom_iff H).mp h).exchange m
  exact ⟨L.reciprocal p.ne q.ne,L.reciprocal q.ne p.ne⟩

theorem faithful (h : Axiom H) (m : Room P) (p q : Edge P) :
    act H p = act H q ↔ ends p = ends q := by
  have L := (axiom_iff H).mp h
  constructor
  · intro u
    ext x
    change x=p.a ∨ x=p.b ↔ x=q.a ∨ x=q.b
    rw [← L.fixed m _ _ p.ne,← L.fixed m _ _ q.ne]
    unfold act at u;rw [u]
  · intro u
    have a : p.a ∈ ends q := u ▸ (show p.a ∈ ends p from Or.inl rfl)
    have b : p.b ∈ ends q := u ▸ (show p.b ∈ ends p from Or.inr rfl)
    funext x;unfold act
    rcases a with a|a <;> rcases b with b|b
    · exact (p.ne (a.trans b.symm)).elim
    · rw [a,b]
    · rw [a,b,L.sym]
    · exact (p.ne (a.trans b.symm)).elim

-- One and the same fresh partner distinguishes the two inputs.
theorem witness (h : Axiom H) (m : Room P) (p q : Edge P)
    (u : ends p ≠ ends q) {F : Set P} (v : F.Finite) :
    ∃ r, apart p r ∧ apart q r ∧ r.a ∉ F ∧ r.b ∉ F ∧ answer H p r ∧ ¬answer H q r := by
  have L := (axiom_iff H).mp h
  obtain ⟨c,ac,bc⟩ := m p.a p.b p.ne
  have j := (Coordinates.infinite h p.ne ac bc).1
  have A : Function.Involutive (act H p) := L.twice _ _
  have B : Function.Involutive (act H q) := L.twice _ _
  let E := F ∪ (ends p ∪ ends q)
  have fin (x : Edge P) : (ends x).Finite :=
    (Set.finite_singleton x.b).insert x.a
  have e : E.Finite := v.union ((fin p).union (fin q))
  by_contra bad
  apply u;apply (faithful h m p q).mp
  have g (x : P) (t : x ∉ E ∪ (act H p ⁻¹' E)) : act H q (act H p x) = x := by
    have l : x ∉ E := fun k => t (Or.inl k)
    have r : act H p x ∉ E := fun k => t (Or.inr k)
    have a : x ∉ ends p := fun k => l (Or.inr (Or.inl k))
    have b : x ≠ act H p x := fun eq => a ((L.fixed m _ _ p.ne x).mp eq.symm)
    have m' : answer H q ⟨x,act H p x,b⟩ := by
      by_contra z
      exact bad ⟨⟨x,act H p x,b⟩,
        ⟨a,fun k => r (Or.inr (Or.inl k))⟩,
        ⟨fun k => l (Or.inr (Or.inr k)),fun k => r (Or.inr (Or.inr k))⟩,
        fun k => l (Or.inl k),fun k => r (Or.inl k),rfl,z⟩
    change act H q x = act H p x at m'
    rw [← m',B]
  have pres (a b x) : act H q (act H p (s H a b x)) =
      s H (act H q (act H p a)) (act H q (act H p b)) (act H q (act H p x)) := by
    unfold act;rw [L.carry p.a p.b,L.carry q.a q.b]
  funext x
  have d := smallSupport h _ j (act H q ∘ act H p) (B.injective.comp A.injective)
    pres (e.union (e.preimage A.injective.injOn)) g x
  exact B.injective (d.trans (B x).symm)

abbrev Input (P : Type) := {z : Edge P × Edge P // apart z.1 z.2}
def input {p q : Edge P} (k : apart p q) : Input P := ⟨(p,q),k⟩
def message (r : Edge P → Y) (t : Edge P → Z) (x : Input P) := (r x.val.1,t x.val.2)
def bit (H : Op P) (x : Input P) := answer H x.val.1 x.val.2
theorem exact (h : Axiom H) (m : Room P) (r : Edge P → Y) (t : Edge P → Z) :
    Return.solve (message r t) (bit H) ↔ keeps r ∧ keeps t := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro f
    constructor
    · intro p q e;by_contra bad
      obtain ⟨u,l,g,_,_,a,b⟩ := witness h m p q bad Set.finite_empty
      have v : answer H p u = answer H q u := f (input l) (input g) (Prod.ext e rfl)
      exact b (v ▸ a)
    · intro p q e;by_contra bad
      obtain ⟨u,l,g,_,_,a,b⟩ := witness h m p q bad Set.finite_empty
      have v : answer H u p = answer H u q :=
        f (input (apartFlip l)) (input (apartFlip g)) (Prod.ext rfl e)
      rw [reciprocal h m u p,reciprocal h m u q] at v
      exact b (v ▸ a)
  · rintro ⟨l,g⟩ ⟨⟨p,q⟩,_⟩ ⟨⟨u,v⟩,_⟩ e
    have a := (faithful h m p u).mpr (l _ _ (Prod.mk.inj e).1)
    have b := (faithful h m q v).mpr (g _ _ (Prod.mk.inj e).2)
    change answer H p q = answer H u v
    apply propext
    calc
      answer H p q ↔ answer H u q := by unfold answer;rw [a]
      _ ↔ answer H q u := reciprocal h m _ _
      _ ↔ answer H v u := by unfold answer;rw [b]
      _ ↔ answer H u v := reciprocal h m _ _
theorem attain (h : Axiom H) (m : Room P) : Return.solve (message ends ends) (bit H) :=
  (exact h m _ _).mpr ⟨fun _ _ e => e,fun _ _ e => e⟩
theorem least (h : Axiom H) (m : Room P) (r : Edge P → Y) (t : Edge P → Z) :
    Return.solve (message r t) (bit H) ↔ Return.solve r ends ∧ Return.solve t ends := by
  rw [exact h m,Return.solve,Return.solve,Obelisk.recovery_iff_constant_on_fibres,
    Obelisk.recovery_iff_constant_on_fibres]
  rfl
end
end Capacity
#print axioms Capacity.fresh
#print axioms Capacity.smallSupport
#print axioms Capacity.apartFlip
#print axioms Capacity.reciprocal
#print axioms Capacity.faithful
#print axioms Capacity.witness
#print axioms Capacity.exact
#print axioms Capacity.attain
#print axioms Capacity.least

namespace OneBit
open RationalPorts Obelisk.One Capacity
noncomputable section

def left (i : ℕ) : Edge Pt := ⟨none,some (2*i),by simp⟩
def right (j : ℕ) : Edge Pt := ⟨some (-1),some (4*j+1),by
  intro e;have l := Option.some.inj e
  have g : (0:ℚ) ≤ j := by exact_mod_cast Nat.zero_le j
  linarith⟩
theorem allowed (i j : ℕ) : apart (left i) (right j) := by
  simp [apart,ends,left,right]
  have g : (0:ℚ) ≤ i := by exact_mod_cast Nat.zero_le i
  constructor
  · linarith
  · intro e
    have v : 4*j+1=2*i := by exact_mod_cast e
    omega
def query (i j : ℕ) := input (allowed i j)
theorem identifies (i j : ℕ) : bit op (query i j) ↔ i=j := by
  change s op none (some (2*i)) (some (-1)) = some (4*(j:ℚ)+1) ↔ i=j
  rw [affine,Option.some.injEq]
  constructor
  · intro k
    have e : (i:ℚ)=j := by linarith
    exact_mod_cast e
  · rintro rfl;ring
def read {I Y Z : Type} (r : I → Y) (s : I → Z) (x : I × I) := (r x.1,s x.2)
def target {I : Type} (f : I → ℕ) (x : I × I) := bit op (query (f x.1) (f x.2))
theorem price {I Y Z : Type} {f : I → ℕ} (j : Function.Injective f)
    (r : I → Y) (s : I → Z) :
    Return.solve (read r s) (target f) ↔ Function.Injective r ∧ Function.Injective s := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro v
    constructor
    · intro a b e
      have t : bit op (query (f a) (f b)) = bit op (query (f b) (f b)) := v (a,b) (b,b) (Prod.ext e rfl)
      exact j ((identifies _ _).mp (Eq.mp t.symm ((identifies _ _).mpr rfl)))
    · intro a b e
      have t : bit op (query (f a) (f b)) = bit op (query (f a) (f a)) := v (a,b) (a,a) (Prod.ext rfl e.symm)
      exact j ((identifies _ _).mp (Eq.mp t.symm ((identifies _ _).mpr rfl)))
  · rintro ⟨a,b⟩ x y e
    exact congrArg _ (Prod.ext (a (Prod.mk.inj e).1) (b (Prod.mk.inj e).2))
theorem minimum {n : ℕ} {Y Z : Type} [Fintype Y] [Fintype Z] (r : Fin n → Y) (t : Fin n → Z)
    (h : Return.solve (read r t) (target Fin.val)) : n ≤ Fintype.card Y ∧ n ≤ Fintype.card Z := by
  obtain ⟨u,v⟩ := (price Fin.val_injective r t).mp h
  simpa using And.intro (Fintype.card_le_of_injective r u) (Fintype.card_le_of_injective t v)
theorem attained (n : ℕ) :
    Return.solve (read (id : Fin n → Fin n) id) (target Fin.val) :=
  (price Fin.val_injective _ _).mpr ⟨Function.injective_id,Function.injective_id⟩
end
end OneBit
#print axioms OneBit.allowed
#print axioms OneBit.identifies
#print axioms OneBit.price
#print axioms OneBit.minimum
#print axioms OneBit.attained

namespace Names
open Obelisk.One Capacity Native
noncomputable section
variable {P Y Z : Type} {H : Op P}
def naturalName (H : Op P) (g : P → P → P) :=
  ∀ u v a b, g (s H u v a) (s H u v b) = s H u v (g a b)
def code (f : P → P → Y) (g : P → P → P) (p : Edge P) := (f p.a p.b,g p.a p.b)
theorem pinned (h : Axiom H) (m : Room P) {g : P → P → P}
    (e : naturalName H g) {a b : P} (t : a ≠ b) : g a b = a ∨ g a b = b := by
  have k := ((axiom_iff H).mp h).fixed m _ _ t
  apply (k _).mp
  rw [← e,(k a).mpr (Or.inl rfl),(k b).mpr (Or.inr rfl)]
theorem oneFails (h : Axiom H) (m : Room P) {a b : P} (ab : a ≠ b)
    {f : P → P → Y} {g : P → P → P} (d : blind H f) (e : naturalName H g)
    (t : Edge P → Z) : ¬Return.solve (message (code f g) t) (bit H) := by
  obtain ⟨c,ac,bc⟩ := m a b ab
  intro k
  have q := ((Capacity.exact h m _ _).mp k).1
  have out : c ∉ ends ⟨a,b,ab⟩ := fun h => h.elim ac.symm bc.symm
  rcases pinned h m e ab with w|w
  · obtain ⟨u,i,j⟩ := exchange h m ab ac
    have v : code f g ⟨a,b,ab⟩ = code f g ⟨a,c,ac⟩ := by
      have x := d a u a b
      have y := e a u a b
      rw [i,j] at x
      rw [i,j,w,i] at y
      exact Prod.ext x.symm (w.trans y.symm)
    apply out;rw [q _ _ v];exact Or.inr rfl
  · obtain ⟨u,i,j⟩ := exchange h m ab.symm bc
    have v : code f g ⟨a,b,ab⟩ = code f g ⟨c,b,bc.symm⟩ := by
      have x := d b u a b
      have y := e b u a b
      rw [i,j] at x
      rw [i,j,w,i] at y
      exact Prod.ext x.symm (w.trans y.symm)
    apply out;rw [q _ _ v];exact Or.inl rfl
theorem twoWin (h : Axiom H) (m : Room P) :
    Return.solve (message (fun p => (p.a,p.b)) (fun p => (p.a,p.b))) (bit H) := by
  have g : keeps (fun p : Edge P => (p.a,p.b)) := by
    intro p q e;unfold ends;rw [(Prod.mk.inj e).1,(Prod.mk.inj e).2]
  exact (Capacity.exact h m _ _).mpr ⟨g,g⟩
end
end Names
#print axioms Names.pinned
#print axioms Names.oneFails
#print axioms Names.twoWin


#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Native.rigid
#print axioms Capacity.least
#print axioms Capacity.witness
#print axioms RationalPorts.sentence

namespace RefFrame
open Obelisk.One
noncomputable section
variable {P : Type} {H : Op P}
def preserves (H : Op P) (f : P → P) :=
  ∀ a b x, f (s H a b x) = s H (f a) (f b) (f x)
def Aut (H : Op P) := {e : P ≃ P // preserves H e}
def identity (H : Op P) : Aut H := ⟨Equiv.refl _,fun _ _ _ => rfl⟩
def join (e f : Aut H) : Aut H :=
  ⟨e.val.trans f.val,by intro a b x;simp only [Equiv.trans_apply];rw [e.property,f.property]⟩
def inverse (e : Aut H) : Aut H :=
  ⟨e.val.symm,by intro a b x;apply e.val.injective;rw [Equiv.apply_symm_apply,e.property]
                 simp⟩
def exchange (h : Axiom H) (a b : P) : Aut H :=
  let L := (axiom_iff H).mp h
  ⟨⟨s H a b,s H a b,L.twice a b,L.twice a b⟩,L.carry a b⟩
theorem ext {e f : Aut H} (k : ∀ x, e.val x = f.val x) : e = f :=
  Subtype.ext (Equiv.ext k)
def rigid (H : Op P) (A : Set P) := ∀ e : Aut H, (∀ x ∈ A, e.val x = x) → ∀ x, e.val x = x
def observe (A : Set P) (e : Aut H) := fun x : A => e.val x.val
theorem base (A : Set P) :
    Return.solve (observe (H:=H) A) id ↔ rigid H A := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro t e k x
    have u : e = identity H := t e (identity H) (funext fun x => k _ x.property)
    rw [u];rfl
  · intro t e f h
    apply ext;intro x
    have g : ∀ y ∈ A, (join e (inverse f)).val y = y := by
      intro y m
      exact f.val.symm_apply_eq.mpr (congrFun h ⟨y,m⟩)
    exact f.val.symm_apply_eq.mp (t _ g x)
theorem pairFails (h : Axiom H) (m : Room P) {a b : P} (ab : a ≠ b) :
    ¬rigid H {a,b} := by
  intro k
  have f := ((axiom_iff H).mp h).fixed m a b ab
  obtain ⟨c,u,v⟩ := m a b ab
  have d := k (exchange h a b) (fun x e => (f x).mpr e) c
  exact (not_or.mpr ⟨u.symm,v.symm⟩) ((f c).mp d)
end
end RefFrame
#print axioms RefFrame.ext
#print axioms RefFrame.base
#print axioms RefFrame.pairFails

namespace Generators
open Obelisk.One RefFrame RationalPorts
noncomputable section
variable {P : Type} {H : Op P} {A : Set P}

inductive has (H : Op P) (A : Set P) : P → Prop where
  | seed {x} : x ∈ A → has H A x
  | use {a b x} : has H A a → has H A b → has H A x → has H A (s H a b x)

def total (H : Op P) (A : Set P) := ∀ x, has H A x
theorem map {f : P → P} (e : preserves H f) {B : Set P} (k : ∀ x ∈ A, f x ∈ B)
    {x} (r : has H A x) : has H B (f x) := by
  induction r with
  | seed t => exact .seed (k _ t)
  | use _ _ _ i j l => rw [e];exact .use i j l
theorem unique {f g : P → P} (u : preserves H f) (v : preserves H g)
    (k : ∀ x ∈ A, f x = g x) {x} (r : has H A x) : f x = g x := by
  induction r with
  | seed t => exact k _ t
  | use _ _ _ i j l => rw [u,v,i,j,l]
theorem locks (k : total H A) : rigid H A :=
  fun e h x => unique e.property (g:=id) (fun _ _ _ => rfl) h (k x)

def std : Set Pt := {none,some 0,some 1}
theorem pole : has op std none := .seed (by simp [std])
theorem zero : has op std (some 0) := .seed (by simp [std])
theorem unit : has op std (some 1) := .seed (by simp [std])
theorem negate {x : ℚ} (k : has op std (some x)) : has op std (some (-x)) := by
  have e := has.use pole zero k
  simpa [affine] using e
theorem reciprocate {p : ℚ} (e : p ≠ 0) (u : has op std (some p)) :
    has op std (some p⁻¹) := by
  have k : s op (some 1) (some (-1)) (some p) = some p⁻¹ := by
    rw [harmonic (by norm_num)]
    simp only [form,det];field_simp;ring
  rw [← k];exact .use unit (negate unit) u
theorem scaleNat {p : ℚ} (j : p ≠ 0) (g : has op std (some p)) (n : ℕ) :
    has op std (some (n*p)) := by
  induction n with
  | zero => simpa using zero
  | succ n ih =>
    have v := has.use pole (has.use zero g pole) (has.use pole zero ih)
    rw [← Coordinates.step,Concrete.stepQ _ _ j] at v
    simpa [add_mul] using v
theorem scaleInt {p : ℚ} (j : p ≠ 0) (g : has op std (some p)) (n : ℤ) :
    has op std (some (n*p)) := by
  cases n with
  | ofNat n => simpa using scaleNat j g n
  | negSucc n =>
    have u := negate (scaleNat j g (n+1))
    convert u using 2
    push_cast;ring
theorem rational : total op std := by
  rintro (_|q)
  · exact pole
  have d : (q.den:ℚ) ≠ 0 := by exact_mod_cast q.den_ne_zero
  have v : has op std (some (q.den:ℚ)) := by simpa using scaleNat one_ne_zero unit q.den
  have k := scaleInt (inv_ne_zero d) (reciprocate d v) q.num
  rwa [← div_eq_mul_inv,Rat.num_div_den] at k
theorem triple {a b c : Pt} (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    total op {a,b,c} := by
  obtain ⟨g,h,l,m,n⟩ := TripleLoss.normalize ab ac bc
  intro x
  have k (y : Pt) (p : y ∈ std) : g.symm y ∈ ({a,b,c}:Set Pt) := by
    simp only [std,Set.mem_insert_iff,Set.mem_singleton_iff] at p ⊢
    rcases p with p|p|p
    · exact Or.inl (g.symm_apply_eq.mpr (p.trans l.symm))
    · exact Or.inr (Or.inl (g.symm_apply_eq.mpr (p.trans m.symm)))
    · exact Or.inr (Or.inr (g.symm_apply_eq.mpr (p.trans n.symm)))
  simpa using map (H:=op) (f:=g.symm) (natural (undo h)) k (rational (g x))
end
end Generators
#print axioms Generators.map
#print axioms Generators.unique
#print axioms Generators.locks
#print axioms Generators.pole
#print axioms Generators.zero
#print axioms Generators.unit
#print axioms Generators.negate
#print axioms Generators.reciprocate
#print axioms Generators.scaleNat
#print axioms Generators.scaleInt
#print axioms Generators.rational
#print axioms Generators.triple

namespace Worlds
open RefFrame Obelisk.One
noncomputable section
variable {P Y : Type} {H : Op P}
def avoid (A B : Set P) (e : Aut H) := ∀ x ∈ A, e.val x ∉ B
def separate (A B : Set P) (e f : Aut H) := ∀ a ∈ A, ∀ b ∈ B, e.val a ≠ f.val b
theorem move (h : Axiom H) (j : ℕ → P) (inj : Function.Injective j)
    {A B : Set P} (a : A.Finite) (b : B.Finite) : ∃ e : Aut H, avoid A B e := by
  have l := (axiom_iff H).mp h
  obtain ⟨o,ho⟩ := Capacity.fresh j inj a
  let bad (x : P) := {t | t ≠ o ∧ s H o t x ∈ B}
  have d (x : P) (k : x ∈ A) : (bad x).Finite := by
    have xo : x ≠ o := fun t => ho (t ▸ k)
    have i : Set.InjOn (fun t => s H o t x) (bad x) := by
      intro r v t w m
      change s H o r x = s H o t x at m
      have g : s H o r (s H o t x) = x := by rw [← m,l.twice]
      exact ((l.contact (Ne.symm v.1) (Ne.symm w.1) (.inl rfl) (.inl rfl) x).mp g).resolve_right xo
    exact Set.Finite.of_finite_image (b.subset (by rintro _ ⟨t,k,rfl⟩;exact k.2)) i
  obtain ⟨t,u⟩ := Capacity.fresh j inj ((a.biUnion d).insert o)
  refine ⟨exchange h o t,fun x k f => ?_⟩
  exact u (Or.inr (Set.mem_biUnion k (show t ∈ bad x from ⟨fun y => u (Or.inl y),f⟩)))

theorem bridge (h : Axiom H) (j : ℕ → P) (inj : Function.Injective j)
    {A B : Set P} (a : A.Finite) (b : B.Finite) (e f : Aut H) :
    ∃ g : Aut H, separate A B e g ∧ separate A B f g := by
  obtain ⟨g,w⟩ := move h j inj b ((a.image e.val).union (a.image f.val))
  exact ⟨g,fun x k y l t => w y l (Or.inl ⟨x,k,t⟩),
    fun x k y l t => w y l (Or.inr ⟨x,k,t⟩)⟩

theorem agreement (h : Axiom H) (j : ℕ → P) (inj : Function.Injective j)
    {A B : Set P} (a : A.Finite) (b : B.Finite) (r t : Aut H → Y)
    (same : ∀ e f, separate A B e f → r e = t f) :
    ∃ c, (∀ e, r e = c) ∧ ∀ f, t f = c := by
  have d (e f : Aut H) : r e = r f := by
    obtain ⟨g,u,v⟩ := bridge h j inj a b e f
    exact (same e g u).trans (same f g v).symm
  refine ⟨r (identity H),fun e => d e _,fun f => ?_⟩
  obtain ⟨g,u,_⟩ := bridge h j inj b a f f
  exact (same g f (fun x k y l => (u y l x k).symm)).symm.trans (d _ _)

theorem noPoint (h : Axiom H) (j : ℕ → P) (inj : Function.Injective j)
    {A B : Set P} (a : A.Finite) (b : B.Finite) (r t : Aut H → P)
    (equiv : ∀ e g, r (join e g) = g.val (r e)) :
    ∃ e f, separate A B e f ∧ r e ≠ t f := by
  by_contra! k
  obtain ⟨c,u,_⟩ := agreement h j inj a b r t k
  have m := of_triple (inj.ne (show 0≠1 by decide))
    (inj.ne (show 0≠2 by decide)) (inj.ne (show 1≠2 by decide))
  obtain ⟨y,p⟩ := Capacity.fresh j inj (Set.finite_singleton c)
  obtain ⟨l,w,d⟩ := Native.transit h m c y
  have z := equiv (identity H) (exchange h l w)
  rw [u,u] at z
  exact p (Eq.symm (z.trans d))
end
end Worlds
#print axioms Worlds.move
#print axioms Worlds.bridge
#print axioms Worlds.agreement
#print axioms Worlds.noPoint

namespace Gauge
open RefFrame Obelisk.One Capacity
noncomputable section
variable {P Y Z : Type} {H : Op P}

def rel (e f : Aut H) := join f (inverse e)
theorem coord (e f : Aut H) (x : P) : e.val ((rel e f).val x) = f.val x :=
  e.val.apply_symm_apply _
theorem intrinsic (e f g : Aut H) : rel (join e g) (join f g) = rel e f := by
  apply RefFrame.ext;intro x
  change e.val.symm (g.val.symm (g.val (f.val x))) = e.val.symm (f.val x)
  simp
theorem complete (e f u v : Aut H) :
    rel e f = rel u v ↔ ∃ g, join e g = u ∧ join f g = v := by
  constructor
  · intro k
    refine ⟨join (inverse e) u,?_,?_⟩
    · apply RefFrame.ext;intro x
      change u.val (e.val.symm (e.val x)) = u.val x
      simp
    · apply RefFrame.ext;intro x
      change u.val ((rel e f).val x) = v.val x
      rw [k,coord]
  · rintro ⟨g,rfl,rfl⟩
    exact (intrinsic e f g).symm

def shift (e : Aut H) (p : Edge P) : Edge P := ⟨e.val p.a,e.val p.b,e.val.injective.ne p.ne⟩
def allowed (H : Op P) (A : Set P) (r : Edge P → Y) :=
  ∀ e : Aut H, (∀ x ∈ A, e.val x=x) → ∀ p, r (shift e p) = r p
def profile (H : Op P) (A : Set P) (p : Edge P) (r : {f : Edge P → Prop // allowed H A f}) := r.val p
theorem legal (H : Op P) (A : Set P) : allowed H A (profile H A) := by
  intro e k p;funext r;exact r.property e k p
theorem frozen (h : Axiom H) (m : Room P) (A : Set P) (r : Edge P → Y) (t : Edge P → Z)
    (u : allowed H A r) (k : Return.solve (message r t) (bit H)) : rigid H A := by
  have L := ((Capacity.exact h m r t).mp k).1
  intro e g x
  by_contra bad
  obtain ⟨y,b,d⟩ := m (e.val x) x bad
  let p : Edge P := ⟨x,y,d⟩
  have z : e.val x ∈ ends (shift e p) := Or.inl rfl
  rw [L _ _ (u e g p)] at z
  exact z.elim bad b
theorem remembers {A : Set P} (j : rigid H A) : keeps (profile H A) := by
  intro p q e
  have k : allowed H A (fun t => t = p) := by
    intro f a z
    have v : shift f z = z := by
      rcases z with ⟨x,y,l⟩;simp [shift,j f a]
    rw [v]
  have v : p=p ↔ q=p := (congrFun e ⟨_,k⟩).to_iff
  exact congrArg ends (v.mp rfl).symm

theorem criterion (h : Axiom H) (m : Room P) (A : Set P) :
    Return.solve (message (profile H A) (profile H A)) (bit H) ↔ rigid H A :=
  ⟨frozen h m A _ _ (legal H A),fun v => (Capacity.exact h m _ _).mpr ⟨remembers v,remembers v⟩⟩
theorem equivalence (h : Axiom H) (m : Room P) (A : Set P) :
    Return.solve (message (profile H A) (profile H A)) (bit H) ↔
    Return.solve (observe (H:=H) A) id :=
  (criterion h m A).trans (base A).symm
theorem strong (h : Axiom H) (m : Room P) {a b : P} (ab : a ≠ b)
    (r : Edge P → Y) (t : Edge P → Z) (u : allowed H {a,b} r) :
    ¬Return.solve (message r t) (bit H) :=
  fun k => pairFails h m ab (frozen h m _ r t u k)
end
end Gauge
#print axioms Gauge.coord
#print axioms Gauge.intrinsic
#print axioms Gauge.complete
#print axioms Gauge.legal
#print axioms Gauge.frozen
#print axioms Gauge.remembers
#print axioms Gauge.criterion
#print axioms Gauge.equivalence
#print axioms Gauge.strong

namespace Triple
open RefFrame Obelisk.One RationalPorts Generators Worlds
noncomputable section
def L : Set Pt := {none,some 0,some 1,some (-1)}
def R : Set Pt := {some 2,some 3,some 4,some 5}
theorem leftFinite : L.Finite := by
  unfold L;exact (((Set.finite_singleton _).insert _).insert _).insert _
theorem rightFinite : R.Finite := by
  unfold R;exact (((Set.finite_singleton _).insert _).insert _).insert _
theorem apart : separate L R (identity op) (identity op) := by
  intro a u b v
  change a ≠ b
  simp only [L,R,Set.mem_insert_iff,Set.mem_singleton_iff] at u v
  rcases u with rfl|rfl|rfl|rfl <;> rcases v with rfl|rfl|rfl|rfl <;> norm_num
theorem yes : s op none (some 0) (some 1) = some (-1) := by rw [affine];norm_num
theorem no : s op (some 2) (some 3) (some 4) ≠ some 5 := by
  rw [Ne,harmonic (by norm_num)];norm_num [form,det]
theorem noMap : ¬∃ g : Aut op, g.val none = some 2 ∧ g.val (some 0)=some 3 ∧
    g.val (some 1)=some 4 ∧ g.val (some (-1))=some 5 := by
  rintro ⟨g,a,b,c,d⟩
  rw [← yes,g.property,a,b,c] at d
  exact no d

theorem full : total op L ∧ total op R := by
  have widen {A B : Set Pt} (t : total op A) (i : A ⊆ B) : total op B :=
    fun x => Generators.map (f:=id) (H:=op) (fun _ _ _ => rfl) (fun _ h => i h) (t x)
  refine ⟨widen rational ?_,widen (triple (a:=some 2) (b:=some 3) (c:=some 4)
    (by norm_num) (by norm_num) (by norm_num)) ?_⟩
  · intro x; simp only [std,L,Set.mem_insert_iff,Set.mem_singleton_iff];tauto
  · intro x; simp only [R,Set.mem_insert_iff,Set.mem_singleton_iff];tauto

theorem counterexample : Axiom op ∧ separate L R (identity op) (identity op) ∧
    s op none (some 0) (some 1) = some (-1) ∧
    s op (some 2) (some 3) (some 4) ≠ some 5 ∧ total op L ∧ total op R :=
  ⟨sentence,apart,yes,no,full⟩
theorem anchored {a b c : Pt} (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    Return.solve (Capacity.message (Gauge.profile op {a,b,c}) (Gauge.profile op {a,b,c})) (Capacity.bit op) :=
  (Gauge.criterion sentence Concrete.roomPt _).mpr (locks (triple ab ac bc))
end
end Triple
#print axioms Triple.leftFinite
#print axioms Triple.rightFinite
#print axioms Triple.apart
#print axioms Triple.yes
#print axioms Triple.no
#print axioms Triple.noMap
#print axioms Triple.full
#print axioms Triple.counterexample
#print axioms Triple.anchored

namespace Alignment
open RefFrame Obelisk.One RationalPorts Worlds TripleLoss
noncomputable section
variable {A B : Set Pt}
abbrev State (A B : Set Pt) := {e : Aut op // avoid A B e}
def image (x : Pt) (u : State A B) := u.val.val x
def next (a : Pt) (q : Pt → Pt) (u : State A B) :=
  (image a u,image (q (image a u)) u)
def answers (u : State A B) (x y : Pt) := image x u = y
theorem identifies : Function.Injective (answers (A:=A) (B:=B)) := by
  intro u v e;apply Subtype.ext;apply RefFrame.ext;intro x
  have t : answers u x (image x u) := rfl
  rw [e] at t
  exact Eq.symm t
theorem determine {a b c : Pt} (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    {u v : State A B} (i : image a u = image a v) (j : image b u = image b v)
    (k : image c u = image c v) : u=v := by
  apply Subtype.ext;apply RefFrame.ext;intro x
  apply Generators.unique u.val.property v.val.property _ (Generators.triple ab ac bc x)
  intro y p
  simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at p
  rcases p with rfl|rfl|rfl
  · exact i
  · exact j
  · exact k
theorem three {a b c : Pt} (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    Return.solve (fun u : State A B => (image a u,image b u,image c u)) answers := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro u v e
  obtain ⟨i,g⟩ := Prod.mk.inj e
  exact congrArg answers (determine ab ac bc i (Prod.mk.inj g).1 (Prod.mk.inj g).2)

theorem nzQ (n : ℕ) : (n:ℚ)+1 ≠ 0 := by
  have k : (0:ℚ) ≤ n := by exact_mod_cast Nat.zero_le n
  linarith
def twist (g : Pt ≃ Pt) (k : good g) (n : ℕ) : Aut op :=
  ⟨(g.trans (dilate _ (nzQ n))).trans g.symm,
    natural (compose (compose k (dilation _ (nzQ n))) (undo k))⟩
theorem through {g : Pt ≃ Pt} (k : good g) {a b : Pt}
    (x : g a=none) (y : g b=some 0) (n : ℕ) :
    (twist g k n).val a = a ∧ (twist g k n).val b = b := by
  constructor <;> apply g.injective <;> simp [twist,dilate,x,y]
theorem varies {g : Pt ≃ Pt} (k : good g) {a b : Pt}
    (x : g a=none) (y : g b=some 0) {z : Pt} (u : z ≠ a) (v : z ≠ b) :
    Function.Injective (fun n => (twist g k n).val z) := by
  cases r : g z with
  | none => exact (u (g.injective (r.trans x.symm))).elim
  | some d =>
    have p : d ≠ 0 := by intro e;subst d;exact v (g.injective (r.trans y.symm))
    intro i j h
    simp [twist,dilate,r] at h
    have l : d*((j:ℚ)+1) = d*((i:ℚ)+1) :=
      (div_eq_div_iff (nzQ i) (nzQ j)).mp h
    have z' : (j:ℚ)+1=(i:ℚ)+1 := mul_left_cancel₀ p l
    exact_mod_cast (add_right_cancel z').symm

theorem abundant (l : A.Finite) (r : B.Finite) (u : State A B)
    {a b : Pt} (ab : a ≠ b) :
    ∃ f : ℕ → State A B, Function.Injective f ∧
      ∀ i, image a (f i) = image a u ∧ image b (f i) = image b u := by
  obtain ⟨g,k,x,y⟩ := normal ab
  let rot := fun n => join (twist g k n) u.val
  have fix (n) : (rot n).val a = image a u ∧ (rot n).val b = image b u :=
    ⟨congrArg u.val.val (through k x y n).1,congrArg u.val.val (through k x y n).2⟩
  have distinct {z : Pt} (p : z ≠ a) (q : z ≠ b) :
      Function.Injective (fun n => (rot n).val z) :=
    u.val.val.injective.comp (varies k x y p q)
  let bad := fun z => {n | (rot n).val z ∈ B}
  have finiteBad (z) (e : z ∈ A) : (bad z).Finite := by
    by_cases p : z = a
    · subst z
      exact Set.finite_empty.subset (fun n t => u.property _ e (Eq.mp (congrArg (fun z => z ∈ B) (fix n).1) t))
    by_cases q : z = b
    · subst z
      exact Set.finite_empty.subset (fun n t => u.property _ e (Eq.mp (congrArg (fun z => z ∈ B) (fix n).2) t))
    exact r.preimage (distinct p q).injOn
  let E := (Set.univ : Set ℕ) \ (⋃ z ∈ A, bad z)
  have i : E.Infinite := Set.infinite_univ.sdiff (l.biUnion finiteBad)
  have := i.to_subtype
  let t := Infinite.natEmbedding E
  have valid (n : ℕ) : avoid A B (rot (t n).val) := by
    intro z h j
    exact (t n).property.2 (Set.mem_biUnion h (show (t n).val ∈ bad z from j))
  refine ⟨fun n => ⟨rot (t n).val,valid n⟩,?_,fun n => fix _⟩
  obtain ⟨c,p,q⟩ := Concrete.roomPt a b ab
  intro n m e
  exact t.injective (Subtype.ext (distinct p.symm q.symm (congrArg (image c) e)))

theorem adaptive (l : A.Finite) (r : B.Finite) (u : State A B) (a : Pt) (q : Pt → Pt) :
    ∃ f : ℕ → State A B, Function.Injective f ∧ ∀ i, next a q (f i) = next a q u := by
  by_cases d : a = q (image a u)
  · obtain ⟨b,e⟩ : ∃ b : Pt, a ≠ b := by
      by_cases w : a = none
      · exact ⟨some 0,by simp [w]⟩
      · exact ⟨none,w⟩
    obtain ⟨f,g,h⟩ := abundant l r u e
    exact ⟨f,g,fun i => by unfold next;rw [(h i).1,← d,(h i).1]⟩
  obtain ⟨f,g,h⟩ := abundant l r u d
  exact ⟨f,g,fun i => by unfold next;rw [(h i).1,(h i).2]⟩
theorem noFinite {Y : Type} [Finite Y] (l : A.Finite) (r : B.Finite)
    (u : State A B) (a : Pt) (q : Pt → Pt) (tag : State A B → Y) :
    ¬Return.solve (fun v => (next a q v,tag v)) answers := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  obtain ⟨f,g,h⟩ := adaptive l r u a q
  intro k
  have j : Function.Injective (tag ∘ f) := fun i j e =>
    g (identifies (k (f i) (f j) (Prod.ext ((h i).trans (h j).symm) e)))
  have : Finite ℕ := Finite.of_injective _ j
  exact not_finite ℕ
end
end Alignment
#print axioms Alignment.identifies
#print axioms Alignment.determine
#print axioms Alignment.three
#print axioms Alignment.nzQ
#print axioms Alignment.through
#print axioms Alignment.varies
#print axioms Alignment.abundant
#print axioms Alignment.adaptive
#print axioms Alignment.noFinite

namespace Binary
open Alignment RationalPorts
noncomputable section
variable {A B : Set Pt} {n k : ℕ}

structure Family (A B : Set Pt) (n : ℕ) where
  f : Fin n → State A B
  inj : Function.Injective f
  a : Pt
  b : Pt
  diff : a ≠ b
  fst : ∀ i j, image a (f i) = image a (f j)
  snd : ∀ i j, image b (f i) = image b (f j)

theorem existsFamily (l : A.Finite) (r : B.Finite) (s : State A B)
    {a b : Pt} (ab : a ≠ b) (n : ℕ) : Nonempty (Family A B n) := by
  obtain ⟨f,u,v⟩ := abundant l r s ab
  exact ⟨⟨fun i => f i.val,u.comp Fin.val_injective,a,b,ab,
    fun i j => (v i.val).1.trans (v j.val).1.symm,
    fun i j => (v i.val).2.trans (v j.val).2.symm⟩⟩

inductive Plan : ℕ → Type where
  | stop : Plan 0
  | ask {k : ℕ} (x y : Pt) (yes no : Plan k) : Plan (k+1)
def run (v : State A B) : {k : ℕ} → Plan k → List Bool
  | _, .stop => []
  | _, .ask x y yes no => if image x v = y then true :: run v yes else false :: run v no

variable (F : Family A B n)
theorem point {x : Pt} (a : F.a ≠ x) (b : F.b ≠ x) :
    Function.Injective (fun i => image x (F.f i)) :=
  fun i j e => F.inj (determine F.diff a b (F.fst i j) (F.snd i j) e)
theorem needle (x y : Pt) :
    (∀ i, image x (F.f i) = y) ∨
    (∀ i j, image x (F.f i) = y → image x (F.f j) = y → i=j) := by
  by_cases h : ∀ i, image x (F.f i) = y
  · exact Or.inl h
  right;intro i j u v
  by_cases a : F.a = x
  · subst x;exact (h fun k => (F.fst k i).trans u).elim
  by_cases b : F.b = x
  · subst x;exact (h fun k => (F.snd k i).trans u).elim
  exact point F a b (u.trans v.symm)

theorem residual (q : Plan k) :
    ∃ S : Finset (Fin n), S.card ≤ k ∧ ∃ w, ∀ i ∉ S, run (F.f i) q = w := by
  induction q with
  | stop => exact ⟨∅,by simp,[],fun _ _ => rfl⟩
  | @ask k x y yes no ih jh =>
    rcases needle F x y with all|few
    · obtain ⟨S,t,w,p⟩ := ih
      exact ⟨S,by omega,true::w,fun i u => by simp [run,all,p i u]⟩
    obtain ⟨S,t,w,p⟩ := jh
    by_cases k' : ∃ i, image x (F.f i) = y
    · obtain ⟨j,l⟩ := k'
      refine ⟨insert j S,(Finset.card_insert_le _ _).trans (by omega),false::w,?_⟩
      intro i g
      have u : image x (F.f i) ≠ y := fun e => g (by rw [few i j e l];simp)
      have z : i ∉ S := fun r => g (Finset.mem_insert_of_mem r)
      simp [run,u,p _ z]
    · push Not at k'
      exact ⟨S,by omega,false::w, fun i u => by simp [run,k',p i u]⟩

def goal (i : Fin n) := answers (F.f i)
def read {Y : Type} (q : Plan k) (tag : Fin n → Y) (i : Fin n) := (run (F.f i) q,tag i)
theorem lower {Y : Type} [Fintype Y] (q : Plan k) (tag : Fin n → Y)
    (u : Return.solve (read F q tag) (goal F)) : n ≤ k + Fintype.card Y := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at u
  obtain ⟨S,t,w,p⟩ := residual F q
  have eq : (Finset.univ \ S).card + S.card = n := by
    simpa using Finset.card_sdiff_add_card_eq_card (Finset.subset_univ S)
  have d : (Finset.univ \ S).card ≤ (Finset.univ : Finset Y).card := by
    apply Finset.card_le_card_of_injOn tag (fun _ _ => Finset.mem_univ _)
    intro a ha b hb e
    exact F.inj (identifies (u a b (Prod.ext ((p a (Finset.mem_sdiff.mp ha).2).trans
      (p b (Finset.mem_sdiff.mp hb).2).symm) e)))
  rw [Finset.card_univ] at d
  omega

def scan (x : Pt) : (j : ℕ) → j ≤ n → Plan j
  | 0, _ => .stop
  | j+1, t => .ask x (image x (F.f ⟨j,t⟩)) (scan x j (by omega)) (scan x j (by omega))
theorem resolves {x : Pt} (a : F.a ≠ x) (b : F.b ≠ x) (t : k ≤ n) (i j : Fin n)
    (e : run (F.f i) (scan F x k t) = run (F.f j) (scan F x k t)) :
    i=j ∨ k ≤ i.val ∧ k ≤ j.val := by
  induction k with
  | zero => exact Or.inr ⟨Nat.zero_le _,Nat.zero_le _⟩
  | succ k ih =>
    have m := point F a b
    simp only [scan,run,show ∀ r l, image x (F.f r) = image x (F.f l) ↔ r=l from
        fun _ _ => m.eq_iff] at e
    split at e <;> split at e
    · left;exact Eq.trans (by assumption) (Eq.symm (by assumption))
    · simp at e
    · simp at e
    · rename_i hi hj
      have di : i.val ≠ k := fun q => hi (Fin.ext q)
      have dj : j.val ≠ k := fun q => hj (Fin.ext q)
      rcases ih (by omega) (List.cons.inj e).2 with h|⟨u,v⟩
      · exact Or.inl h
      · right;constructor <;> omega

theorem exactPrice (pos : 0 < n) (t : k ≤ n) (m : ℕ) :
    (∃ (q : Plan k) (tag : Fin n → Fin m), Return.solve (read F q tag) (goal F)) ↔
      0 < m ∧ n ≤ k+m := by
  constructor
  · rintro ⟨q,tag,e⟩
    have z := (tag ⟨0,pos⟩).isLt
    have j := lower F q tag e
    rw [Fintype.card_fin] at j;omega
  · rintro ⟨p,u⟩
    obtain ⟨x,a,b⟩ := Concrete.roomPt _ _ F.diff
    let tag : Fin n → Fin m := fun i => ⟨i.val-k,by omega⟩
    refine ⟨scan F x k t,tag,?_⟩
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
    intro i j e
    have v : tag i = tag j := (Prod.mk.inj e).2
    have w : i.val-k = j.val-k := congrArg Fin.val v
    apply congrArg (goal F)
    rcases resolves F a b t i j (Prod.mk.inj e).1 with h|⟨l,r⟩
    · exact h
    · omega
end
end Binary
#print axioms Binary.existsFamily
#print axioms Binary.point
#print axioms Binary.needle
#print axioms Binary.residual
#print axioms Binary.lower
#print axioms Binary.resolves
#print axioms Binary.exactPrice

namespace Common
open RefFrame Obelisk.One RationalPorts Generators Worlds Alignment
noncomputable section
def state : State Triple.R Triple.L :=
  ⟨identity op,fun _ v h => Triple.apart _ h _ v rfl⟩
theorem instances :
    (∀ n, Nonempty (Binary.Family Triple.R Triple.L n)) ∧
    (∀ (Y : Type) [Finite Y] (a : Pt) (q : Pt → Pt) (tag : State Triple.R Triple.L → Y),
      ¬Return.solve (fun v => (Alignment.next a q v,tag v)) answers) ∧
    Return.solve (fun v : State Triple.R Triple.L =>
      (image none v, image (some 0) v, image (some 1) v)) answers :=
  ⟨Binary.existsFamily Triple.rightFinite Triple.leftFinite state TripleLoss.pre.1,
    fun _ _ => Alignment.noFinite Triple.rightFinite Triple.leftFinite state,
    three TripleLoss.pre.1 TripleLoss.pre.2.1 TripleLoss.pre.2.2⟩

def val4 (i : Fin 4) : Pt := some (2+(i.val:ℚ))
theorem enumerated {x : Pt} (h : x ∈ Triple.R) : ∃ i : Fin 4, val4 i=x := by
  simp only [Triple.R,Set.mem_insert_iff,Set.mem_singleton_iff] at h
  rcases h with rfl|rfl|rfl|rfl
  · exact ⟨0,by norm_num [val4]⟩
  · exact ⟨1,by norm_num [val4]⟩
  · exact ⟨2,by norm_num [val4]⟩
  · exact ⟨3,by norm_num [val4]⟩
theorem excluded (i j k t : Fin 4) (ij : i ≠ j) (ik : i ≠ k) (jk : j ≠ k) :
    form (val4 i) (val4 j) (val4 k) (val4 t) ≠ 0 := by
  have e : ∀ a b c d : Fin 4, a ≠ b → a ≠ c → b ≠ c →
      ((a.val:ℤ)-c.val)*(b.val-d.val : ℤ) + ((a.val:ℤ)-d.val)*(b.val-c.val : ℤ) ≠ 0 := by
    decide +kernel
  have k' : ((i.val:ℚ)-k.val)*(j.val-t.val : ℚ) + ((i.val:ℚ)-t.val)*(j.val-k.val : ℚ) ≠ 0 := by
    exact_mod_cast e i j k t ij ik jk
  simp only [form,val4,det,add_sub_add_left_eq_sub]
  exact k'
theorem intrinsic : ¬∃ e : Aut op, ∀ x ∈ Triple.L, e.val x ∈ Triple.R := by
  rintro ⟨e,u⟩
  obtain ⟨i,a⟩ := enumerated (u none (by simp [Triple.L]))
  obtain ⟨j,b⟩ := enumerated (u (some 0) (by simp [Triple.L]))
  obtain ⟨k,c⟩ := enumerated (u (some 1) (by simp [Triple.L]))
  obtain ⟨t,d⟩ := enumerated (u (some (-1)) (by simp [Triple.L]))
  have neq {i j : Fin 4} {x y : Pt} (f : val4 i = e.val x) (g : val4 j = e.val y)
      (p : x ≠ y) : i ≠ j := fun z => p (e.val.injective (f.symm.trans ((congrArg val4 z).trans g)))
  have a' := excluded i j k t (neq a b TripleLoss.pre.1)
    (neq a c TripleLoss.pre.2.1) (neq b c TripleLoss.pre.2.2)
  rw [a,b,c,d] at a'
  apply a'
  rw [← harmonic (e.val.injective.ne TripleLoss.pre.1),← e.property,Triple.yes]

theorem commonConstant {Y : Type} (r t : Aut op → Y)
    (same : ∀ e f, separate Triple.L Triple.R e f → r e=t f) :
    ∃ c, (∀ e, r e = c) ∧ ∀ f, t f=c :=
  agreement sentence _ (Coordinates.infinite sentence TripleLoss.pre.1
    TripleLoss.pre.2.1 TripleLoss.pre.2.2).1 Triple.leftFinite Triple.rightFinite r t same

theorem inaccessible (r t : Aut op → Pt) (u : ∀ e g, r (join e g) = g.val (r e)) :
    ∃ e f, separate Triple.L Triple.R e f ∧ r e ≠ t f :=
  noPoint sentence _ (Coordinates.infinite sentence TripleLoss.pre.1
    TripleLoss.pre.2.1 TripleLoss.pre.2.2).1 Triple.leftFinite Triple.rightFinite r t u
end
end Common
#print axioms Common.instances
#print axioms Common.enumerated
#print axioms Common.excluded
#print axioms Common.intrinsic
#print axioms Common.commonConstant
#print axioms Common.inaccessible

namespace Price
open RefFrame Obelisk.One RationalPorts Generators
noncomputable section

def cook (x y z : Pt) : Pt × Pt × Pt :=
  let p := s op x z y
  (p,s op p x z,s op p x y)

theorem recipe (e : Aut op) : cook (e.val (some 2)) (e.val (some 3)) (e.val (some 4)) =
    (e.val none,e.val (some 0),e.val (some 1)) := by
  have pole : s op (some 2) (some 4) (some 3) = none := by
    rw [harmonic (by norm_num)];norm_num [form,det]
  have k (a b t : Pt) : s op (e.val a) (e.val b) (e.val t) = e.val (s op a b t) := (e.property a b t).symm
  simp only [cook,k,pole,affine]
  norm_num

abbrev Lab := Aut op × Bool × Bool
abbrev Reading := (Pt × Pt × Pt) × Pt × Pt
def privateL (i : Bool) : Pt := if i then some (-2) else some (-3)
def privateR (i : Bool) : Pt := if i then some 6 else some 7
def left (x : Lab) : Reading :=
  ((x.1.val none,x.1.val (some 0),x.1.val (some 1)),x.1.val (some (-1)),x.1.val (privateL x.2.1))
def right (x : Lab) : Reading :=
  ((x.1.val (some 2),x.1.val (some 3),x.1.val (some 4)),x.1.val (some 5),x.1.val (privateR x.2.2))
def ports (r : Reading) : Set Pt := {r.1.1,r.1.2.1,r.1.2.2,r.2.1,r.2.2}
theorem apart (x : Lab) : Disjoint (ports (left x)) (ports (right x)) := by
  rw [Set.disjoint_left]
  rintro y a b
  rcases x with ⟨g,u,v⟩
  simp only [ports,left,right,Set.mem_insert_iff,Set.mem_singleton_iff] at a b
  rcases a with rfl|rfl|rfl|rfl|rfl <;> simp only [g.val.injective.eq_iff] at b
  all_goals cases u <;> cases v <;> norm_num [privateL,privateR] at b

theorem frameEq {x y : Lab} (e : (left x).1=(left y).1) : x.1=y.1 := by
  obtain ⟨a,b⟩ := Prod.mk.inj e
  obtain ⟨c,d⟩ := Prod.mk.inj b
  apply RefFrame.ext;intro z
  apply Generators.unique x.1.property y.1.property _ (rational z)
  intro i k;simp only [std,Set.mem_insert_iff,Set.mem_singleton_iff] at k
  rcases k with rfl|rfl|rfl
  · exact a
  · exact c
  · exact d
theorem equalLeft (x y : Lab) : left x = left y ↔ x.1=y.1 ∧ x.2.1=y.2.1 := by
  constructor
  · intro u
    have e := frameEq (x:=x) (y:=y) (congrArg Prod.fst u)
    have b : x.1.val (privateL x.2.1)=y.1.val (privateL y.2.1) := congrArg (fun z : Reading => z.2.2) u
    rw [e] at b;apply y.1.val.injective at b
    refine ⟨e,?_⟩
    revert b;cases x.2.1 <;> cases y.2.1 <;> norm_num [privateL]
  · rintro ⟨a,b⟩;unfold left;rw [a,b]
theorem equalRight (x y : Lab) : right x = right y ↔ x.1=y.1 ∧ x.2.2=y.2.2 := by
  constructor
  · intro u
    have v := congrArg (fun z : Reading => cook z.1.1 z.1.2.1 z.1.2.2) u
    simp only [right,recipe] at v
    have e := frameEq (x:=x) (y:=y) v
    have b : x.1.val (privateR x.2.2)=y.1.val (privateR y.2.2) := congrArg (fun z : Reading => z.2.2) u
    rw [e] at b;apply y.1.val.injective at b
    refine ⟨e,?_⟩
    revert b;cases x.2.2 <;> cases y.2.2 <;> norm_num [privateR]
  · rintro ⟨a,b⟩;unfold right;rw [a,b]
theorem intersection {Y : Type} (goal : Lab → Y) :
    Return.solve left goal ∧ Return.solve right goal ↔ Return.solve Prod.fst goal := by
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,equalLeft,equalRight]
  constructor
  · rintro ⟨p,q⟩ x y e
    exact (p x (x.1,x.2.1,y.2.2) ⟨rfl,rfl⟩).trans (q _ y ⟨e,rfl⟩)
  · intro h;exact ⟨fun x y k => h x y k.1,fun x y k => h x y k.1⟩

theorem privateFacts : ¬Return.solve left right ∧ ¬Return.solve right left := by
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,equalLeft,equalRight]
  constructor
  · intro k
    have p : false = true := (k (identity op,false,false) (identity op,false,true) ⟨rfl,rfl⟩).2
    contradiction
  · intro k
    have p : false = true := (k (identity op,false,false) (identity op,true,false) ⟨rfl,rfl⟩).2
    contradiction
theorem joint : Return.solve (fun x => (left x,right x)) id := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  have u := (equalLeft x y).mp (Prod.mk.inj e).1
  have v := (equalRight x y).mp (Prod.mk.inj e).2
  exact Prod.ext u.1 (Prod.ext u.2 v.2)
theorem coexist : (∀ x, Disjoint (ports (left x)) (ports (right x))) ∧
    (¬Return.solve left right ∧ ¬Return.solve right left) ∧
    (Return.solve left Prod.fst ∧ Return.solve right Prod.fst) ∧
    Return.solve (fun x => (left x,right x)) id := by
  refine ⟨apart,privateFacts,(intersection _).mpr ?_,joint⟩
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  exact fun _ _ e => e
end
end Price
#print axioms Price.recipe
#print axioms Price.apart
#print axioms Price.frameEq
#print axioms Price.equalLeft
#print axioms Price.equalRight
#print axioms Price.intersection
#print axioms Price.privateFacts
#print axioms Price.joint
#print axioms Price.coexist

namespace Unlabelled
open RationalPorts RefFrame Obelisk.One
def turn (a b x : Pt) : Pt :=
  if a=b then x else
  match a,b,x with
  | none,some y,some z => some (2*y-z)
  | some y,none,some z => some (2*y-z)
  | some p,some q,none => some ((p+q)/2)
  | some p,some q,some z =>
    if 2*z-p-q=0 then none else some (((p+q)*z-2*p*q)/(2*z-p-q))
  | _,_,_ => none
theorem arithmetic (a b x : Pt) : s op a b x = turn a b x := by
  by_cases w : a=b
  · subst b;simp [turn]
  unfold turn;rw [ite_eq_right w]
  rcases a with _|p <;> rcases b with _|q <;> rcases x with _|z
  · contradiction
  · contradiction
  · exact RationalPorts.pole _
  · exact affine _ _
  · rw [symmetry];exact RationalPorts.pole _
  · rw [symmetry];exact affine _ _
  · rw [harmonic w];simp only [form,det];ring
  · rw [harmonic w]
    by_cases j : 2*z-p-q=0
    · simp only [ite_eq_left j,form,det];linarith
    · simp only [ite_eq_right j,form,det];linear_combination div_mul_cancel₀ ((p+q)*z-2*p*q) j

def shape (U : Set Pt) (a b c : Pt) : Prop :=
  a ∈ U ∧ b ∈ U ∧ c ∈ U ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c ∧
    s op a b c ∈ U ∧ s op a c (s op b c a) ∈ U

def LA : List Pt := [none,some 0,some 1,some (-1),some (3/2),some 11,some 12]
def RA : List Pt := [some 2,some 3,some 4,some (8/3),some 6,some 13,some 17,some 19]
def certificate (l : List Pt) (p q r : Pt) : Bool := l.all fun a =>
  l.all fun b => l.all fun c =>
    if a=b ∨ a=c ∨ b=c then true else
    if turn a b c ∈ l then
      if turn a c (turn b c a) ∈ l then decide (a=p ∧ b=q ∧ c=r) else true
    else true
set_option maxHeartbeats 3200000 in
theorem first : certificate LA none (some 0) (some 1) = true := by decide +kernel
set_option maxHeartbeats 3200000 in
theorem second : certificate RA (some 2) (some 3) (some 4) = true := by decide +kernel

theorem recognizes {l : List Pt} {p q r a b c : Pt} (h : certificate l p q r = true)
    {U : Set Pt} (k : ∀ x ∈ U, x ∈ l) (e : shape U a b c) : a=p ∧ b=q ∧ c=r := by
  obtain ⟨u,v,w,d,f,g,m,n⟩ := e
  have t := List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp h a (k _ u)) b (k _ v)) c (k _ w)
  simp only [arithmetic] at m n
  simpa [d,f,g,k _ m,k _ n] using t

theorem transport (g : Aut op) {U V : Set Pt} (h : ∀ x ∈ U, g.val x ∈ V) {a b c}
    (t : shape U a b c) : shape V (g.val a) (g.val b) (g.val c) := by
  obtain ⟨u,v,w,d,f,k,m,n⟩ := t
  refine ⟨h a u,h b v,h c w,g.val.injective.ne d,g.val.injective.ne f,g.val.injective.ne k,?_,?_⟩
  · rw [← g.property];exact h _ m
  · rw [← g.property b c a,← g.property];exact h _ n
end Unlabelled
#print axioms Unlabelled.arithmetic
#print axioms Unlabelled.first
#print axioms Unlabelled.second
#print axioms Unlabelled.recognizes
#print axioms Unlabelled.transport

namespace Raw
open Unlabelled Price RefFrame RationalPorts
noncomputable section

def A (i : Bool) : Finset Pt := {none,some 0,some 1,some (-1),some (3/2),some (if i then 11 else 12)}
def B (i : Bool) : Finset Pt := {some 2,some 3,some 4,some (8/3),some 6,some 13,some (if i then 17 else 19)}
def L (x : Lab) := (A x.2.1).image x.1.val
def R (x : Lab) := (B x.2.2).image x.1.val
theorem sizes (x : Lab) : (L x).card = 6 ∧ (R x).card = 7 := by
  unfold L R
  rw [Finset.card_image_of_injective _ x.1.val.injective,Finset.card_image_of_injective _ x.1.val.injective]
  cases x.2.1 <;> cases x.2.2 <;> decide +kernel
theorem disjoint (x : Lab) : Disjoint (L x) (R x) := by
  apply Finset.disjoint_left.mpr
  intro z p q
  obtain ⟨t,h,rfl⟩ := Finset.mem_image.mp p
  obtain ⟨y,k,m⟩ := Finset.mem_image.mp q
  have d : ∀ i j, Disjoint (A i) (B j) := by decide +kernel
  exact Finset.disjoint_left.mp (d _ _) h (x.1.val.injective m ▸ k)
theorem markedL (i : Bool) : shape (A i) none (some 0) (some 1) := by
  unfold shape;simp only [arithmetic]
  cases i <;> decide +kernel
theorem markedR (i : Bool) : shape (B i) (some 2) (some 3) (some 4) := by
  unfold shape;simp only [arithmetic]
  cases i <;> decide +kernel

theorem seen {U : Finset Pt} (g : Aut op) {a b c : Pt}
    (h : shape U a b c) : shape (U.image g.val) (g.val a) (g.val b) (g.val c) :=
  transport g (fun _ k => Finset.mem_image_of_mem _ k) h
theorem back {U : Finset Pt} (g : Aut op) {a b c : Pt}
    (h : shape (U.image g.val) a b c) : shape U (g.val.symm a) (g.val.symm b) (g.val.symm c) := by
  apply transport (inverse g) _ h
  intro x e
  obtain ⟨y,k,rfl⟩ := Finset.mem_image.mp e
  change g.val.symm (g.val y) ∈ U
  rwa [Equiv.symm_apply_apply]

theorem selectL (x : Lab) (a b c : Pt) :
    shape (L x) a b c ↔ (a,b,c) = (left x).1 := by
  constructor
  · intro h
    have sub (z : Pt) (k : z ∈ A x.2.1) : z ∈ LA := by
      have t : ∀ i, A i ⊆ LA.toFinset := by decide +kernel
      exact List.mem_toFinset.mp (t _ k)
    obtain ⟨u,v,w⟩ := recognizes first sub (back x.1 h)
    exact Prod.ext (x.1.val.symm_apply_eq.mp u) (Prod.ext
      (x.1.val.symm_apply_eq.mp v) (x.1.val.symm_apply_eq.mp w))
  · intro e
    obtain ⟨rfl,g⟩ := Prod.mk.inj e
    obtain ⟨rfl,rfl⟩ := Prod.mk.inj g
    exact seen x.1 (markedL _)
theorem selectR (x : Lab) (a b c : Pt) :
    shape (R x) a b c ↔ (a,b,c) = (right x).1 := by
  constructor
  · intro h
    have sub (z : Pt) (k : z ∈ B x.2.2) : z ∈ RA := by
      have t : ∀ i, B i ⊆ RA.toFinset := by decide +kernel
      exact List.mem_toFinset.mp (t _ k)
    obtain ⟨u,v,w⟩ := recognizes second sub (back x.1 h)
    exact Prod.ext (x.1.val.symm_apply_eq.mp u) (Prod.ext
      (x.1.val.symm_apply_eq.mp v) (x.1.val.symm_apply_eq.mp w))
  · intro e
    obtain ⟨rfl,g⟩ := Prod.mk.inj e
    obtain ⟨rfl,rfl⟩ := Prod.mk.inj g
    exact seen x.1 (markedR _)

theorem Lfib (x y : Lab) : L x = L y ↔ left x = left y := by
  rw [equalLeft]
  constructor
  · intro h
    have e : shape (L y) (x.1.val none) (x.1.val (some 0)) (x.1.val (some 1)) := by
      rw [← h];exact seen x.1 (markedL _)
    have j := frameEq (x:=x) (y:=y) ((selectL y _ _ _).mp e)
    refine ⟨j,?_⟩
    unfold L at h;rw [j] at h
    have u : (y.1.val (some 11) ∈ (A x.2.1).image y.1.val) ↔
        (y.1.val (some 11) ∈ (A y.2.1).image y.1.val) := by rw [h]
    revert u;cases x.2.1 <;> cases y.2.1 <;> simp [A,y.1.val.injective.eq_iff] <;> norm_num
  · rintro ⟨l,r⟩;unfold L;rw [l,r]
theorem Rfib (x y : Lab) : R x = R y ↔ right x = right y := by
  rw [equalRight]
  constructor
  · intro h
    have e : shape (R y) (x.1.val (some 2)) (x.1.val (some 3)) (x.1.val (some 4)) := by
      rw [← h];exact seen x.1 (markedR _)
    have w := congrArg (fun t : Pt × Pt × Pt => cook t.1 t.2.1 t.2.2) ((selectR y _ _ _).mp e)
    simp only [right,recipe] at w
    have j := frameEq (x:=x) (y:=y) w
    refine ⟨j,?_⟩
    unfold R at h;rw [j] at h
    have u : (y.1.val (some 17) ∈ (B x.2.2).image y.1.val) ↔
        (y.1.val (some 17) ∈ (B y.2.2).image y.1.val) := by rw [h]
    revert u;cases x.2.2 <;> cases y.2.2 <;> simp [B,y.1.val.injective.eq_iff] <;> norm_num
  · rintro ⟨l,r⟩;unfold R;rw [l,r]

theorem fullCommon {Y : Type} (target : Lab → Y) :
    Return.solve L target ∧ Return.solve R target ↔ Return.solve Prod.fst target := by
  rw [← intersection]
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,Lfib,Rfib]
theorem survives :
    (∀ x, (L x).card = 6 ∧ (R x).card = 7 ∧ Disjoint (L x) (R x)) ∧
    (¬Return.solve L R ∧ ¬Return.solve R L) ∧
    (Return.solve L Prod.fst ∧ Return.solve R Prod.fst) ∧
    Return.solve (fun x => (L x,R x)) id := by
  refine ⟨fun x => ⟨(sizes x).1,(sizes x).2,disjoint x⟩,?_,?_,?_⟩
  · have k := privateFacts
    simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,Lfib,Rfib] at k ⊢
    exact k
  · exact (fullCommon _).mpr (by rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres];exact fun _ _ e => e)
  · have k := Price.joint
    simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,Prod.mk.injEq,Lfib,Rfib] at k ⊢
    exact k
end
end Raw
#print axioms Raw.sizes
#print axioms Raw.disjoint
#print axioms Raw.markedL
#print axioms Raw.markedR
#print axioms Raw.seen
#print axioms Raw.back
#print axioms Raw.selectL
#print axioms Raw.selectR
#print axioms Raw.Lfib
#print axioms Raw.Rfib
#print axioms Raw.fullCommon
#print axioms Raw.survives

namespace Synchrony
open RefFrame Worlds RationalPorts Alignment
noncomputable section

-- T consists of the admitted changes of coordinates from the right to the left.
abbrev motion := Aut op
def localRule (r : motion → Pt) := ∀ e g, r (join e g) = g.val (r e)
def shared (T : Set motion) (x : Pt) :=
  ∃ r t : motion → Pt, localRule r ∧ localRule t ∧ t (identity op) = x ∧
    ∀ e : motion, ∀ h ∈ T, r e = t (join h e)

theorem readAt (r : motion → Pt) (k : localRule r) (e : motion) :
    r e = e.val (r (identity op)) := by
  have t : join (identity op) e = e := RefFrame.ext (fun _ => rfl)
  simpa only [t] using k (identity op) e

theorem equalizer (T : Set motion) (x : Pt) :
    shared T x ↔ ∃ y, ∀ h ∈ T, h.val x=y := by
  constructor
  · rintro ⟨r,t,_,k,u,s⟩
    refine ⟨r (identity op),fun h v => ?_⟩
    have j := s (identity op) h v
    rw [readAt t k,u] at j
    exact j.symm
  · rintro ⟨y,l⟩
    exact ⟨fun e => e.val y,fun e => e.val x,fun _ _ => rfl,fun _ _ => rfl,rfl,
      fun e h u => congrArg e.val (l h u).symm⟩

theorem locks {T : Set motion} {a b c : Pt} (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    (l : shared T a) (m : shared T b) (n : shared T c) : T.Subsingleton := by
  obtain ⟨_,p⟩ := (equalizer _ _).mp l
  obtain ⟨_,q⟩ := (equalizer _ _).mp m
  obtain ⟨_,r⟩ := (equalizer _ _).mp n
  intro g h u v
  apply RefFrame.ext;intro z
  apply Generators.unique g.property u.property _ (Generators.triple ab ac bc z)
  intro x j
  simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at j
  rcases j with rfl|rfl|rfl
  · exact (p g h).trans (p u v).symm
  · exact (q g h).trans (q u v).symm
  · exact (r g h).trans (r u v).symm
theorem full (T : Set motion) : (∀ x, shared T x) ↔ T.Subsingleton := by
  constructor
  · intro j;exact locks TripleLoss.pre.1 TripleLoss.pre.2.1 TripleLoss.pre.2.2 (j _) (j _) (j _)
  · intro k x
    apply (equalizer T x).mpr
    by_cases b : T.Nonempty
    · obtain ⟨u,m⟩ := b
      exact ⟨u.val x,fun g e => congrArg (fun f : motion => f.val x) (k e m)⟩
    · exact ⟨x,fun _ h => (b ⟨_,h⟩).elim⟩
theorem twoSharp {a b : Pt} (ab : a ≠ b) (x : Pt) :
    shared {identity op,exchange sentence a b} x ↔ x=a ∨ x=b := by
  rw [equalizer]
  have f := ((Obelisk.One.axiom_iff op).mp sentence).fixed Concrete.roomPt _ _ ab x
  constructor
  · rintro ⟨_,p⟩
    exact f.mp ((p _ (Or.inr rfl)).trans (p _ (Or.inl rfl)).symm)
  · intro d
    refine ⟨x,fun h u => ?_⟩
    rcases u with rfl|rfl
    · rfl
    · exact f.mpr d

theorem empty {A B : Set Pt} (l : A.Finite) (r : B.Finite) (x : Pt) :
    ¬shared {h : motion | avoid A B h} x := by
  rw [equalizer]
  rintro ⟨y,k⟩
  have j := (Coordinates.infinite sentence TripleLoss.pre.1 TripleLoss.pre.2.1 TripleLoss.pre.2.2).1
  obtain ⟨g,t⟩ := move sentence _ j (l.insert x) (r.insert y)
  have v : avoid A B g := fun _ f e => t _ (Or.inr f) (Or.inr e)
  exact t x (Or.inl rfl) (Or.inl (k g v))

-- Independent placements of the very same unlabelled systems.
abbrev Possible (i j : Bool) := State (Raw.B j) (Raw.A i)
def initial (i j : Bool) : Possible i j :=
  ⟨identity op,fun x k h => by
    have p := Raw.disjoint (identity op,i,j)
    exact Finset.disjoint_left.mp p
      (Finset.mem_image_of_mem (identity op).val (show x ∈ Raw.A i from h))
      (Finset.mem_image_of_mem (identity op).val (show x ∈ Raw.B j from k))⟩
theorem noneShared (i j : Bool) (x : Pt) :
    ¬shared {h : motion | avoid (Raw.B j) (Raw.A i) h} x :=
  empty (Raw.B j).finite_toSet (Raw.A i).finite_toSet x

def scalar {Y : Type} (r : motion → Y) := ∀ g h, r (join g h)=r g
def isolated {Y Z : Type} (r : motion → Y) (t : motion → Z) {i j : Bool}
    (v : Possible i j) := (r (identity op),t v.val)
theorem price {i j : Bool} {Y Z U : Type} (r : motion → Y) (t : motion → Z)
    (s : scalar t) (tag : Possible i j → U) :
    Return.solve (fun v => (isolated r t v,tag v)) answers ↔ Function.Injective tag := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  have e (h : motion) : t h = t (identity op) := by
    have f : join (identity op) h = h := RefFrame.ext (fun _ => rfl)
    simpa only [f] using s (identity op) h
  exact ⟨fun k a b u => identifies (k a b (Prod.ext (Prod.ext rfl ((e _).trans (e _).symm)) u)),
    fun k _ _ u => congrArg answers (k (Prod.mk.inj u).2)⟩
theorem impossible {i j : Bool} {Y Z U : Type} [Finite U] (r : motion → Y) (t : motion → Z)
    (s : scalar t) (tag : Possible i j → U) :
    ¬Return.solve (fun v => (isolated r t v,tag v)) answers := by
  rw [price r t s]
  obtain ⟨f,d,_⟩ := abundant (Raw.B j).finite_toSet (Raw.A i).finite_toSet (initial i j) TripleLoss.pre.1
  intro z
  have : Finite ℕ := Finite.of_injective (tag ∘ f) (z.comp d)
  exact not_finite ℕ
theorem rawCost (i j : Bool) (n : ℕ) :
    Nonempty (Binary.Family (Raw.B j) (Raw.A i) n) :=
  Binary.existsFamily (Raw.B j).finite_toSet (Raw.A i).finite_toSet (initial i j) TripleLoss.pre.1 n
end
end Synchrony
#print axioms Synchrony.readAt
#print axioms Synchrony.equalizer
#print axioms Synchrony.locks
#print axioms Synchrony.full
#print axioms Synchrony.twoSharp
#print axioms Synchrony.empty
#print axioms Synchrony.noneShared
#print axioms Synchrony.price
#print axioms Synchrony.impossible
#print axioms Synchrony.rawCost

namespace Spectrum
open RefFrame Worlds RationalPorts Synchrony
noncomputable section
def reverse : motion := ⟨neg,natural reflected⟩
def slide : motion := ⟨tr (-20),natural (translated _)⟩
def quarter : motion := ⟨inversion.trans neg,natural (compose inverted reflected)⟩
theorem common (f : motion) (x : Pt) :
    shared {identity op,f} x ↔ f.val x = x := by
  rw [equalizer]
  constructor
  · rintro ⟨_,p⟩
    exact (p _ (Or.inr rfl)).trans (p _ (Or.inl rfl)).symm
  · intro w;refine ⟨x,fun g k => ?_⟩
    rcases k with rfl|rfl
    · rfl
    · exact w
theorem zero (x : Pt) : ¬shared {identity op,quarter} x := by
  rw [common]
  cases x with
  | none => simp [quarter,neg,inversion,RationalPorts.flip]
  | some r =>
    by_cases d : r=0
    · simp [quarter,neg,inversion,RationalPorts.flip,d]
    · simp [quarter,neg,inversion,RationalPorts.flip,d]
      intro e
      have g := congrArg (fun t : ℚ => t*r) e
      simp [d] at g
      nlinarith [sq_nonneg r]
theorem one (x : Pt) : shared {identity op,slide} x ↔ x=none := by
  rw [common]
  cases x <;> norm_num [slide,tr]
theorem two (x : Pt) : shared {identity op,reverse} x ↔ x=none ∨ x=some 0 := by
  rw [common]
  cases x with
  | none => simp [reverse,neg]
  | some x =>
    simp only [reverse,neg,Equiv.coe_fn_mk,Option.map_some,Option.some.injEq,reduceCtorEq,false_or]
    constructor <;> intro t <;> linarith
theorem all (x : Pt) : shared {identity op} x :=
  (full _).mpr (Set.subsingleton_singleton) x

theorem valid (i j : Bool) :
    avoid (Raw.B j) (Raw.A i) (identity op) ∧
    avoid (Raw.B j) (Raw.A i) reverse ∧
    avoid (Raw.B j) (Raw.A i) slide ∧
    avoid (Raw.B j) (Raw.A i) quarter := by
  have d : ∀ i j, ∀ x ∈ Raw.B j, x ∉ Raw.A i ∧ neg x ∉ Raw.A i ∧
      tr (-20) x ∉ Raw.A i ∧ neg (inversion x) ∉ Raw.A i := by decide +kernel
  exact ⟨fun x p => (d i j x p).1,fun x p => (d i j x p).2.1,
    fun x p => (d i j x p).2.2.1,fun x p => (d i j x p).2.2.2⟩
end
end Spectrum
#print axioms Spectrum.common
#print axioms Spectrum.zero
#print axioms Spectrum.one
#print axioms Spectrum.two
#print axioms Spectrum.all
#print axioms Spectrum.valid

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
#print axioms Orbit.same
#print axioms Orbit.leftEq
#print axioms Orbit.rightEq
#print axioms Orbit.both
#print axioms Orbit.maximal
#print axioms Orbit.price
#print axioms Orbit.exactLoss
#print axioms Orbit.invariantTag
#print axioms Orbit.edge
#print axioms Orbit.quarterTwice
#print axioms Orbit.double
#print axioms Orbit.keepsPair
#print axioms Orbit.lost
#print axioms Orbit.bit
#print axioms Orbit.chainDrift
#print axioms Orbit.value
#print axioms Orbit.distinct
#print axioms Orbit.infinite
#print axioms Orbit.countable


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


#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms RationalPorts.sentence
#print axioms Witness.repair
#print axioms Landmarks.noTwo

namespace Axis
open RefFrame Tandem Obelisk.One
noncomputable section
variable {P Y : Type} {H : Op P} {l : Aut H}
def sheet (l e : Aut H) : Set (Aut H) := {e,join l e}
def commute (l g : Aut H) := join l g = join g l
def gate (g e : Aut H) (x : P) := e.val (g.val (e.val.symm x))
def post (l g e : Aut H) := sheet l (join g e)
theorem turn (i : invol l) (e : Aut H) : sheet l (join l e)=sheet l e := by
  unfold sheet
  rw [undo i,Set.pair_comm]
theorem eq (i : invol l) (e f : Aut H) : sheet l e=sheet l f ↔ f=e ∨ f=join l e := by
  constructor
  · intro k
    have d : f ∈ sheet l f := Or.inl rfl
    rw [← k] at d
    exact d
  · rintro (rfl|rfl)
    · rfl
    · exact (turn i _).symm
theorem descent (i : invol l) (target : Aut H → Y) :
    Return.solve (sheet l) target ↔ ∀ e, target (join l e)=target e := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun k e => k _ _ (turn i e)
  · intro k e f d
    rcases (eq i e f).mp d with rfl|rfl
    · rfl
    · exact (k e).symm
theorem phasePrice (i : invol l) (d : l ≠ identity H) (tag : Aut H → Y) :
    Return.solve (fun e => (sheet l e,tag e)) id ↔ ∀ e, tag (join l e) ≠ tag e := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro k e h
    have w : join l e=join (identity H) e :=
      (k _ _ (Prod.ext (turn i e) h)).trans (RefFrame.ext fun _ => rfl)
    exact d ((cancel e).mp w)
  · intro k e f t
    rcases (eq i _ _).mp (Prod.mk.inj t).1 with rfl|rfl
    · rfl
    · exact (k _ (Prod.mk.inj t).2.symm).elim

theorem gateEq (l g e : Aut H) : gate g (join l e)=gate g e ↔ commute l g := by
  constructor
  · intro u
    apply RefFrame.ext;intro x
    have t := congrFun u (e.val (l.val x))
    simp only [gate,join,Equiv.trans_apply,Equiv.symm_trans_apply,
      Equiv.symm_apply_apply] at t
    exact e.val.injective t.symm
  · intro d
    funext x
    have t := congrArg (fun f : Aut H => f.val (l.val.symm (e.val.symm x))) d
    change g.val (l.val (l.val.symm _)) = l.val (g.val _) at t
    rw [Equiv.apply_symm_apply] at t
    exact congrArg e.val t.symm

theorem postEq (i : invol l) (g e : Aut H) :
    post l g (join l e)=post l g e ↔ commute l g := by
  rw [post,post,eq i]
  constructor
  · rintro (d|d)
    · have t : identity H = l := by
        apply RefFrame.ext;intro x
        obtain ⟨y,rfl⟩ := g.val.surjective x
        exact e.val.injective (congrArg (fun f : Aut H => f.val y) d)
      rw [← t]
      exact RefFrame.ext fun _ => rfl
    · apply RefFrame.ext;intro x
      have k : g.val x=l.val (g.val (l.val x)) :=
        e.val.injective (congrArg (fun f : Aut H => f.val x) d)
      have r := congrArg l.val k
      rw [i _] at r
      exact r.symm
  · intro d
    right
    apply RefFrame.ext;intro x
    have k := congrArg (fun f : Aut H => f.val x) d
    change g.val (l.val x)=l.val (g.val x) at k
    change e.val (g.val x)=e.val (l.val (g.val (l.val x)))
    rw [k,i _]

theorem criterion (i : invol l) (g : Aut H) :
    (Return.solve (sheet l) (gate g) ↔ commute l g) ∧
    (Return.solve (sheet l) (post l g) ↔ commute l g) := by
  rw [descent i,descent i]
  exact ⟨⟨fun k => (gateEq l g _).mp (k (identity H)),
      fun k e => (gateEq l g e).mpr k⟩,
    ⟨fun k => (postEq i g _).mp (k (identity H)),
      fun k e => (postEq i g e).mpr k⟩⟩
theorem exposure (i : invol l) (g : Aut H) (d : ¬commute l g) :
    Return.solve (fun e => (sheet l e,gate g e)) id ∧
    Return.solve (fun e => (sheet l e,post l g e)) id := by
  have n : l ≠ identity H := by
    intro h;apply d;rw [h];exact RefFrame.ext fun _ => rfl
  exact ⟨(phasePrice i n _).mpr (fun e k => d ((gateEq l g e).mp k)),
    (phasePrice i n _).mpr (fun e k => d ((postEq i g e).mp k))⟩

theorem atPair (q : Axiom H) (e : Aut H) (a b x : P) :
    gate (exchange q a b) e x=s H (e.val a) (e.val b) x := by
  change e.val (s H a b (e.val.symm x))=_
  rw [e.property,Equiv.apply_symm_apply]
theorem anchors (q : Axiom H) (m : Room P) (g : Aut H) {a b : P} (d : a ≠ b) :
    commute g (exchange q a b) ↔
      (g.val a=a ∧ g.val b=b) ∨ (g.val a=b ∧ g.val b=a) := by
  rw [← gateEq _ _ (identity H),← rigidPair q m (g.val.injective.ne d) d]
  have w : join g (identity H)=g := RefFrame.ext fun _ => rfl
  rw [w]
  constructor
  · intro u
    apply RefFrame.ext;intro x
    exact (atPair q g a b x).symm.trans (congrFun u x)
  · intro u;funext x;rw [atPair]
    exact congrArg (fun f : Aut H => f.val x) u

theorem easy (q : Axiom H) {a b : P} (ab : a ≠ b) (m : Room P)
    (z : P) :
    Return.solve (sheet (exchange q a b)) (fun e => e.val z) ↔ z=a ∨ z=b := by
  rw [descent (swap q _ _)]
  have f := ((axiom_iff H).mp q).fixed m a b ab z
  exact ⟨fun d => f.mp (d (identity H)),fun d e => congrArg e.val (f.mpr d)⟩

def trace (l : Aut H) (e : Aut H) : List (Aut H) → List (Set (Aut H))
  | [] => [sheet l e]
  | g::gs => sheet l e :: trace l (join g e) gs
theorem allWords (i : invol l) (gs : List (Aut H)) (ok : ∀ g ∈ gs, commute l g) :
    Return.solve (sheet l) (fun e => trace l e gs) := by
  induction gs with
  | nil =>
    rw [descent i];intro e;exact congrArg (fun x => [x]) (turn i e)
  | cons g gs ih =>
    have k := (criterion i g).2.mpr (ok g (by simp))
    have u := ih (fun f h => ok f (List.mem_cons_of_mem _ h))
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at u k ⊢
    intro e f t
    rw [trace,trace,t,u _ _ (k _ _ t)]
end
end Axis
#print axioms Axis.turn
#print axioms Axis.eq
#print axioms Axis.descent
#print axioms Axis.phasePrice
#print axioms Axis.gateEq
#print axioms Axis.postEq
#print axioms Axis.criterion
#print axioms Axis.exposure
#print axioms Axis.atPair
#print axioms Axis.anchors
#print axioms Axis.easy
#print axioms Axis.allWords

namespace Shadow
open Axis Pulse RefFrame RationalPorts Price Synchrony
noncomputable section

def key (e : motion) : Pt × Pt := (e.val none,e.val (some 0))
def alg (u v : Pt) := Obelisk.One.s op u v
def rotate (d : Lab) : Lab := (join l d.1,d.2)
def pack (f : Lab → Finset Pt) (d : Lab) := ({f d,f (rotate d)} : Set (Finset Pt))
def selectA (U : Set (Finset Pt)) : Set (Pt × Pt) :=
  {q | ∃ V ∈ U, ∃ a b c, Unlabelled.shape V a b c ∧ q=(a,b)}
def selectB (U : Set (Finset Pt)) : Set (Pt × Pt) :=
  {q | ∃ V ∈ U, ∃ a b c, Unlabelled.shape V a b c ∧
    q=((cook a b c).1,(cook a b c).2.1)}
def query (e : motion) (x : Pt) := alg (key e).1 (key e).2 x
theorem keySame (e : motion) : key (join l e) = key e := by
  have z : l.val none = none := RationalPorts.pole _
  have y : l.val (some 0)=some 0 := by
    change Obelisk.One.s op none (some 0) (some 0)=_
    rw [affine];norm_num
  exact Prod.ext (congrArg e.val z) (congrArg e.val y)
theorem period : Function.Involutive rotate := by
  intro d;exact Prod.ext (Tandem.undo il _) rfl
theorem flipped (f : Lab → Finset Pt) (d : Lab) : pack f (rotate d)=pack f d := by
  unfold pack;rw [period d,Set.pair_comm]
theorem reconstructA (d : Lab) : selectA (pack Raw.L d)={key d.1} := by
  have a (s : Lab) (x y z : Pt) (k : Unlabelled.shape (Raw.L s) x y z) :
      (x,y)=key s.1 := congrArg (fun q : Pt × Pt × Pt => (q.1,q.2.1)) ((Raw.selectL _ _ _ _).mp k)
  ext q;constructor
  · rintro ⟨V,t,x,y,z,u,rfl⟩
    rcases t with rfl|rfl
    · exact a _ _ _ _ u
    · exact (a _ _ _ _ u).trans (keySame d.1)
  · rintro rfl
    exact ⟨Raw.L d,Or.inl rfl,_,_,_,(Raw.selectL _ _ _ _).mpr rfl,rfl⟩
theorem reconstructB (d : Lab) : selectB (pack Raw.R d)={key d.1} := by
  have a (s : Lab) (x y z : Pt) (k : Unlabelled.shape (Raw.R s) x y z) :
      ((cook x y z).1,(cook x y z).2.1)=key s.1 := by
    have j := (Raw.selectR _ _ _ _).mp k
    have v := congrArg (fun t : Pt × Pt × Pt => cook t.1 t.2.1 t.2.2) j
    exact congrArg (fun q : Pt × Pt × Pt => (q.1,q.2.1)) (v.trans (recipe _))
  ext q;constructor
  · rintro ⟨V,t,x,y,z,u,rfl⟩
    rcases t with rfl|rfl
    · exact a _ _ _ _ u
    · exact (a _ _ _ _ u).trans (keySame d.1)
  · rintro rfl
    have k : Unlabelled.shape (Raw.R d) (d.1.val (some 2)) (d.1.val (some 3)) (d.1.val (some 4)) :=
      (Raw.selectR _ _ _ _).mpr rfl
    exact ⟨Raw.R d,Or.inl rfl,_,_,_,k,(a d _ _ _ k).symm⟩

theorem anchors : Return.solve (pack Raw.L) (fun d => key d.1) ∧
    Return.solve (pack Raw.R) (fun d => key d.1) := by
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro d v t
    have z := congrArg selectA t
    rw [reconstructA,reconstructA] at z;simpa using z
  · intro d v t
    have z := congrArg selectB t
    rw [reconstructB,reconstructB] at z;simpa using z
theorem operator (e : motion) : query e=gate l e :=
  funext fun x => (Axis.atPair sentence e none (some 0) x).symm
theorem complete : Return.solve (pack Raw.L) (fun d => gate l d.1) ∧
    Return.solve (pack Raw.R) (fun d => gate l d.1) := by
  have k := anchors
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k ⊢
  have v (d f : Lab) (t : key d.1=key f.1) : gate l d.1=gate l f.1 := by
    rw [← operator,← operator];funext x;unfold query;rw [t]
  exact ⟨fun d f t => v _ _ (k.1 d f t),fun d f t => v _ _ (k.2 d f t)⟩

theorem applied (d : Lab) :
    (Raw.L d).image (query d.1) = Raw.L (rotate d) ∧
    (Raw.R d).image (query d.1) = Raw.R (rotate d) :=
  ⟨(moveSet (Raw.A d.2.1) d.1 none (some 0)).symm,
   (moveSet (Raw.B d.2.2) d.1 none (some 0)).symm⟩
theorem activeBoth (d : Lab) : Raw.L d ≠ Raw.L (rotate d) ∧ Raw.R d ≠ Raw.R (rotate d) := by
  exact ⟨fun k => Witness.movesLeft _ ((equalLeft _ _).mp ((Raw.Lfib _ _).mp k)).1,
    fun k => Witness.movesLeft _ ((equalRight _ _).mp ((Raw.Rfib _ _).mp k)).1⟩
theorem unchanged (d : Lab) :
    (pack Raw.L d,pack Raw.R d,query d.1) =
    (pack Raw.L (rotate d),pack Raw.R (rotate d),query (rotate d).1) := by
  rw [flipped,flipped];unfold query;rw [show key (rotate d).1=key d.1 from keySame d.1]
theorem noOrientation :
    ¬Return.solve (fun d => (pack Raw.L d,pack Raw.R d,query d.1)) Raw.L := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro h
  let d : Lab := (identity op,false,false)
  exact (activeBoth d).1 (h _ _ (unchanged d))
end
end Shadow
#print axioms Shadow.keySame
#print axioms Shadow.period
#print axioms Shadow.flipped
#print axioms Shadow.reconstructA
#print axioms Shadow.reconstructB
#print axioms Shadow.anchors
#print axioms Shadow.operator
#print axioms Shadow.complete
#print axioms Shadow.applied
#print axioms Shadow.activeBoth
#print axioms Shadow.unchanged
#print axioms Shadow.noOrientation

namespace PulseBit
open Axis Pulse RefFrame RationalPorts Witness Synchrony
noncomputable section

def application (x : Pt) (w : State) := gate l (right w).1 x
theorem clash (x : Pt) : l.val x ≠ r.val (l.val (r.val x)) := by
  intro h
  have g := congrArg l.val h
  change l.val (l.val x) = p.val (p.val x) at g
  rw [il x] at g
  exact Landmarks.noTwo x g
theorem apart (e : motion) (x : Pt) :
    gate l e x ≠ gate l (join r e) x := by
  intro k
  exact clash (e.val.symm x) (e.val.injective k)
theorem detect (x : Pt) : Return.solve (fun w => (record w,application x w)) id := by
  rw [repair]
  exact fun d => apart d.1 x
theorem moving (q : SeedData → Pt) :
    Return.solve (fun w => (record w,application (q w.1) w)) id := by
  rw [repair]
  exact fun d => apart d.1 (q d)
theorem cost {Y : Type} (x : Pt) (tag : State → Y) :
    Return.solve (fun w => (record w,tag w)) (application x) ↔
      ∀ d : SeedData, tag (d,false) ≠ tag (d,true) := by
  constructor
  · rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
    intro u d h
    exact apart d.1 x (u (d,false) (d,true) (Prod.ext ((fiber _ _).mpr rfl) h))
  · intro k
    have h := (repair tag).mpr k
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at h ⊢
    exact fun a b t => congrArg (application x) (h a b t)
theorem lower (x : Pt) : ¬Return.solve record (application x) := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro h
  let d : SeedData := (identity op,false,false)
  exact apart d.1 x (h (d,false) (d,true) ((fiber _ _).mpr rfl))
theorem upper (x : Pt) :
    Return.solve (fun w => (record w,comparePorts w)) (application x) := by
  rw [cost]
  intro d;simp [bit]

def test (x : Pt) (w : State) : Bool := by
  classical exact decide (gate l (left w).1 x=application x w)
theorem fixed (e : motion) : gate l (join l e)=gate l e :=
  (gateEq _ _ _).mpr rfl
theorem response (x : Pt) (w : State) : test x w = !w.2 := by
  rcases w with ⟨⟨e,i,j⟩,_|_⟩
  · simp [test,application,right,left,atSide]
  · simp [test,application,right,left,atSide,fixed,apart]
theorem internal (x : Pt) :
    Return.solve (fun w => (record w,test x w)) id := by
  rw [repair]
  intro d;simp [response]

-- A separately required fixed reference has a stronger obstruction.
theorem localCollision (x : Pt) :
    ¬Return.solve B (fun w => gate l w.1.1 x) := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro k
  let w : State := ((identity op,false,false),false)
  let v : State := ((join r (identity op),false,false),true)
  have same : right w=right v := Prod.ext (Tandem.undo ir _).symm rfl
  exact apart _ x (k w v ((rightRaw _ _).mpr same))
theorem corrected (x : Pt) :
    Return.solve (fun w => (B w,w.2)) (fun w => gate l w.1.1 x) := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  rintro ⟨⟨e,i,j⟩,b⟩ ⟨⟨f,k,m⟩,c⟩ t
  obtain ⟨u,d⟩ := Prod.mk.inj t
  change b=c at d
  subst c
  have a := (Prod.mk.inj ((rightRaw _ _).mp u)).1
  change gate l e x=gate l f x
  cases b
  · exact congrArg (fun z => gate l z x) (show e=f from a)
  · have z : join r e=join r f := a
    have t := congrArg (join r) z
    rw [Tandem.undo ir,Tandem.undo ir] at t
    rw [t]
end
end PulseBit
#print axioms PulseBit.clash
#print axioms PulseBit.apart
#print axioms PulseBit.detect
#print axioms PulseBit.moving
#print axioms PulseBit.cost
#print axioms PulseBit.lower
#print axioms PulseBit.upper
#print axioms PulseBit.fixed
#print axioms PulseBit.response
#print axioms PulseBit.internal
#print axioms PulseBit.localCollision
#print axioms PulseBit.corrected

namespace Equalizer
open RationalPorts Obelisk.One RefFrame Capacity
noncomputable section
abbrev Line := Edge Pt
abbrev Input := Set (Set Pt)
def test (D : Input) : Set Pt :=
  {z | ∀ x y : Line, ends x ∈ D → ends y ∈ D → act op x z = act op y z}
def src (x y : Line) : Input := {ends x,ends y}
theorem check (x y : Line) (z : Pt) :
    z ∈ test (src x y) ↔ act op x z=act op y z := by
  constructor
  · exact fun f => f x y (Or.inl rfl) (Or.inr rfl)
  · intro k a b m n
    have t (u : Line) (v : ends u ∈ src x y) : act op u z=act op x z := by
      rcases v with v|v
      · exact congrFun ((faithful sentence Concrete.roomPt _ _).mpr v) _
      · exact (congrFun ((faithful sentence Concrete.roomPt _ _).mpr v) _).trans k.symm
    exact (t a m).trans (t b n).symm

theorem atEnds {u x y : Line} (i : answer op u x) (j : answer op u y) :
    act op x u.a=act op y u.a ∧ act op x u.b=act op y u.b := by
  have a : act op x u.a=u.b := (reciprocal sentence Concrete.roomPt u x).mp i
  have b : act op y u.a=u.b := (reciprocal sentence Concrete.roomPt u y).mp j
  have inv (f : Line) (v : act op f u.a=u.b) : act op f u.b=u.a := by
    rw [← v];exact ((axiom_iff op).mp sentence).twice _ _ _
  exact ⟨a.trans b.symm,(inv x a).trans (inv y b).symm⟩
theorem exactTwo {u x y : Line} (i : answer op u x) (j : answer op u y) (n : ends x ≠ ends y) :
    test (src x y)=ends u := by
  obtain ⟨a,b⟩ := atEnds i j
  ext z
  rw [check]
  constructor
  · intro k
    by_contra h
    have d : u.a ≠ z := fun e => h (.inl e.symm)
    have f : u.b ≠ z := fun e => h (.inr e.symm)
    apply n
    apply (faithful sentence Concrete.roomPt x y).mp
    have p (w : Line) : preserves op (act op w) :=
      (exchange sentence w.a w.b).property
    funext t
    apply Generators.unique (p x) (p y) _ (Generators.triple u.ne d f t)
    intro r l
    simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at l
    rcases l with rfl|rfl|rfl
    · exact a
    · exact b
    · exact k
  · rintro (rfl|rfl)
    · exact a
    · exact b

structure Model where
  anchor : Line
  fst : Line
  snd : Line
  diff : ends fst ≠ ends snd
  first : answer op anchor fst
  second : answer op anchor snd

def read (z : Model) := src z.fst z.snd
def target (z : Model) := act op z.anchor
theorem solved : Return.solve read target := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro u v k
  apply (faithful sentence Concrete.roomPt _ _).mpr
  exact (exactTwo u.first u.second u.diff).symm.trans
    ((congrArg test k).trans (exactTwo v.first v.second v.diff))

-- No outcome of the one-pair measurement at {1,-1} can identify a unique gate.
def observed : Line := ⟨some 1,some (-1),by norm_num⟩
def candidate (n : ℕ) : Line :=
  ⟨some ((n:ℚ)+2),some (((n:ℚ)+2)⁻¹),by
    have h : (1:ℚ) < (n:ℚ)+2 := by linarith [Nat.cast_nonneg (α:=ℚ) n]
    have l := inv_lt_one_of_one_lt₀ h
    exact fun t => (ne_of_gt (lt_trans l h)) (Option.some.inj t)⟩
theorem consistent (n : ℕ) : answer op (candidate n) observed := by
  apply (harmonic (candidate n).ne _ _).mpr
  have k : (n:ℚ)+2 ≠ 0 := by linarith [Nat.cast_nonneg (α:=ℚ) n]
  simp only [candidate,observed,form,det]
  field_simp
  ring
theorem distinct : Function.Injective (fun n => act op (candidate n)) := by
  intro n m k
  have e := (faithful sentence Concrete.roomPt _ _).mp k
  have j : (candidate n).a ∈ ends (candidate m) :=
    e ▸ (show (candidate n).a ∈ ends (candidate n) from Or.inl rfl)
  rcases j with a|a
  · have t : (n:ℚ)+2=(m:ℚ)+2 := Option.some.inj a
    exact_mod_cast add_right_cancel t
  · have t : (n:ℚ)+2=((m:ℚ)+2)⁻¹ := Option.some.inj a
    have l := inv_lt_one_of_one_lt₀ (show (1:ℚ) < (m:ℚ)+2 by
      linarith [Nat.cast_nonneg (α:=ℚ) m])
    linarith [Nat.cast_nonneg (α:=ℚ) n]

def single := {u : Line // answer op u observed}
def singletonRead (_ : single) := ends observed
def singleGoal (u : single) := act op u.val
theorem onePrice {Y : Type} (tag : single → Y) :
    Return.solve (fun w => (singletonRead w,tag w)) singleGoal ↔
      ∀ u v, tag u=tag v → ends u.val=ends v.val := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h u v e => (faithful sentence Concrete.roomPt _ _).mp (h u v (Prod.ext rfl e)),
    fun h u v e => (faithful sentence Concrete.roomPt _ _).mpr (h u v (Prod.mk.inj e).2)⟩
theorem noFinite {Y : Type} [Finite Y] (tag : single → Y) :
    ¬Return.solve (fun w => (singletonRead w,tag w)) singleGoal := by
  rw [onePrice]
  let r := fun n => (⟨candidate n,consistent n⟩ : single)
  intro h
  have j : Function.Injective (tag ∘ r) := fun a b t =>
    distinct ((faithful sentence Concrete.roomPt _ _).mpr (h _ _ t))
  have : Finite ℕ := Finite.of_injective _ j
  exact not_finite ℕ
theorem countable :
    ∃ tag : single → ℕ, Return.solve (fun w => (singletonRead w,tag w)) singleGoal := by
  obtain ⟨r,k⟩ := Countable.exists_injective_nat (Pt × Pt)
  refine ⟨fun w => r (w.val.a,w.val.b),(onePrice _).mpr ?_⟩
  intro a b h
  obtain ⟨u,v⟩ := Prod.mk.inj (k h)
  rw [ends,ends,u,v]
end
end Equalizer
#print axioms Equalizer.check
#print axioms Equalizer.atEnds
#print axioms Equalizer.exactTwo
#print axioms Equalizer.solved
#print axioms Equalizer.consistent
#print axioms Equalizer.distinct
#print axioms Equalizer.onePrice
#print axioms Equalizer.noFinite
#print axioms Equalizer.countable

namespace Build
open Equalizer RationalPorts RefFrame Obelisk.One Synchrony Pulse Axis
noncomputable section

def support (D : Equalizer.Input) := {x | ∃ U ∈ D, x ∈ U}
def generate (D : Equalizer.Input) : Set Pt :=
  {z | ∃ a ∈ support D, ∃ b ∈ support D, ∃ c ∈ support D, s op a b c=z}
def roots (D : Equalizer.Input) := generate D ∩ test D
def applyTo (D : Equalizer.Input) (x : Pt) : Set Pt :=
  {v | ∃ a ∈ roots D, ∃ b ∈ roots D, a ≠ b ∧ s op a b x=v}

def edge (e : motion) (x : ℚ) : Set Pt := {e.val (some x),e.val (some (-x))}
def deck (e : motion) (t : ℚ) : Equalizer.Input := {edge e t,edge e (3*t)}
def poles (e : motion) : Set Pt := {e.val none,e.val (some 0)}
theorem member (e : motion) (t : ℚ) (x : Pt) :
    x ∈ support (deck e t) ↔ x=e.val (some t) ∨ x=e.val (some (-t)) ∨
        x=e.val (some (3*t)) ∨ x=e.val (some (-(3*t))) := by
  simp [support,deck,edge,or_assoc]
theorem stable (e : motion) (t : ℚ) : deck (join l e) t=deck e t := by
  have h (x : ℚ) : l.val (some x)=some (-x) := by
    change s op none (some 0) _=_
    simp [affine]
  have k (x : ℚ) : edge (join l e) x=edge e x := by
    change ({e.val (l.val (some x)),e.val (l.val (some (-x)))} : Set Pt)=_
    rw [h,h,neg_neg,Set.pair_comm];rfl
  rw [deck,deck,k,k]

def canon (e : motion) : Line := ⟨e.val none,e.val (some 0),e.val.injective.ne (by simp)⟩
def line (e : motion) (x : ℚ) (d : x ≠ 0) : Line :=
  ⟨e.val (some x),e.val (some (-x)),e.val.injective.ne (fun h => d (by linarith [Option.some.inj h]))⟩
theorem matched (e : motion) (x : ℚ) (d : x ≠ 0) :
    Capacity.answer op (canon e) (line e x d) := by
  change s op (e.val none) (e.val (some 0)) (e.val (some x))=e.val (some (-x))
  rw [← e.property,affine];simp
theorem filter (e : motion) (t : ℚ) (d : t ≠ 0) :
    test (deck e t)=poles e := by
  have j : 3*t ≠ 0 := mul_ne_zero (by norm_num) d
  apply exactTwo (matched e t d) (matched e _ j)
  intro g
  have z : e.val (some t) ∈ edge e (3*t) := show e.val (some t) ∈ Capacity.ends (line e _ j) from
    g ▸ (show e.val (some t) ∈ Capacity.ends (line e _ d) from Or.inl rfl)
  simp only [edge,Set.mem_insert_iff,Set.mem_singleton_iff,e.val.injective.eq_iff] at z
  rcases z with z|z <;> apply d <;> linarith [Option.some.inj z]
theorem makeInfinity (t : ℚ) (d : t ≠ 0) :
    s op (some (-t)) (some (3*t)) (some t) = none := by
  apply (harmonic (fun h => d (by linarith [Option.some.inj h])) _ _).mpr
  simp only [form,det];ring
theorem makeZero (t : ℚ) (d : t ≠ 0) :
    s op (some (-(3*t))) (some t) (some (3*t)) = some 0 := by
  apply (harmonic (fun h => d (by linarith [Option.some.inj h])) _ _).mpr
  simp only [form,det];ring
theorem construct (e : motion) (t : ℚ) (d : t ≠ 0) : roots (deck e t)=poles e := by
  unfold roots;rw [filter e t d]
  apply Set.inter_eq_right.mpr
  have a := (member e t _).mpr (Or.inl rfl)
  have b := (member e t _).mpr (Or.inr (Or.inl rfl))
  have c := (member e t _).mpr (Or.inr (Or.inr (Or.inl rfl)))
  have f := (member e t _).mpr (Or.inr (Or.inr (Or.inr rfl)))
  rintro x (rfl|rfl)
  · exact ⟨_,b,_,c,_,a,by rw [← e.property,makeInfinity _ d]⟩
  · exact ⟨_,f,_,a,_,c,by rw [← e.property,makeZero _ d]⟩
theorem useGate (e : motion) (t : ℚ) (d : t ≠ 0) (x : Pt) :
    applyTo (deck e t) x={gate l e x} := by
  unfold applyTo;rw [construct e t d]
  have z : gate l e x=s op (e.val none) (e.val (some 0)) x := Axis.atPair _ _ _ _ _
  ext y
  constructor
  · rintro ⟨a,u,b,v,k,rfl⟩
    rcases u with rfl|rfl <;> rcases v with rfl|rfl
    · exact (k rfl).elim
    · exact z.symm
    · exact (symmetry _ _ _).trans z.symm
    · exact (k rfl).elim
  · rintro rfl
    exact ⟨_,Or.inl rfl,_,Or.inr rfl,(canon e).ne,z.symm⟩
theorem split (e : motion) :
    Disjoint (support (deck e 1)) (support (deck e 2)) := by
  rw [Set.disjoint_left]
  intro x a b
  rw [member] at a b
  rcases a with rfl|rfl|rfl|rfl <;> norm_num [e.val.injective.eq_iff] at b
theorem common (e : motion) :
    Disjoint (support (deck e 1)) (support (deck e 2)) ∧
    roots (deck e 1)=poles e ∧ roots (deck e 2)=poles e ∧
    (∀ x, applyTo (deck e 1) x={gate l e x} ∧ applyTo (deck e 2) x={gate l e x}) ∧
    deck (join l e) 1=deck e 1 ∧ deck (join l e) 2=deck e 2 ∧
    join l e ≠ e :=
  ⟨split _,construct _ _ one_ne_zero,construct _ _ (by norm_num),
    fun x => ⟨useGate _ _ one_ne_zero _,useGate _ _ (by norm_num) _⟩,
    stable _ _,stable _ _,(Witness.movesLeft e).symm⟩
theorem applicationExact (t : ℚ) (d : t ≠ 0) :
    Return.solve (fun e => deck e t) (gate l) := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro e f h
  funext x
  have k := useGate e t d x
  rw [h,useGate _ _ d] at k;simpa using k.symm
end
end Build
#print axioms Build.member
#print axioms Build.stable
#print axioms Build.matched
#print axioms Build.filter
#print axioms Build.makeInfinity
#print axioms Build.makeZero
#print axioms Build.construct
#print axioms Build.useGate
#print axioms Build.split
#print axioms Build.common
#print axioms Build.applicationExact

namespace Compass
open Build Equalizer RationalPorts RefFrame Pulse Synchrony Axis
noncomputable section
def data (e : motion) := (deck e 1,deck e 2)
def key (e : motion) := Shadow.key e

-- Neither side alone orders its two derived anchors.
def inv (a : ℚ) (h : a ≠ 0) : motion :=
  ⟨inversion.trans (TripleLoss.dilate a⁻¹ (inv_ne_zero h)),
    natural (compose inverted (TripleLoss.dilation _ _))⟩
theorem swap {a : ℚ} (h : a ≠ 0) :
    (inv a h).val none = some 0 ∧ (inv a h).val (some 0)=none := by
  simp [inv,inversion,RationalPorts.flip,TripleLoss.dilate]
theorem flips {a x : ℚ} (h : a ≠ 0) (d : x ≠ 0) :
    (inv a h).val (some x)=some (a/x) := by
  simp [inv,inversion,RationalPorts.flip,TripleLoss.dilate,d,div_eq_mul_inv,mul_comm]
def mirror (t : ℚ) (d : t ≠ 0) := inv (3*t*t) (mul_ne_zero (mul_ne_zero (by norm_num) d) d)
theorem reflect (e : motion) (t : ℚ) (d : t ≠ 0) :
    deck (join (mirror t d) e) t = deck e t := by
  have n : 3*t*t ≠ 0 := by exact mul_ne_zero (mul_ne_zero (by norm_num) d) d
  let g := inv (3*t*t) n
  change deck (join g e) t=_
  have k (x y : ℚ) (h : x ≠ 0) (z : 3*t*t/x=y) : edge (join g e) x=edge e y := by
    change ({e.val ((inv _ n).val (some x)),e.val ((inv _ n).val (some (-x)))} : Set Pt)=_
    rw [flips n h,flips n (neg_ne_zero.mpr h),div_neg_eq_neg_div,z];rfl
  rw [deck,deck,k t (3*t) d (by field_simp),
    k (3*t) t (mul_ne_zero (by norm_num) d) (by field_simp),Set.pair_comm]
theorem ambiguity (e : motion) (t : ℚ) (d : t ≠ 0) :
    ∃ f, deck f t=deck e t ∧ f.val none=e.val (some 0) ∧ f.val (some 0)=e.val none := by
  have n : 3*t*t ≠ 0 := by exact mul_ne_zero (mul_ne_zero (by norm_num) d) d
  let g := inv (3*t*t) n
  exact ⟨join g e,reflect e _ d,congrArg e.val (swap n).1,congrArg e.val (swap n).2⟩
theorem alone (t : ℚ) (d : t ≠ 0) :
    ¬Return.solve (fun e => deck e t) key := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  obtain ⟨f,k,h,_⟩ := ambiguity (identity op) _ d
  intro r
  have g : f.val none=none := (Prod.mk.inj (r _ _ k)).1
  rw [g] at h;change none = some (0:ℚ) at h;cases h

-- A single finite relation orders the jointly constructed roots.
def points (U V : Equalizer.Input) (a b : Pt) :=
  ∃ x ∈ support U, Obelisk.One.s op a x b ∈ support V
def orient (U V : Equalizer.Input) :=
  {q : Pt × Pt | q.1 ∈ roots U ∧ q.2 ∈ roots U ∧ q.1 ≠ q.2 ∧ points U V q.1 q.2}
theorem forward (e : motion) : points (deck e 1) (deck e 2) (e.val none) (e.val (some 0)) := by
  refine ⟨e.val (some 1),(member _ _ _).mpr (Or.inl rfl),?_⟩
  rw [← e.property,affine,member]
  norm_num
theorem backward (e : motion) :
    ¬points (deck e 1) (deck e 2) (e.val (some 0)) (e.val none) := by
  rintro ⟨x,u,v⟩
  rw [member] at u
  rcases u with rfl|rfl|rfl|rfl <;>
    rw [← e.property,RationalPorts.midpoint _ (by norm_num),member] at v <;>
    norm_num [e.val.injective.eq_iff] at v
theorem jointKey (e : motion) :
    orient (deck e 1) (deck e 2)={key e} := by
  unfold orient
  rw [construct _ _ one_ne_zero]
  ext q
  rcases q with ⟨a,b⟩
  constructor
  · rintro ⟨(u|u),(v|v),d,g⟩
    · exact (d (u.trans v.symm)).elim
    · exact Prod.ext u v
    · exact (backward e (u ▸ v ▸ g)).elim
    · exact (d (u.trans v.symm)).elim
  · intro w
    change (a,b)=(e.val none,e.val (some 0)) at w
    obtain ⟨rfl,rfl⟩ := Prod.mk.inj w
    exact ⟨Or.inl rfl,Or.inr rfl,(canon e).ne,forward _⟩

theorem ordered : Return.solve data key := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro e f g
  have k := congrArg (fun d : Equalizer.Input × Equalizer.Input => orient d.1 d.2) g
  change orient (deck e 1) (deck e 2)=orient (deck f 1) (deck f 2) at k
  rw [jointKey,jointKey] at k;simpa using k

theorem oneMark (t : ℚ) (d : t ≠ 0) :
    ∃ tag : motion → Bool, Return.solve (fun e => (deck e t,tag e)) key := by
  classical
  let pick (D : Equalizer.Input) : Pt := if v : (roots D).Nonempty then v.choose else none
  have mem (e : motion) : pick (deck e t) ∈ poles e := by
    rw [← construct _ _ d]
    have h : (roots (deck e t)).Nonempty := by
      rw [construct _ _ d];exact ⟨_,Or.inl rfl⟩
    simp only [pick,dite_eq_left h];exact h.choose_spec
  refine ⟨fun e => decide (pick (deck e t)=e.val none),?_⟩
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro e f g
  obtain ⟨i,k⟩ := Prod.mk.inj g
  have c : poles e=poles f := by rw [← construct _ _ d,← construct f _ d,i]
  have z : e.val none ∈ poles f := c ▸ (show e.val none ∈ poles e from Or.inl rfl)
  have w : e.val (some 0) ∈ poles f := c ▸ (show e.val (some 0) ∈ poles e from Or.inr rfl)
  rcases z with a|a <;> rcases w with b|b
  · exact ((canon e).ne (a.trans b.symm)).elim
  · exact Prod.ext a b
  · change e.val none=f.val (some 0) at a
    change decide (pick (deck e t)=e.val none) = decide (pick (deck f t)=f.val none) at k
    rw [i,a] at k
    have h : f.val none ≠ f.val (some 0) := (canon f).ne
    rcases mem f with v|v
    · simp [v,h] at k
    · change pick (deck f t)=f.val (some 0) at v
      simp [v,h.symm] at k
  · exact ((canon e).ne (a.trans b.symm)).elim
end
end Compass
#print axioms Compass.swap
#print axioms Compass.flips
#print axioms Compass.reflect
#print axioms Compass.ambiguity
#print axioms Compass.alone
#print axioms Compass.forward
#print axioms Compass.backward
#print axioms Compass.jointKey
#print axioms Compass.ordered
#print axioms Compass.oneMark

namespace Resolution
open Build Equalizer Compass RationalPorts RefFrame Pulse Synchrony Axis
noncomputable section

theorem mark (e f : motion) (a : e.val none=f.val none)
    (b : e.val (some 0)=f.val (some 0))
    (c : e.val (some 1)=f.val (some 1)) : e=f :=
  Price.frameEq (x:=(e,false,false)) (y:=(f,false,false))
    (Prod.ext a (Prod.ext b c))
theorem reject (e f : motion) (u : f.val none=e.val none)
    (h : deck f 1=deck e 1) (x : ℚ)
    (k : f.val (some 1)=e.val (some x)) (j : f.val (some (-1))=e.val (some (-x))) :
    x ≠ 3 ∧ x ≠ -3 := by
  have m : f.val (some 3) ∈ support (deck e 1) := by
    rw [← h,member];norm_num
  have t : Obelisk.One.s op none (some 1) (some (-1)) = some 3 := by
    rw [affine];norm_num
  rw [← t,f.property,u,k,j,← e.property,affine,member] at m
  constructor <;> intro d <;> subst x <;> norm_num [e.val.injective.eq_iff] at m
theorem classify (e f : motion) : data e=data f ↔ sheet l e=sheet l f := by
  rw [Axis.eq il]
  constructor
  · intro h
    have w := Compass.ordered
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at w
    obtain ⟨a,b⟩ := Prod.mk.inj (w _ _ h)
    change e.val none=f.val none at a
    change e.val (some 0)=f.val (some 0) at b
    have t : deck f 1=deck e 1 := (Prod.mk.inj h).1.symm
    have z : f.val (some 1) ∈ support (deck e 1) := by
      rw [← t,member];exact Or.inl rfl
    have anti (x : ℚ) (u : f.val (some 1)=e.val (some x)) :
        f.val (some (-1))=e.val (some (-x)) := by
      have v : Obelisk.One.s op none (some 0) (some 1) = some (-1) := by simp [affine]
      rw [← v,f.property,← a,← b,u,← e.property,affine];simp
    rw [member] at z
    rcases z with k|k|k|k
    · exact Or.inl (mark f e a.symm b.symm k)
    · right
      have w : (join l e).val (some 1)=e.val (some (-1)) := by
        change e.val (Obelisk.One.s op none (some 0) (some 1))=_
        rw [affine];simp
      obtain ⟨x,y⟩ := Prod.mk.inj (Shadow.keySame e)
      exact mark _ _ (a.symm.trans x.symm) (b.symm.trans y.symm) (k.trans w.symm)
    · exact ((reject e f a.symm t _ k (anti _ k)).1 (by norm_num)).elim
    · exact ((reject e f a.symm t _ k (anti _ k)).2 (by norm_num)).elim
  · rintro (rfl|rfl)
    · rfl
    · exact Prod.ext (stable _ _).symm (stable _ _).symm

theorem effective :
    Return.solve data (sheet l) ∧ Return.solve (sheet l) data ∧ ¬Return.solve data id := by
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,classify]
  exact ⟨fun _ _ d => d,fun _ _ d => d,fun h => Witness.movesLeft (identity op)
    (h _ _ (turn il _).symm)⟩

theorem exactPrice {Y : Type} (tag : motion → Y) :
    Return.solve (fun e => (data e,tag e)) id ↔ ∀ e, tag (join l e) ≠ tag e := by
  have d : l ≠ identity op := by
    intro k;apply Witness.movesLeft (identity op)
    rw [k];exact RefFrame.ext fun _ => rfl
  rw [← phasePrice il d tag]
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,Prod.mk.injEq,classify]

theorem oneBit : ∃ tag : motion → Bool, Return.solve (fun e => (data e,tag e)) id := by
  classical
  let pick (S : Set motion) := if h : S.Nonempty then h.choose else identity op
  let tag := fun e => decide (e=pick (sheet l e))
  refine ⟨tag,(exactPrice _).mpr ?_⟩
  intro e
  have h : (sheet l e).Nonempty := ⟨e,Or.inl rfl⟩
  have k : pick (sheet l e) ∈ sheet l e := by
    simp only [pick,dite_eq_left h];exact h.choose_spec
  unfold tag;rw [turn il]
  rcases k with k|k
  · simp [k,(Witness.movesLeft e).symm]
  · change pick (sheet l e) = join l e at k
    simp [k,Witness.movesLeft e]

theorem invariantImpossible {Y : Type} (tag : motion → Y) (u : Synchrony.scalar tag) :
    ¬Return.solve (fun e => (data e,tag e)) id := by
  rw [exactPrice]
  intro k
  exact k (identity op) (by
    have a : join l (identity op)=join (identity op) l := RefFrame.ext fun _ => rfl
    rw [a,u])

theorem law (g : motion) :
    (Return.solve data (gate g) ↔ commute l g) ∧
    (Return.solve data (fun e => data (join g e)) ↔ commute l g) := by
  have c := criterion il g
  unfold post at c
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,classify] at c ⊢
  exact c
theorem ifBroken (g : motion) (k : ¬commute l g) :
    Return.solve (fun e => (data e,gate g e)) id ∧
    Return.solve (fun e => (data e,data (join g e))) id := by
  have c := exposure il g k
  unfold post at c
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,Prod.mk.injEq,classify] at c ⊢
  exact c
end
end Resolution
#print axioms Resolution.mark
#print axioms Resolution.reject
#print axioms Resolution.classify
#print axioms Resolution.effective
#print axioms Resolution.exactPrice
#print axioms Resolution.oneBit
#print axioms Resolution.invariantImpossible
#print axioms Resolution.law
#print axioms Resolution.ifBroken

namespace OrbitLaw
open Axis Pulse RationalPorts Compass RefFrame Synchrony Resolution
noncomputable section
abbrev Packs := Equalizer.Input × Equalizer.Input
def naturalStep (F : motion → Packs) :=
  (∃ g, F (identity op) = data g) ∧
  ∀ a e f, F e = data f → F (join e a) = data (join f a)
def follow (g : motion) := fun e => data (join g e)
theorem form {F : motion → Packs} (h : naturalStep F) :
    ∃ g, F=follow g := by
  obtain ⟨g,k⟩ := h.1
  refine ⟨g,funext fun e => ?_⟩
  have e0 : join (identity op) e=e := RefFrame.ext fun _ => rfl
  simpa only [e0,follow] using h.2 e (identity op) g k
theorem natural (g : motion) : naturalStep (follow g) := by
  refine ⟨⟨g,congrArg data (RefFrame.ext fun _ => rfl)⟩,?_⟩
  intro a e f k
  rw [follow,classify,Axis.eq il] at k ⊢
  rcases k with rfl | rfl
  · exact Or.inl (RefFrame.ext fun _ => rfl)
  · exact Or.inr (RefFrame.ext fun _ => rfl)
theorem classification (F : motion → Packs) :
    naturalStep F ∧ Return.solve data F ↔ ∃ g, commute l g ∧ F=follow g := by
  constructor
  · rintro ⟨h,t⟩
    obtain ⟨g,rfl⟩ := form h
    exact ⟨g,(law g).2.mp t,rfl⟩
  · rintro ⟨g,c,rfl⟩
    exact ⟨natural _,(law g).2.mpr c⟩
theorem reverse {g : motion} (k : commute l g) : commute l (inverse g) := by
  apply RefFrame.ext;intro x
  have d := congrArg (fun f : motion => f.val (g.val.symm x)) k
  change g.val (l.val (g.val.symm x)) = l.val (g.val (g.val.symm x)) at d
  rw [Equiv.apply_symm_apply] at d
  change g.val.symm (l.val x) = l.val (g.val.symm x)
  apply g.val.injective;rw [Equiv.apply_symm_apply,d]
theorem noLoss {F : motion → Packs} (h : naturalStep F) (s : Return.solve data F) :
    Return.solve F data ∧ (∀ e, ∃ f, F f=data e) ∧ ¬Return.solve F id := by
  obtain ⟨g,k,rfl⟩ := (classification F).mp ⟨h,s⟩
  have r := (law _).2.mpr (reverse k)
  have u := effective.2.2
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at s r u
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  refine ⟨?_,?_,fun w => u (fun e f t => w _ _ (s _ _ t))⟩
  · intro e f t
    have q := r (join g e) (join g f) t
    have a (x : motion) : join (inverse g) (join g x)=x :=
      RefFrame.ext fun v => congrArg x.val (g.val.apply_symm_apply v)
    rwa [a,a] at q
  · intro e
    exact ⟨join (inverse g) e,congrArg data (RefFrame.ext fun v =>
      congrArg e.val (g.val.symm_apply_apply v))⟩
theorem point (f : motion → Pt) (h : ∀ a e, f (join e a)=a.val (f e)) :
    Return.solve data f ↔ f (identity op)=none ∨ f (identity op)=some 0 := by
  have d : f=(fun e : motion => e.val (f (identity op))) := by
    funext e;have k := h e (identity op)
    rwa [show join (identity op) e=e from RefFrame.ext fun _ => rfl] at k
  have b : Return.solve data f ↔ Return.solve (sheet l) f := by
    simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,classify]
  rw [b]
  conv => lhs;arg 2;rw [d]
  exact easy sentence (by simp) Concrete.roomPt _
end
end OrbitLaw
#print axioms OrbitLaw.form
#print axioms OrbitLaw.natural
#print axioms OrbitLaw.classification
#print axioms OrbitLaw.reverse
#print axioms OrbitLaw.noLoss
#print axioms OrbitLaw.point

namespace MotionTest
open Build Compass Pulse Axis RefFrame Synchrony RationalPorts Obelisk.One OrbitLaw
noncomputable section
def g : motion := exchange sentence (some 1) (some (-1))
theorem comm : commute l g := by
  apply (anchors sentence Concrete.roomPt l (by norm_num : (some (1:ℚ)) ≠ some (-1))).mpr
  right
  change s op none (some 0) (some 1)=some (-1) ∧ s op none (some 0) (some (-1))=some 1
  norm_num [affine]
theorem flips : g.val none = some 0 ∧ g.val (some 0)=none := by
  change s op (some 1) (some (-1)) none=some 0 ∧ s op (some 1) (some (-1)) (some 0)=none
  norm_num [Unlabelled.arithmetic,Unlabelled.turn]
theorem moves (e : motion) : follow g e ≠ data e := by
  have k := ordered
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k
  intro h
  have a : e.val (g.val none)=e.val none := (Prod.mk.inj (k _ _ h)).1
  rw [flips.1] at a;exact (canon e).ne a.symm
theorem active : Return.solve data (gate g) ∧ Return.solve data (follow g) ∧
    Return.solve (follow g) data ∧ ¬Return.solve (follow g) id ∧
    ∀ e, follow g e ≠ data e ∧ follow g (join g e)=data e := by
  have h := (Resolution.law g).2.mpr comm
  have u := noLoss (natural g) h
  exact ⟨(Resolution.law g).1.mpr comm,h,u.1,u.2.2,fun e =>
    ⟨moves e,congrArg data (Tandem.undo (a:=g) (Tandem.swap sentence _ _) e)⟩⟩
def inner (D : Equalizer.Input) (a b : Pt) :=
  {x ∈ support D | s op a x (s op a b x) ∈ support D}
theorem select (e : motion) : inner (deck e 1) (e.val none) (e.val (some 0))=edge e 1 := by
  ext x
  constructor
  · rintro ⟨u,v⟩
    rw [member] at u
    rcases u with rfl|rfl|rfl|rfl
    · exact Or.inl rfl
    · exact Or.inr rfl
    · rw [← e.property,← e.property,affine,affine,member] at v
      norm_num [e.val.injective.eq_iff] at v
    · rw [← e.property,← e.property,affine,affine,member] at v
      norm_num [e.val.injective.eq_iff] at v
  · rintro (rfl|rfl) <;> constructor
    · exact (member _ _ _).mpr (Or.inl rfl)
    · rw [← e.property,← e.property,affine,affine,member];norm_num
    · exact (member _ _ _).mpr (Or.inr (Or.inl rfl))
    · rw [← e.property,← e.property,affine,affine,member];norm_num
end
end MotionTest
#print axioms MotionTest.comm
#print axioms MotionTest.flips
#print axioms MotionTest.moves
#print axioms MotionTest.active
#print axioms MotionTest.select

namespace Alphabet
open RefFrame
noncomputable section
variable {P B C Y : Type} {H : Obelisk.One.Op P}
def equivariant (R : Aut H → B) :=
  ∀ a e f, R e=R f → R (join e a)=R (join f a)
def hidden (R : Aut H → B) := {g | R g=R (identity H)}
def values (R : Aut H → B) (T : Aut H → C) :=
  {v : C // ∃ g ∈ hidden R, T g=v}
def delta (e f : Aut H) := join f (inverse e)
theorem back (e f : Aut H) : join (delta e f) e=f :=
  RefFrame.ext fun _ => e.val.apply_symm_apply _
theorem unit (e : Aut H) : delta e e=identity H :=
  RefFrame.ext fun _ => e.val.symm_apply_apply _
theorem kernel {R : Aut H → B} (r : equivariant R) (e f : Aut H) :
    R f=R e ↔ delta e f ∈ hidden R := by
  change _ ↔ R (delta e f)=R (identity H)
  constructor
  · intro t;rw [← unit e];exact r (inverse e) f e t
  · intro t
    have h := r e _ _ t
    rwa [back,show join (identity H) e=e from RefFrame.ext fun _ => rfl] at h
theorem order {R : Aut H → B} {T : Aut H → C} (r : equivariant R) (s : equivariant T) :
    Return.solve R T ↔ hidden R ⊆ hidden T := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun k g m => k g (identity H) m,fun k e f t => (kernel s f e).mpr (k ((kernel r f e).mp t))⟩
theorem price {R : Aut H → B} {T : Aut H → C} (r : equivariant R) (s : equivariant T) :
    (∃ tag : Aut H → Y, Return.solve (fun e => (R e,tag e)) T) ↔
    ∃ code : values R T → Y, Function.Injective code := by
  classical
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · rintro ⟨tag,k⟩
    let pick := fun v : values R T => v.property.choose
    have h (v : values R T) : R (pick v)=R (identity H) ∧ T (pick v)=v.val :=
      v.property.choose_spec
    refine ⟨fun v => tag (pick v),?_⟩
    intro u v a
    exact Subtype.ext ((h u).2.symm.trans ((k (pick u) (pick v)
      (Prod.ext ((h u).1.trans (h v).1.symm) a)).trans (h v).2))
  · rintro ⟨code,inj⟩
    let origin (v : B) := if h : ∃ e, R e=v then h.choose else identity H
    have o (e) : R (origin (R e))=R e := by
      have k : ∃ f, R f=R e := ⟨e,rfl⟩
      simp only [origin,dite_eq_left k];exact k.choose_spec
    let index := fun e => delta (origin (R e)) e
    let label := fun e => (⟨T (index e),index e,(kernel r _ _).mp (o e).symm,rfl⟩ : values R T)
    refine ⟨fun e => code (label e),?_⟩
    intro e f h
    obtain ⟨p,q⟩ := Prod.mk.inj h
    have w : T (delta (origin (R e)) e)=T (delta (origin (R f)) f) :=
      congrArg Subtype.val (inj q)
    rw [p] at w
    have d := s (origin (R f)) _ _ w
    rwa [back,back] at d
end
end Alphabet
#print axioms Alphabet.back
#print axioms Alphabet.unit
#print axioms Alphabet.kernel
#print axioms Alphabet.order
#print axioms Alphabet.price

namespace Shared
open Build Compass Pulse Axis RefFrame Synchrony RationalPorts Resolution
noncomputable section
variable {B Y I : Type}
def common (C : motion → B) :=
  Return.solve (fun e => deck e 1) C ∧ Return.solve (fun e => deck e 2) C
def paired (e : motion) := (key e,edge e 1)
def step (e : motion) :=
  join (mirror 1 one_ne_zero) (join (mirror 2 (by norm_num)) e)
def walk (e : motion) : ℕ → motion
  | 0 => e
  | n+1 => step (walk e n)
theorem invisible {C : motion → B} (k : common C) (e : motion) : C (step e)=C e := by
  simp only [common,Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k
  exact (k.1 _ _ (reflect _ _ one_ne_zero)).trans (k.2 _ _ (reflect _ _ (by norm_num)))
theorem unchanged (e : motion) : key (step e)=key e := by
  have a : (3:ℚ)*1*1 ≠ 0 := by norm_num
  have b : (3:ℚ)*2*2 ≠ 0 := by norm_num
  let g := inv _ a
  let f := inv _ b
  change (e.val (f.val (g.val none)),e.val (f.val (g.val (some 0))))=_
  rw [show g.val none=some 0 from (Compass.swap a).1,show g.val (some 0)=none from (Compass.swap a).2,
      show f.val none=some 0 from (Compass.swap b).1,show f.val (some 0)=none from (Compass.swap b).2]
  rfl
theorem commonMissesOrder {C : motion → B} (k : common C) :
    ¬Return.solve C key := by
  have u := k.1
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at u ⊢
  intro h
  apply alone _ one_ne_zero
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  exact fun _ _ w => h _ _ (u _ _ w)
theorem scale (e : motion) (x : ℚ) (d : x ≠ 0) :
    (step e).val (some x)=e.val (some (4*x)) := by
  have a : (3:ℚ)*1*1 ≠ 0 := by norm_num
  have b : (3:ℚ)*2*2 ≠ 0 := by norm_num
  change e.val ((inv _ b).val ((inv _ a).val (some x)))=_
  rw [flips a d,flips b (div_ne_zero a d)]
  congr 2;field_simp;ring
theorem power (e : motion) (n : ℕ) (x : ℚ) (d : x ≠ 0) :
    (walk e n).val (some x)=e.val (some (4^n*x)) := by
  induction n generalizing x with
  | zero => simp [walk]
  | succ n ih =>
    rw [walk,scale _ x d,ih _ (mul_ne_zero (by norm_num) d),pow_succ,mul_assoc]
theorem positive (n : ℕ) : (0:ℚ)<4^n := pow_pos (by norm_num) _
theorem different (e : motion) : Function.Injective (fun n => data (walk e n)) := by
  have inc : StrictMono (fun n : ℕ => (4:ℚ)^n) := by
    apply strictMono_nat_of_lt_succ
    intro n;rw [pow_succ];linarith [positive n]
  intro n m h
  change data (walk e n)=data (walk e m) at h
  rw [classify,Axis.eq il] at h
  rcases h with h|h
  · have w := congrArg (fun f : motion => f.val (some 1)) h
    simp only [power _ _ _ one_ne_zero,mul_one,e.val.injective.eq_iff,Option.some.injEq] at w
    exact inc.injective w.symm
  · have a : l.val (some 1)=some (-1) := by
      change Obelisk.One.s op none (some 0) (some 1)=_;simp [affine]
    have d : (walk e m).val (some 1)=(walk e n).val (l.val (some 1)) :=
      congrArg (fun f : motion => f.val (some 1)) h
    rw [a,power _ _ _ one_ne_zero,power _ _ _ (by norm_num)] at d
    have w := Option.some.inj (e.val.injective d)
    exfalso;linarith [positive m,positive n]

theorem pointCollapse (F : motion → I → Pt)
    (a : ∀ h e i, F (join e h) i=h.val (F e i)) (k : Return.solve data F) :
    Return.solve key F := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k ⊢
  intro e f t
  funext i
  have d : Return.solve data (fun e => F e i) := by
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
    exact fun _ _ w => congrFun (k _ _ w) i
  have w (g : motion) : F g i=g.val (F (identity op) i) := by
    have u := a g (identity op) i
    rwa [show join (identity op) g=g from RefFrame.ext fun _ => rfl] at u
  rw [w e,w f]
  rcases (OrbitLaw.point _ (fun h e => a h e i)).mp d with p|p
  · rw [p];exact (Prod.mk.inj t).1
  · rw [p];exact (Prod.mk.inj t).2

theorem retained {C : motion → B} (k : common C) (e : motion) (n : ℕ) :
    (C (walk e n),key (walk e n))=(C e,key e) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [walk,invisible k,unchanged,ih]
theorem lower {C : motion → B} (k : common C) [Finite Y] (tag : motion → Y) :
    ¬Return.solve (fun e => ((C e,key e),tag e)) data := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro h
  let e := identity op
  have i : Function.Injective (tag ∘ walk e) :=
    fun n m t => different e (h _ _ (Prod.ext ((retained k e n).trans (retained k e m).symm) t))
  have : Finite ℕ := Finite.of_injective _ i
  exact not_finite ℕ

theorem enough : Return.solve data paired ∧ Return.solve paired data := by
  have k := ordered
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro e f h
    refine Prod.ext (k _ _ h) ?_
    rw [classify,Axis.eq il] at h
    rcases h with rfl|rfl
    · rfl
    · have a (x : ℚ) : l.val (some x)=some (-x) := by
        change Obelisk.One.s op none (some 0) (some x)=_;simp [affine]
      change edge e 1=({e.val (l.val (some 1)),e.val (l.val (some (-1)))} : Set Pt)
      rw [a,a,neg_neg,Set.pair_comm];rfl
  · intro e f h
    obtain ⟨u,v⟩ := Prod.mk.inj h
    obtain ⟨a,b⟩ := Prod.mk.inj u
    have z : f.val (some 1) ∈ edge e 1 := by rw [v];exact Or.inl rfl
    rw [classify,Axis.eq il]
    rcases z with z|z
    · exact Or.inl (mark f e a.symm b.symm z)
    · right
      obtain ⟨c,d⟩ := Prod.mk.inj (Shadow.keySame e)
      have w : (join l e).val (some 1)=e.val (some (-1)) := by
        change e.val (Obelisk.One.s op none (some 0) (some 1))=_
        rw [affine];simp
      exact mark _ _ (a.symm.trans c.symm) (b.symm.trans d.symm) (z.trans w.symm)
theorem upper (C : motion → B) :
    ∃ tag : motion → ℕ, Return.solve data tag ∧
      Return.solve (fun e => ((C e,key e),tag e)) data := by
  obtain ⟨code,i⟩ := Countable.exists_injective_nat (Pt × Pt)
  let tag := fun e : motion => min (code (e.val (some 1),e.val (some (-1))))
      (code (e.val (some (-1)),e.val (some 1)))
  refine ⟨tag,?_⟩
  have q := enough.2
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at q
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro e f h
    rw [classify,Axis.eq il] at h
    rcases h with rfl|rfl
    · rfl
    · have a (x : ℚ) : l.val (some x)=some (-x) := by
        change Obelisk.One.s op none (some 0) (some x)=_;simp [affine]
      unfold tag
      change _ = min (code (e.val (l.val (some 1)),e.val (l.val (some (-1)))))
        (code (e.val (l.val (some (-1))),e.val (l.val (some 1))))
      rw [a,a,neg_neg,min_comm]
  · intro e f h
    obtain ⟨d,t⟩ := Prod.mk.inj h
    refine q e f (Prod.ext (Prod.mk.inj d).2 ?_)
    unfold tag at t
    rcases min_choice (code (e.val (some 1),e.val (some (-1))))
      (code (e.val (some (-1)),e.val (some 1))) with z|z <;>
      rw [z] at t
    all_goals
      rcases min_choice (code (f.val (some 1),f.val (some (-1))))
        (code (f.val (some (-1)),f.val (some 1))) with w|w <;>
        rw [w] at t
    all_goals
      obtain ⟨j,k⟩ := Prod.mk.inj (i t)
      change edge e 1=edge f 1
      unfold edge
      rw [j,k]
    all_goals exact Set.pair_comm _ _
end
end Shared
#print axioms Shared.invisible
#print axioms Shared.unchanged
#print axioms Shared.commonMissesOrder
#print axioms Shared.scale
#print axioms Shared.power
#print axioms Shared.positive
#print axioms Shared.different
#print axioms Shared.pointCollapse
#print axioms Shared.retained
#print axioms Shared.lower
#print axioms Shared.enough
#print axioms Shared.upper

namespace Unique
open Build Compass Pulse Axis RefFrame Synchrony RationalPorts Shared
noncomputable section
def base := identity op
def cov (S : motion → Set Pt) :=
  ∀ (a e : motion) x, a.val x ∈ S (join e a) ↔ x ∈ S e
theorem possible : Shared.common poles ∧ cov poles ∧
    ∀ e, (poles e).Finite ∧ (poles e).Nonempty := by
  have r (t : ℚ) (d : t ≠ 0) : Return.solve (fun e => deck e t) poles := by
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
    intro e f t'
    rw [← construct _ _ d,← construct f _ d,t']
  refine ⟨⟨r _ one_ne_zero,r _ (by norm_num)⟩,?_,fun e =>
    ⟨Set.finite_singleton _ |>.insert _,_,Or.inl rfl⟩⟩
  intro a e x
  simp [poles,join,a.val.injective.eq_iff]
theorem transport {S : motion → Set Pt} (u : cov S) (e : motion) (x : Pt) :
    e.val x ∈ S e ↔ x ∈ S base := by
  have k := u e base x
  rwa [show join base e=e from RefFrame.ext fun _ => rfl] at k
theorem escape {S : motion → Set Pt} (u : cov S) (c : Shared.common S)
    (fin : (S base).Finite) (x : ℚ) (d : x ≠ 0) : some x ∉ S base := by
  intro h
  have m (n : ℕ) : some (4^n*x) ∈ S base := by
    have y := (transport u (walk base n) (some x)).mpr h
    rw [power _ _ _ d, (Prod.mk.inj (retained c base n)).1] at y
    exact y
  let g : ℕ → S base := fun n => ⟨_,m n⟩
  have inc : StrictMono (fun n : ℕ => (4:ℚ)^n) := by
    apply strictMono_nat_of_lt_succ
    intro n;rw [pow_succ];linarith [Shared.positive n]
  have i : Function.Injective g := by
    intro a b t
    have j : some ((4:ℚ)^a*x)=some (4^b*x) := congrArg Subtype.val t
    exact inc.injective (mul_right_cancel₀ d (Option.some.inj j))
  have : Finite (S base) := fin.to_subtype
  have : Finite ℕ := Finite.of_injective _ i
  exact not_finite ℕ

theorem force {S : motion → Set Pt} (u : cov S) (c : Shared.common S)
    (fin : (S base).Finite) (ne : (S base).Nonempty) : S=poles := by
  have sub (x : Pt) (h : x ∈ S base) : x=none ∨ x=some 0 := by
    cases x with
    | none => exact Or.inl rfl
    | some x =>
      right;exact congrArg some (Classical.byContradiction fun j => escape u c fin x j h)
  have sw : none ∈ S base ↔ some 0 ∈ S base := by
    obtain ⟨f,t,i,_⟩ := ambiguity base _ one_ne_zero
    have a := c.1
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at a
    have g := (transport u f none).symm
    rw [i,a _ _ t] at g;exact g
  have two : none ∈ S base ∧ some 0 ∈ S base := by
    obtain ⟨x,h⟩ := ne
    rcases sub x h with rfl|rfl
    · exact ⟨h,sw.mp h⟩
    · exact ⟨sw.mpr h,h⟩
  funext e;ext x
  obtain ⟨y,rfl⟩ := e.val.surjective x
  rw [transport u]
  simp only [poles,Set.mem_insert_iff,Set.mem_singleton_iff,e.val.injective.eq_iff]
  exact ⟨sub y,by rintro (rfl|rfl);exact two.1;exact two.2⟩
theorem orderPrice : ∃ tag : motion → Bool, Return.solve (fun e => (poles e,tag e)) key := by
  classical
  let pick (D : Set Pt) := if v : D.Nonempty then v.choose else none
  have mem (e : motion) : pick (poles e) ∈ poles e := by
    have h : (poles e).Nonempty := ⟨_,Or.inl rfl⟩
    simp only [pick,dite_eq_left h];exact h.choose_spec
  refine ⟨fun e => decide (pick (poles e)=e.val none),?_⟩
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro e f g
  obtain ⟨i,k⟩ := Prod.mk.inj g
  have c : poles e=poles f := i
  have z : e.val none ∈ poles f := c ▸ (show e.val none ∈ poles e from Or.inl rfl)
  have w : e.val (some 0) ∈ poles f := c ▸ (show e.val (some 0) ∈ poles e from Or.inr rfl)
  rcases z with a|a <;> rcases w with b|b
  · exact ((canon e).ne (a.trans b.symm)).elim
  · exact Prod.ext a b
  · change e.val none=f.val (some 0) at a
    change decide (pick (poles e)=e.val none) = decide (pick (poles f)=f.val none) at k
    rw [i,a] at k
    have h : f.val none ≠ f.val (some 0) := (canon f).ne
    rcases mem f with v|v
    · simp [v,h] at k
    · change pick (poles f)=f.val (some 0) at v
      simp [v,h.symm] at k
  · exact ((canon e).ne (a.trans b.symm)).elim
end
end Unique
#print axioms Unique.possible
#print axioms Unique.transport
#print axioms Unique.escape
#print axioms Unique.force
#print axioms Unique.orderPrice

namespace Calls
open Build Compass Unique RationalPorts RefFrame Synchrony
noncomputable section
abbrev ListOfCalls := Set (Pt × Pt)
def orders (e : motion) : ListOfCalls :=
  {(e.val none,e.val (some 0)),(e.val (some 0),e.val none)}
def natural (B : motion → ListOfCalls) :=
  ∀ (a e : motion) x y, (a.val x,a.val y) ∈ B (join e a) ↔ (x,y) ∈ B e
def valid (B : motion → ListOfCalls) :=
  ∀ e, (B e).Nonempty ∧ B e ⊆ orders e
theorem distinct (e : motion) :
    (e.val none,e.val (some 0)) ≠ (e.val (some 0),e.val none) :=
  fun h => (canon e).ne (Prod.mk.inj h).1
theorem coordinate (B : motion → ListOfCalls) (h : natural B) (e : motion) (x y : Pt) :
    (e.val x,e.val y) ∈ B e ↔ (x,y) ∈ B base := by
  have k := h e base x y
  rwa [show join base e=e from RefFrame.ext fun _ => rfl] at k
theorem mandatory {t : ℚ} (d : t ≠ 0) (B : motion → ListOfCalls)
    (h : natural B) (k : valid B) (r : Return.solve (fun e => deck e t) B) :
    B=orders := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at r
  obtain ⟨f,i,v,w⟩ := ambiguity base t d
  have g : (none,some 0) ∈ B base ↔ (some 0,none) ∈ B base := by
    have j := (coordinate _ h f none (some 0)).symm
    rw [r _ _ i,v,w] at j
    exact j
  have both : (none,some 0) ∈ B base ∧ (some 0,none) ∈ B base := by
    obtain ⟨p,m⟩ := (k base).1
    rcases (k base).2 m with rfl|rfl
    · exact ⟨m,g.mp m⟩
    · exact ⟨g.mpr m,m⟩
  funext e;apply Set.Subset.antisymm (k e).2
  rintro p (rfl|rfl)
  · exact (coordinate _ h _ _ _).mpr both.1
  · exact (coordinate _ h _ _ _).mpr both.2
theorem attainable (t : ℚ) (d : t ≠ 0) : natural orders ∧ valid orders ∧
    Return.solve (fun e => deck e t) orders := by
  refine ⟨?_,fun e => ⟨⟨_,Or.inl rfl⟩,Set.Subset.rfl⟩,?_⟩
  · intro a e x y
    simp [orders,join,a.val.injective.eq_iff]
  · rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
    intro e f w
    have p : poles e=poles f := by rw [← construct _ _ d,← construct f _ d,w]
    have z (g : motion) :
        orders g={q : Pt × Pt | q.1 ∈ poles g ∧ q.2 ∈ poles g ∧ q.1 ≠ q.2} := by
      ext q
      constructor
      · rintro (rfl|rfl)
        · exact ⟨Or.inl rfl,Or.inr rfl,(canon g).ne⟩
        · exact ⟨Or.inr rfl,Or.inl rfl,(canon g).ne.symm⟩
      · rintro ⟨(u|u),(v|v),n⟩
        · exact (n (u.trans v.symm)).elim
        · exact Or.inl (Prod.ext u v)
        · exact Or.inr (Prod.ext u v)
        · exact (n (u.trans v.symm)).elim
    rw [z,z,p]
theorem pooled : natural (fun e => {key e}) ∧ valid (fun e => {key e}) ∧
    Return.solve data (fun e => ({key e} : ListOfCalls)) := by
  refine ⟨?_,?_,?_⟩
  · intro a e x y
    simp [key,Shadow.key,join,a.val.injective.eq_iff]
  · intro e;exact ⟨⟨_,rfl⟩,Set.singleton_subset_iff.mpr (Or.inl rfl)⟩
  · have k := ordered
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k ⊢
    exact fun e f w => congrArg (fun q => ({q} : ListOfCalls)) (k e f w)
end
end Calls
#print axioms Calls.distinct
#print axioms Calls.coordinate
#print axioms Calls.mandatory
#print axioms Calls.attainable
#print axioms Calls.pooled
