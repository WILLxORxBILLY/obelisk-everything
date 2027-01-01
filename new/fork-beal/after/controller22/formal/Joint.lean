import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/- Report 22. A column is a function of attained case and offer. Instantiate
   V with all columns over F₂, product with pointwise multiplication.
   The same proofs work in a general finite-dimensional signal space. -/
set_option autoImplicit false

namespace Controller22

open Module Submodule

variable {F V : Type} [Field F] [AddCommGroup V] [Module F V]

/-- All free signals available after naming one more wire. -/
def adjoin (S : Submodule F V) (x : V) := S ⊔ span F {x}

theorem keep (S : Submodule F V) (x : V) : S ≤ adjoin S x := le_sup_left

theorem fresh (S : Submodule F V) (x : V) : x ∈ adjoin S x := by
  exact (le_sup_right : span F {x} ≤ adjoin S x) (mem_span_singleton_self x)

theorem adjoin_le {S T : Submodule F V} {x : V} (s : S ≤ T) (h : x ∈ T) :
    adjoin S x ≤ T := sup_le s (span_le.mpr (Set.singleton_subset_iff.mpr h))

theorem old {S : Submodule F V} {x : V} (h : x ∈ S) : adjoin S x = S :=
  le_antisymm (adjoin_le le_rfl h) (keep S x)

variable (gate : V → V → V) (R : Submodule F V)

/-- Acyclic program in topological order. A step can use *any* two signals
    in the span after the previous steps. Redundant paid steps are allowed. -/
inductive Run : ℕ → Submodule F V → Prop
  | start : Run 0 R
  | step {n : ℕ} {K : Submodule F V} {x y : V} :
      Run n K → x ∈ K → y ∈ K → Run (n + 1) (adjoin K (gate x y))

/-- O is the span of all demanded fields. One program shares all gates. -/
def Fits (O : Submodule F V) (k : ℕ) : Prop :=
  ∃ n ≤ k, ∃ E : Submodule F V, Run gate R n E ∧ O ≤ E

/-- A test of subspaces and individual products. It does not mention programs. -/
def Grows (E : Submodule F V) : Prop :=
  R ≤ E ∧ ∀ K : Submodule F V, R ≤ K → K < E →
    ∃ x ∈ K, ∃ y ∈ K, gate x y ∈ E ∧ gate x y ∉ K

variable {gate R} {E K O : Submodule F V} {n k : ℕ}

theorem Run.raw (h : Run gate R n E) : R ≤ E := by
  induction h with
  | start => exact le_rfl
  | step _ _ _ ih => exact ih.trans (keep _ _)

/-- Follow a successful program up to its first exit from a proposed trap. -/
theorem Run.escape (h : Run gate R n E) (base : R ≤ K) (miss : ¬ E ≤ K) :
    ∃ x ∈ K, ∃ y ∈ K, gate x y ∈ E ∧ gate x y ∉ K := by
  induction h with
  | start => exact False.elim (miss base)
  | @step n S x y _ hx hy ih =>
    by_cases s : S ≤ K
    · exact ⟨x,s hx,y,s hy,fresh _ _,fun g => miss (adjoin_le s g)⟩
    · obtain ⟨a,ha,b,hb,u,v⟩ := ih s
      exact ⟨a,ha,b,hb,keep _ _ u,v⟩

theorem Run.grows (h : Run gate R n E) : Grows gate R E :=
  ⟨h.raw, fun _ a b => h.escape a b.not_ge⟩

theorem Fits.same (h : Fits gate R O k) {R' O' : Submodule F V}
    (raw : R = R') (joint : R ⊔ O = R' ⊔ O') : Fits gate R' O' k := by
  subst R'
  obtain ⟨i,u,W,s,t⟩ := h
  exact ⟨i,u,W,s,le_sup_right.trans (joint ▸ sup_le s.raw t : R ⊔ O' ≤ W)⟩

theorem recode {R' O' : Submodule F V} (raw : R = R')
    (joint : R ⊔ O = R' ⊔ O') :
    Fits gate R O k ↔ Fits gate R' O' k :=
  ⟨fun h => h.same raw joint, fun h => h.same raw.symm joint.symm⟩

section Finite

variable [FiniteDimensional F V]

theorem adjoin_rank {x : V} (h : x ∉ K) :
    finrank F (adjoin K x) = finrank F K + 1 := by
  exact Submodule.finrank_sup_span_singleton h

theorem Run.bound (h : Run gate R n E) :
    finrank F E ≤ finrank F R + n := by
  induction h with
  | start => simp
  | @step n S x y _ _ _ ih =>
    by_cases g : gate x y ∈ S
    · rw [old g]
      omega
    · rw [adjoin_rank g]
      omega

theorem joint_lower (h : Fits gate R O k) :
    finrank F (R ⊔ O : Submodule F V) ≤ finrank F R + k := by
  obtain ⟨i,u,W,s,t⟩ := h
  exact (finrank_mono (sup_le s.raw t)).trans
    (s.bound.trans (Nat.add_le_add_left u _))

/-- Starting from any already reached intermediate bank inside E, *any*
    productive step staying inside E is safe when Grows holds. -/
theorem Grows.complete (g : Grows gate R E) (r : Run gate R n K) (sub : K ≤ E) :
    ∃ i, Run gate R i E ∧ i + finrank F K = n + finrank F E := by
  suffices ∀ d : ℕ, ∀ {c : ℕ} {T : Submodule F V}, Run gate R c T → T ≤ E →
      finrank F E ≤ finrank F T + d →
      ∃ i, Run gate R i E ∧ i + finrank F T = c + finrank F E from
    this (finrank F E) r sub (Nat.le_add_left _ _)
  intro d
  induction d with
  | zero =>
    intro c T t h u
    rw [Nat.add_zero] at u
    have eq := Submodule.eq_of_le_of_finrank_le h u
    subst T
    exact ⟨c,t,rfl⟩
  | succ d ih =>
    intro c T t h u
    by_cases eq : T = E
    · subst T
      exact ⟨c,t,rfl⟩
    obtain ⟨a,ha,b,hb,w,p⟩ := g.2 T t.raw (lt_of_le_of_ne h eq)
    have next : Run gate R (c+1) (adjoin T (gate a b)) := .step t ha hb
    have f := adjoin_rank p
    obtain ⟨i,v,l⟩ := ih next (adjoin_le h w) (by omega)
    exact ⟨i,v,by omega⟩

theorem endpoint :
    Grows gate R E ↔ Run gate R (finrank F E - finrank F R) E := by
  constructor
  · intro h
    obtain ⟨i,u,e⟩ := h.complete .start h.1
    rwa [show finrank F E - finrank F R = i by omega]
  · exact Run.grows

theorem price :
    Fits gate R O k ↔
      ∃ W : Submodule F V, R ⊔ O ≤ W ∧ Grows gate R W ∧
        finrank F W - finrank F R ≤ k := by
  constructor
  · rintro ⟨i,u,W,s,t⟩
    have b := s.bound
    exact ⟨W,sup_le s.raw t,s.grows,by omega⟩
  · rintro ⟨W,u,g,b⟩
    exact ⟨_,b,W,endpoint.mp g,le_sup_right.trans u⟩

theorem extra (d : ℕ) :
    Fits gate R O (finrank F (R ⊔ O : Submodule F V) - finrank F R + d) ↔
      ∃ W : Submodule F V, R ⊔ O ≤ W ∧ Grows gate R W ∧
        finrank F W ≤ finrank F (R ⊔ O : Submodule F V) + d := by
  rw [price]
  have u := finrank_mono (le_sup_left : R ≤ (R ⊔ O : Submodule F V))
  constructor
  · rintro ⟨W,a,b,c⟩
    exact ⟨W,a,b,by omega⟩
  · rintro ⟨W,a,b,c⟩
    exact ⟨W,a,b,by omega⟩

theorem tight :
    Fits gate R O (finrank F (R ⊔ O : Submodule F V) - finrank F R) ↔
    Grows gate R (R ⊔ O) := by
  rw [← Nat.add_zero (finrank F _ - finrank F _),extra]
  constructor
  · rintro ⟨W,s,h,e⟩
    have eq := Submodule.eq_of_le_of_finrank_le s (by simpa using e)
    rwa [eq]
  · exact fun g => ⟨_,le_rfl,g,by simp⟩

theorem trap (raw : R ≤ K) (proper : K < R ⊔ O)
    (stuck : ∀ x ∈ K, ∀ y ∈ K, gate x y ∈ R ⊔ O → gate x y ∈ K)
    (h : Fits gate R O k) :
    finrank F (R ⊔ O : Submodule F V) - finrank F R < k := by
  by_contra! u
  obtain ⟨i,v,W,s,t⟩ := h
  have r : Fits gate R O (finrank F (R ⊔ O : Submodule F V) - finrank F R) :=
    ⟨i,v.trans u,W,s,t⟩
  obtain ⟨x,a,y,b,g,p⟩ := (tight.mp r).2 K raw proper
  exact p (stuck x a y b g)

end Finite

section Affine

variable {I : Type} [Fintype I] {a b : I → V}

/-- A family of linear combinations with per-wire corrections in the common bank.
    Corrections may include a constant exactly when it is actually available. -/
def Encode (S : Submodule F V) (before after : I → V) : Prop :=
  ∀ i, ∃ w : I → F, after i - ∑ j, w j • before j ∈ S

def withFields (S : Submodule F V) (f : I → V) :=
  S ⊔ span F (Set.range f)

theorem Encode.le (d : Encode R a b) : withFields R b ≤ withFields R a := by
  refine sup_le le_sup_left (span_le.mpr ?_)
  rintro _ ⟨i,rfl⟩
  obtain ⟨u,h⟩ := d i
  have t : ∑ j, u j • a j ∈ withFields R a := by
    apply Submodule.sum_mem
    intro j _
    exact (withFields R a).smul_mem (u j)
      ((le_sup_right : span F (Set.range a) ≤ withFields R a)
        (subset_span (Set.mem_range_self j)))
  simpa using (withFields R a).add_mem
    ((le_sup_left : R ≤ withFields R a) h) t

theorem same_fields (u : Encode R a b) (v : Encode R b a) :
    withFields R a = withFields R b :=
  le_antisymm v.le u.le

/-- Common input field R (e.g. current grade, one-hot offers, explicit unit).
    Common output fields O (e.g. acceptance, next grade, terminal and sign).
    The recoded private part can differ by affine combinations of these fields. -/
theorem affine_price {J : Type} [Fintype J] {y z : J → V}
    (input : Encode R a b) (uninput : Encode R b a)
    (output : Encode (withFields R a ⊔ O) y z)
    (unoutput : Encode (withFields R a ⊔ O) z y) :
    Fits gate (withFields R a) (withFields O y) k ↔
    Fits gate (withFields R b) (withFields O z) k := by
  have s := same_fields input uninput
  refine recode s ?_
  rw [← s]
  change withFields R a ⊔ (O ⊔ span F (Set.range y)) =
    withFields R a ⊔ (O ⊔ span F (Set.range z))
  rw [← sup_assoc,← sup_assoc]
  exact same_fields output unoutput

end Affine

section Search

/-- A proper intermediate bank with no productive step inside T. -/
def Stuck (gate : V → V → V) (R T K : Submodule F V) : Prop :=
  R ≤ K ∧ K < T ∧ ∀ x ∈ K, ∀ y ∈ K, gate x y ∈ T → gate x y ∈ K

variable {T : Submodule F V}

/-- No special order or canonical choice of trap is required. -/
theorem blocking (sub : R ≤ T) (g : ¬ Grows gate R T) :
    ∃ S, Stuck gate R T S := by
  by_contra! u
  apply g
  refine ⟨sub,?_⟩
  intro S s t
  by_contra! b
  exact u S ⟨s,t,b⟩

/-- Every solution must leave a trap by a product outside the target bank.
    This enlarges the objective. It never gives the product as a raw input. -/
theorem restart (s : Stuck gate R T K) :
    Fits gate R T k ↔
      ∃ x ∈ K, ∃ y ∈ K, gate x y ∉ T ∧ Fits gate R (adjoin T (gate x y)) k := by
  constructor
  · rintro ⟨i,u,W,h,t⟩
    have miss : ¬ W ≤ K := fun w => s.2.1.not_ge (t.trans w)
    obtain ⟨x,a,y,b,g,v⟩ := h.escape s.1 miss
    exact ⟨x,a,y,b,fun z => v (s.2.2 x a y b z),i,u,W,h,adjoin_le t g⟩
  · rintro ⟨x,_,y,_,_,i,u,W,h,t⟩
    exact ⟨i,u,W,h,(keep _ _).trans t⟩

/-- Distinct products in the same coset modulo the target bank give one branch. -/
theorem same_coset {a b : V} (h : a - b ∈ T) :
    adjoin T a = adjoin T b := by
  have c : b - a ∈ T := by simpa using T.neg_mem h
  apply le_antisymm
  · apply adjoin_le (keep T b)
    simpa using (adjoin T b).add_mem (keep _ _ h) (fresh T b)
  · apply adjoin_le (keep T a)
    simpa using (adjoin T a).add_mem (keep _ _ c) (fresh T a)

/-- Bounded-depth search above rank. The search branches on a trapped
    subspace, then on only products of that subspace outside the target. -/
inductive Search (gate : V → V → V) (R : Submodule F V) :
    Submodule F V → ℕ → Prop
  | done {S : Submodule F V} {d : ℕ} : Grows gate R S → Search gate R S d
  | branch {S B : Submodule F V} {d : ℕ} {x y : V} :
      Stuck gate R S B → x ∈ B → y ∈ B → gate x y ∉ S →
      Search gate R (adjoin S (gate x y)) d → Search gate R S (d+1)

variable [FiniteDimensional F V]

theorem Search.sound {d : ℕ} (h : Search gate R T d) :
    Fits gate R T (finrank F T - finrank F R + d) := by
  induction h with
  | @done S d g =>
    exact ⟨_,Nat.le_add_right _ _,S,endpoint.mp g,le_rfl⟩
  | @branch S B d x y s a b p _ ih =>
    rw [adjoin_rank p] at ih
    have m := finrank_mono (s.1.trans s.2.1.le)
    rw [show finrank F S - finrank F R + (d + 1) =
      finrank F S + 1 - finrank F R + d by omega]
    exact (restart s).mpr ⟨x,a,y,b,p,ih⟩

theorem search {d : ℕ} (sub : R ≤ T) :
    Fits gate R T (finrank F T - finrank F R + d) ↔ Search gate R T d := by
  refine ⟨?_,Search.sound⟩
  induction d generalizing T with
  | zero =>
    intro h
    rw [Nat.add_zero] at h
    have q := sup_eq_right.mpr sub
    have g : Grows gate R (R ⊔ T) := tight.mp (by rwa [q])
    rw [q] at g
    exact .done g
  | succ d ih =>
    intro h
    by_cases g : Grows gate R T
    · exact .done g
    obtain ⟨S,s⟩ := blocking sub g
    obtain ⟨x,a,y,b,p,v⟩ := (restart s).mp h
    refine .branch s a b p (ih (sub.trans (keep _ _)) ?_)
    have m := finrank_mono sub
    rw [adjoin_rank p]
    rwa [show finrank F T + 1 - finrank F R + d =
      finrank F T - finrank F R + (d+1) by omega]

end Search


section Transport

variable {V' : Type} [AddCommGroup V'] [Module F V'] {gate' : V' → V' → V'}
    {R' O' : Submodule F V'} (L : V →ₗ[F] V')

/-- Pull each charged gate through a signal map preserving multiplication.
    Replicating or permuting test rows is the intended concrete instance. -/
theorem Run.lift (r : Run gate R n E)
    (mul : ∀ x y, L (gate x y) = gate' (L x) (L y))
    (raw : R ≤ R'.comap L) :
    ∃ W, Run gate' R' n W ∧ E ≤ W.comap L := by
  induction r with
  | start => exact ⟨_,.start,raw⟩
  | @step _ S x y _ a b ih =>
    obtain ⟨W,v,h⟩ := ih
    refine ⟨adjoin W (gate' (L x) (L y)),.step v (h a) (h b),?_⟩
    refine adjoin_le (fun _ u => keep W _ (h u)) ?_
    change L (gate x y) ∈ adjoin W (gate' (L x) (L y))
    rw [mul]
    exact fresh _ _

theorem Fits.transport (h : Fits gate R O k)
    (mul : ∀ x y, L (gate x y) = gate' (L x) (L y))
    (raw : R ≤ R'.comap L) (out : O' ≤ R' ⊔ O.map L) :
    Fits gate' R' O' k := by
  obtain ⟨i,u,W,v,b⟩ := h
  obtain ⟨W',t,p⟩ := v.lift L mul raw
  exact ⟨i,u,W',t,out.trans (sup_le t.raw (Submodule.map_le_iff_le_comap.mpr (b.trans p)))⟩

/-- One direction of symmetry pruning. Apply again with an inverse to get
    equivalence. Under a chart transformation a branch may shift by a target. -/
theorem orbit {T : Submodule F V} {a b : V} (f : V →ₗ[F] V)
    (mul : ∀ x y, f (gate x y) = gate (f x) (f y))
    (raw : R ≤ R.comap f) (back : T ≤ T.map f)
    (shift : b - f a ∈ T) (h : Fits gate R (adjoin T a) k) :
    Fits gate R (adjoin T b) k := by
  apply h.transport f mul raw
  rw [same_coset shift]
  apply le_trans _ le_sup_right
  exact adjoin_le (back.trans (Submodule.map_mono (keep T a)))
    (Submodule.mem_map.mpr ⟨a,fresh T a,rfl⟩)

end Transport

section Denial

variable {X A : Type}

/-- All available raw columns are in Q, as is every single paid product
    of two raw columns. For the Boolean cut take Q to be degree at most two.
    A view may have extra terminal flags on an identified subset `pole`. -/
theorem denial_cut
    (raw view Q : Submodule F (X × A → F))
    (G : (X × A → F) → Prop)
    (anchor pole : X → Prop) (deny : X → A → Prop) (b : A)
    (low : raw ≤ Q)
    (decompose : ∀ f ∈ view, ∃ r ∈ raw, ∃ t : X → F,
      (∀ x, ¬ pole x → t x = 0) ∧
      (∀ x a, deny x a → f (x,a) = r (x,a) + t x))
    (here : ∀ x, pole x → anchor x)
    (blocked : ∀ x, anchor x → deny x b)
    (some : ∀ x, ∃ a, deny x a)
    (dist₂ : ∀ f ∈ Q, (∀ x, anchor x → ¬ pole x → f (x,b) = 0) →
      ∀ x, anchor x → f (x,b) = 0)
    (dist₁ : ∀ f ∈ Q, (∀ x a, deny x a → f (x,a) = 0) →
      ∀ x, anchor x → ∀ a, f (x,a) = f (x,b))
    (reduce : ∀ f ∈ Q, (∀ x, anchor x → ∀ a, f (x,a) = f (x,b)) → G f)
    (connect : ∀ f, G f → (∀ x a c, deny x a → deny x c → f (x,a) = f (x,c)) →
      ∀ x a c, f (x,a) = f (x,c)) :
    view ⊓ Q ≤ raw := by
  intro f hm
  obtain ⟨r,h,t,zero,s⟩ := decompose f hm.1
  have m : f - r ∈ Q := Q.sub_mem hm.2 (low h)
  have eq (x : X) (a : A) (w : deny x a) : (f-r) (x,a) = t x := by
    simp [s x a w]
  have z := dist₂ _ m (fun x v p => (eq x b (blocked x v)).trans (zero x p))
  have all (x : X) : t x = 0 := by
    by_cases p : pole x
    · rw [← eq x b (blocked x (here x p))]
      exact z x (here x p)
    · exact zero x p
  have u (x : X) (a : A) (d : deny x a) : (f-r) (x,a) = 0 :=
    (eq x a d).trans (all x)
  have v := connect _ (reduce _ m (dist₁ _ m u))
    (fun x a c d e => (u x a d).trans (u x c e).symm)
  have k : f-r = 0 := by
    funext p
    obtain ⟨x,a⟩ := p
    obtain ⟨c,d⟩ := some x
    exact (v x a c).trans (u x c d)
  rwa [sub_eq_zero.mp k]

/-- From a no-new-quadratic certificate to strictness of the rank bound. -/
theorem strict_lower [FiniteDimensional F V]
    (Q : Submodule F V) (w : R < R ⊔ O)
    (prod : ∀ x ∈ R, ∀ y ∈ R, gate x y ∈ Q)
    (q : (R ⊔ O) ⊓ Q ≤ R) (fit : Fits gate R O k) :
    finrank F (R ⊔ O : Submodule F V) - finrank F R < k :=
  trap le_rfl w (fun x h y j m => q ⟨m,prod x h y j⟩) fit

end Denial

#print axioms denial_cut
#print axioms strict_lower
#print axioms Run.raw
#print axioms Run.escape
#print axioms Run.grows
#print axioms Run.bound
#print axioms joint_lower
#print axioms Grows.complete
#print axioms endpoint
#print axioms price
#print axioms extra
#print axioms tight
#print axioms trap
#print axioms recode
#print axioms Encode.le
#print axioms same_fields
#print axioms affine_price
#print axioms blocking
#print axioms restart
#print axioms same_coset
#print axioms Search.sound
#print axioms search
#print axioms Run.lift
#print axioms Fits.transport
#print axioms orbit
end Controller22
