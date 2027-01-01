import Std

/-!
Blueprint 27. Each list position names a distinct actor. Its two fields are
remaining quota and *current* comparison. Named evaluation never merges
positions. Equal descriptors can nevertheless share a counting subproblem.
All results concern total multiplicities, not actor identities or charges.
-/
namespace Residual27

abbrev Slot := Nat × Bool
abbrev Panel := List Slot
def active (a : Slot) := a.1 != 0
def clean (s : Panel) := s.filter active
def toggle (a : Slot) : Slot := (a.1, !a.2)
def paid (a : Slot) : Slot := (a.1-1, a.2)

-- Keep even the spent actor in the ordered reference. Toggle everyone else.
def update (x : Panel) (a : Slot) (y : Panel) : Panel :=
  x.map toggle ++ paid a :: y.map toggle

def positions (v : Panel → Nat) (x : Panel) : Panel → Nat
  | [] => 0
  | a::y =>
      (if active a && a.2 then v (update x a y) else 0) +
      positions v (x ++ [a]) y

def named : Nat → Panel → Nat
  | 0, s => if clean s = [] then 1 else 0
  | n+1, s => positions (named n) [] s

def S : Panel → (Slot → Nat) → Nat
  | [], _ => 0
  | x::xs, f => f x + S xs f

theorem ext {f g : Slot → Nat} (xs : Panel) (h : ∀ a ∈ xs, f a = g a) :
    S xs f = S xs g := by
  induction xs with
  | nil => rfl
  | cons a l ih =>
    simp only [List.forall_mem_cons] at h
    rw [S, S, h.1, ih h.2]

theorem plus (xs : Panel) (f g : Slot → Nat) :
    S xs (fun a => f a + g a) = S xs f + S xs g := by
  induction xs with
  | nil => rfl
  | cons a l ih => simp only [S, ih]; omega

theorem sumPerm (f : Slot → Nat) {s t : Panel} (p : s.Perm t) :
    S s f = S t f := by
  induction p with
  | nil => rfl
  | cons a p ih => simp only [S, ih]
  | swap => simp only [S]; omega
  | trans _ _ ih jh => exact ih.trans jh

-- Consume one representative, drop zero residuals, toggle the rest.
def child (s : Panel) (a : Slot) : Panel :=
  clean [paid a] ++ (s.erase a).map toggle
def branch (v : Panel → Nat) (s : Panel) (a : Slot) :=
  if a.2 then v (child s a) else 0

def paths : Nat → Panel → Nat
  | 0, s => if s = [] then 1 else 0
  | n+1, s => S s (branch (paths n) s)

theorem childPerm {s t : Panel} (p : s.Perm t) (a : Slot) :
    (child s a).Perm (child t a) :=
  List.Perm.append (List.Perm.refl _) ((p.erase a).map toggle)

theorem pathsPerm (n : Nat) {s t : Panel} (p : s.Perm t) :
    paths n s = paths n t := by
  induction n generalizing s t with
  | zero =>
    have h : s = [] ↔ t = [] := by
      have e := p.length_eq
      simp only [← List.length_eq_zero_iff]
      omega
    simp only [paths, h]
  | succ n ih =>
    rw [paths, paths, sumPerm _ p]
    apply ext
    intro a _
    simp only [branch, ih (childPerm p a)]

theorem cleanAppend (x y : Panel) :
    clean (x ++ y) = clean x ++ clean y := List.filter_append x y

theorem cleanToggle (x : Panel) :
    clean (x.map toggle) = (clean x).map toggle := by
  unfold clean
  rw [List.filter_map]
  rfl

theorem removeOccurrence (x : Panel) (a : Slot) (y : Panel) (h : active a = true) :
    ((clean (x ++ a::y)).erase a).Perm (clean x ++ clean y) := by
  have p : (clean (x ++ a::y)).Perm (a :: (clean x ++ clean y)) := by
    rw [cleanAppend]
    have e : clean (a::y) = a :: clean y := by simp [clean, h]
    rw [e]
    exact List.perm_middle
  exact ((List.perm_cons_erase (p.mem_iff.mpr (by simp))).symm.trans p).cons_inv

theorem updatePerm (x : Panel) (a : Slot) (y : Panel) (h : active a = true) :
    (clean (update x a y)).Perm (child (clean (x ++ a::y)) a) := by
  have e : clean (paid a :: y.map toggle) =
      clean [paid a] ++ (clean y).map toggle := by
    rw [← cleanToggle, ← cleanAppend]; rfl
  rw [update, cleanAppend, cleanToggle, e, ← List.append_assoc]
  unfold child
  apply List.Perm.trans (List.Perm.append List.perm_append_comm (List.Perm.refl _))
  rw [List.append_assoc, ← List.map_append]
  exact List.Perm.append (List.Perm.refl _) ((removeOccurrence x a y h).symm.map toggle)

theorem scan (n : Nat) (ih : ∀ s, named n s = paths n (clean s)) (x y : Panel) :
    positions (named n) x y = S (clean y) (branch (paths n) (clean (x ++ y))) := by
  induction y generalizing x with
  | nil => rfl
  | cons a y recy =>
    rw [positions, recy, List.append_assoc, List.singleton_append]
    cases h : active a with
    | false => simp [clean, h]
    | true =>
      have e : clean (a::y) = a :: clean y := by simp [clean, h]
      rw [e, S, ih, pathsPerm n (updatePerm x a y h)]
      simp [branch]

theorem namedPaths (n : Nat) (s : Panel) :
    named n s = paths n (clean s) := by
  induction n generalizing s with
  | zero => rfl
  | succ n ih => exact scan n ih [] s

theorem stable (n : Nat) (s t : Panel) (h : (clean s).Perm (clean t)) :
    named n s = named n t := by
  rw [namedPaths, namedPaths, pathsPerm n h]

def support : Panel → Panel
  | [] => []
  | a::l => if a ∈ support l then support l else a :: support l

theorem memSupport (l : Panel) (a : Slot) : a ∈ support l ↔ a ∈ l := by
  induction l generalizing a with
  | nil => simp [support]
  | cons b l ih =>
    rw [support]
    split
    next h =>
      have m := (ih b).mp h
      rw [ih, List.mem_cons]
      exact ⟨Or.inr, fun h => h.elim (fun e => e ▸ m) id⟩
    next => simp [ih]

theorem nodupSupport (l : Panel) : (support l).Nodup := by
  induction l with
  | nil => exact List.nodup_nil
  | cons b l ih =>
    rw [support]
    split
    · exact ih
    next h => exact List.nodup_cons.mpr ⟨h, ih⟩

theorem selectOnce (c : Panel) (f : Slot → Nat) (a : Slot)
    (h : c.Nodup) (m : a ∈ c) :
    S c (fun b => (if a == b then 1 else 0) * f b) = f a := by
  induction c with
  | nil => contradiction
  | cons b c ih =>
    have nd := List.nodup_cons.mp h
    rcases List.mem_cons.mp m with e|p
    · subst a
      have z : S c (fun _ => 0) = 0 := by
        clear ih nd h
        induction c with
        | nil => rfl
        | cons _ _ ih => simp [S, ih]
      rw [S, ext (g := fun _ => 0) c (by
        intro a ha
        have ne : b ≠ a := by rintro rfl; exact nd.1 ha
        simp [ne]), z]
      simp
    · have ne : a ≠ b := by rintro rfl; exact nd.1 p
      rw [S, ih nd.2 p]
      simp [ne]

theorem groupBy (c l : Panel) (f : Slot → Nat)
    (h : c.Nodup) (cover : ∀ a ∈ l, a ∈ c) :
    S c (fun a => l.count a * f a) = S l f := by
  induction l with
  | nil =>
    have z : S c (fun _ => 0) = 0 := by
      clear cover h
      induction c with
      | nil => rfl
      | cons _ _ ih => simp [S, ih]
    simp [S, z]
  | cons a l ih =>
    simp only [List.forall_mem_cons] at cover
    simp only [List.count_cons, Nat.add_mul, S]
    rw [plus, ih cover.2, selectOnce c f a h cover.1, Nat.add_comm]

def code (a : Slot) : Nat := 2*a.1 + a.2.toNat
def leSlot (a b : Slot) : Bool := decide (code a ≤ code b)
def sort (s : Panel) := s.mergeSort leSlot

theorem sortPerm (s : Panel) : (sort s).Perm s := List.mergeSort_perm s leSlot

theorem sameSort {s t : Panel} (p : s.Perm t) : sort s = sort t := by
  have h : ∀ s, (sort s).Pairwise (fun a b => leSlot a b = true) := by
    intro s
    exact List.pairwise_mergeSort
      (by intro a b c; simp [leSlot]; omega)
      (by intro a b; simp [leSlot]; omega) s
  apply List.Perm.eq_of_pairwise _ (h s) (h t) ((sortPerm s).trans (p.trans (sortPerm t).symm))
  rintro ⟨a, x⟩ ⟨b, y⟩ _ _
  intro lt gt
  have eq : code (a,x) = code (b,y) :=
    Nat.le_antisymm (of_decide_eq_true lt) (of_decide_eq_true gt)
  cases x <;> cases y <;> simp [code] at eq ⊢ <;> omega

def key (s : Panel) := sort (clean s)

theorem keyIff (s t : Panel) :
    key s = key t ↔ ∀ a, (clean s).count a = (clean t).count a := by
  rw [← List.perm_iff_count]
  constructor
  · intro e
    unfold key at e
    exact (sortPerm _).symm.trans (e ▸ sortPerm (clean t))
  · exact sameSort

-- One call per live enabled descriptor. Multiplicity is charged even when
-- several distinct positions have the very same sorted successor.
def compressed : Nat → Panel → Nat
  | 0, s => if s = [] then 1 else 0
  | n+1, s =>
      S (support s) (fun a =>
        s.count a * branch (fun t => compressed n (sort t)) s a)

theorem compressedPaths (n : Nat) (s : Panel) :
    compressed n s = paths n s := by
  induction n generalizing s with
  | zero => rfl
  | succ n ih =>
    rw [compressed, paths, groupBy _ _ _ (nodupSupport s) (fun a => (memSupport s a).mpr)]
    apply ext
    intro a _
    simp only [branch, ih, pathsPerm n (sortPerm (child s a))]

theorem exactTotal (n : Nat) (s : Panel) :
    compressed n (key s) = named n s := by
  rw [compressedPaths, namedPaths, key, pathsPerm n (sortPerm (clean s))]

def mass : Panel → Nat
  | [] => 0
  | a::s => a.1 + mass s

theorem massApp (s t : Panel) : mass (s ++ t) = mass s + mass t := by
  induction s with
  | nil => simp [mass]
  | cons a l ih => simp [mass, ih, Nat.add_assoc]

theorem massToggle (s : Panel) : mass (s.map toggle) = mass s := by
  induction s <;> simp_all [mass, toggle]

theorem oneLess (x : Panel) (a : Slot) (y : Panel) (h : active a = true) :
    mass (update x a y) + 1 = mass (x ++ a::y) := by
  simp only [update, massApp, mass, massToggle, paid]
  simp [active] at h
  omega

theorem done (s : Panel) : clean s = [] ↔ mass s = 0 := by
  induction s with
  | nil => simp [clean, mass]
  | cons a l ih =>
    by_cases h : a.1 = 0
    · have e : clean (a::l) = clean l := by simp [clean, active, h]
      rw [e, ih, mass, h, Nat.zero_add]
    · simp [clean, active, h, mass]

theorem exactDepth (n : Nat) (s : Panel) (h : n ≠ mass s) :
    named n s = 0 := by
  induction n generalizing s with
  | zero => simp [named, done, Ne.symm h]
  | succ n ih =>
    suffices scan0 : ∀ x y : Panel, n+1 ≠ mass (x ++ y) → positions (named n) x y = 0 by
      exact scan0 [] s h
    intro x y
    induction y generalizing x with
    | nil => intros; rfl
    | cons a y recy =>
      intro neq
      rw [positions, recy _ (by simpa using neq), Nat.add_zero]
      split
      next p =>
        have e := oneLess x a y (Bool.and_eq_true _ _ |>.mp p |>.1)
        apply ih
        omega
      next => rfl

theorem compressedDepth (n : Nat) (s : Panel) (h : n ≠ mass s) :
    compressed n (key s) = 0 := (exactTotal n s).trans (exactDepth n s h)

def fixture : Panel := [(2,true), (2,false), (2,true), (2,false)]

set_option maxRecDepth 5000 in
set_option maxHeartbeats 800000 in
theorem originalNamed : named 8 fixture = 44 := by decide +kernel

theorem originalEight : compressed 8 (key fixture) = 44 :=
  (exactTotal 8 fixture).trans originalNamed

end Residual27

