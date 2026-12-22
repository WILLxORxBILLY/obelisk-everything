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
