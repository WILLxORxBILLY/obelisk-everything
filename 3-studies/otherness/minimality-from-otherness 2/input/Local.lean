import Triangle

/-! Each table entry reads one change in two successive answers.
To test additivity one compares four possible continuations of that prefix.
No absolute answer, state enumeration, or inverse occurs in these tests. -/
namespace ChangeQuestion.LocalLaw
open Return Triangle
set_option autoImplicit false
variable {Q S : Type} (M : Machine Q S)

/-- The change in the adjacent-disagreement table caused by asking i. -/
def inc (s : S) (i j k : Q) := xor (diff M s j k) (diff M (M.step i s) j k)

/-- Read the last change in jk, ijk, tjk and tijk after the same prefix. -/
def Four (s : S) :=
  ∀ u t i j k, inc M (go M s u) i j k = inc M (M.step t (go M s u)) i j k

def Fixed (s : S) :=
  ∀ u i j k, inc M (go M s u) i j k = inc M s i j k

def Additive (s : S) :=
  ∀ u j k, diff M (go M s u) j k = xor (diff M s j k) (parity (fun i => inc M s i j k) u)

/-- A quantity that stays constant across each reachable step stays
constant after every word. -/
private theorem transport {X : Type} (s : S) (f : S → X)
    (step : ∀ u i, f (M.step i (go M s u)) = f (go M s u)) (w : List Q) :
    f (go M s w) = f s := by
  have aux (v u : List Q) : f (go M s (u ++ v)) = f (go M s u) := by
    induction v generalizing u with
    | nil => simp
    | cons i v ih =>
      rw [show u ++ i::v = (u ++ [i]) ++ v by simp,ih,Return.append,go,go,step]
  simpa [go] using aux w []

variable {M} {s : S}

theorem local_iff : Four M s ↔ Fixed M s := by
  constructor
  · intro h u i j k
    exact transport M s (fun x => inc M x i j k) (fun v t => (h v t i j k).symm) u
  · intro h u t i j k
    have a := h (u ++ [t]) i j k
    rw [Return.append,go,go] at a
    exact (h u i j k).trans a.symm

private theorem removePair (a b c : Bool) : xor (xor a b) (xor a (xor b c)) = c := by
  cases a <;> cases b <;> cases c <;> rfl

theorem additive_iff : Fixed M s ↔ Additive M s := by
  constructor
  · intro h w j k
    let f := fun i => inc M s i j k
    have aux (v u : List Q) : diff M (go M s (u ++ v)) j k =
        xor (diff M (go M s u) j k) (parity f v) := by
      induction v generalizing u with
      | nil => simp [parity]
      | cons i v ih =>
        have one : diff M (go M s (u ++ [i])) j k = xor (diff M (go M s u) j k) (f i) := by
          change _ = xor _ (inc M s i j k)
          rw [← h u,inc,Return.append,go,go]
          simp
        rw [show u ++ i::v = (u ++ [i]) ++ v by simp,ih,one,parity,Bool.xor_assoc]
    simpa [go,f] using aux w []
  · intro h u i j k
    have a := h (u ++ [i]) j k
    rw [Return.append,go,go,parity_append,parity,parity] at a
    rw [inc,a,h u,Bool.xor_false,removePair]

theorem four_iff : Four M s ↔ Additive M s := local_iff.trans additive_iff

theorem future_iff (h : Four M s) (u v : List Q) :
    Record.Same M (go M s u) (go M s v) ↔
    ∀ j k, diff M (go M s u) j k = diff M (go M s v) j k := by
  constructor
  · intro sameTable j k
    exact sameTable [j,k] [] j k [] rfl
  · intro table w p j k r _
    have eq := table j k
    have a := four_iff.mp h
    rw [a u,a v] at eq
    rw [← Return.append,← Return.append,a (u ++ p),a (v ++ p),parity_append,
        parity_append,← Bool.xor_assoc,← Bool.xor_assoc,eq]

theorem parity_action (h : Four M s) (u v : List Q)
    (eq : ∀ f : Q → Bool, parity f u = parity f v) :
    Record.Same M (go M s u) (go M s v) := by
  apply (future_iff h u v).mpr
  intro j k
  have a := four_iff.mp h
  rw [a u,a v,eq]

theorem replay (h : Four M s) (w : List Q) : Record.Same M (go M s (w ++ w)) s := by
  apply parity_action h (w ++ w) []
  intro f
  simp [parity_append,parity]

theorem last_step (h : Fixed M s) (u : List Q) (t i j : Q) :
    last M (go M s (u ++ [t])) i j = xor (last M (go M s u) i j) (inc M s t j i) := by
  have a := additive_iff.mp h
  have shift (w : List Q) : last M (go M s w) i j = diff M (go M s (w ++ [i])) j i := by
    rw [Return.append,go,go,last]
  rw [shift,shift,a (u ++ [t] ++ [i]),a (u ++ [i]),parity_append,parity_append,parity_append]
  simp only [parity,Bool.xor_false]
  rw [Bool.xor_assoc, Bool.xor_comm (inc M s t j i)]
  simp only [Bool.xor_assoc]

private theorem exchangeXor (a b c d : Bool) :
    xor (xor a b) (xor c d) = xor (xor a c) (xor b d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

theorem outer_step (h : Fixed M s) (u : List Q) (t i j : Q) :
    outer M (go M s (u ++ [t])) i j =
    xor (outer M (go M s u) i j) (xor (inc M s t i j) (inc M s t j i)) := by
  have one : diff M (go M s (u ++ [t])) i j = xor (diff M (go M s u) i j) (inc M s t i j) := by
    rw [← h u,inc,Return.append,go,go]
    simp
  rw [outer,outer,last_step h,one,exchangeXor]

theorem stable_iff (h : Fixed M s) :
    Stable M s ↔ ∀ t i j, inc M s t i j = inc M s t j i := by
  constructor
  · intro st t i j
    have a := outer_step h [] t i j
    rw [st,st] at a
    revert a
    cases outer M s i j <;> cases inc M s t i j <;> cases inc M s t j i <;> decide
  · intro symm w i j
    apply transport M s (fun x => outer M x i j) _ w
    intro u t
    have a := outer_step h u t i j
    rw [Return.append,go,go,symm t i j] at a
    simpa using a

private theorem binary_swap (B : Q → Q → Bool) (b : Binary B) :
    Binary (fun i j => B j i) := by
  intro i j k
  exact (Bool.xor_comm _ _).trans (b k j i)

private theorem binary_add (B C : Q → Q → Bool) (b : Binary B) (c : Binary C) :
    Binary (fun i j => xor (B i j) (C i j)) := by
  intro i j k
  rw [exchangeXor,b,c]

theorem coherent_iff (h : Fixed M s) :
    Coherent M s ↔ Binary (last M s) ∧ ∀ t, Binary (inc M s t) := by
  constructor
  · intro co
    have origin : Binary (last M s) := co []
    refine ⟨origin,fun t => ?_⟩
    have both := binary_swap _ (binary_add _ _ origin (co ([] ++ [t])))
    have eq : inc M s t = (fun i j => xor (last M s j i) (last M (go M s ([] ++ [t])) j i)) := by
      funext i j
      rw [last_step h,go]
      simp
    exact eq.symm ▸ both
  · rintro ⟨b,d⟩ w
    have aux (v u : List Q) (ok : Binary (last M (go M s u))) :
        Binary (last M (go M s (u ++ v))) := by
      induction v generalizing u with
      | nil => simpa using ok
      | cons t v ih =>
        rw [show u ++ t::v = (u ++ [t]) ++ v by simp]
        apply ih
        have eq : last M (go M s (u ++ [t])) =
            fun i j => xor (last M (go M s u) i j) (inc M s t j i) :=
          funext fun i => funext fun j => last_step h u t i j
        rw [eq]
        exact binary_add _ _ ok (binary_swap _ (d t))
    simpa using aux w [] b

theorem triangle_forces_stable (h : Four M s) (co : Coherent M s) : Stable M s := by
  have f := local_iff.mp h
  apply (stable_iff f).mpr
  intro t i j
  obtain ⟨g,e⟩ := (binary_iff _).mp (((coherent_iff f).mp co).2 t)
  rw [e,e,Bool.xor_comm]

theorem triangle_forces_four (st : Stable M s) (co : Coherent M s) : Four M s := by
  apply local_iff.mpr
  intro u i j k
  have eq (v : List Q) :
      inc M (go M s v) i j k = xor (outer M s j i) (outer M s k i) := by
    have aft := first M (go M s (v ++ [i])) j k
    rw [st,advance st co,Return.append,go,go] at aft
    rw [inc,aft,first M (go M s v),st,removePair]
  exact (eq u).trans (eq []).symm

theorem reduction : (Stable M s ∧ Coherent M s) ↔
    Four M s ∧ Binary (last M s) ∧ ∀ t, Binary (inc M s t) := by
  constructor
  · rintro ⟨st,co⟩
    have four := triangle_forces_four st co
    exact ⟨four,(coherent_iff (local_iff.mp four)).mp co⟩
  · rintro ⟨four,b,d⟩
    have co := (coherent_iff (local_iff.mp four)).mpr ⟨b,d⟩
    exact ⟨triangle_forces_stable four co,co⟩


/-! Strictness controls. The first two bits are the parities of asking
false and true respectively. The last two store the actual answers.
Their updates encode a specified function of the parity pair in just
one cell of the observed table. -/
abbrev Memory := (Bool × Bool) × (Bool × Bool)
def start : Memory := ((false,false),(false,false))

def exampleMachine (f : Bool → Bool → Bool) : Machine Bool Memory where
  answer i s := if i then s.2.2 else s.2.1
  step i s :=
    if i then ((s.1.1,!s.1.2),(s.2.2,s.2.2))
    else ((!s.1.1,s.1.2),(s.2.1,xor s.2.1 (f s.1.1 s.1.2)))

theorem repeatable (f : Bool → Bool → Bool) (i : Bool) (p : Memory) :
    (exampleMachine f).answer i ((exampleMachine f).step i p) = (exampleMachine f).answer i p := by
  cases i <;> rfl

theorem observed (f : Bool → Bool → Bool) (p : Memory) (i j : Bool) :
    diff (exampleMachine f) p i j = (!i && j && f p.1.1 p.1.2) := by
  cases i <;> cases j <;> simp [diff,exampleMachine]

private theorem counts (f : Bool → Bool → Bool) (w : List Bool) (p : Memory) :
    (go (exampleMachine f) p w).1 =
    (xor p.1.1 (parity (!·) w),xor p.1.2 (parity id w)) := by
  induction w generalizing p with
  | nil => simp [go,parity]
  | cons i w ih =>
    rw [go,ih,parity,parity]
    cases i <;> simp [exampleMachine]

theorem parity_example (f : Bool → Bool → Bool) (p : Memory) (u v : List Bool)
    (h : ∀ g : Bool → Bool, parity g u = parity g v) :
    Record.Same (exampleMachine f) (go (exampleMachine f) p u) (go (exampleMachine f) p v) := by
  intro w r i j t _
  rw [← Return.append,← Return.append,observed,observed,counts,counts,
      parity_append,parity_append,parity_append,parity_append,h,h]

theorem nonadditive :
    (∀ w, Record.Same (exampleMachine (· && ·))
        (go (exampleMachine (· && ·)) start (w ++ w)) start) ∧
    ¬ Four (exampleMachine (· && ·)) start := by
  constructor
  · intro w
    apply parity_example _ _ (w ++ w) []
    intro g
    simp [parity_append,parity]
  · intro h
    have eq := h [] true false false true
    exact Bool.noConfusion eq

theorem unstable :
    Four (exampleMachine (fun x _ => x)) start ∧
    Binary (last (exampleMachine (fun x _ => x)) start) ∧
    ¬ Stable (exampleMachine (fun x _ => x)) start := by
  let N := exampleMachine (fun x _ => x)
  have all : ∀ (p : Memory) (i j k : Bool), inc N p i j k = inc N start i j k := by
    simp only [Memory,Prod.forall]
    decide +kernel
  have f : Fixed N start := fun _ => all _
  refine ⟨local_iff.mpr f,?_,?_⟩
  · unfold Binary
    decide +kernel
  · intro h
    have eq := (stable_iff f).mp h false false true
    exact Bool.noConfusion eq

theorem incoherent :
    Four (exampleMachine (fun _ _ => true)) start ∧
    Stable (exampleMachine (fun _ _ => true)) start ∧
    ¬ Coherent (exampleMachine (fun _ _ => true)) start := by
  let N := exampleMachine (fun _ _ => true)
  have all : ∀ (p : Memory) (i j k : Bool), inc N p i j k = inc N start i j k := by
    simp only [Memory,Prod.forall]
    decide +kernel
  have f : Fixed N start := fun _ => all _
  refine ⟨local_iff.mpr f,(stable_iff f).mpr ?_,?_⟩
  · decide +kernel
  · intro h
    exact Bool.noConfusion (h [] false true false)

end ChangeQuestion.LocalLaw
#print axioms ChangeQuestion.LocalLaw.local_iff
#print axioms ChangeQuestion.LocalLaw.additive_iff
#print axioms ChangeQuestion.LocalLaw.four_iff
#print axioms ChangeQuestion.LocalLaw.future_iff
#print axioms ChangeQuestion.LocalLaw.parity_action
#print axioms ChangeQuestion.LocalLaw.replay
#print axioms ChangeQuestion.LocalLaw.last_step
#print axioms ChangeQuestion.LocalLaw.outer_step
#print axioms ChangeQuestion.LocalLaw.stable_iff
#print axioms ChangeQuestion.LocalLaw.coherent_iff
#print axioms ChangeQuestion.LocalLaw.triangle_forces_stable
#print axioms ChangeQuestion.LocalLaw.triangle_forces_four
#print axioms ChangeQuestion.LocalLaw.reduction
#print axioms ChangeQuestion.LocalLaw.repeatable
#print axioms ChangeQuestion.LocalLaw.observed
#print axioms ChangeQuestion.LocalLaw.parity_example
#print axioms ChangeQuestion.LocalLaw.nonadditive
#print axioms ChangeQuestion.LocalLaw.unstable
#print axioms ChangeQuestion.LocalLaw.incoherent

/-! Why the fourth question matters. Any raw answer tree through three
questions at a single prefix has an additive extension. The extension
can differ from prefix to prefix. Consequently no test applied to the
individual depth-three trees independently can characterize additivity. -/
namespace ChangeQuestion.LocalLaw
open Return
set_option autoImplicit false
variable {Q S : Type}

abbrev Extension (Q : Type) := (Q → Q → Bool) × (Q → Bool)

def affine (D : Q → Q → Q → Bool) : Machine Q (Extension Q) where
  answer i p := p.2 i
  step i p :=
    (fun j k => xor (p.1 j k) (D i j k), fun j => xor (p.2 i) (p.1 i j))

theorem affine_read (D : Q → Q → Q → Bool) (p : Extension Q) (i j : Q) :
    diff (affine D) p i j = p.1 i j := by simp [diff,affine]

theorem affine_inc (D : Q → Q → Q → Bool) (p : Extension Q) (t i j : Q) :
    inc (affine D) p t i j = D t i j := by
  rw [inc,affine_read,affine_read]
  simp [affine]

theorem affine_four (D : Q → Q → Q → Bool) (p : Extension Q) :
    Four (affine D) p := by
  intro u t i j k
  rw [affine_inc,affine_inc]

variable (M : Machine Q S) (s : S)
def atStart : Extension Q := (diff M s,fun i => M.answer i s)

theorem three_answers :
    let N := affine (inc M s)
    let p := atStart M s
    (∀ i, N.answer i p = M.answer i s) ∧
    (∀ i j, N.answer j (N.step i p) = M.answer j (M.step i s)) ∧
    (∀ i j k, N.answer k (N.step j (N.step i p)) = M.answer k (M.step j (M.step i s))) := by
  dsimp only
  refine ⟨fun _ => rfl,?_,?_⟩
  · intro i j
    simp [affine,atStart,diff]
  · intro i j k
    change xor (xor (M.answer i s) (diff M s i j)) (xor (diff M s j k) (inc M s i j k)) = _
    rw [inc]
    have twice (a b : Bool) : xor a (xor a b) = b := by cases a <;> cases b <;> rfl
    rw [twice (diff M s j k)]
    simp [diff]

/-- Any single predicate on the whole three-level tree which holds
for all additive machines already holds for every machine. -/
theorem blind (P : (Q → Bool) → (Q → Q → Bool) → (Q → Q → Q → Bool) → Prop)
    (holds : ∀ (A : Type) (N : Machine Q A) (p : A), Four N p →
      P (fun i => N.answer i p) (fun i j => N.answer j (N.step i p))
        (fun i j k => N.answer k (N.step j (N.step i p)))) :
    P (fun i => M.answer i s) (fun i j => M.answer j (M.step i s))
      (fun i j k => M.answer k (M.step j (M.step i s))) := by
  obtain ⟨a,b,c⟩ := three_answers M s
  have look := holds _ _ _ (affine_four (inc M s) (atStart M s))
  simp only [a,b,c] at look
  exact look

end ChangeQuestion.LocalLaw
#print axioms ChangeQuestion.LocalLaw.affine_read
#print axioms ChangeQuestion.LocalLaw.affine_inc
#print axioms ChangeQuestion.LocalLaw.affine_four
#print axioms ChangeQuestion.LocalLaw.three_answers
#print axioms ChangeQuestion.LocalLaw.blind
