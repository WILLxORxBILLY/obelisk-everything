import ObeliskV6.Bridges.PairingLoopSemantics
import Obelisk.Readings.Seed
import Obelisk.Recovery
import ObeliskV6.Analysis.Information.TwoPortVisibility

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
