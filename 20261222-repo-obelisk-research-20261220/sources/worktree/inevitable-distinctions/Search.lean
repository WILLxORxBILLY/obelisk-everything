import Record

/-! The Probe Cost Theorem.
Two observed changes force separation. For a fixed list of tests, exactly m
incompatible prefixes are necessary and sufficient, even on repeatable finite
instruments matching both whole trials. -/
namespace ChangeQuestion.Search
open Return Record
set_option autoImplicit false
variable {Q S : Type} (x z : Q) (m : Nat)

def test (k : Nat) := List.replicate k x ++ [z,x]
def level (M : Machine Q S) (s : S) (k : Nat) :=
  diff M (go M s (List.replicate k x)) z x

def Endpoints (M : Machine Q S) (s : S) : Prop :=
  level x z M s 0 = false ∧ level x z M s m = true

/-- The two full words ZX and X^m ZX have records 0 and 0^m 1.
The repetitions are imposed at every state, even away from these words. -/
def Whole (M : Machine Q S) (s : S) : Prop :=
  Endpoints x z m M s ∧
  (∀ i p, M.answer i (M.step i p) = M.answer i p) ∧
  (∀ k, diff M (go M s (List.replicate k x)) x z = false)

def Covers (ws : List (List Q)) : Prop :=
  ∀ k, k < m → ∃ w ∈ ws, ∃ rest, w = test x z k ++ rest

def Separates (M : Machine Q S) (s : S) (ws : List (List Q)) : Prop :=
  ∃ w ∈ ws, ¬ Agrees M M s (M.step x s) w

def Universal (ws : List (List Q)) : Prop :=
  ∀ (S : Type) (M : Machine Q S) (s : S), Endpoints x z m M s → Separates x M s ws

theorem jump {M : Machine Q S} {s : S} (e : Endpoints x z m M s) :
    ∃ k, k < m ∧ level x z M s k ≠ level x z M s (k+1) := by
  apply Classical.byContradiction
  intro no
  have const (j : Nat) (le : j ≤ m) : level x z M s j = false := by
    induction j with
    | zero => exact e.1
    | succ j ih =>
      have f : level x z M s j = level x z M s (j+1) := by
        exact Classical.byContradiction (fun ne => no ⟨j,le,ne⟩)
      exact f.symm.trans (ih (by omega))
  exact Bool.noConfusion ((const m (Nat.le_refl _)).symm.trans e.2)

theorem enough {ws : List (List Q)} (c : Covers x z m ws) : Universal x z m ws := by
  intro S M s e
  obtain ⟨k,l,d⟩ := jump x z m e
  obtain ⟨w,h,r,f⟩ := c k l
  refine ⟨w,h,fun a => d ?_⟩
  simp only [level,List.replicate_succ,go]
  exact a (List.replicate k x) z x r (by simp [f,test])

theorem forced {M : Machine Q S} {s : S} (e : Endpoints x z m M s) :
    ¬ Same M s (M.step x s) := by
  intro h
  obtain ⟨k,_,d⟩ := jump x z m e
  apply d
  simp only [level,List.replicate_succ,go]
  exact h (test x z k) (List.replicate k x) z x [] rfl

/-- Finite counter. At zero, Z arms a detector for the next X.
The detector then freezes at the emitted answer forever. -/
inductive State (m : Nat) where
  | pre (r : Fin (m+1))
  | armed
  | flat (b : Bool)
open State
variable [DecidableEq Q]

def tick (r : Fin (m+1)) : Fin (m+1) := ⟨r.val-1,by omega⟩

def machine : Machine Q (State m) where
  answer i p := match p with
    | pre _ => false
    | armed => decide (i = x)
    | flat b => b
  step i p := match p with
    | pre r => if i=x then pre (tick m r) else if i=z ∧ r.val=0 then armed else flat false
    | armed => flat (decide (i=x))
    | flat b => flat b

variable {x z m}

theorem repeats (x z : Q) (i : Q) (p : State m) :
    (machine x z m).answer i ((machine x z m).step i p) = (machine x z m).answer i p := by
  cases p with
  | pre r =>
    by_cases a : i = x
    · simp only [machine,ite_eq_left a]
    by_cases b : i=z ∧ r.val=0
    · simp only [machine,ite_eq_right a,ite_eq_left b,decide_eq_false a]
    · simp only [machine,ite_eq_right a,ite_eq_right b]
  | armed => rfl
  | flat => rfl

theorem quiet (x z : Q) (p : State m) (h : ∀ r, p ≠ pre r)
    (u : List Q) (i j : Q) : diff (machine x z m) (go (machine x z m) p u) i j = false := by
  induction u generalizing p with
  | nil =>
    cases p with
    | pre r => exact (h r rfl).elim
    | armed => simp [go,diff,machine]
    | flat => simp [go,diff,machine]
  | cons q u ih =>
    rw [go]
    apply ih
    cases p with
    | pre r => exact (h r rfl).elim
    | armed => simp [machine]
    | flat => simp [machine]

theorem profile (ne : x ≠ z) (r : Fin (m+1)) (u : List Q) (i j : Q) :
    diff (machine x z m) (go (machine x z m) (pre r) u) i j = true ↔
      (∀ q ∈ u, q = x) ∧ r.val ≤ u.length ∧ i = z ∧ j = x := by
  induction u generalizing r with
  | nil =>
    by_cases a : i=x
    · simp [go,diff,machine,a,ne]
    by_cases b : i=z ∧ r.val=0
    · simp only [go,diff,machine,ite_eq_right a,ite_eq_left b]
      rw [b.1,b.2]
      simp
    · simp only [go,diff,machine,ite_eq_right a,ite_eq_right b]
      simp only [Bool.xor_self,List.length_nil]
      grind
  | cons q u ih =>
    rw [go]
    by_cases a : q=x
    · have c : (tick m r).val ≤ u.length ↔ r.val ≤ u.length + 1 := by
        simp [tick]
      have f : (machine x z m).step q (pre r) = pre (tick m r) := by simp [machine,a]
      rw [f,ih,c]
      simp [a]
    have f : ∀ t, (machine x z m).step q (pre r) ≠ pre t := by
      intro t
      simp [machine,a]
      split <;> simp
    rw [quiet x z _ f]
    simp [a]


def start (a : Fin m) : State m := pre ⟨a.val+1, by omega⟩

theorem initial (ne : x ≠ z) (a : Fin m) (u : List Q) (i j : Q) :
    diff (machine x z m) (go (machine x z m) (start a) u) i j = true ↔
      (∀ q ∈ u, q = x) ∧ a.val < u.length ∧ i = z ∧ j = x := by
  exact profile ne _ _ _ _

theorem shifted (ne : x ≠ z) (a : Fin m) (u : List Q) (i j : Q) :
    diff (machine x z m) (go (machine x z m) ((machine x z m).step x (start a)) u) i j = true ↔
      (∀ q ∈ u, q = x) ∧ a.val ≤ u.length ∧ i = z ∧ j = x := by
  simpa [go,Nat.lt_succ_iff] using initial ne a (x::u) i j

theorem whole (ne : x ≠ z) (a : Fin m) : Whole x z m (machine x z m) (start a) := by
  refine ⟨⟨?_,?_⟩,repeats x z,?_⟩
  · simp only [level,← Bool.not_eq_true,initial ne,List.length_replicate]
    simp
  · rw [level,initial ne]
    exact ⟨(List.eq_replicate_iff.mp rfl).2,by simp,rfl,rfl⟩
  · intro k
    simp [← Bool.not_eq_true,initial ne,ne]

def lead (x : Q) : List Q → Nat
  | [] => 0
  | i::u => if i=x then lead x u + 1 else 0

theorem lead_test (ne : x ≠ z) (k : Nat) (w : List Q) :
    lead x (test x z k ++ w) = k := by
  induction k with
  | zero => simp [lead,test,Ne.symm ne]
  | succ k ih =>
    simp only [test,List.replicate_succ,List.cons_append,lead] at *
    exact congrArg Nat.succ ih

theorem isolated (ne : x ≠ z) (a : Fin m) (w : List Q) :
    let M := machine x z m
    let s := start a
    ¬ Agrees M M s (M.step x s) w ↔ ∃ r, w = test x z a.val ++ r := by
  dsimp only
  constructor
  · intro bad
    apply Classical.byContradiction
    intro no
    apply bad
    intro u i j v e
    apply Bool.eq_iff_iff.mpr
    rw [initial ne,shifted ne]
    constructor
    · rintro ⟨h,l,rfl,rfl⟩
      exact ⟨h,Nat.le_of_lt l,rfl,rfl⟩
    · rintro ⟨h,l,rfl,rfl⟩
      refine ⟨h,?_,rfl,rfl⟩
      by_cases f : u.length = a.val
      · have c := (List.eq_replicate_iff.mpr ⟨f,h⟩ : u = List.replicate a.val j)
        exact (no ⟨v,by simp [e,c,test]⟩).elim
      omega
  · rintro ⟨r,e⟩ h
    have aeq := h (List.replicate a.val x) z x r (by simp [e,test])
    have top : diff (machine x z m)
        (go (machine x z m) ((machine x z m).step x (start a)) (List.replicate a.val x)) z x = true := by
      rw [shifted ne]
      exact ⟨(List.eq_replicate_iff.mp rfl).2,by simp,rfl,rfl⟩
    have impossible := (initial ne a _ _ _).mp (aeq.trans top)
    simpa using impossible.2.1

theorem same_side (ne : x ≠ z) (a b : Fin m) (w : List Q)
    (lo : lead x w < a.val ↔ lead x w < b.val)
    (hi : a.val < lead x w ↔ b.val < lead x w) :
    let M := machine x z m
    let s := start a
    let t := start b
    Agrees M M s t w ∧ Agrees M M (M.step x s) (M.step x t) w := by
  have run (u : List Q) (v : List Q) (e : w = u ++ z :: x :: v)
      (h : ∀ q ∈ u, q = x) : lead x w = u.length := by
    have c := List.eq_replicate_of_mem h
    rw [show w = test x z u.length ++ v by simp only [test,← c,e,List.append_assoc]; rfl]
    exact lead_test ne _ _
  constructor
  · intro u i j v e
    apply Bool.eq_iff_iff.mpr
    rw [initial ne,initial ne]
    by_cases f : (∀ q ∈ u, q=x) ∧ i=z ∧ j=x
    · rcases f with ⟨d,rfl,rfl⟩
      rw [← run u v e d,hi]
    · grind
  · intro u i j v e
    apply Bool.eq_iff_iff.mpr
    rw [shifted ne,shifted ne]
    by_cases f : (∀ q ∈ u, q=x) ∧ i=z ∧ j=x
    · rcases f with ⟨d,rfl,rfl⟩
      rw [run u v e d] at lo
      rw [← Nat.not_lt,← Nat.not_lt,lo]
    · grind


/-- The exact prefixes forced by an arbitrary finite list of tests.
Even the m finite instruments constructed above force all of them. -/
def Witnesses (x z : Q) (m : Nat) (ws : List (List Q)) :=
  ∀ a : Fin m, Separates x (machine x z m) (start a) ws

theorem necessary (ne : x ≠ z) {ws : List (List Q)} (w : Witnesses x z m ws) :
    Covers x z m ws := by
  intro k l
  obtain ⟨a,h,e⟩ := w ⟨k,l⟩
  exact ⟨a,h,(isolated ne ⟨k,l⟩ a).mp e⟩

theorem criterion (ne : x ≠ z) (m : Nat) (ws : List (List Q)) :
    Universal x z m ws ↔ Covers x z m ws := by
  constructor
  · intro u
    exact necessary ne (fun a => u _ _ _ (whole ne a).1)
  · exact enough x z m

theorem finite_criterion (ne : x ≠ z) (m : Nat) (ws : List (List Q)) :
    Witnesses x z m ws ↔ Covers x z m ws :=
  ⟨necessary ne,fun c a => enough x z m c _ _ _ (whole ne a).1⟩

theorem lower (ne : x ≠ z) {ws : List (List Q)} (c : Covers x z m ws) : m ≤ ws.length := by
  have sub : List.range m ⊆ ws.map (lead x) := by
    intro k h
    obtain ⟨w,a,r,f⟩ := c k (List.mem_range.mp h)
    exact List.mem_map.mpr ⟨w,a,by rw [f,lead_test ne]⟩
  simpa using List.nodup_range.length_le_of_subset sub

theorem counter (ne : x ≠ z) {ws : List (List Q)} (short : ws.length < m) :
    ∃ a : Fin m, Whole x z m (machine x z m) (start a) ∧
      ∀ w ∈ ws, Agrees (machine x z m) (machine x z m) (start a)
        ((machine x z m).step x (start a)) w := by
  have no : ¬ Witnesses x z m ws := fun w =>
    (Nat.not_le_of_lt short) (lower ne (necessary ne w))
  obtain ⟨a,h⟩ := Classical.not_forall.mp no
  exact ⟨a,whole ne a,fun w mem => Classical.byContradiction (fun bad => h ⟨w,mem,bad⟩)⟩

omit [DecidableEq Q] in
theorem upper (x z : Q) (m : Nat) :
    let ws := (List.range m).map (test x z)
    ws.length = m ∧ Universal x z m ws := by
  refine ⟨by simp,enough x z m ?_⟩
  intro k l
  exact ⟨test x z k,List.mem_map.mpr ⟨k,List.mem_range.mpr l,rfl⟩,[],by simp⟩

end ChangeQuestion.Search
#print axioms ChangeQuestion.Search.jump
#print axioms ChangeQuestion.Search.enough
#print axioms ChangeQuestion.Search.forced
#print axioms ChangeQuestion.Search.repeats
#print axioms ChangeQuestion.Search.quiet
#print axioms ChangeQuestion.Search.profile
#print axioms ChangeQuestion.Search.initial
#print axioms ChangeQuestion.Search.shifted
#print axioms ChangeQuestion.Search.whole
#print axioms ChangeQuestion.Search.lead_test
#print axioms ChangeQuestion.Search.isolated
#print axioms ChangeQuestion.Search.same_side
#print axioms ChangeQuestion.Search.necessary
#print axioms ChangeQuestion.Search.criterion
#print axioms ChangeQuestion.Search.finite_criterion
#print axioms ChangeQuestion.Search.lower
#print axioms ChangeQuestion.Search.counter
#print axioms ChangeQuestion.Search.upper

/-! The Unique Shortest Suite Theorem.
Count every question in both executions, including the X preparing the second
run. The minimum total cost is m(m+4) and the minimizer is unique up to order. -/
namespace ChangeQuestion.Search
set_option autoImplicit false
variable {Q : Type} {x z : Q} {m : Nat}

def cost (ws : List (List Q)) := (ws.map (fun w => 2*w.length+1)).sum

theorem step_cost (m : Nat) : (m+1)*(m+1+4) = m*(m+4) + (2*(m+2)+1) := by
  simp only [Nat.add_mul,Nat.mul_add,Nat.one_mul,Nat.mul_one]
  omega

theorem attained (x z : Q) (m : Nat) :
    cost ((List.range m).map (test x z)) = m*(m+4) := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [List.range_succ,step_cost,← ih]
    simp [cost,test]

theorem cheapest [DecidableEq Q] (ne : x ≠ z) {ws : List (List Q)}
    (c : Covers x z m ws) :
    m*(m+4) ≤ cost ws ∧
    (cost ws = m*(m+4) → ws.Perm ((List.range m).map (test x z))) := by
  induction m generalizing ws with
  | zero =>
    cases ws with
    | nil => exact ⟨Nat.zero_le _,fun _ => List.Perm.refl _⟩
    | cons a l =>
      refine ⟨Nat.zero_le _,?_⟩
      simp [cost]
  | succ m ih =>
    obtain ⟨w,a,r,b⟩ := c m (Nat.lt_succ_self m)
    obtain ⟨p,q,e⟩ := List.append_of_mem a
    subst ws
    have shorter : Covers x z m (p ++ q) := by
      intro k l
      obtain ⟨u,h,v,d⟩ := c k (by omega)
      refine ⟨u,?_,v,d⟩
      rcases List.mem_append.mp h with h|h
      · exact List.mem_append.mpr (.inl h)
      rcases List.mem_cons.mp h with f|f
      · have uniq : k = m := by
          have g : lead x u = lead x w := congrArg _ f
          rwa [d,b,lead_test ne,lead_test ne] at g
        omega
      · exact List.mem_append.mpr (.inr f)
    obtain ⟨base,perm⟩ := ih shorter
    have price : cost (p ++ w :: q) = cost (p ++ q) + (2*(m+2+r.length)+1) := by
      simp [cost,b,test]
      omega
    rw [step_cost]
    refine ⟨by omega,fun h => ?_⟩
    have empty : r = [] := List.length_eq_zero_iff.mp (by omega)
    rw [empty,List.append_nil] at b
    subst w
    rw [List.range_succ,List.map_append,List.map_singleton]
    exact List.perm_middle.trans ((List.Perm.cons _ (perm (by omega))).trans
      (List.perm_append_comm (l₁ := [test x z m])))

end ChangeQuestion.Search
#print axioms ChangeQuestion.Search.step_cost
#print axioms ChangeQuestion.Search.attained
#print axioms ChangeQuestion.Search.cheapest
