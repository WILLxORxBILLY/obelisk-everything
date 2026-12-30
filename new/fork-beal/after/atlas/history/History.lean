import Mathlib.Data.Nat.Nth
import Mathlib.Data.Nat.Pairing
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.EquivFin

/- A separate synthetic promise. Every positive size c is permitted.
   Each fixed table and each finite-valued observation can have its own job.
   A job sees precisely the preceding history. -/
namespace HistoryModel
set_option autoImplicit false

variable {c : ℕ}
abbrev Stream (c : ℕ) := ℕ → Fin c
abbrev Past (c n : ℕ) := Fin n → Fin c
abbrev Test (c : ℕ) := (n : ℕ) → Past c n → ℕ
abbrev Jobs (c : ℕ) := ℕ → Test c

def prior (s : Stream c) (n : ℕ) : Past c n := fun i => s i
def slot (n : ℕ) := (Nat.unpair n).1
def seen (q : Jobs c) (s : Stream c) (i n : ℕ) := q i n (prior s n)

def Bounded (q : Jobs c) := ∀ i, ∃ b, ∀ n h, q i n h < b

def visits (q : Jobs c) (s : Stream c) (i r : ℕ) :=
  fun n => slot n = i ∧ seen q s i n = r

instance (q : Jobs c) (s : Stream c) (i r : ℕ) : DecidablePred (visits q s i r) :=
  fun _ => inferInstanceAs (Decidable (_ = _ ∧ _ = _))

variable [NeZero c]

/-- At step n the temporary fill outside [0,n) is immaterial. -/
def diagonal (q : Jobs c) (n : ℕ) : Fin c :=
  let u : Stream c := fun j => if _h : j < n then diagonal q j else 0
  let i := slot n
  let r := seen q u i n
  ⟨Nat.count (visits q u i r) n % c, Nat.mod_lt _ (NeZero.pos c)⟩
termination_by n

theorem clock (q : Jobs c) (n i r : ℕ) (h : visits q (diagonal q) i r n) :
    (diagonal q n).val = Nat.count (visits q (diagonal q) i r) n % c := by
  let u : Stream c := fun j => if _h : j < n then diagonal q j else 0
  have agree (m : ℕ) (hm : m ≤ n) : seen q u i m = seen q (diagonal q) i m := by
    apply congrArg (q i m)
    funext j
    simp only [prior,u,dite_eq_left (lt_of_lt_of_le j.isLt hm)]
  have e : Nat.count (visits q u i r) n = Nat.count (visits q (diagonal q) i r) n := by
    rw [Nat.count_eq_card_filter_range,Nat.count_eq_card_filter_range]
    apply congrArg Finset.card
    apply Finset.filter_congr
    intro m hm
    simp only [visits,agree m (Nat.le_of_lt (Finset.mem_range.mp hm))]
  rw [diagonal]
  change Nat.count (visits q u (slot n) (seen q u (slot n) n)) n % c = _
  rw [h.1,agree n le_rfl,h.2,e]

omit [NeZero c] in
theorem recurs (q : Jobs c) (h : Bounded q) (s : Stream c) (i : ℕ) :
    ∃ r, (Set.ofPred (visits q s i r)).Infinite := by
  obtain ⟨b,bound⟩ := h i
  by_contra! finite
  have existsBound (r : ℕ) : ∃ k, ∀ n, visits q s i r n → n ≤ k := by
    obtain ⟨k,hk⟩ := (finite r).bddAbove
    exact ⟨k,fun n hn => hk (show n ∈ Set.ofPred (visits q s i r) from hn)⟩
  choose k hk using existsBound
  let m := (Finset.range b).sup k
  let n := Nat.pair i (m+1)
  let r := seen q s i n
  have v : visits q s i r n := ⟨by simp [slot,n],rfl⟩
  have up : n ≤ m := (hk r n v).trans (Finset.le_sup (f:=k) (Finset.mem_range.mpr (bound n _)))
  exact (Nat.not_succ_le_self m) ((Nat.right_le_pair i (m+1)).trans up)

/-- Each job has one fixed response behind which all next colors occur
    at arbitrarily large lengths. -/
theorem rainbow (q : Jobs c) (h : Bounded q) (i : ℕ) :
    ∃ r, ∀ a : Fin c, ∀ N, ∃ n ≥ N, seen q (diagonal q) i n = r ∧ diagonal q n = a := by
  obtain ⟨r,inf⟩ := recurs q h (diagonal q) i
  let p := visits q (diagonal q) i r
  refine ⟨r,fun a N => ?_⟩
  let k := a.val + N*c
  let n := Nat.nth p k
  have v : visits q (diagonal q) i r n := Nat.nth_mem_of_infinite inf k
  have ct : Nat.count p n = k := Nat.count_nth_of_infinite inf k
  have le : k ≤ n := ct ▸ (Nat.count_le p (n:=n))
  refine ⟨n,((Nat.le_mul_of_pos_right N (NeZero.pos c)).trans (Nat.le_add_left _ _)).trans le,
    v.2,Fin.ext ?_⟩
  rw [clock q n i r v,ct,Nat.add_mul_mod_self_right,Nat.mod_eq_of_lt a.isLt]

#print axioms clock
#print axioms recurs
#print axioms rainbow

/-- Visible data. Only the promise depends on a stream. -/
structure Input (c : ℕ) (Y : Type) where
  n : ℕ
  hist : Past c n
  tab : Fin c → Y

variable {Y : Type}

def valid (s : Stream c) (x : Input c Y) := x.hist = prior s x.n
def answer (s : Stream c) (x : Input c Y) := x.tab (s x.n)

def task (Q : Input c Y → ℕ) (t : Fin c → Y) : Test c :=
  fun n h => Q ⟨n,h,t⟩

/-- If a table-specific observation occurs in the enumeration, that
    table's entire list survives at a single attained observation. -/
theorem prescribed (q : Jobs c) (bounded : Bounded q)
    (Q : Input c Y → ℕ) (t : Fin c → Y) (job : ∃ i, q i = task Q t) :
    ∃ r, ∀ a : Fin c, ∀ N, ∃ x, N ≤ x.n ∧ valid (diagonal q) x ∧ Q x = r ∧
      answer (diagonal q) x = t a := by
  obtain ⟨i,hi⟩ := job
  obtain ⟨r,hr⟩ := rainbow q bounded i
  refine ⟨r,fun a N => ?_⟩
  obtain ⟨n,le,v,e⟩ := hr a N
  unfold seen at v
  rw [hi] at v
  exact ⟨⟨n,prior (diagonal q) n,t⟩,le,rfl,v,congrArg t e⟩

abbrev Bit (c : ℕ) := Input c Bool
abbrev Reply (c : ℕ) := (Fin c → Bool) × Bool × Bool

/-- Only the visible histories, lengths and tables enter the comparison. -/
def pair (x y : Bit c) : Reply c :=
  (x.tab, decide (x.n < y.n), if h : x.n < y.n then x.tab (y.hist ⟨x.n,h⟩) else false)

variable {m : ℕ}
abbrev ListIn (c m : ℕ) := Fin m → Bit c
abbrev Record (c m : ℕ) := Fin m → Fin m → Reply c
def transcript (x : ListIn c m) : Record c m := fun i j => pair (x i) (x j)
def labels (s : Stream c) (x : ListIn c m) : Fin m → Bool := answer s ∘ x

/-- A fixed record defines a table with at most c rows. -/
def rows (d : Record c m) (a : Fin c) (i : Fin m) : Bool :=
  if ∃ j, (d i j).2.1 = true then decide (∃ j, (d i j).2.2 = true)
  else (d i i).1 a

omit [NeZero c] in
theorem fits_record (s : Stream c) (x : ListIn c m) (ok : ∀ i, valid s (x i))
    (j : Fin m) (maximal : ∀ i, (x i).n ≤ (x j).n) :
    labels s x = rows (transcript x) (s (x j).n) := by
  funext i
  have one (u : Fin m) :
      (transcript x i u).2.1 = true ↔ (x i).n < (x u).n := by
    simp [transcript,pair]
  have two (u : Fin m) :
      (transcript x i u).2.2 = true ↔ (x i).n < (x u).n ∧ answer s (x i) = true := by
    unfold valid at ok
    simp only [transcript,pair,ok u]
    by_cases h : (x i).n < (x u).n
    · simp [h,prior,answer]
    · simp [h]
  change answer s (x i) = _
  unfold rows
  simp only [one,two]
  split
  · rename_i t
    simp [exists_and_right,t]
  · rename_i t
    have eq : (x i).n = (x j).n := Nat.le_antisymm (maximal i)
      (Nat.le_of_not_gt (fun e => t ⟨j,e⟩))
    exact congrArg (x i).tab (congrArg s eq)

/-- All independent input lists of a common length and transcript are
    covered by one c-row table, even when their internal lengths vary. -/
theorem at_most (s : Stream c) (d : Record c m) (x : ListIn c m)
    (ok : ∀ i, valid s (x i)) (same : transcript x = d) :
    ∃ a, labels s x = rows d a := by
  subst d
  by_cases le : 0 < m
  · obtain ⟨j,_,p⟩ := Finset.exists_max_image Finset.univ (fun i => (x i).n)
      ⟨⟨0,le⟩,Finset.mem_univ _⟩
    exact ⟨s (x j).n,fits_record s x ok j (fun i => p i (Finset.mem_univ _))⟩
  · have e : m = 0 := by omega
    subst m
    exact ⟨0,funext fun i => Fin.elim0 i⟩

#print axioms prescribed
#print axioms fits_record
#print axioms at_most

def split (x : Input c (Fin m → Bool)) : ListIn c m :=
  fun i => ⟨x.n,x.hist,fun a => x.tab a i⟩

/-- Equality of visible lengths forces the same pair transcript across
    all colors. Extra fixed finite observations may also be required. -/
theorem list_lower (q : Jobs c) (bounded : Bounded q)
    (Q : ListIn c m → ℕ) (t : Fin c → Fin m → Bool)
    (job : ∃ i, q i = task (Q ∘ split) t) :
    ∃ d : Record c m, ∃ r, ∀ a : Fin c, ∀ N : ℕ, ∃ x : ListIn c m,
      (∀ i, N ≤ (x i).n ∧ valid (diagonal q) (x i)) ∧
      transcript x = d ∧ Q x = r ∧ labels (diagonal q) x = t a := by
  obtain ⟨r,h⟩ := rainbow q bounded job.choose
  refine ⟨fun i _ => (fun a => t a i,false,false),r,fun a N => ?_⟩
  obtain ⟨n,le,u,e⟩ := h a N
  have v := u
  unfold seen at v
  rw [job.choose_spec] at v
  let x : Input c (Fin m → Bool) := ⟨n,prior (diagonal q) n,t⟩
  refine ⟨split x,fun _ => ⟨le,rfl⟩,?_,?_,?_⟩
  · funext i j
    simp [transcript,pair,split,x]
  · exact v
  · exact congrArg t e

#print axioms list_lower
end HistoryModel
