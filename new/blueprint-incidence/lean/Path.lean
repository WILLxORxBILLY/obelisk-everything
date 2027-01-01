import Std

/-!
Observable parities on a finite chain of difference bits.
All positions are zero-based. Edge i joins vertices i and i + 1.
Only edges lying on a path from false to false enter the potential law.
-/
namespace Path28

abbrev Bits := Nat → Bool
abbrev Relation := Nat → Bool → Bool → Prop

def Accepts (n : Nat) (D : Relation) (p : Bits) : Prop :=
  p 0 = false ∧ p n = false ∧ ∀ i, i < n → D i (p i) (p (i+1))

def Supported (n : Nat) (D : Relation) (i : Nat) (x y : Bool) : Prop :=
  i < n ∧ ∃ p, Accepts n D p ∧ p i = x ∧ p (i+1) = y

def charge (r p : Bits) (i : Nat) : Bool := r i && (p i ^^ p (i+1))

def acc (r p : Bits) : Nat → Bool
  | 0 => false
  | k+1 => acc r p k ^^ charge r p k

def Observable (n : Nat) (D : Relation) (r : Bits) : Prop :=
  ∀ p, Accepts n D p → acc r p n = false

def Potential (n : Nat) (D : Relation) (r c : Bits) : Prop :=
  ∀ i x y, Supported n D i x y →
    ((c i && x) ^^ (c (i+1) && y)) = (r i && (x ^^ y))

variable {n i j k : Nat} {D : Relation} {p q r c : Bits}

theorem acc_zero (r : Bits) (k : Nat) : acc r (fun _ => false) k = false := by
  induction k with
  | zero => rfl
  | succ k ih => simp [acc,charge,ih]

theorem zero_trace (n : Nat) (D : Relation)
    (h : ∀ i, i < n → D i false false) :
    Accepts n D (fun _ => false) := ⟨rfl,rfl,h⟩

def splice (p q : Bits) (i : Nat) : Bits := fun k => if k ≤ i then p k else q k

theorem splice_l (p q : Bits) (h : k ≤ i) :
    splice p q i k = p k := by simp [splice,h]

theorem splice_r (a : p i = q i) (h : i ≤ k) : splice p q i k = q k := by
  by_cases b : k ≤ i
  · rw [splice_l p q b, Nat.le_antisymm b h, a]
  · simp [splice,b]

theorem glue (hp : Accepts n D p) (hq : Accepts n D q)
    (b : i ≤ n) (a : p i = q i) : Accepts n D (splice p q i) := by
  refine ⟨(splice_l p q (Nat.zero_le i)).trans hp.1,
    (splice_r a b).trans hq.2.1,?_⟩
  intro k h
  by_cases s : k < i
  · rw [splice_l p q (by omega : k ≤ i), splice_l p q (by omega : k+1 ≤ i)]
    exact hp.2.2 k h
  · rw [splice_r a (by omega : i ≤ k), splice_r a (by omega : i ≤ k+1)]
    exact hq.2.2 k h

theorem prefix_glue (r p q : Bits) (h : k ≤ i) :
    acc r (splice p q i) k = acc r p k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    have d : k ≤ i := by omega
    simp only [acc,charge,ih d,splice_l p q h,splice_l p q d]

theorem cancel_pair (a b d : Bool) : ((a ^^ d) ^^ (b ^^ d)) = (a ^^ b) := by
  cases a <;> cases b <;> cases d <;> rfl

theorem suffix_glue (r : Bits) (a : p i = q i) (h : i ≤ k) :
    (acc r (splice p q i) k ^^ acc r q k) = (acc r p i ^^ acc r q i) := by
  induction h with
  | refl => rw [prefix_glue _ _ _ (Nat.le_refl _)]
  | @step k hk ih =>
    have t : i ≤ k+1 := Nat.le.step hk
    simp only [acc,charge,splice_r a hk,splice_r a t,cancel_pair,ih]

theorem prefix_unique (o : Observable n D r) (hp : Accepts n D p)
    (hq : Accepts n D q) (b : i ≤ n) (a : p i = q i) :
    acc r p i = acc r q i := by
  have e := suffix_glue r a b
  rw [o _ (glue hp hq b a), o _ hq] at e
  cases ep : acc r p i <;> cases eq : acc r q i <;> simp_all

theorem potentials (o : Observable n D r)
    (h : ∀ i, i < n → D i false false) : ∃ c, Potential n D r c := by
  classical
  let f := fun i => decide (∃ p, Accepts n D p ∧ p i = true ∧ acc r p i = true)
  have hf : ∀ k, k ≤ n → ∀ p, Accepts n D p → (f k && p k) = acc r p k := by
    intro k hk p hp
    cases b : p k with
    | false =>
      have j := prefix_unique o hp (zero_trace n D h) hk b
      rw [j, acc_zero]
      simp
    | true =>
      simp only [Bool.and_true]
      apply Bool.eq_iff_iff.mpr
      simp only [f,decide_eq_true_eq]
      constructor
      · rintro ⟨q,hq,a,z⟩
        exact (prefix_unique o hp hq hk (b.trans a.symm)).trans z
      · exact fun z => ⟨p,hp,b,z⟩
  refine ⟨f, ?_⟩
  rintro i _ _ ⟨hi,p,hp,rfl,rfl⟩
  rw [hf i (by omega) p hp, hf (i+1) (by omega) p hp, acc]
  unfold charge
  cases acc r p i <;> cases r i <;> cases p i <;> cases p (i+1) <;> rfl

theorem telescope (z : Potential n D r c) (hp : Accepts n D p) (b : i ≤ n) :
    acc r p i = (c i && p i) := by
  induction i with
  | zero => simp [acc,hp.1]
  | succ i ih =>
    have e := z i _ _ ⟨b,p,hp,rfl,rfl⟩
    rw [acc,ih (by omega)]
    unfold charge
    rw [← e]
    cases c i <;> cases p i <;> cases c (i+1) <;> cases p (i+1) <;> rfl

theorem potential_iff (h : ∀ i, i < n → D i false false) :
    Observable n D r ↔ ∃ c, Potential n D r c := by
  refine ⟨fun o => potentials o h, ?_⟩
  rintro ⟨c,hc⟩ p hp
  rw [telescope hc hp (Nat.le_refl _),hp.2.1]
  simp


-- A pin is the absence of a reachable true bit at a vertex. A site
-- without a varying transition has an individually recoverable sign.
def Free (n : Nat) (D : Relation) (i : Nat) : Prop :=
  ∃ p, Accepts n D p ∧ p i = true

def Varies (n : Nat) (D : Relation) (i : Nat) : Prop :=
  i < n ∧ ∃ p, Accepts n D p ∧ p i ≠ p (i+1)

def NoPin (n : Nat) (D : Relation) (i j : Nat) : Prop :=
  ∀ k, i < k → k ≤ j → Free n D k

def Grouped (n : Nat) (D : Relation) (r : Bits) : Prop :=
  ∀ i j, i < j → Varies n D i → Varies n D j → NoPin n D i j → r i = r j

theorem pin_start (n : Nat) (D : Relation) : ¬Free n D 0 := by
  rintro ⟨p,hp,e⟩
  rw [hp.1] at e
  contradiction

theorem pin_end (n : Nat) (D : Relation) : ¬Free n D n := by
  rintro ⟨p,hp,e⟩
  rw [hp.2.1] at e
  contradiction

theorem bit_bridge (a b x y u : Bool)
    (h : ((a && true) ^^ (b && y)) = (u && (true ^^ y)))
    (g : ((a && x) ^^ (b && true)) = (u && (x ^^ true))) : a = b := by
  cases a <;> cases b <;> cases x <;> cases y <;> cases u <;> simp_all

theorem free_step (z : Potential n D r c) (h : i < n)
    (a : Free n D i) (b : Free n D (i+1)) : c i = c (i+1) := by
  obtain ⟨p,hp,ep⟩ := a
  obtain ⟨q,hq,eq⟩ := b
  exact bit_bridge _ _ _ _ _ (z i _ _ ⟨h,p,hp,ep,rfl⟩) (z i _ _ ⟨h,q,hq,rfl,eq⟩)

theorem forced_left (z : Potential n D r c) (h : Varies n D i)
    (u : Free n D i) : c i = r i := by
  obtain ⟨hi,p,hp,neq⟩ := h
  have e := z i _ _ ⟨hi,p,hp,rfl,rfl⟩
  cases x : p i <;> cases y : p (i+1) <;> simp [x,y] at neq e
  · exact (free_step z hi u ⟨p,hp,y⟩).trans e
  · exact e

theorem forced_right (z : Potential n D r c) (h : Varies n D i)
    (u : Free n D (i+1)) : c (i+1) = r i := by
  obtain ⟨hi,p,hp,neq⟩ := h
  have e := z i _ _ ⟨hi,p,hp,rfl,rfl⟩
  cases x : p i <;> cases y : p (i+1) <;> simp [x,y] at neq e
  · exact e
  · exact (free_step z hi ⟨p,hp,x⟩ u).symm.trans e

theorem across (z : Potential n D r c) (a : i+1 ≤ j) (b : j ≤ n)
    (f : NoPin n D i j) : c (i+1) = c j := by
  induction j with
  | zero => omega
  | succ j ih =>
    by_cases eq : i = j
    · rw [eq]
    · have h : i < j := by omega
      exact (ih h (by omega) (fun t x y => f t x (by omega))).trans
        (free_step z b (f _ h (by omega)) (f _ (by omega) (Nat.le_refl _)))

theorem grouped_of_potential (z : Potential n D r c) : Grouped n D r := by
  intro i j h v w f
  have k := w.1
  exact (forced_right z v (f _ (Nat.le_refl _) h)).symm.trans
    ((across z h (by omega) f).trans (forced_left z w (f _ h (Nat.le_refl _))))

-- On a path, while the bit is true remember the edge where it most
-- recently rose. All intervening vertices are free, so the edge where
-- it falls has the very same coefficient and cancels the pending charge.
def Invariant (n : Nat) (D : Relation) (r p : Bits) (k : Nat) : Prop :=
  (p k = false → acc r p k = false) ∧
  (p k = true → ∃ u, u < k ∧ Varies n D u ∧ NoPin n D u k ∧ acc r p k = r u)

theorem path_invariant (g : Grouped n D r) (hp : Accepts n D p) (b : i ≤ n) :
    Invariant n D r p i := by
  induction i with
  | zero => simp [Invariant,hp.1,acc]
  | succ i ih =>
    obtain ⟨off,on⟩ := ih (by omega)
    cases s : p i <;> cases t : p (i+1)
    · simp [Invariant,acc,charge,s,t,off s]
    · have h : Varies n D i := ⟨b,p,hp,by simp [s,t]⟩
      have f : NoPin n D i (i+1) := by
        intro k a e
        have eq : k = i+1 := by omega
        rw [eq]
        exact ⟨p,hp,t⟩
      refine ⟨by simp [t], fun _ => ⟨i,Nat.lt_succ_self _,h,f,?_⟩⟩
      simp [acc,charge,off s,s,t]
    · obtain ⟨u,lt,v,f,e⟩ := on s
      have h : Varies n D i := ⟨b,p,hp,by simp [s,t]⟩
      have eq := g u i lt v h f
      simp [Invariant,t,acc,charge,e,eq,s]
    · obtain ⟨u,lt,v,f,e⟩ := on s
      refine ⟨by simp [t], fun _ => ⟨u,by omega,v,?_,?_⟩⟩
      · intro k a d
        by_cases c : k = i+1
        · rw [c]
          exact ⟨p,hp,t⟩
        · exact f k a (by omega)
      · simp [acc,charge,e,s,t]

theorem observable_of_grouped (g : Grouped n D r) : Observable n D r := by
  intro p hp
  exact (path_invariant g hp (Nat.le_refl n)).1 hp.2.1

theorem observable_iff_grouped (h : ∀ i, i < n → D i false false) :
    Observable n D r ↔ Grouped n D r := by
  refine ⟨?_,observable_of_grouped⟩
  intro o
  obtain ⟨c,z⟩ := potentials o h
  exact grouped_of_potential z

end Path28
