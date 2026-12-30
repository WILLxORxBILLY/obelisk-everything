import Init

/-!
# Labelled prefix choices at all observed sites

Every one of `m` independent positions has the same supplied menu and weight
function. Repetitions in a menu contribute separately. The reference sum
retains the ordered list of chosen stops. At a cut we may discard the positions
that ended in this gap when the remaining question depends only on the
surviving list, in its original relative order. We prove the resulting
coefficient and iterate it across an arbitrary number of observed sites.
-/

namespace Blueprint.Width

variable {α β : Type}

def total (xs : List α) (f : α → Nat) : Nat := (xs.map f).sum

@[simp] theorem total_nil (f : α → Nat) : total [] f = 0 := rfl
@[simp] theorem total_cons (x : α) (xs : List α) (f : α → Nat) :
    total (x :: xs) f = f x + total xs f := rfl

theorem total_add (xs : List α) (f g : α → Nat) :
    total xs (fun x => f x + g x) = total xs f + total xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [total_cons, ih, total_cons, total_cons]
    ac_rfl

theorem total_scale (xs : List α) (a : Nat) (f : α → Nat) :
    total xs (fun x => a * f x) = a * total xs f := by
  induction xs with
  | nil => rfl
  | cons x xs ih => rw [total_cons, ih, total_cons, Nat.mul_add]

@[simp] theorem total_zero (xs : List α) : total xs (fun _ => 0) = 0 := by
  induction xs <;> simp_all

theorem total_map (xs : List α) (p : α → β) (f : β → Nat) :
    total (xs.map p) f = total xs (fun x => f (p x)) := by
  simp [total, Function.comp_def]

theorem total_swap (xs : List α) (ys : List β) (f : α → β → Nat) :
    total xs (fun x => total ys (f x)) =
    total ys (fun y => total xs (fun x => f x y)) := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [total_cons, ih]
    exact (total_add ys _ _).symm

/-- Pascal's recurrence counts the ways to choose the surviving positions. -/
def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | m + 1, s + 1 => choose m (s + 1) + choose m s

theorem choose_above {m s : Nat} (h : m < s) : choose m s = 0 := by
  induction m generalizing s with
  | zero => cases s <;> simp_all [choose]
  | succ m ih =>
    cases s with
    | zero => omega
    | succ s => rw [choose, ih (show m < s + 1 by omega), ih (show m < s by omega)]

def coeff (a m s : Nat) := choose m s * a ^ (m - s)

theorem coeff_succ (a m s : Nat) :
    coeff a (m + 1) (s + 1) = a * coeff a m (s + 1) + coeff a m s := by
  unfold coeff
  rw [choose, Nat.add_mul, Nat.succ_sub_succ]
  by_cases h : m < s + 1
  · simp [choose_above h]
  · rw [show m - s = (m - (s + 1)) + 1 by omega, Nat.pow_succ]
    ac_rfl

def splitSum (a m : Nat) (f : Nat → Nat) : Nat :=
  total (List.range (m + 1)) fun s => coeff a m s * f s

theorem split_succ (a m : Nat) (f : Nat → Nat) :
    splitSum a (m + 1) f =
      a * splitSum a m f + splitSum a m (fun s => f (s + 1)) := by
  have boundary : total (List.range (m + 1)) (fun s => a * (coeff a m s * f s)) =
      total (List.range (m + 2)) (fun s => a * (coeff a m s * f s)) := by
    rw [List.range_succ (n := m + 1)]
    simp [total, coeff, choose_above (Nat.lt_succ_self m)]
  unfold splitSum
  rw [← total_scale, boundary, List.range_succ_eq_map (n := m + 1)]
  simp only [total_cons, total_map]
  simp only [coeff_succ, Nat.add_mul, Nat.mul_assoc]
  rw [total_add]
  have h : coeff a (m + 1) 0 = a * coeff a m 0 := by
    simp [coeff, choose, Nat.pow_succ, Nat.mul_comm]
  rw [h, Nat.mul_assoc, ← Nat.add_assoc]

theorem split_swap (a m : Nat) (menu : List α) (w : α → Nat) (g : α → Nat → Nat) :
    total menu (fun j => w j * splitSum a m (g j)) =
    splitSum a m (fun s => total menu (fun j => w j * g j s)) := by
  unfold splitSum
  simp only [← total_scale]
  rw [total_swap]
  simp only [Nat.mul_left_comm]

/-- Reference sum over ordered choices, with one factor of w per position. -/
def labelled (menu : List α) (w : α → Nat) : Nat → (List α → Nat) → Nat
  | 0, f => f []
  | m + 1, f => total menu fun j => w j * labelled menu w m (fun js => f (j :: js))

def paths (menu : List α) : Nat → List (List α)
  | 0 => [[]]
  | m + 1 => menu.flatMap fun j => (paths menu m).map (j :: ·)

theorem total_flatMap (xs : List α) (p : α → List β) (f : β → Nat) :
    total (xs.flatMap p) f = total xs (fun x => total (p x) f) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [List.flatMap_cons, total_cons, ← ih]
    simp [total]

theorem reference (menu : List α) (w : α → Nat) (m : Nat) (f : List α → Nat) :
    labelled menu w m f =
      total (paths menu m) (fun js => (js.map w).prod * f js) := by
  induction m generalizing f with
  | zero => simp [paths, labelled]
  | succ m ih =>
    simp only [paths, labelled, total_flatMap, total_map, List.map_cons,
      List.prod_cons, Nat.mul_assoc, total_scale, ih]

theorem labelled_size (menu : List α) (w : α → Nat) (m : Nat) (f : Nat → List α → Nat) :
    labelled menu w m (fun js => f js.length js) = labelled menu w m (f m) := by
  induction m generalizing f with
  | zero => rfl
  | succ m ih =>
    rw [labelled, labelled]
    apply congrArg (total menu)
    funext j
    exact congrArg (w j * ·) (ih fun n js => f (n + 1) (j :: js))

theorem labelled_const (menu : List α) (w : α → Nat) (m b : Nat) :
    labelled menu w m (fun _ => b) = total menu w ^ m * b := by
  induction m with
  | zero => simp [labelled]
  | succ m ih =>
    simp only [labelled, ih]
    simp only [Nat.mul_comm (w _) (total menu w ^ m * b)]
    rw [total_scale, Nat.pow_succ]
    ac_rfl

theorem split_first (menu : List α) (w : α → Nat) (alive : α → Bool)
    (b : Nat) (g : α → Nat) :
    total menu (fun j => w j * (if alive j then g j else b)) =
    total (menu.filter fun j => !alive j) w * b +
      total (menu.filter alive) (fun j => w j * g j) := by
  induction menu with
  | nil => simp
  | cons j js ih =>
    rw [total_cons, ih]
    cases h : alive j <;> simp [h, Nat.add_mul, Nat.add_assoc, Nat.add_left_comm]

/-- Any score on the surviving list is allowed. At fixed s we need no data
about which s of the original positions survived. Their multiplicity is
`choose m s`, and the discarded positions contribute the gap sum to power m-s. -/
theorem first_gap (menu : List α) (w : α → Nat) (alive : α → Bool)
    (m : Nat) (f : List α → Nat) :
    labelled menu w m (fun js => f (js.filter alive)) =
    splitSum (total (menu.filter fun j => !alive j) w) m
      (fun s => labelled (menu.filter alive) w s f) := by
  induction m generalizing f with
  | zero => simp [splitSum, coeff, choose, labelled, List.range_succ]
  | succ m ih =>
    rw [labelled, split_succ]
    let g := fun j => labelled menu w m (fun js => f (j :: js.filter alive))
    let b := labelled menu w m (fun js => f (js.filter alive))
    have step (j : α) :
        labelled menu w m (fun js => f ((j :: js).filter alive)) =
        if alive j then g j else b := by
      cases h : alive j <;> simp [g, b, h]
    simp only [step]
    rw [split_first]
    have hj (j : α) : g j = splitSum (total (menu.filter fun i => !alive i) w) m
        (fun s => labelled (menu.filter alive) w s (fun js => f (j :: js))) :=
      ih (fun js => f (j :: js))
    unfold b
    simp only [ih, hj, split_swap, labelled]

/-! ## Interleaving independent populations

A cut (i,t) reads the XOR of j ≥ t in population i. For a prefix of length j
from origin l and site x ≥ l the corresponding threshold is x-l+1. Only the
order of thresholds *within each population* matters. The score on all the
readings may use arbitrary joint tests. An absent population is empty.
-/

structure Population where
  menu : List Nat
  w : Nat → Nat
  n : Nat

abbrev Samples := List (List Nat)

def joint : List Population → (Samples → Nat) → Nat
  | [], f => f []
  | p :: ps, f => labelled p.menu p.w p.n fun js => joint ps (fun xs => f (js :: xs))

def tailWeight (ps : List Population) : Nat :=
  (ps.map fun p => total p.menu p.w ^ p.n).prod

theorem joint_const (ps : List Population) (b : Nat) :
    joint ps (fun _ => b) = tailWeight ps * b := by
  induction ps with
  | nil => simp [joint, tailWeight]
  | cons p ps ih =>
    simp only [joint, ih, labelled_const, tailWeight, List.map_cons,
      List.prod_cons, Nat.mul_assoc]

def survives (t j : Nat) : Bool := decide (t ≤ j)

def advance (t : Nat) : List Population → Nat → (Nat → List Population → Nat) → Nat
  | [], _, k => k 0 []
  | p :: ps, 0, k =>
    splitSum (total (p.menu.filter fun j => !survives t j) p.w) p.n fun s =>
      k s ({ p with menu := p.menu.filter (survives t), n := s } :: ps)
  | p :: ps, i + 1, k => advance t ps i fun s rest => k s (p :: rest)

theorem advance_swap (t : Nat) (ps : List Population) (i : Nat)
    (menu : List α) (w : α → Nat) (g : α → Nat → List Population → Nat) :
    total menu (fun j => w j * advance t ps i (g j)) =
    advance t ps i (fun s rest => total menu fun j => w j * g j s rest) := by
  induction ps generalizing i g with
  | nil => rfl
  | cons p ps ih =>
    cases i with
    | zero => simp only [advance, split_swap]
    | succ i => exact ih i (fun j s rest => g j s (p :: rest))

def prune (t i : Nat) (xs : Samples) : Samples := xs.modify i (List.filter (survives t))

theorem prune_zero (t : Nat) (js : List Nat) (xs : Samples) :
    prune t 0 (js :: xs) = js.filter (survives t) :: xs := rfl

theorem prune_succ (t i : Nat) (js : List Nat) (xs : Samples) :
    prune t (i + 1) (js :: xs) = js :: prune t i xs := rfl

theorem joint_advance (ps : List Population) (t i : Nat) (f : Nat → Samples → Nat) :
    joint ps (fun xs => f ((xs.getD i []).filter (survives t)).length (prune t i xs)) =
    advance t ps i (fun s rest => joint rest (f s)) := by
  induction ps generalizing i f with
  | nil => simp [joint, advance, prune]
  | cons p ps ih =>
    cases i with
    | zero =>
      simp only [joint, List.getD_cons_zero, prune_zero, advance]
      rw [first_gap p.menu p.w (survives t) p.n
        (fun js => joint ps (fun xs => f js.length (js :: xs)))]
      apply congrArg (splitSum _ _)
      funext s
      exact labelled_size _ _ _ (fun n js => joint ps fun xs => f n (js :: xs))
    | succ i =>
      have h (js : List Nat) := ih i (fun n xs => f n (js :: xs))
      simp only [joint, List.getD_cons_succ, prune_succ, h, advance]
      rw [reference]
      simp only [advance_swap, ← reference]

abbrev Event := Nat × Nat

def odd (s : Nat) : Bool := decide (s % 2 = 1)

def reading (xs : Samples) (e : Event) : Bool :=
  ((xs.getD e.1 []).map (survives e.2)).foldr Bool.xor false

theorem xor_parity (t : Nat) (js : List Nat) :
    ((js.map (survives t)).foldr Bool.xor false) =
      odd (js.filter (survives t)).length := by
  have next (n : Nat) : odd (n + 1) = !odd n := by
    by_cases h : n % 2 = 1
    · have hh : (n + 1) % 2 ≠ 1 := by omega
      simp [odd, h, hh]
    · have hh : (n + 1) % 2 = 1 := by omega
      simp [odd, h, hh]
  induction js with
  | nil => rfl
  | cons j js ih =>
    cases h : survives t j <;> simp [h, ih, next]

def Ordered (e d : Event) : Prop := e.1 = d.1 → e.2 ≤ d.2

theorem prune_get (t i k : Nat) (xs : Samples) :
    (prune t i xs).getD k [] =
      if i = k then (xs.getD k []).filter (survives t) else xs.getD k [] := by
  induction xs generalizing i k with
  | nil => simp only [prune, List.modify_nil, List.getD_nil, List.filter_nil, ite_self]
  | cons js xs ih =>
    cases i <;> cases k <;>
      simp [-List.getD_eq_getElem?_getD, List.getD_cons_zero, List.getD_cons_succ,
        prune_zero, prune_succ, ih]

theorem later_reading (xs : Samples) {e d : Event} (h : Ordered e d) :
    reading (prune e.2 e.1 xs) d = reading xs d := by
  unfold reading
  rw [prune_get]
  by_cases hi : e.1 = d.1
  · rw [ite_eq_left hi, xor_parity, xor_parity, List.filter_filter]
    have hh : (fun j => survives d.2 j && survives e.2 j) = survives d.2 := by
      funext j
      simp [survives]
      exact fun hj => Nat.le_trans (h hi) hj
    rw [hh]
  · rw [ite_eq_right hi]

def sweep : List Event → List Population → (List Bool → Nat) → Nat
  | [], ps, q => tailWeight ps * q []
  | e :: es, ps, q => advance e.2 ps e.1 fun s rest =>
    sweep es rest (fun bits => q (odd s :: bits))

/-- A joint continuation on all readings has the same weighted sum under
the survivor recurrence and the full Cartesian product of labelled stops.
The semantic equation makes no bound on the cost of the continuation. -/
theorem sweep_exact (es : List Event) (order : es.Pairwise Ordered)
    (ps : List Population) (q : List Bool → Nat) :
    sweep es ps q = joint ps (fun xs => q (es.map (reading xs))) := by
  induction es generalizing ps q with
  | nil => exact (joint_const ps (q [])).symm
  | cons e es ih =>
    rw [List.pairwise_cons] at order
    have later (xs : Samples) :
        es.map (reading xs) = es.map (reading (prune e.2 e.1 xs)) := by
      exact List.map_congr_left fun d hd => (later_reading xs (order.1 d hd)).symm
    let f := fun s xs => q (odd s :: es.map (reading xs))
    rw [sweep]
    simp only [ih order.2]
    rw [← joint_advance ps e.2 e.1 f]
    apply congrArg (joint ps)
    funext xs
    rw [List.map_cons, later xs]
    exact congrArg (fun b => q (b :: es.map (reading (prune e.2 e.1 xs))))
      (xor_parity _ _).symm

/-! ## Exact count and mass under joint filters -/

/-- All ordered choices in all populations, including zero-weight paths. -/
def histories : List Population → List (Samples × Nat)
  | [] => [([], 1)]
  | p :: ps => (paths p.menu p.n).flatMap fun js =>
      (histories ps).map fun r => (js :: r.1, (js.map p.w).prod * r.2)

def units (p : Population) : Population := { p with w := fun _ => 1 }

theorem joint_mass (ps : List Population) (f : Samples → Nat) :
    joint ps f = total (histories ps) (fun r => r.2 * f r.1) := by
  induction ps generalizing f with
  | nil => simp [joint, histories]
  | cons p ps ih =>
    simp only [joint, histories, reference, total_flatMap, total_map, ih,
      Nat.mul_assoc, total_scale]

theorem ones (js : List Nat) : (js.map (fun _ => 1 : Nat → Nat)).prod = 1 := by
  induction js <;> simp_all

theorem joint_count (ps : List Population) (f : Samples → Nat) :
    joint (ps.map units) f = total (histories ps) (fun r => f r.1) := by
  induction ps generalizing f with
  | nil => simp [joint, histories]
  | cons p ps ih =>
    rw [List.map_cons, joint, reference, histories, total_flatMap]
    simp only [ih, total_map, units, ones, Nat.one_mul]

theorem filtered (xs : List (α × Nat)) (p : α → Bool) :
    let hits := xs.filter fun r => p r.1
    (total xs (fun r => if p r.1 then 1 else 0),
      total xs (fun r => r.2 * (if p r.1 then 1 else 0))) =
    (hits.length, (hits.map Prod.snd).sum) := by
  induction xs with
  | nil => rfl
  | cons r xs ih =>
    have h := Prod.mk.inj ih
    cases e : p r.1 <;> simp [e, h.1, h.2, Nat.add_comm]

def answer (es : List Event) (ps : List Population) (test : List Bool → Bool) :
    Nat × Nat :=
  let score := fun bits => if test bits then 1 else 0
  (sweep es (ps.map units) score, sweep es ps score)

/-- A test can combine the contributions of many populations to many rows,
including archived readings required alongside the current question. -/
theorem answer_exact (es : List Event) (order : es.Pairwise Ordered)
    (ps : List Population) (test : List Bool → Bool) :
    let hits := (histories ps).filter fun r => test (es.map (reading r.1))
    answer es ps test = (hits.length, (hits.map Prod.snd).sum) := by
  unfold answer
  simp only [sweep_exact es order, joint_count, joint_mass ps]
  exact filtered _ (fun xs => test (es.map (reading xs)))

/-- The first filter joins two populations. The second sees the first one
again at a later cut. Three of the five witnesses have zero weight. -/
theorem example_joint :
    let a : Population := ⟨[0, 1, 2], fun j => [2, 0, 3].getD j 0, 2⟩
    let b : Population := ⟨[0, 1], fun j => [5, 7].getD j 0, 1⟩
    answer [(0, 1), (1, 1), (0, 2)] [a, b] (fun bits =>
      (bits.getD 0 false ^^ bits.getD 1 false) && !(bits.getD 2 false)) = (5, 91) := by
  decide

#print axioms reference
#print axioms coeff_succ
#print axioms first_gap
#print axioms joint_advance
#print axioms xor_parity
#print axioms later_reading
#print axioms sweep_exact
#print axioms answer_exact
#print axioms example_joint

end Blueprint.Width
