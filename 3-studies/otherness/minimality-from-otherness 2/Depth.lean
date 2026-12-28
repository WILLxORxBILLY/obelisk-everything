import Fifth

/-! The Delayed Erasure Theorem. With m available visits back to the
origin, precisely 4m+1 states are reachable. None are redundant, yet
they agree with native observations through length 2m+1. -/
namespace ChangeQuestion.Depth
open Return Record
set_option autoImplicit false
abbrev Q := Fin 3
abbrev Four := Option Q
abbrev State := Nat × Four

def root (m : Nat) : State := (m,none)
def credit (k : Nat) : Four → Nat
  | none => k
  | some _ => k+1

def machine : Machine Q State where
  answer i p := Sharp.native.answer i p.2
  step i p := match p.1 with
    | 0 => p
    | k+1 => (credit k (Sharp.native.step i p.2),Sharp.native.step i p.2)

def Valid (p : State) := p.1 = 0 → p.2 = none
def Within (m : Nat) (p : State) := Valid p ∧ p.1 ≤ m

noncomputable def perm (a b : Q) (p : State) : State :=
  (p.1,p.2.map (Charge.swap a b))

theorem symmetric (m : Nat) (a b i : Q) (p : State) :
    perm a b (root m) = root m ∧
    machine.answer (Charge.swap a b i) (perm a b p) = machine.answer i p ∧
    machine.step (Charge.swap a b i) (perm a b p) = perm a b (machine.step i p) := by
  refine ⟨rfl,Sharp.native_sym.answer a b i p.2,?_⟩
  obtain ⟨_|k,p⟩ := p
  · rfl
  · simp only [perm,machine,Sharp.native_sym.step]
    cases Sharp.native.step i p <;> rfl

theorem repeatable (i : Q) (p : State) :
    machine.answer i (machine.step i p) = machine.answer i p := by
  have h : ∀ j q, Sharp.native.answer j (Sharp.native.step j q) = Sharp.native.answer j q := by
    simp only [Option.forall]; decide +kernel
  obtain ⟨_|k,p⟩ := p
  · rfl
  · exact h i p

theorem preserved (m : Nat) (p : State) (h : Within m p) (i : Q) :
    Within m (machine.step i p) := by
  obtain ⟨_|k,p⟩ := p
  · exact h
  · have le : k+1 ≤ m := h.2
    change Within m (credit k (Sharp.native.step i p),Sharp.native.step i p)
    cases Sharp.native.step i p <;> simp [Within,Valid,credit] <;> omega

def pairs (k : Nat) := List.replicate (2*k) (0 : Q)

theorem spend (m k : Nat) : go machine (root m) (pairs k) = root (m-k) := by
  induction k generalizing m with
  | zero => simp [pairs,go]
  | succ k ih =>
    have eq : pairs (k+1) = 0::0::pairs k := by
      simp only [pairs,Nat.mul_succ,List.replicate_succ]
    rw [eq,go,go]
    have two : machine.step 0 (machine.step 0 (root m)) = root (m-1) := by
      cases m <;> rfl
    rw [two,ih]
    congr 1; omega

theorem reachable (m : Nat) (p : State) :
    (∃ w, go machine (root m) w = p) ↔ Within m p := by
  constructor
  · rintro ⟨w,rfl⟩
    have aux (u : List Q) (r : State) (h : Within m r) : Within m (go machine r u) := by
      induction u generalizing r with
      | nil => exact h
      | cons i u ih => exact ih _ (preserved m r h i)
    exact aux w _ ⟨fun _ => rfl,Nat.le_refl _⟩
  · obtain ⟨n,q⟩ := p
    rintro ⟨ok,le⟩
    change n ≤ m at le
    have e : go machine (root m) (pairs (m-n)) = root n := by
      rw [spend,show m-(m-n) = n by omega]
    cases q with
    | none => exact ⟨_,e⟩
    | some i =>
      cases n with
      | zero => simp [Valid] at ok
      | succ n => exact ⟨pairs (m-(n+1)) ++ [i],by rw [Return.append,e]; rfl⟩

/-- Remaining number of questions guaranteed to preserve the active rule. -/
def time (p : State) : Nat := 2*p.1 - (if p.2.isSome then 1 else 0)

theorem enough (p : State) (i : Q) (h : 0 < time p) :
    (machine.step i p).2 = Sharp.native.step i p.2 ∧
    time p ≤ time (machine.step i p) + 1 := by
  obtain ⟨_|k,p⟩ := p
  · simp [time] at h
  refine ⟨rfl,?_⟩
  cases p with
  | none =>
    change time (k+1,none) ≤ time (k+1,some i) + 1
    simp [time]; omega
  | some j =>
    change time (k+1,some j) ≤
      time (credit k (Sharp.native.step i (some j)),Sharp.native.step i (some j)) + 1
    cases Sharp.native.step i (some j) <;> simp [time,credit] <;> omega

theorem follows (p : State) (w : List Q) (h : w.length ≤ time p) :
    (go machine p w).2 = go Sharp.native p.2 w := by
  induction w generalizing p with
  | nil => rfl
  | cons i u ih =>
    rw [List.length_cons] at h
    obtain ⟨e,b⟩ := enough p i (by omega)
    rw [go,go,ih _ (by omega),e]

theorem through (m : Nat) (w : List Q) (h : w.length ≤ 2*m+1) :
    Agrees Sharp.native machine none (root m) w := by
  intro u i j v e
  rw [e,List.length_append,List.length_cons,List.length_cons] at h
  have tm : time (root m) = 2*m := by simp [root,time]
  have a := follows (root m) u (by omega)
  have b := follows (root m) (u ++ [i]) (by simp; omega)
  rw [Return.append,Return.append,go,go,go,go] at b
  change xor (Sharp.native.answer i (go Sharp.native (root m).2 u))
      (Sharp.native.answer j (Sharp.native.step i (go Sharp.native (root m).2 u))) =
    xor (Sharp.native.answer i (go machine (root m) u).2)
      (Sharp.native.answer j (machine.step i (go machine (root m) u)).2)
  rw [a]
  rw [b]

def triple (p : State) := (diff machine p 0 1,diff machine p 1 2,diff machine p 2 0)
def nativeTriple (p : Four) :=
  (diff Sharp.native p 0 1,diff Sharp.native p 1 2,diff Sharp.native p 2 0)

theorem positive (k : Nat) (p : Four) : triple (k+1,p) = nativeTriple p := rfl

theorem seen {p t : State} (e : Same machine p t) : triple p = triple t :=
  Prod.ext (e [0,1] [] 0 1 [] rfl)
    (Prod.ext (e [1,2] [] 1 2 [] rfl) (e [2,0] [] 2 0 [] rfl))

theorem never (k : Nat) (p : Four) : ¬ Same machine (root 0) (k+1,p) := by
  have all : ∀ q, triple (root 0) ≠ nativeTriple q := by
    simp only [Option.forall]; decide +kernel
  exact fun h => all p (seen h)

theorem separate (n m : Nat) (lt : n < m) :
    ¬ Same machine (root n) (root m) := by
  intro e
  have h := stable machine e (pairs n)
  rw [spend,spend,Nat.sub_self] at h
  have v : m-n = (m-n-1)+1 := by omega
  rw [v] at h
  exact never _ _ h

theorem root_eq (n m : Nat) (e : Same machine (root n) (root m)) : n = m := by
  have a : ¬ n < m := fun d => separate n m d e
  have b : ¬ m < n := fun d => separate m n d (same_symm _ e)
  omega

theorem identified (p t : State) (a : Valid p) (b : Valid t) :
    Same machine p t ↔ p = t := by
  refine ⟨fun e => ?_,by rintro rfl; exact same_refl _ _⟩
  obtain ⟨_|k,p⟩ := p <;> obtain ⟨_|l,t⟩ := t
  · exact Prod.ext rfl ((a rfl).trans (b rfl).symm)
  · have h : p = none := a rfl
    subst p
    exact (never _ _ e).elim
  · have h : t = none := b rfl
    subst t
    exact (never _ _ (same_symm _ e)).elim
  have inj : ∀ r u, nativeTriple r = nativeTriple u → r = u := by
    simp only [Option.forall]; decide +kernel
  have eq := inj p t (seen e)
  subst t
  cases p with
  | none => exact Prod.ext (root_eq (k+1) (l+1) e) rfl
  | some i =>
    have h := stable machine e [i]
    rw [go,go,go,go] at h
    have step (n : Nat) : machine.step i (n+1,some i) = root n := by
      simp [machine,Sharp.formula.exit,credit,root]
    rw [step,step] at h
    rw [root_eq _ _ h]

/-- The first possible detectable loss occurs exactly one read past
the guaranteed horizon. -/
theorem split (m : Nat) : ¬ Agrees Sharp.native machine none (root m) (pairs m ++ [0,1]) := by
  intro h
  have e := h (pairs m) 0 1 [] rfl
  have n := follows (root m) (pairs m) (by simp [pairs,root,time])
  rw [spend,Nat.sub_self] at n
  change none = go Sharp.native none (pairs m) at n
  rw [← n,spend,Nat.sub_self] at e
  exact Bool.noConfusion e

theorem block (k : Nat) (p : Four) :
    (go machine (k+1,p) Fifth.reset).1 = k := by
  cases p with
  | none => cases k <;> rfl
  | some i =>
    have cover : i=0 ∨ i=1 ∨ i=2 := (by decide : ∀ q : Q, q=0 ∨ q=1 ∨ q=2) i
    rcases cover with rfl|rfl|rfl <;> cases k <;> rfl

def clear : Nat → List Q
  | 0 => []
  | k+1 => Fifth.reset ++ clear k

theorem erased (m : Nat) (p : State) (ok : Within m p) :
    go machine p (clear m) = root 0 := by
  induction m generalizing p with
  | zero =>
    have e : p.1 = 0 := Nat.eq_zero_of_le_zero ok.2
    exact Prod.ext e (ok.1 e)
  | succ m ih =>
    rw [clear,Return.append]
    apply ih
    have val : Valid (go machine p Fifth.reset) := by
      obtain ⟨u,h⟩ := (reachable (m+1) p).mpr ok
      rw [← h,← Return.append]
      exact ((reachable _ _).mp ⟨_,rfl⟩).1
    refine ⟨val,?_⟩
    obtain ⟨_|k,p⟩ := p
    · exact Nat.zero_le _
    · rw [block]
      exact Nat.le_of_succ_le_succ ok.2

/-- One code for extinction and four for every positive budget. -/
abbrev Index (m : Nat) := Option (Fin m × Four)

def decode {m : Nat} : Index m → State
  | none => root 0
  | some (k,p) => (k.val+1,p)

theorem distinct (m : Nat) : Function.Injective (decode (m := m)) := by
  rintro (_|⟨a,p⟩) (_|⟨b,q⟩) e <;> simp [decode,root] at *
  exact ⟨Fin.ext e.1,e.2⟩

theorem counted (m : Nat) (p : State) :
    (∃ w, go machine (root m) w = p) ↔ ∃ z : Index m, decode z = p := by
  rw [reachable]
  constructor
  · rintro ⟨ok,le⟩
    obtain ⟨_|k,p⟩ := p
    · exact ⟨none,Prod.ext rfl (ok rfl).symm⟩
    · exact ⟨some (⟨k,le⟩,p),rfl⟩
  · rintro ⟨_|⟨k,q⟩,rfl⟩
    · exact ⟨fun _ => rfl,Nat.zero_le _⟩
    · exact ⟨fun e => (Nat.succ_ne_zero _ e).elim,k.isLt⟩

theorem irreducible (m : Nat) (z y : Index m) :
    Same machine (decode z) (decode y) ↔ z = y := by
  have ok (a : Index m) : Valid (decode a) :=
    ((reachable _ _).mp ((counted m _).mpr ⟨a,rfl⟩)).1
  rw [identified _ _ (ok z) (ok y)]
  exact ⟨fun h => distinct m h,fun h => congrArg decode h⟩

/-- Count visits of the ordinary unbounded trajectory back to the origin. -/
def visits (p : Four) : List Q → Nat
  | [] => 0
  | i::u =>
    (if (Sharp.native.step i p).isSome then 0 else 1) + visits (Sharp.native.step i p) u

theorem ledger (n : Nat) (p : Four) (u : List Q) :
    (go machine (n,p) u).1 = n - visits p u := by
  induction u generalizing n p with
  | nil => simp [go,visits]
  | cons i u ih =>
    rw [go,visits]
    cases n with
    | zero =>
      change (go machine (0,p) u).1 = _
      rw [ih]; simp
    | succ n =>
      change (go machine (credit n (Sharp.native.step i p),Sharp.native.step i p) u).1 = _
      rw [ih]
      cases Sharp.native.step i p <;> simp [credit] <;> omega

theorem total (u : List Q) :
    visits none u + visits (some 0) u + visits (some 1) u + visits (some 2) u = u.length := by
  induction u with
  | nil => rfl
  | cons i u ih =>
    have cover : i=0 ∨ i=1 ∨ i=2 := (by decide : ∀ q : Q, q=0 ∨ q=1 ∨ q=2) i
    rcases cover with rfl|rfl|rfl <;>
      simp [visits,Sharp.native,Sharp.third] <;> omega

def Resets (m : Nat) (u : List Q) :=
  ∀ p, Within m p → go machine p u = root 0

theorem shortest (m : Nat) :
    Resets m (clear m) ∧ (clear m).length = 4*m ∧
    ∀ u, Resets m u → 4*m ≤ u.length := by
  refine ⟨erased m,?_,?_⟩
  · induction m with
    | zero => rfl
    | succ m ih =>
      rw [clear,List.length_append,ih,show Fifth.reset.length = 4 from rfl]
      omega
  · intro u h
    cases m with
    | zero => simp
    | succ m =>
      have lower (p : Four) : m+1 ≤ visits p u := by
        have a := ledger (m+1) p u
        rw [h _ ⟨fun e => (Nat.succ_ne_zero _ e).elim,Nat.le_refl _⟩] at a
        exact Nat.sub_eq_zero_iff_le.mp a.symm
      have l := total u
      have a := lower none
      have b := lower (some 0)
      have c := lower (some 1)
      have d := lower (some 2)
      omega

theorem absorbing (u : List Q) : go machine (root 0) u = root 0 := by
  induction u with
  | nil => rfl
  | cons i u ih => exact ih

/-- Even a mere collapse to one observable future is subject to the
same lower bound because the absorbing state is already reachable. -/
theorem cost (m : Nat) (u : List Q) (h : ∀ p q, Within m p → Within m q →
    Same machine (go machine p u) (go machine q u)) : 4*m ≤ u.length := by
  apply (shortest m).2.2 u
  intro p ok
  have a := h p (root 0) ok ⟨fun _ => rfl,Nat.zero_le _⟩
  rw [absorbing] at a
  obtain ⟨w,e⟩ := (reachable _ _).mpr ok
  have v : Valid (go machine p u) :=
    ((reachable m _).mp ⟨w ++ u,by rw [Return.append,e]⟩).1
  exact (identified _ _ v (fun _ => rfl)).mp a

end ChangeQuestion.Depth
#print axioms ChangeQuestion.Depth.symmetric
#print axioms ChangeQuestion.Depth.repeatable
#print axioms ChangeQuestion.Depth.preserved
#print axioms ChangeQuestion.Depth.spend
#print axioms ChangeQuestion.Depth.reachable
#print axioms ChangeQuestion.Depth.enough
#print axioms ChangeQuestion.Depth.follows
#print axioms ChangeQuestion.Depth.through
#print axioms ChangeQuestion.Depth.positive
#print axioms ChangeQuestion.Depth.seen
#print axioms ChangeQuestion.Depth.never
#print axioms ChangeQuestion.Depth.separate
#print axioms ChangeQuestion.Depth.root_eq
#print axioms ChangeQuestion.Depth.identified
#print axioms ChangeQuestion.Depth.split
#print axioms ChangeQuestion.Depth.block
#print axioms ChangeQuestion.Depth.erased
#print axioms ChangeQuestion.Depth.distinct
#print axioms ChangeQuestion.Depth.counted
#print axioms ChangeQuestion.Depth.irreducible
#print axioms ChangeQuestion.Depth.ledger
#print axioms ChangeQuestion.Depth.total
#print axioms ChangeQuestion.Depth.shortest
#print axioms ChangeQuestion.Depth.absorbing
#print axioms ChangeQuestion.Depth.cost
