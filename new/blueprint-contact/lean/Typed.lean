import Init
namespace Typed
set_option autoImplicit false
set_option maxRecDepth 4000
set_option maxHeartbeats 6000000
def counts : List Nat := [20,4800,2304000,1382400000,928972800000]
def next (xs : List Nat) := 12 * ((xs.zip xs.reverse).map fun p => p.1 * p.2).sum
def verified := (List.range 4).all fun i =>
  counts[i+1]? == some (next (counts.take (i+1)))
def contexts : Nat := 13888 * 36
def parents : Nat := 28 * counts.sum
def pop : Nat := parents + 35 + 1
theorem recurrence : verified = true := by decide
theorem exact : parents = 26050010246960 ∧ pop = 26050010246996 := by decide
theorem width : 2^44 < parents ∧ pop ≤ 2^45 := by decide
theorem calibration : contexts = 499968 ∧ 2^18 < contexts ∧ contexts < 2^19 := by decide
theorem joint : 2^63 < contexts * parents ∧ contexts * pop < 2^64 := by decide
theorem physical : 2^64 < 2*contexts * parents ∧ 2*contexts * pop < 2^65 := by decide

/-- A depth-19 protocol must encounter a first role question.
    After j law questions, the heavier continuation still has L laws
    with 2^j * L ≥ 13888. On a nonzero role question each such law
    has 20 charts answering zero. The remaining transcript cannot
    accommodate those rows. A zero role question is even weaker. -/
theorem adaptive (j L : Nat) (hj : j ≤ 18) (h : 13888 ≤ 2^j * L) :
    2^(18-j) < L * 20 := by
  have k : 2^j * 2^(18-j) < 2^j * (L*20) := by
    rw [← Nat.pow_add,Nat.add_sub_of_le hj,← Nat.mul_assoc]
    exact Nat.lt_of_lt_of_le (by decide : 2^18 < 13888*20) (Nat.mul_le_mul_right 20 h)
  exact Nat.lt_of_mul_lt_mul_left k
#print axioms recurrence
#print axioms exact
#print axioms width
#print axioms calibration
#print axioms joint
#print axioms physical
#print axioms adaptive
def mix (k x y : Nat) := y+k*x
def unmix (k c : Nat) := (c/k,c%k)
theorem right {k x y : Nat} (hy : y < k) : unmix k (mix k x y) = (x,y) := by
  have h : k > 0 := by omega
  simp [unmix,mix,Nat.add_mul_div_left y x h,Nat.div_eq_of_lt hy,
    Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hy]
theorem left (k c : Nat) : mix k (unmix k c).1 (unmix k c).2 = c := by
  exact Nat.mod_add_div _ _
theorem inRange {j k x y : Nat} (hx : x < j) (hy : y < k) : mix k x y < j*k := by
  have a := Nat.mul_le_mul_left k (show x.succ ≤ j from hx)
  rw [Nat.mul_succ] at a
  rw [Nat.mul_comm j k]
  unfold mix
  omega
theorem outRange {j k c : Nat} (h : c < j*k) :
    (unmix k c).1 < j ∧ (unmix k c).2 < k := by
  have p : 0 < k := by
    cases k with
    | zero => simp at h
    | succ n => exact Nat.zero_lt_succ n
  exact ⟨(Nat.div_lt_iff_lt_mul p).2 h,Nat.mod_lt c p⟩

/- Anonymous recursive splitting and observable leaves force injectivity.
   Using equality only on the image of the encoder suffices. -/
inductive Tree where
  | blank
  | leaf (x : Nat)
  | pair (a b : Tree)

def observation {A : Type} (f : Tree → A) : Tree → Unit ⊕ (Nat ⊕ (A × A))
  | .blank => .inl ()
  | .leaf x => .inr (.inl x)
  | .pair a b => .inr (.inr (f a,f b))
theorem separation {A : Type} (f : Tree → A) (valid : Tree → Prop)
    (hered : ∀ a b, valid (.pair a b) → valid a ∧ valid b)
    (decode : ∀ a b, valid a → valid b → f a = f b → observation f a = observation f b)
    (x y : Tree) (hx : valid x) (hy : valid y) (eq : f x = f y) : x = y := by
  induction x generalizing y with
  | blank =>
    have e := decode _ _ hx hy eq
    cases y <;> simp [observation] at e ⊢
  | leaf a =>
    have e := decode _ _ hx hy eq
    cases y <;> simp [observation] at e ⊢
    exact e
  | pair a b ia ib =>
    have e := decode _ _ hx hy eq
    cases y with
    | blank => simp [observation] at e
    | leaf => simp [observation] at e
    | pair c d =>
      simp [observation] at e
      have X := hered a b hx
      have Y := hered c d hy
      rw [ia c X.1 Y.1 e.1,ib d X.2 Y.2 e.2]

#print axioms right
#print axioms left
#print axioms inRange
#print axioms outRange
#print axioms separation

/- The child pair is a single object of type A. Both exclusive-or stages
   are involutions for all contents, even outside the valid promise. -/
variable {A B : Type}
def first (f : A → B) (xb : B → B → B) (z : A × B) := (z.1,xb z.2 (f z.1))
def second (g : B → A) (xa : A → A → A) (z : A × B) := (xa z.1 (g z.2),z.2)
theorem uncompute (f : A → B) (g : B → A) (xa : A → A → A) (xb : B → B → B)
    (ha : ∀ x y, xa (xa x y) y = x) (hb : ∀ x y, xb (xb x y) y = x)
    (z : A × B) : first f xb (second g xa (second g xa (first f xb z))) = z := by
  simp [first,second,ha,hb]
theorem legal (f : A → B) (g : B → A) (xa : A → A → A) (xb : B → B → B)
    (za : A) (zb : B) (ha : ∀ x, xa x x = za) (hb : ∀ y, xb zb y = y)
    (x : A) (hx : g (f x) = x) :
    second g xa (first f xb (x, zb)) = (za, f x) := by
  simp [first,second,ha,hb,hx]

#print axioms uncompute
#print axioms legal

/- Report 11 additions. -/
def compose (L R d l r : Nat) := mix (L*R) d (mix R l r)
def extract (L R v : Nat) :=
  let q := unmix (L*R) v
  (q.1,unmix R q.2)

theorem joinSplit {N L R d l r : Nat} (hd : d < N) (hl : l < L) (hr : r < R) :
    compose L R d l r < N*(L*R) ∧ extract L R (compose L R d l r) = (d,l,r) := by
  have h := inRange hl hr
  exact ⟨inRange hd h, by simp [extract,compose,right h,right hr]⟩

theorem splitJoin {N L R v : Nat} (hv : v < N*(L*R)) :
    let q := extract L R v
    q.1 < N ∧ q.2.1 < L ∧ q.2.2 < R ∧ compose L R q.1 q.2.1 q.2.2 = v := by
  have h := outRange hv
  have k := outRange h.2
  refine ⟨h.1,k.1,k.2,?_⟩
  simp [compose,extract,left]

/-- A row of arbitrary block lengths. Tags are list positions including
    zero-sized blocks. An empty block can never be decoded. -/
def locate : List Nat → Nat → Option (Nat × Nat)
  | [], _ => none
  | s::ss, v => if v < s then some (0,v)
                else (locate ss (v-s)).map fun q => (q.1+1,q.2)
def offset (ss : List Nat) (i : Nat) := (ss.take i).sum

theorem interval (ss : List Nat) (i d : Nat) :
    d < ss[i]?.getD 0 →
    offset ss i + d < ss.sum ∧ locate ss (offset ss i + d) = some (i,d) := by
  induction ss generalizing i with
  | nil => simp
  | cons s ss ih =>
    cases i with
    | zero =>
      simp [offset,locate]
      intro h
      omega
    | succ i =>
      simp only [List.getElem?_cons_succ]
      intro h
      have p := ih i h
      have a : offset (s::ss) (i+1) = s + offset ss i := by simp [offset]
      rw [a, Nat.add_assoc, List.sum_cons]
      exact ⟨by omega,by simp [locate,p.2]⟩

theorem coverage (ss : List Nat) (v : Nat) (hv : v < ss.sum) :
    ∃ i d, d < ss[i]?.getD 0 ∧ offset ss i + d = v ∧ locate ss v = some (i,d) := by
  suffices ∃ i d, d < ss[i]?.getD 0 ∧ offset ss i + d = v by
    obtain ⟨i,d,h,e⟩ := this
    exact ⟨i,d,h,e,e ▸ (interval ss i d h).2⟩
  induction ss generalizing v with
  | nil => simp at hv
  | cons s ss ih =>
    by_cases h : v < s
    · exact ⟨0,v,by simpa,by simp [offset]⟩
    · rw [List.sum_cons] at hv
      obtain ⟨i,d,k,e⟩ := ih (v-s) (by omega)
      refine ⟨i+1,d,by simpa using k,?_⟩
      have a : offset (s::ss) (i+1) = s + offset ss i := by simp [offset]
      omega

#print axioms joinSplit
#print axioms splitJoin
#print axioms interval
#print axioms coverage
end Typed
namespace Interleave
def weave (x y : Nat → Nat) (i : Nat) := if i%2=0 then x (i/2) else y (i/2)
theorem split (x y : Nat → Nat) (i : Nat) :
    weave x y (2*i) = x i ∧ weave x y (2*i+1) = y i := by
  unfold weave
  rw [show 2*i%2=0 by omega, show (2*i+1)%2=1 by omega,
      show 2*i/2=i by omega, show (2*i+1)/2=i by omega]
  simp
theorem bound (x y : Nat → Nat) (n : Nat)
    (hx : ∀ i, n ≤ i → x i = 0) (hy : ∀ i, n ≤ i → y i = 0) :
    ∀ i, 2*n ≤ i → weave x y i = 0 := by
  intro i h
  unfold weave
  rw [hx _ (by omega),hy _ (by omega)]
  simp

theorem joinShape (h : Nat) (x y : Nat → Nat)
    (vx : ∀ i, 2^h ≤ i → x i = 0) (vy : ∀ i, 2^h ≤ i → y i = 0) :
    ∀ i, 2^(h+1) ≤ i → weave x y i = 0 := by
  rw [Nat.pow_succ,Nat.mul_comm]
  exact bound x y _ vx vy
theorem cost : 6*2^5 = (192:Nat) ∧ 192*14 = (2688:Nat) := by decide
#print axioms split
#print axioms bound
#print axioms joinShape
#print axioms cost
end Interleave
