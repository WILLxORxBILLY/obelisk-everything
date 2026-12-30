import Init
/-!
Complete binary marginal tables on a declared family of tests.
A word lists coordinates and required values. The count of a word is
the number of occurrences satisfying *all* its entries simultaneously.
Compatible subset marginals extend by identifying repeated coordinates
and assigning zero to conflicting words.

Portions of the list formulation and the projection lemma adapt
Report 05 (One.Local). No selection or realization operation is added.
-/

namespace Port
set_option autoImplicit false
variable {S : Type}

abbrev Test (S : Type) := S × Bool
abbrev Word (S : Type) := List (Test S)
abbrev Counts (S : Type) := Word S → Nat
abbrev Population (S : Type) := List (S → Bool)

def Respects (x : S → Bool) (w : Word S) : Prop :=
  ∀ p ∈ w, x p.1 = p.2

structure Tables (d : Nat) (μ : Counts S) : Prop where
  perm : ∀ l l' : Word S, l.length ≤ d → l.Perm l' → μ l = μ l'
  split : ∀ (l : Word S) (i : S), l.length < d →
    μ ((i,false)::l) + μ ((i,true)::l) = μ l

/-- Agreement includes every word up through the advertised depth. -/
def Match (d : Nat) (μ ν : Counts S) := ∀ l : Word S, l.length ≤ d → μ l = ν l

variable {d : Nat} {μ ν : Counts S}

def pin (μ : Counts S) (p : Test S) : Counts S := fun l => μ (p::l)

theorem restrict (h : Tables (d+1) μ) (p : Test S) : Tables d (pin μ p) := by
  constructor
  · intro l l' le eq
    exact h.perm _ _ (by simp; omega) (List.Perm.cons p eq)
  · intro l i le
    unfold pin
    rw [h.perm _ _ (by simp; omega) (List.Perm.swap (i,false) p l),
        h.perm _ _ (by simp; omega) (List.Perm.swap (i,true) p l)]
    exact h.split _ i (by simp; omega)

theorem restrict_match (eq : Match (d+1) μ ν) (p : Test S) :
    Match d (pin μ p) (pin ν p) :=
  fun _ h => eq _ (by simp; omega)

theorem smaller (h : Tables d μ) (p : Test S) (l : Word S) (hl : l.length < d) :
    μ (p::l) ≤ μ l := by
  rcases p with ⟨i,b⟩
  have eq := h.split l i hl
  cases b <;> omega

theorem project (h : Tables d μ) (p : Test S) (l : Word S)
    (hl : l.length < d) : μ (p::l) ≤ μ [p] := by
  induction l with
  | nil => exact Nat.le_refl _
  | cons q l ih =>
    simp only [List.length_cons] at hl
    rw [h.perm _ _ (by simp; omega) (List.Perm.swap q p l)]
    exact Nat.le_trans (smaller h q (p::l) (by simp; omega)) (ih (by omega))

/-- A hidden disagreement at the next depth costs a full power of two.
The proof needs only split and permutation, even if words repeat tests. -/
theorem trade (a : Tables (d+1) μ) (b : Tables (d+1) ν)
    (eq : Match d μ ν) (w : Word S) (len : w.length = d+1)
    (ne : μ w ≠ ν w) : 2^d ≤ μ [] := by
  induction d generalizing μ ν w with
  | zero =>
    cases w with
    | nil => simp at len
    | cons p l =>
      have hl : l = [] := by simpa using len
      subst l
      have hm := smaller a p [] (by simp)
      have hn := smaller b p [] (by simp)
      have he := eq [] (by simp)
      omega
  | succ d ih =>
    cases w with
    | nil => simp at len
    | cons p l =>
      rcases p with ⟨i,r⟩
      have hl : l.length = d+1 := by simpa using len
      have ha := a.split l i (by omega)
      have hb := b.split l i (by omega)
      have he := eq l (by omega)
      have each : ∀ t : Bool, 2^d ≤ μ [(i,t)] := by
        intro t
        apply ih (restrict a (i,t)) (restrict b (i,t)) (restrict_match eq (i,t)) l hl
        unfold pin
        cases r <;> cases t <;> omega
      have h := a.split [] i (by simp)
      have hf := each false
      have ht := each true
      rw [Nat.pow_succ]
      omega

/-- Any two next-step tables on fewer occurrences must agree. -/
theorem extend_match (a : Tables (d+1) μ) (b : Tables (d+1) ν)
    (eq : Match d μ ν) (size : μ [] < 2^d) : Match (d+1) μ ν := by
  intro l h
  by_cases le : l.length ≤ d
  · exact eq l le
  · exact Classical.byContradiction (fun ne =>
      Nat.not_lt_of_ge (trade a b eq l (by omega) ne) size)

/-- At depth d the full occurrence law, if realized at all, is unique
below total 2^d. Equality here is of all cylinder counts. -/
theorem unique_law (a : ∀ m, Tables m μ) (b : ∀ m, Tables m ν)
    (eq : Match d μ ν) (size : μ [] < 2^d) : μ = ν := by
  have all : ∀ t, Match (d+t) μ ν := by
    intro t
    induction t with
    | zero => exact eq
    | succ t ih =>
      apply extend_match (a _) (b _) ih
      exact Nat.lt_of_lt_of_le size
        (Nat.pow_le_pow_right (by decide) (Nat.le_add_right d t))
  funext l
  exact all l.length l (by omega)


def hit (x : S → Bool) : Word S → Nat
  | [] => 1
  | p::l => if x p.1 = p.2 then hit x l else 0

def count : Population S → Counts S
  | [] => fun _ => 0
  | x::xs => fun l => hit x l + count xs l

theorem hit_perm (x : S → Bool) {l r : Word S} (eq : l.Perm r) : hit x l = hit x r := by
  induction eq with
  | nil => rfl
  | cons p _ ih => simp [hit, ih]
  | swap p q l =>
    simp only [hit]
    split <;> split <;> simp_all
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem law (xs : Population S) (m : Nat) : Tables m (count xs) := by
  induction xs with
  | nil =>
    constructor
    · intros; rfl
    · intros; rfl
  | cons x xs ih =>
    constructor
    · intro l r le eq
      simp only [count, hit_perm x eq, ih.perm _ _ le eq]
    · intro l i le
      have hp := ih.split l i le
      cases e : x i <;> simp [count, hit, e] <;> omega

theorem count_append (xs ys : Population S) (l : Word S) :
    count (xs ++ ys) l = count xs l + count ys l := by
  induction xs with
  | nil => simp [count]
  | cons x xs ih => simp [count, ih, Nat.add_assoc]

theorem count_nil (xs : Population S) : count xs [] = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [count, hit, ih, Nat.add_comm]

theorem identical (n : Nat) (x : S → Bool) (l : Word S) :
    count (List.replicate n x) l = n * hit x l := by
  induction n with
  | zero => simp [count]
  | succ n ih => simp [List.replicate_succ, count, ih, Nat.succ_mul, Nat.add_comm]

def Split (μ : Counts S) := ∃ i, 0 < μ [(i,false)] ∧ 0 < μ [(i,true)]

/-- If no test splits, the full table is realized by repetitions of a
single assignment, including the empty-population case. -/
theorem deterministic (h : Tables d μ) (single : ¬Split μ) :
    ∃ xs : Population S, Match d μ (count xs) := by
  let x := fun i => decide (μ [(i,false)] = 0)
  have zero : ∀ i, μ [(i,!(x i))] = 0 := by
    intro i
    have no : ¬(0 < μ [(i,false)] ∧ 0 < μ [(i,true)]) :=
      fun pair => single ⟨i,pair⟩
    by_cases z : μ [(i,false)] = 0
    · simp [x, z]
    · simp [x, z]; omega
  refine ⟨List.replicate (μ []) x, ?_⟩
  intro l hl
  rw [identical]
  induction l with
  | nil => simp [hit]
  | cons p l ih =>
    rcases p with ⟨i,r⟩
    have lt : l.length < d := by simp only [List.length_cons] at hl; omega
    have hn := project h (i,!(x i)) l lt
    rw [zero i] at hn
    have hs := h.split l i lt
    have he := ih (by omega)
    cases e : x i <;> cases r <;> simp [hit, e] at hn ⊢ <;> omega

/-- Glue both positive conditional populations. At the last level,
agreement one level lower suffices by the trade bound. -/
theorem glue (h : Tables (d+1) μ) (size : μ [] < 2^d) (i : S)
    (xs ys : Population S)
    (left : Match d (pin μ (i,false)) (count xs))
    (right : Match d (pin μ (i,true)) (count ys)) :
    Match (d+1) μ (count (xs ++ ys)) := by
  refine extend_match h (law _ _) ?_ size
  intro l le
  rw [count_append, ← left l le, ← right l le]
  exact (h.split l i (by omega)).symm

/-- A depth strictly above the total count forces a genuine global
integer population. The proof splits both ways at every live test. -/
theorem whole (h : Tables d μ) (size : μ [] < d) :
    ∃ xs : Population S, Match d μ (count xs) := by
  induction d generalizing μ with
  | zero => omega
  | succ d ih =>
    by_cases s : Split μ
    · obtain ⟨i,a,b⟩ := s
      have eq := h.split [] i (by simp)
      obtain ⟨xs,left⟩ := ih (restrict h (i,false)) (by simp [pin]; omega)
      obtain ⟨ys,right⟩ := ih (restrict h (i,true)) (by simp [pin]; omega)
      have lt : μ [] < 2^d := Nat.lt_of_le_of_lt (by omega) Nat.lt_two_pow_self
      exact ⟨xs ++ ys, glue h lt i xs ys left right⟩
    · exact deterministic h s

theorem whole_unique (h : Tables d μ) (size : μ [] < d) :
    ∃ xs : Population S, xs.length = μ [] ∧ Match d μ (count xs) ∧
      ∀ ys : Population S, Match d μ (count ys) → count xs = count ys := by
  obtain ⟨xs,hx⟩ := whole h size
  have len := hx [] (by simp)
  refine ⟨xs, (count_nil xs).symm.trans len.symm, hx, ?_⟩
  intro ys hy
  refine unique_law (law xs) (law ys) (d:=d) ?_ ?_
  · intro l le
    exact (hx l le).symm.trans (hy l le)
  · rw [← len]
    exact Nat.lt_trans size Nat.lt_two_pow_self


def Supports (r : Nat) (μ : Counts S) (x : S → Bool) :=
  ∀ l : Word S, l.length ≤ r → Respects x l → 0 < μ l

theorem hit_full {x : S → Bool} {l : Word S} (ok : Respects x l) : hit x l = 1 := by
  induction l with
  | nil => rfl
  | cons p l ih =>
    have h : x p.1 = p.2 := ok _ (by simp)
    have rest : Respects x l := fun q mem => ok q (List.mem_cons_of_mem _ mem)
    simp [hit,h,ih rest]

theorem hit_zero {x : S → Bool} {l : Word S} (bad : ¬Respects x l) : hit x l = 0 := by
  induction l with
  | nil => simp [Respects] at bad
  | cons p l ih =>
    by_cases h : x p.1 = p.2
    · have rest : ¬Respects x l := by
        intro ok
        apply bad
        intro q mem
        rcases List.mem_cons.mp mem with rfl | hin
        · exact h
        · exact ok q hin
      simp [hit,h,ih rest]
    · simp [hit,h]

theorem some_witness (pos : 0 < μ []) (real : ∃ xs : Population S, Match d μ (count xs)) :
    ∃ x, Supports d μ x := by
  obtain ⟨xs,hm⟩ := real
  cases xs with
  | nil => have : μ [] = 0 := hm [] (by simp); omega
  | cons x xs =>
    refine ⟨x, ?_⟩
    intro l len ok
    simp only [hm _ len, count, hit_full ok]
    omega

/-- Witness-only improvement over Report 05. Pin a minority for up to
j steps, then use whole-population gluing at the remaining depth r.
All words up to arity r, including any forbidden local response, count. -/
theorem extract {r j : Nat} (h : Tables (r+j) μ) (pos : 0 < μ [])
    (limit : μ [] < r * 2^j) : ∃ x, Supports r μ x := by
  induction j generalizing μ with
  | zero =>
    apply some_witness pos
    exact whole h (by simpa using limit)
  | succ j ih =>
    by_cases split : Split μ
    · obtain ⟨i,a,b⟩ := split
      have pair := h.split [] i (by simp; omega)
      rw [Nat.pow_succ, ← Nat.mul_assoc] at limit
      have small : ∃ t, 0 < μ [(i,t)] ∧ μ [(i,t)] < r * 2^j := by
        rcases Nat.le_total (μ [(i,false)]) (μ [(i,true)]) with le|le
        · exact ⟨false,a,by omega⟩
        · exact ⟨true,b,by omega⟩
      obtain ⟨t,p,u⟩ := small
      obtain ⟨x,ok⟩ := ih (restrict h (i,t)) p u
      refine ⟨x, ?_⟩
      intro l len hx
      exact Nat.lt_of_lt_of_le (ok _ len hx) (smaller h (i,t) l (by omega))
    · obtain ⟨x,ok⟩ := some_witness pos (deterministic h split)
      exact ⟨x,fun l len => ok _ (by omega)⟩


namespace Sharp

/-- For any d ≥ 2 take d+1 coordinates. At each d-subset place one
occurrence on each word of Hamming weight one. Equivalently start with
the d+1 global singleton atoms and subtract an all-zero atom on every
restriction. Only the restrictions are nonnegative. -/
abbrev Coord (d : Nat) := Fin (d+1)
def point (i : Coord d) : Coord d → Bool := fun j => decide (i=j)
def atoms (d : Nat) : Population (Coord d) :=
  (List.finRange (d+1)).map point
def empty (d : Nat) : Coord d → Bool := fun _ => false
def obstacle (d : Nat) : Counts (Coord d) := fun l => count (atoms d) l - hit (empty d) l

theorem mass (d : Nat) : count (atoms d) [] = d+1 := by
  simp [count_nil,atoms]

theorem total (d : Nat) : obstacle d [] = d := by
  simp [obstacle,mass,hit]

theorem singleton (i : Coord d) : count (atoms d) [(i,true)] = 1 := by
  have all : ∀ xs : List (Coord d), count (xs.map point) [(i,true)] = xs.count i := by
    intro xs
    induction xs with
    | nil => simp [count]
    | cons j js ih =>
      by_cases eq : j=i
      · subst j; simp [count,hit,point,ih,Nat.add_comm]
      · simp [count,hit,point,eq,ih]
  unfold atoms
  rw [all, (List.nodup_finRange _).count]
  simp

theorem many {l : Word (Coord d)} (ok : Respects (empty d) l) :
    d+1 ≤ count (atoms d) l + l.length := by
  induction l with
  | nil => simp [mass]
  | cons p l ih =>
    rcases p with ⟨i,r⟩
    have hr : false = r := ok (i,r) (by simp)
    subst r
    have hi := ih (fun q mem => ok _ (List.mem_cons_of_mem _ mem))
    have h := law (atoms d) (l.length+1)
    have pr := project h (i,true) l (by omega)
    rw [singleton] at pr
    have pair := h.split l i (by omega)
    simp only [List.length_cons]
    omega

theorem legal {l : Word (Coord d)} (len : l.length ≤ d) :
    hit (empty d) l ≤ count (atoms d) l := by
  by_cases ok : Respects (empty d) l
  · rw [hit_full ok]
    have := many ok
    omega
  · rw [hit_zero ok]
    omega

theorem compatible (d : Nat) : Tables d (obstacle d) := by
  have a := law (atoms d) d
  constructor
  · intro l r len p
    simp only [obstacle, a.perm _ _ len p, hit_perm _ p]
  · intro l i len
    have h := a.split l i len
    have e : hit (empty d) ((i,false)::l) + hit (empty d) ((i,true)::l) =
        hit (empty d) l := by simp [hit,empty]
    have h0 := legal (l:=(i,false)::l) (by simp; omega)
    have h1 := legal (l:=(i,true)::l) (by simp; omega)
    unfold obstacle
    omega

theorem pair_zero (i j : Coord d) (ne : i ≠ j) :
    obstacle d [(i,true),(j,true)] = 0 := by
  have no : ∀ xs : List (Coord d),
      count (xs.map point) [(i,true),(j,true)] = 0 := by
    intro xs
    induction xs with
    | nil => rfl
    | cons x xs ih =>
      by_cases eq : x=i
      · subst x
        simp [count,hit,point,ne,ih]
      · simp [count,hit,point,eq,ih]
  unfold obstacle atoms
  rw [no]
  omega

def avoid (i : Coord d) : Word (Coord d) :=
  ((List.finRange (d+1)).erase i).map (fun j => (j,false))

theorem avoid_len (i : Coord d) : (avoid i).length = d := by
  simp [avoid,List.length_erase_of_mem (List.mem_finRange i)]

theorem avoid_zero (i : Coord d) : obstacle d (avoid i) = 0 := by
  have blank : Respects (empty d) (avoid i) := by
    intro p mem
    rcases List.mem_map.mp mem with ⟨j,_,rfl⟩
    rfl
  have upper : ∀ xs : List (Coord d),
      count (xs.map point) (avoid i) ≤ xs.count i := by
    intro xs
    induction xs with
    | nil => simp [count]
    | cons j js ih =>
      have h : hit (point j) (avoid i) ≤ (if j=i then 1 else 0) := by
        by_cases eq : j=i
        · by_cases a : Respects (point j) (avoid i)
          · rw [hit_full a]; simp [eq]
          · simp [hit_zero a]
        · have notOk : ¬Respects (point j) (avoid i) := by
            intro ok
            have hm : (j,false) ∈ avoid i := by
              apply List.mem_map.mpr
              exact ⟨j,(List.mem_erase_of_ne eq).mpr (List.mem_finRange j),rfl⟩
            have := ok _ hm
            simp [point] at this
          simp [hit_zero notOk]
      by_cases eq : j=i
      · simp [eq] at h
        simp [eq, count]; omega
      · simp [eq] at h
        simp [count,eq,h,ih]
  have atMost := upper (List.finRange (d+1))
  rw [(List.nodup_finRange _).count] at atMost
  simp at atMost
  simp only [obstacle,atoms,hit_full blank]
  omega

theorem no_witness (hd : 2 ≤ d) : ¬∃ x, Supports d (obstacle d) x := by
  rintro ⟨x,ok⟩
  have only : ∃ i, ∀ j, j ≠ i → x j = false := by
    by_cases some : ∃ i, x i = true
    · obtain ⟨i,hi⟩ := some
      refine ⟨i,?_⟩
      intro j ne
      cases hj : x j with
      | false => rfl
      | true =>
        have both : Respects x [(j,true),(i,true)] := by
          intro p mem
          simp only [List.mem_cons,List.not_mem_nil,or_false] at mem
          rcases mem with rfl|rfl
          · exact hj
          · exact hi
        have h := ok [(j,true),(i,true)] hd both
        rw [pair_zero j i ne] at h
        omega
    · refine ⟨⟨0, by omega⟩, ?_⟩
      intro j _
      cases hj : x j with
      | false => rfl
      | true => exact False.elim (some ⟨j,hj⟩)
  obtain ⟨i,h⟩ := only
  have yes : Respects x (avoid i) := by
    intro p mem
    rcases List.mem_map.mp mem with ⟨j,m,rfl⟩
    apply h j
    intro eq
    subst j
    exact (List.nodup_finRange _).not_mem_erase m
  have h0 := ok (avoid i) (Nat.le_of_eq (avoid_len i)) yes
  rw [avoid_zero] at h0
  omega

theorem depth_sharp (hd : 2 ≤ d) :
    ∃ μ : Counts (Coord d), Tables d μ ∧ μ [] = d ∧
      (¬∃ x, Supports d μ x) ∧ (¬∃ xs, Match d μ (count xs)) := by
  refine ⟨obstacle d,compatible d,total d,no_witness hd,?_⟩
  intro real
  have p : 0 < obstacle d [] := by rw [total]; omega
  exact no_witness hd (some_witness p real)
end Sharp

end Port

#print axioms Port.trade
#print axioms Port.extend_match
#print axioms Port.unique_law
#print axioms Port.law
#print axioms Port.deterministic
#print axioms Port.glue
#print axioms Port.whole
#print axioms Port.whole_unique
#print axioms Port.some_witness
#print axioms Port.extract
#print axioms Port.Sharp.legal
#print axioms Port.Sharp.compatible
#print axioms Port.Sharp.total
#print axioms Port.Sharp.no_witness
#print axioms Port.Sharp.depth_sharp
