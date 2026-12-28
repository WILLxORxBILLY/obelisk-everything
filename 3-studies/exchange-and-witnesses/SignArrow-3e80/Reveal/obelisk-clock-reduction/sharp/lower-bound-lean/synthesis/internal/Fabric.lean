import Sensor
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
