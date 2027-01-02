import ObeliskV6.Analysis.Information.TwoPortVisibility
open Module LinearMap Submodule ConfinementClock ConfinementClock.ClockDevice
open scoped InnerProductSpace
noncomputable section
namespace LastTick
variable {n : ℕ}
abbrev Slot (n : ℕ) := V × Fin (n+1)
abbrev H (n : ℕ) := EuclideanSpace ℂ (Slot n)
def odd (i : V) := decide (i.val % 2 = 1)
def bump (k : Fin (n+1)) : Fin (n+1) :=
  if e : k.val < n then ⟨k.val+1,by omega⟩ else 0
def color (p : Slot n) : Bool := odd p.1 && decide (p.2.val = n)
def tick (p : Slot n) : Slot n :=
  (step p.1 (color p), if odd p.1 then bump p.2 else p.2)
lemma twice (i : V) (k : Fin (n+1)) :
    tick (tick (i,k)) = (if k.val = n then i+2 else i,bump k) := by
  have flip : ∀ i b, odd (step i b) = !odd i := by decide +kernel
  have geo : ∀ (i : V) (b : Bool), step (step i (odd i && b)) ((!odd i) && b) =
      (if b then i+2 else i) := by decide +kernel
  simp only [tick,color,flip]
  have a := geo i (decide (k.val=n))
  cases h : odd i <;> simp [h] at a ⊢ <;> exact a
lemma bumpInj : Function.Injective (@bump n) := by
  intro i j h
  apply Fin.ext
  unfold bump at h
  split at h <;> split at h <;> simp at h <;> omega
lemma tickInj : Function.Injective (@tick n) := by
  rintro ⟨i,k⟩ ⟨j,l⟩ e
  have a := congrArg tick e
  rw [twice,twice,Prod.mk.injEq] at a
  obtain rfl := bumpInj a.2
  by_cases t : k.val = n <;> simp [t] at a <;> rw [a]
def perm (n : ℕ) : Equiv.Perm (Slot n) :=
  Equiv.ofBijective tick (Finite.injective_iff_bijective.mp tickInj)
lemma run (i : V) (k : Fin (n+1)) (t : ℕ) (h : k.val+t ≤ n) :
    tick^[2*t] (i,k) = (i,⟨k.val+t,by omega⟩) := by
  induction t with
  | zero => rfl
  | succ t ih =>
    rw [Nat.mul_succ,Nat.add_comm,Function.iterate_add_apply,ih (by omega)]
    change tick (tick _) = _
    rw [twice]
    have j : k.val+t < n := by omega
    simp [bump,j,j.ne,Nat.add_assoc]
lemma leave (i : V) (k : Fin (n+1)) :
    tick^[2*(n-k.val)+2] (i,k) = (i+2,0) := by
  rw [Nat.add_comm, Function.iterate_add_apply, run i k _ (by omega)]
  change tick (tick _) = _
  rw [twice]
  simp [bump, show k.val+(n-k.val) = n by omega]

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
lemma rank (i : V) : finrank ℂ (range (@pin n i)) = n+1 := by
  let r : range (@pin n i) →ₗ[ℂ] (Fin (n+1) → ℂ) :=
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
  ext ⟨j,k⟩
  have observe (p : Slot n) (miss : ¬edge i b p.1) (y : H n) (hy : y ∈ S) : y p = 0 := by
    have z := congrArg (fun a : H n => a p) (room_iff.mp (loc hy) _ miss)
    simpa [pinAt] using z
  by_cases a : edge i b j
  · have keep (m : ℕ) : ∃ y ∈ S, y (tick^[m] (j,k)) = x (j,k) := by
      induction m with
      | zero => exact ⟨x,hx,rfl⟩
      | succ m ih =>
        obtain ⟨y,hy,e⟩ := ih
        refine ⟨roll y, inv _ hy,?_⟩
        rw [Function.iterate_succ_apply',rollAt,e]
    obtain ⟨y,hy,e⟩ := keep (2*(n-k.val)+2)
    rw [leave] at e
    have miss : ¬edge i b (j+2) :=
      (by decide +kernel : ∀ i b j, edge i b j → ¬edge i b (j+2)) i b j a
    exact e.symm.trans (observe (j+2,0) miss y hy)
  · exact observe (j,k) a x hx

def model (n : ℕ) : ClockDevice (H n) (n+1) where
  pos := by omega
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

lemma routeWalk (p : Slot n) (w : List Bool) (c : V)
    (h : (model n).K w (ket p) ≠ 0) :
    walk c p.1 w ↔ ∀ t ≤ w.length, arc c (tick^[t] p).1 := by
  induction w generalizing p with
  | nil =>
    simp [walk]
  | cons b w ih =>
    rw [ClockDevice.cons,advance] at h
    by_cases z : color p = b
    · rw [ite_eq_left z] at h
      have e : step p.1 b = (tick p).1 := by rw [← z];rfl
      rw [walk,e,ih (tick p) h]
      constructor
      · rintro ⟨a,u⟩ (_|t) ht
        · exact a
        rw [Function.iterate_succ_apply]
        exact u t (Nat.le_of_succ_le_succ ht)
      · intro a
        refine ⟨a 0 (Nat.zero_le _),fun t ht => ?_⟩
        exact (Function.iterate_succ_apply tick t p) ▸ a (t+1) (Nat.succ_le_succ ht)
    · rw [ite_eq_right z,map_zero] at h
      contradiction

lemma itinerary (p : Slot n) (m : ℕ) :
    ∃ w : List Bool, w.length = m ∧ (model n).K w (ket p) ≠ 0 := by
  induction m generalizing p with
  | zero => exact ⟨[],rfl,ket_ne p⟩
  | succ m ih =>
    obtain ⟨w,e,h⟩ := ih (tick p)
    refine ⟨color p::w,by simp [e],?_⟩
    rw [ClockDevice.cons,advance,ite_eq_left rfl]
    exact h

def first (n : ℕ) : Slot n := (0,0)
lemma middle (n : ℕ) : tick^[2*(n+1)] (first n) = (2,0) := by
  simpa only [Fin.val_zero,Nat.sub_zero,Nat.mul_succ,first,show (0:V)+2 = 2 from rfl] using
    leave (0:V) (0 : Fin (n+1))
lemma early (n t : ℕ) (h : t ≤ 2*(n+1)) :
    arc 1 (tick^[t] (first n)).1 := by
  by_cases e : t = 2*(n+1)
  · rw [e,middle];exact (by decide : arc 1 2)
  let k := t / 2
  have r := run (0:V) (0 : Fin (n+1)) k (by simp [k];omega)
  change tick^[2*k] (first n) = _ at r
  have z : t = 2*k ∨ t = 2*k+1 := by unfold k;omega
  rcases z with j|j
  · rw [j,r];exact (by decide : arc 1 0)
  · rw [j,Function.iterate_succ_apply',r]
    exact (by decide : arc 1 1)
lemma late (n : ℕ) (c : V) (h : ∀ t ≤ 2*(n+1)+1, arc c (tick^[t] (first n)).1) : False := by
  have a : arc c 0 := h 0 (by omega)
  have b := h (2*(n+1)+1) le_rfl
  rw [Function.iterate_succ_apply',middle] at b
  have e : (tick ((2,0) : Slot n)).1 = 3 := by
    simp only [tick,color,show odd 2 = false by decide,Bool.false_and]
    decide
  rw [e] at b
  exact (by decide +kernel : ∀ c, arc c 0 → ¬ arc c 3) c a b

theorem short (n : ℕ) : ket (first n) ∈ ker ((model n).effect (2*(n+1)) covered) := by
  apply ((model n).test_iff _ _ _).mpr
  intro w hw z
  refine ⟨1,(routeWalk (first n) w 1 z).mpr ?_⟩
  rw [hw]
  exact early n

theorem long (n : ℕ) : ket (first n) ∉ ker ((model n).effect (2*(n+1)+1) covered) := by
  intro h
  obtain ⟨w,l,v⟩ := itinerary (first n) (2*(n+1)+1)
  obtain ⟨c,a⟩ := ((model n).test_iff _ _ _).mp h w l v
  have e := (routeWalk (first n) w c v).mp a
  rw [l] at e
  exact late n c e

theorem witness (n : ℕ) : ket (first n) ∉ (model n).total :=
  fun h => long n ((model n).trapAll _ h)

theorem exact (d : ℕ) (hd : 1 ≤ d) : horizon d = 2*d+1 := by
  cases d with
  | zero => omega
  | succ n =>
    obtain ⟨e,u⟩ := twoPortHorizon (n+1)
    have h : 2*(n+1) < horizon (n+1) := by
      by_contra z
      have t := e (H n) (model n) (2*(n+1)) (by omega)
      exact witness n (t ▸ short n)
    omega
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms twoPortHorizon
#print axioms twice
#print axioms bumpInj
#print axioms tickInj
#print axioms run
#print axioms leave
#print axioms pinAt
#print axioms rollAt
#print axioms partAt
#print axioms rank
#print axioms leavesEdge
#print axioms model
#print axioms ket_ne
#print axioms advance
#print axioms routeWalk
#print axioms itinerary
#print axioms middle
#print axioms early
#print axioms late
#print axioms short
#print axioms long
#print axioms witness
#print axioms exact
#check exact
end LastTick
