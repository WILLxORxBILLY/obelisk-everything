import Std

/- One expression at a physical site sees a fixed set of ports on the actual
   simultaneous trials. A nullary instruction exists only when declared.
   No row names, hidden free bits or table selector occur in the syntax. -/
namespace Terms
set_option autoImplicit false

structure Basis where
  symbol : Type
  arity : symbol → Nat
  op : ∀ g : symbol, (Fin (arity g) → Bool) → Bool

inductive Wire (A : Basis) (P : Type) where
  | pin (p : P)
  | node (g : A.symbol) (arg : Fin (A.arity g) → Wire A P)

variable {A : Basis} {P I J : Type}

abbrev Columns (P I : Type) := P → I → Bool
abbrev Relation (I : Type) := (I → Bool) → Prop

def run (x : Columns P I) : Wire A P → I → Bool
  | .pin p, i => x p i
  | .node g arg, i => A.op g (fun j => run x (arg j) i)

def Built (A : Basis) (x : Columns P I) (y : I → Bool) : Prop :=
  ∃ t : Wire A P, run x t = y

def Closed (A : Basis) (R : Relation J) : Prop :=
  ∀ (g : A.symbol) (a : Fin (A.arity g) → J → Bool),
    (∀ j, R (a j)) → R (fun i => A.op g (fun j => a j i))

variable {x : Columns P I} {f g : I → Bool}

theorem pin (p : P) : Built A x (x p) := ⟨.pin p, rfl⟩

theorem generated (A : Basis) (x : Columns P I) : Closed A (Built A x) := by
  intro sym args h
  unfold Built at h
  let ts := fun j => Classical.choose (h j)
  have spec : ∀ j, run x (ts j) = args j := fun j => Classical.choose_spec (h j)
  refine ⟨.node sym ts, ?_⟩
  funext i
  simp only [run, spec]

theorem transports (h : Built A x f) (ρ : J → I) (R : Relation J)
    (invariant : Closed A R) (inputs : ∀ p, R (x p ∘ ρ)) : R (f ∘ ρ) := by
  obtain ⟨t,rfl⟩ := h
  induction t with
  | pin p => exact inputs p
  | node sym args ih => exact invariant sym (fun j => run x (args j) ∘ ρ) ih

/-- Partial-domain interpolation. One relation on all the actual rows already
    detects every obstruction. Restricted/repeated rows are also sound. -/
theorem invariant_iff : Built A x f ↔
    ∀ R : Relation I, Closed A R → (∀ p, R (x p)) → R f := by
  constructor
  · intro h R cl ins
    exact transports h id R cl ins
  · intro h
    exact h _ (generated A x) pin

/-- A trial includes all aliases. Only the actual named wires enter the term. -/
def Factors (x : Columns P I) (f : I → Bool) :=
  ∀ i j, (∀ p, x p i = x p j) → f i = f j

theorem necessary (h : Built A x f) : Factors x f := by
  intro i j eq
  apply invariant_iff.mp h (fun v => v i = v j) _ eq
  intro op args ok
  exact congrArg (A.op op) (funext ok)

/-- The same labeling and port choices c are used on every site, including
    the unique decoder, initialization and any required restoration. -/
structure Network where
  code : Type
  permitted : code → Prop
  site : Type
  gates : site → Basis
  rows : site → Type
  ports : site → Type
  goals : site → Type
  input : code → ∀ b, Columns (ports b) (rows b)
  demand : code → ∀ b, Columns (goals b) (rows b)

def Machine (N : Network) := ∀ b, N.goals b → Wire (N.gates b) (N.ports b)

def Solves (N : Network) :=
  ∃ c, N.permitted c ∧ ∃ t : Machine N,
    ∀ b k, run (N.input c b) (t b k) = N.demand c b k

theorem joint (N : Network) : Solves N ↔
    ∃ c, N.permitted c ∧ ∀ b, ∀ R : Relation (N.rows b),
      Closed (N.gates b) R → (∀ p, R (N.input c b p)) →
        ∀ k, R (N.demand c b k) := by
  constructor
  · rintro ⟨c, legal, t, ok⟩
    exact ⟨c,legal,fun b R cl inputs k =>
      invariant_iff.mp ⟨t b k, ok b k⟩ R cl inputs⟩
  · rintro ⟨c, legal, ok⟩
    have existsTerms : ∀ b k, ∃ t : Wire (N.gates b) (N.ports b),
        run (N.input c b) t = N.demand c b k :=
      fun b k => invariant_iff.mpr (fun R cl ins => ok b R cl ins k)
    let terms : Machine N := fun b k => Classical.choose (existsTerms b k)
    have spec : ∀ b k, run (N.input c b) (terms b k) = N.demand c b k :=
      fun b k => Classical.choose_spec (existsTerms b k)
    exact ⟨c, legal, terms, spec⟩

/-- Zero is essential if zero answers are demanded. Directed filtering and
    disjunction are used only on attainable columns. -/
structure Filters (A : Basis) (x : Columns P I) : Prop where
  zero : Built A x (fun _ => false)
  join : ∀ {u v}, Built A x u → Built A x v → Built A x (fun i => u i || v i)
  keep : ∀ {u v}, Built A x u → Built A x v → Built A x (fun i => u i && v i)
  drop : ∀ {u v}, Built A x u → Built A x v → Built A x (fun i => u i && !(v i))

/-- At a positive trial some term must be able to turn on. -/
def Lit (A : Basis) (x : Columns P I) (f : I → Bool) : Prop :=
  ∀ i, f i = true → ∃ a, Built A x a ∧ a i = true

theorem separate (ops : Filters A x) (fact : Factors x f) (lit : Lit A x f)
    (i : I) (hi : f i = true) (rows : List I) :
    ∃ a, Built A x a ∧ a i = true ∧ ∀ j ∈ rows, f j = false → a j = false := by
  induction rows with
  | nil =>
    obtain ⟨a,b,t⟩ := lit i hi
    exact ⟨a,b,t,by simp⟩
  | cons k rows ih =>
    obtain ⟨a,b,t,h⟩ := ih
    cases hk : f k with
    | true =>
      refine ⟨a,b,t,?_⟩
      intro j hj ez
      rcases List.mem_cons.mp hj with rfl|mem
      · simp [hk] at ez
      · exact h j mem ez
    | false =>
      have diff : ∃ p, x p i ≠ x p k := by
        apply Classical.byContradiction
        intro ne
        have eq := fact i k (fun p => Classical.byContradiction (fun no => ne ⟨p,no⟩))
        simp [hi,hk] at eq
      obtain ⟨p,ne⟩ := diff
      cases pi : x p i with
      | true =>
        have pk : x p k = false := by cases e : x p k <;> simp_all
        refine ⟨_,ops.keep b (pin p),by simp [pi,t],?_⟩
        intro j hj ez
        rcases List.mem_cons.mp hj with rfl|mem
        · simp [pk]
        · simp [h j mem ez]
      | false =>
        have pk : x p k = true := by cases e : x p k <;> simp_all
        refine ⟨_,ops.drop b (pin p),by simp [pi,t],?_⟩
        intro j hj ez
        rcases List.mem_cons.mp hj with rfl|mem
        · simp [pk]
        · simp [h j mem ez]

theorem finite_filters (ops : Filters A x)
    (rows : List I) (allRows : ∀ i, i ∈ rows) :
    Built A x f ↔ Factors x f ∧ Lit A x f := by
  constructor
  · intro h
    exact ⟨necessary h,fun _ ok => ⟨_,h,ok⟩⟩
  · rintro ⟨fact,lit⟩
    have sub (indices : List I) : ∃ a, Built A x a ∧
        (∀ j, f j = false → a j = false) ∧ ∀ j ∈ indices, f j = true → a j = true := by
      induction indices with
      | nil => exact ⟨_,ops.zero,fun _ _ => rfl,by simp⟩
      | cons k tail ih =>
        obtain ⟨a,b,h,z⟩ := ih
        cases hk : f k with
        | true =>
          obtain ⟨d,w,e,ok⟩ := separate ops fact lit k hk rows
          refine ⟨_,ops.join b w,?_,?_⟩
          · intro j no
            simp [h j no,ok j (allRows j) no]
          · intro j hj yes
            rcases List.mem_cons.mp hj with rfl|mem
            · simp [e]
            · simp [z j mem yes]
        | false =>
          refine ⟨_,b,h,?_⟩
          intro j hj yes
          rcases List.mem_cons.mp hj with rfl|mem
          · simp [hk] at yes
          · exact z j mem yes
    obtain ⟨a,b,h,z⟩ := sub rows
    have eq : a = f := by
      funext i
      cases e : f i with
      | false => exact h i e
      | true => exact z i (allRows i) e
    exact eq ▸ b

/-- D7 basis with no supplied constants. -/
abbrev d7 : Basis where
  symbol := Bool
  arity _ := 2
  op g a := if g then a 0 && a 1 else a 0 ^^ a 1

def two (a b : I → Bool) : Fin 2 → I → Bool :=
  fun i => if i.val = 0 then a else b

theorem pair {R : Relation I} (a b : I → Bool) (ha : R a) (hb : R b) :
    ∀ j, R (two a b j) := by
  intro j
  unfold two
  split <;> assumption

theorem xorWire (a : Built d7 x f) (b : Built d7 x g) :
    Built d7 x (fun i => f i ^^ g i) :=
  generated d7 x false (two f g) (pair f g a b)
theorem andWire (a : Built d7 x f) (b : Built d7 x g) :
    Built d7 x (fun i => f i && g i) :=
  generated d7 x true (two f g) (pair f g a b)

theorem d7_filters (p : P) : Filters d7 x := by
  constructor
  · simpa using xorWire (x:=x) (pin p) (pin p)
  · intro u v a b
    have e : (fun i => u i || v i) = fun i => (u i ^^ v i) ^^ (u i && v i) := by
      funext i
      cases u i <;> cases v i <;> rfl
    rw [e]
    exact xorWire (xorWire a b) (andWire a b)
  · exact fun a b => andWire a b
  · intro u v a b
    have e : (fun i => u i && !(v i)) = fun i => u i ^^ (u i && v i) := by
      funext i
      cases u i <;> cases v i <;> rfl
    rw [e]
    exact xorWire a (andWire a b)

def Dark (x : Columns P I) (f : I → Bool) :=
  ∀ i, (∀ p, x p i = false) → f i = false

theorem dark_necessary (b : Built d7 x f) : Dark x f := by
  intro i h
  apply invariant_iff.mp b (fun v => v i = false) _ h
  intro op args ok
  change ∀ j, args j i = false at ok
  cases op
  · change (args (0 : Fin 2) i ^^ args (1 : Fin 2) i) = false
    rw [ok,ok]; rfl
  · change (args (0 : Fin 2) i && args (1 : Fin 2) i) = false
    rw [ok,ok]; rfl

theorem d7_exact (p : P) (rows : List I) (allRows : ∀ i, i ∈ rows) :
    Built d7 x f ↔ Factors x f ∧ Dark x f := by
  constructor
  · intro b
    exact ⟨necessary b,dark_necessary b⟩
  · rintro ⟨fact,dark⟩
    apply (finite_filters (d7_filters p) rows allRows).mpr
    refine ⟨fact,?_⟩
    intro i yes
    have pos : ∃ q, x q i = true := by
      apply Classical.byContradiction
      intro no
      have zero := dark i (fun q => by
        cases e : x q i with
        | false => rfl
        | true => exact False.elim (no ⟨_,e⟩))
      simp [zero] at yes
    obtain ⟨q,h⟩ := pos
    exact ⟨_,pin q,h⟩

theorem d7_no_pin (t : Wire d7 Empty) : False := by
  induction t with
  | pin p => exact nomatch p
  | node op args ih => exact ih ⟨0,Nat.succ_pos 1⟩

theorem d7_universal (p : P) (rows : List I) (allRows : ∀ i, i ∈ rows) :
    (∀ y, Factors x y → Built d7 x y) ↔
    (∀ i, ∃ j, x j i = true) := by
  constructor
  · intro h i
    have b := h (fun _ => true) (fun _ _ _ => rfl)
    apply Classical.byContradiction
    intro none
    have zero := dark_necessary b i (fun u => by
      cases e : x u i with
      | false => rfl
      | true => exact False.elim (none ⟨u,e⟩))
    contradiction
  · intro lit y fact
    apply (d7_exact p rows allRows).mpr
    refine ⟨fact,fun i no => ?_⟩
    obtain ⟨u,h⟩ := lit i
    simp [no] at h

/-- The universal test over finite supports with at least one input.
    Inputs are the two projection wires, no free constants. -/
def nandRows : Columns Bool (Bool × Bool) :=
  fun p z => if p then z.1 else z.2
def nandGoal (z : Bool × Bool) := !(z.1 && z.2)
def Nand (A : Basis) := Built A nandRows nandGoal

theorem nandWire (n : Nand A) (a : Built A x f) (b : Built A x g) :
    Built A x (fun i => !(f i && g i)) := by
  apply transports n (fun i => (f i,g i)) _ (generated A x)
  intro p
  cases p
  · exact b
  · exact a

theorem invWire (n : Nand A) (a : Built A x f) :
    Built A x (fun i => !(f i)) := by
  simpa using nandWire n a a

theorem meetWire (n : Nand A) (a : Built A x f) (b : Built A x g) :
    Built A x (fun i => f i && g i) := by
  simpa using invWire n (nandWire n a b)

theorem nandOne (n : Nand A) (p : P) : Built A x (fun _ => true) := by
  have e : (fun i => !(x p i && !(x p i))) = fun _ => true := by
    funext i
    cases x p i <;> rfl
  rw [← e]
  exact nandWire n (pin p) (invWire n (pin p))

theorem nandFilters (n : Nand A) (p : P) : Filters A x := by
  constructor
  · exact invWire n (nandOne n p)
  · intro u v a b
    have e : (fun i => u i || v i) = fun i => !(!(u i) && !(v i)) := by
      funext i
      cases u i <;> cases v i <;> rfl
    rw [e]
    exact nandWire n (invWire n a) (invWire n b)
  · exact fun a b => meetWire n a b
  · exact fun a b => meetWire n a (invWire n b)

def Complete (A : Basis) : Prop :=
  ∀ (P I : Type), Nonempty P → ∀ rows : List I, (∀ i, i ∈ rows) →
    ∀ (x : Columns P I) (f : I → Bool), Factors x f → Built A x f

theorem complete_iff_nand : Complete A ↔ Nand A := by
  constructor
  · intro h
    apply h Bool (Bool × Bool) ⟨false⟩
      [(false,false),(false,true),(true,false),(true,true)]
    · rintro ⟨a,b⟩; cases a <;> cases b <;> simp
    · intro i j eq
      have e : i = j := Prod.ext (eq true) (eq false)
      exact congrArg nandGoal e
  · rintro n P I ⟨p⟩ rows allRows x f fact
    apply (finite_filters (nandFilters n p) rows allRows).mpr
    exact ⟨fact,fun _ _ => ⟨_,nandOne n p,rfl⟩⟩
end Terms
#print axioms Terms.generated
#print axioms Terms.transports
#print axioms Terms.invariant_iff
#print axioms Terms.necessary
#print axioms Terms.joint
#print axioms Terms.finite_filters
#print axioms Terms.d7_exact
#print axioms Terms.d7_no_pin
#print axioms Terms.d7_universal
#print axioms Terms.complete_iff_nand
