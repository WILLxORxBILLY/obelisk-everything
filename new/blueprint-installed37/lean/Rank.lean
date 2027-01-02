import Std

namespace Installed37

/- E contains the legal transitions with indistinguishable replies.
   D says *some* legal transition exposes a difference.
   Z permits an explicit stop, even where other moves exist. -/
abbrev Edges (S : Type) := S → S → Prop

variable {S : Type} {E : Edges S} {x u v : S} {D Z : S → Prop}

inductive Reach (E : Edges S) (x : S) : S → Prop
| start : Reach E x x
| step {u v : S} : Reach E x u → E u v → Reach E x v

def Span (E : Edges S) (u : S) : Nat → Prop
  | 0 => True
  | n+1 => ∃ v, E u v ∧ Span E v n

def Infinite (E : Edges S) (x : S) : Prop :=
  ∃ f : Nat → S, f 0 = x ∧ ∀ i, E (f i) (f (i+1))

def QuietEnd (E : Edges S) (D Z : S → Prop) (u : S) : Prop :=
  Z u ∨ (¬ D u ∧ ¬ ∃ v, E u v)

def Inevitable (E : Edges S) (D Z : S → Prop) (x : S) : Prop :=
  ¬ Infinite E x ∧ ¬ ∃ u, Reach E x u ∧ QuietEnd E D Z u

def Live (E : Edges S) (D Z : S → Prop) (x : S) : Prop :=
  ∀ u, Reach E x u → ¬ Z u ∧ (D u ∨ ∃ v, E u v)

def Ranking (E : Edges S) (x : S) (r : S → Nat) : Prop :=
  ∀ u, Reach E x u → 0 < r u ∧ ∀ v, E u v → r v < r u

def Tight (E : Edges S) (x : S) (r : S → Nat) : Prop :=
  ∀ u, Reach E x u → ∀ n, Span E u n ↔ n < r u

theorem shrink {n : Nat} (p : Span E u (n+1)) : Span E u n := by
  induction n generalizing u with
  | zero => trivial
  | succ k ih =>
    obtain ⟨v,a,b⟩ := p
    exact ⟨v,a,ih b⟩

theorem shorter {n k : Nat} (p : Span E u n) (h : k ≤ n) : Span E u k := by
  induction h with
  | refl => exact p
  | step _ ih => exact ih (shrink p)

theorem lift (h : Reach E x u) (k : Nat) (p : Span E u k) : Span E x k := by
  induction h with
  | start => exact p
  | step _ e ih => exact ih (shrink ⟨_,e,p⟩)

-- If all reachable states with k surviving steps have k+1, a stationary
-- adversary keeps the run in the same level for ever.
theorem stable {k : Nat} (a : Span E x k)
    (b : ∀ u, Reach E x u → Span E u k → Span E u (k+1)) : Infinite E x := by
  let V := {u : S // Reach E x u ∧ Span E u k}
  have move : ∀ u : V, ∃ v : V, E u.val v.val := by
    intro u
    obtain ⟨v,e,p⟩ := b _ u.property.1 u.property.2
    exact ⟨⟨v,.step u.property.1 e,p⟩,e⟩
  obtain ⟨g,hg⟩ := Classical.axiomOfChoice move
  let f : Nat → V := Nat.rec ⟨x,.start,a⟩ (fun _ u => g u)
  exact ⟨fun i => (f i).val, rfl, fun i => hg (f i)⟩

open Classical in
noncomputable def level (E : Edges S) (L : List S) (k : Nat) : List S :=
  L.filter fun u => decide (Span E u k)

theorem member {L : List S} {k : Nat} :
    u ∈ level E L k ↔ u ∈ L ∧ Span E u k := by
  simp [level]

theorem fall (L : List S) (cover : ∀ u, Reach E x u → u ∈ L)
    (no : ¬ Infinite E x) {k : Nat} (a : Span E x k) :
    (level E L (k+1)).length < (level E L k).length := by
  classical
  have w : ∃ u, Reach E x u ∧ Span E u k ∧ ¬ Span E u (k+1) := by
    apply Classical.byContradiction
    intro deny
    apply no
    apply stable a
    intro u hu pu
    exact Classical.byContradiction (fun nu => deny ⟨u,hu,pu,nu⟩)
  obtain ⟨u,hu,pu,nu⟩ := w
  have same : level E L (k+1) =
      (level E L k).filter (fun v => decide (Span E v (k+1))) := by
    unfold level
    rw [List.filter_filter]
    apply congrArg (fun p => L.filter p)
    funext v
    by_cases hv : Span E v (k+1)
    · simp [hv,shrink hv]
    · simp [hv]
  rw [same]
  exact List.length_filter_lt_length_iff_exists.mpr
    ⟨u,member.mpr ⟨cover _ hu,pu⟩,by simpa using nu⟩

theorem bound (L : List S) (cover : ∀ u, Reach E x u → u ∈ L)
    (no : ¬ Infinite E x) {k : Nat} (a : Span E x k) : k < L.length := by
  have count : (level E L k).length + k ≤ L.length := by
    induction k with
    | zero => exact List.length_filter_le _ _
    | succ n ih =>
      have h := shrink a
      have l := fall L cover no h
      have t := ih h
      omega
  have e : x ∈ level E L k := member.mpr ⟨cover _ .start,a⟩
  have p := List.length_pos_of_mem e
  omega

theorem longRank {r : S → Nat} (rank : Ranking E x r) (reach : Reach E x u)
    {k : Nat} (p : Span E u k) : k < r u := by
  induction k generalizing u with
  | zero => exact (rank _ reach).1
  | succ n ih =>
    obtain ⟨v,e,q⟩ := p
    have lo := ih (.step reach e) q
    have hi := (rank _ reach).2 _ e
    omega

theorem ranked {r : S → Nat} (rank : Ranking E x r) : ¬ Infinite E x := by
  rintro ⟨f,init,edges⟩
  have span : ∀ n i, Span E (f i) n := by
    intro n
    induction n with
    | zero => exact fun _ => trivial
    | succ k ih => exact fun i => ⟨_,edges i,ih (i+1)⟩
  have t := span (r x) 0
  rw [init] at t
  exact Nat.lt_irrefl _ (longRank rank .start t)

-- A cutoff k gives a unique first missing span. No decidability of E is needed.
theorem firstMissing {k : Nat} (p : ¬ Span E u k) :
    ∃ r, r ≤ k ∧ ∀ n, Span E u n ↔ n < r := by
  induction k with
  | zero => exact False.elim (p trivial)
  | succ k ih =>
    by_cases h : Span E u k
    · refine ⟨k+1,by omega,?_⟩
      intro n
      constructor
      · intro q
        by_cases h' : k+1 ≤ n
        · exact False.elim (p (shorter q h'))
        · omega
      · intro l
        exact shorter h (by omega)
    · obtain ⟨r,lo,c⟩ := ih h
      exact ⟨r,by omega,c⟩

theorem tightFromBound {k : Nat} (p : ¬ Span E x k) :
    ∃ r, Tight E x r ∧ ∀ u, r u ≤ k := by
  have sel : ∀ u, ∃ m, m ≤ k ∧ (Reach E x u → ∀ n, Span E u n ↔ n < m) := by
    intro u
    by_cases h : Reach E x u
    · obtain ⟨m,le,t⟩ := firstMissing (k:=k) (u:=u) (E:=E) (fun q => p (lift h _ q))
      exact ⟨m,le,fun _ => t⟩
    · exact ⟨0,by omega,fun t => False.elim (h t)⟩
  obtain ⟨r,hr⟩ := Classical.axiomOfChoice sel
  exact ⟨r,fun u => (hr u).2,fun u => (hr u).1⟩

theorem tightRank {r : S → Nat} (t : Tight E x r) : Ranking E x r := by
  intro u hu
  refine ⟨(t _ hu 0).mp trivial,?_⟩
  intro v e
  have q := t _ (.step hu e)
  have pos := (q 0).mp trivial
  have p := (q (r v-1)).mpr (by omega)
  have a := (t _ hu (r v-1+1)).mp ⟨_,e,p⟩
  omega

theorem least {r b : S → Nat} (t : Tight E x r) (h : Ranking E x b)
    (hu : Reach E x u) : r u ≤ b u := by
  have pos := (t _ hu 0).mp trivial
  have p := (t _ hu (r u-1)).mpr (by omega)
  have m := longRank h hu p
  omega

-- Equivalence with a bounded certificate on a finite reachable product.
theorem noInfinite (L : List S) (cover : ∀ u, Reach E x u → u ∈ L) :
    ¬ Infinite E x ↔ ∃ r, Tight E x r ∧ Ranking E x r ∧ ∀ u, r u ≤ L.length := by
  constructor
  · intro no
    have p : ¬ Span E x L.length := fun a => Nat.lt_irrefl _ (bound L cover no a)
    obtain ⟨r,t,b⟩ := tightFromBound p
    exact ⟨r,t,tightRank t,b⟩
  · rintro ⟨_,_,r,_⟩
    exact ranked r

theorem localLaw :
    Inevitable E D Z x ↔ Live E D Z x ∧ ¬ Infinite E x := by
  constructor
  · rintro ⟨no,stop⟩
    refine ⟨?_,no⟩
    intro u hu
    refine ⟨fun z => stop ⟨_,hu,.inl z⟩,?_⟩
    by_cases a : D u
    · exact .inl a
    · exact .inr (Classical.byContradiction (fun e => stop ⟨_,hu,.inr ⟨a,e⟩⟩))
  · rintro ⟨live,no⟩
    refine ⟨no,?_⟩
    rintro ⟨u,hu,z | ⟨d,e⟩⟩
    · exact (live _ hu).1 z
    · exact (live _ hu).2.elim d e

theorem criterion (L : List S) (cover : ∀ u, Reach E x u → u ∈ L) :
    Inevitable E D Z x ↔ Live E D Z x ∧ ∃ r, Ranking E x r ∧ ∀ u, r u ≤ L.length := by
  rw [localLaw]
  constructor
  · rintro ⟨live,no⟩
    obtain ⟨r,_,h,c⟩ := (noInfinite L cover).mp no
    exact ⟨live,r,h,c⟩
  · rintro ⟨live,r,h,_⟩
    exact ⟨live,ranked h⟩

-- Out u n means that first exposure can occur after n agreeing commands,
-- on command n+1. Span u n by itself makes no assertion about an exit.
def Out (E : Edges S) (D : S → Prop) (u : S) : Nat → Prop
  | 0 => D u
  | n+1 => ∃ v, E u v ∧ Out E D v n

theorem worst {r : S → Nat} (live : Live E D Z x) (t : Tight E x r)
    (hu : Reach E x u) :
    Out E D u (r u-1) ∧ ∀ n, Out E D u n → n+1 ≤ r u := by
  have top : ∀ k v, Reach E x v → Span E v k → ¬ Span E v (k+1) → Out E D v k := by
    intro k
    induction k with
    | zero =>
      intro v hv _ p
      rcases (live v hv).2 with d|⟨z,e⟩
      · exact d
      · exact False.elim (p ⟨_,e,trivial⟩)
    | succ n ih =>
      rintro v hv ⟨z,e,q⟩ p
      exact ⟨z,e,ih _ (.step hv e) q (fun w => p ⟨z,e,w⟩)⟩
  have pos := (t _ hu 0).mp trivial
  constructor
  · apply top _ _ hu
    · exact (t _ hu _).mpr (by omega)
    · intro h
      have := (t _ hu _).mp h
      omega
  · intro n p
    have liftOut : ∀ m v, Out E D v m → Span E v m := by
      intro m
      induction m with
      | zero => exact fun _ _ => trivial
      | succ b ih =>
        rintro v ⟨z,e,q⟩
        exact ⟨z,e,ih z q⟩
    exact (t _ hu n).mp (liftOut n _ p)

-- Stationary counterpolicy on any nonempty agreeing set with no forced exit.
theorem serial {P : S → Prop} (a : P x)
    (b : ∀ u, P u → ∃ v, E u v ∧ P v) : Infinite E x := by
  let V := {u : S // P u}
  have move : ∀ u : V, ∃ v : V, E u.val v.val := by
    intro u
    obtain ⟨v,e,p⟩ := b _ u.property
    exact ⟨⟨v,p⟩,e⟩
  obtain ⟨g,hg⟩ := Classical.axiomOfChoice move
  let f : Nat → V := Nat.rec ⟨x,a⟩ (fun _ u => g u)
  exact ⟨fun i => (f i).val, rfl, fun i => hg (f i)⟩

theorem front (a : Reach E u v) : u = v ∨ ∃ w, E u w ∧ Reach E w v := by
  induction a with
  | start => exact .inl rfl
  | step _ e ih =>
    rcases ih with rfl | ⟨w,d,h⟩
    · exact .inr ⟨_,e,.start⟩
    · exact .inr ⟨_,d,.step h e⟩

structure Simulation (E R : Edges S) : Prop where
  refl : ∀ u, R u u
  trans : ∀ i j k, R i j → R j k → R i k
  move : ∀ i j k, R i j → E i k → ∃ l, E j l ∧ R k l

-- The last state need only simulate an earlier state. No finite-state premise.
theorem pump {R : Edges S} {b : S} (sim : Simulation E R)
    (arrive : Reach E x u) (returning : Reach E b u) (edge : E u v)
    (matchBack : R b v) : Infinite E x := by
  let P := fun t => ∃ q, Reach E q u ∧ R q t
  apply serial (P:=P) ⟨x,arrive,sim.refl _⟩
  rintro t ⟨q,h,l⟩
  rcases front h with rfl | ⟨w,e,p⟩
  · obtain ⟨z,ez,rz⟩ := sim.move _ _ _ l edge
    exact ⟨z,ez,b,returning,sim.trans _ _ _ matchBack rz⟩
  · obtain ⟨z,ez,rz⟩ := sim.move _ _ _ l e
    exact ⟨z,ez,w,p,rz⟩

theorem returnDefeats (arrive : Reach E x u) (back : Reach E v u) (edge : E u v) :
    Infinite E x := by
  have sim : Simulation E Eq := by
    refine ⟨fun _ => rfl,fun _ _ _ a b => a.trans b,?_⟩
    rintro _ _ _ rfl h
    exact ⟨_,h,rfl⟩
  exact pump sim arrive back edge rfl

variable {J : Type} {p : S → J}

-- Forward projection is automatic. Lifting must hold for EACH reachable
-- representative, with no appeal to an unobserved history.
def QuotEdge (p : S → J) (E : Edges S) (x : S) : Edges J :=
  fun i j => ∃ u v, Reach E x u ∧ p u = i ∧ E u v ∧ p v = j

def Lifts (p : S → J) (E : Edges S) (x : S) :=
  ∀ u j, Reach E x u → QuotEdge p E x (p u) j → ∃ v, E u v ∧ p v = j

theorem reflect (liftSteps : Lifts p E x) :
    Infinite (QuotEdge p E x) (p x) ↔ Infinite E x := by
  constructor
  · intro q
    let P := fun u => Reach E x u ∧ Infinite (QuotEdge p E x) (p u)
    apply serial (P:=P) ⟨.start,q⟩
    rintro u ⟨reach,f,init,edges⟩
    have e := edges 0
    rw [init] at e
    obtain ⟨v,a,b⟩ := liftSteps _ _ reach e
    exact ⟨v,a,.step reach a,fun n => f (n+1),b.symm,fun n => edges (n+1)⟩
  · rintro ⟨f,init,e⟩
    have good : ∀ i, Reach E x (f i) := by
      intro i
      induction i with
      | zero => rw [init];exact .start
      | succ n ih => exact .step ih (e n)
    exact ⟨fun i => p (f i),congrArg p init,fun i => ⟨_,_,good i,rfl,e i,rfl⟩⟩

theorem quotientSpan (liftSteps : Lifts p E x) (reach : Reach E x u) (n : Nat) :
    Span E u n ↔ Span (QuotEdge p E x) (p u) n := by
  induction n generalizing u with
  | zero => exact Iff.rfl
  | succ k ih =>
    constructor
    · rintro ⟨v,e,t⟩
      exact ⟨_,⟨_,_,reach,rfl,e,rfl⟩,(ih (.step reach e)).mp t⟩
    · rintro ⟨j,e,t⟩
      obtain ⟨v,h,rfl⟩ := liftSteps _ _ reach e
      exact ⟨_,h,(ih (.step reach h)).mpr t⟩

theorem classes (liftSteps : Lifts p E x) (L : List J)
    (cover : ∀ u, Reach E x u → p u ∈ L) :
    Inevitable E D Z x ↔
      Live E D Z x ∧ ∃ c : J → Nat, Tight E x (c ∘ p) ∧ ∀ j, c j ≤ L.length := by
  rw [localLaw]
  constructor
  · rintro ⟨live,no⟩
    have all : ∀ j, Reach (QuotEdge p E x) (p x) j → j ∈ L := by
      intro j a
      cases a with
      | start => exact cover _ .start
      | step _ e =>
        obtain ⟨u,v,r,_,a,rfl⟩ := e
        exact cover _ (.step r a)
    obtain ⟨c,t,_,cmax⟩ := (noInfinite L all).mp (fun a => no ((reflect liftSteps).mp a))
    refine ⟨live,c,?_,cmax⟩
    intro u r n
    have proj : Reach (QuotEdge p E x) (p x) (p u) := by
      induction r with
      | start => exact .start
      | step h e ih => exact .step ih ⟨_,_,h,rfl,e,rfl⟩
    exact (quotientSpan liftSteps r n).trans (t _ proj n)
  · rintro ⟨live,c,t,_⟩
    exact ⟨live,ranked (tightRank t)⟩

-- A chain exhibits every delay, saturates the finite bound, and exposes
-- a fake cycle produced by an unjustified one-class quotient.
def Chain : Edges Nat := fun i j => i = j+1
def endHere (i : Nat) := i = 0
def never (_ : Nat) := False

theorem chainSpan (n k : Nat) : Span Chain n k ↔ k ≤ n := by
  induction k generalizing n with
  | zero => simp [Span]
  | succ k ih =>
    simp only [Span,Chain,ih]
    constructor
    · rintro ⟨w,h,l⟩
      omega
    · intro h
      exact ⟨n-1,by omega,by omega⟩

theorem chainTight (n : Nat) : Tight Chain n (fun j => j+1) := by
  intro v _ k
  rw [chainSpan]
  exact ⟨Nat.lt_succ_of_le, Nat.le_of_lt_succ⟩

theorem chainLive (n : Nat) : Live Chain endHere never n := by
  intro v _
  refine ⟨id,?_⟩
  cases v with
  | zero => exact .inl rfl
  | succ k => exact .inr ⟨k,rfl⟩

theorem sharp (n : Nat) :
    (∀ i, Reach Chain n i → i ∈ List.range (n+1)) ∧
    Inevitable Chain endHere never n ∧
    Out Chain endHere n n ∧
    (∀ r, Ranking Chain n r → (List.range (n+1)).length ≤ r n) := by
  refine ⟨?_,localLaw.mpr ⟨chainLive n,ranked (tightRank (chainTight n))⟩,?_,?_⟩
  · intro i h
    rw [List.mem_range]
    induction h with
    | start => omega
    | step _ e ih => unfold Chain at e;omega
  · exact (worst (chainLive n) (chainTight n) .start).1
  · intro r h
    rw [List.length_range]
    exact least (chainTight n) h .start

theorem falseLoop :
    Infinite (QuotEdge (fun _ => ()) Chain 1) () ∧ ¬ Infinite Chain 1 := by
  exact ⟨⟨fun _ => (),rfl,fun _ => ⟨1,0,.start,rfl,rfl,rfl⟩⟩,ranked (tightRank (chainTight 1))⟩

theorem stopping :
    ¬ Infinite Chain 1 ∧ ¬ Inevitable Chain endHere (fun _ => True) 1 := by
  exact ⟨ranked (tightRank (chainTight 1)),fun h => h.2 ⟨1,.start,.inl trivial⟩⟩

#print axioms stable
#print axioms fall
#print axioms bound
#print axioms ranked
#print axioms least
#print axioms noInfinite
#print axioms criterion
#print axioms worst
#print axioms pump
#print axioms returnDefeats
#print axioms reflect
#print axioms quotientSpan
#print axioms classes
#print axioms sharp
#print axioms falseLoop
#print axioms stopping
end Installed37
