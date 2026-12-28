/-
Enacted.lean -- F22 with F9 by a trace that is really enacted.
Start: one thing of every meaning. An act (u, v): a present thing u turns a present thing v that it is other to (F18); the result is a new thing and
everything is kept (decision 2). The view reads the present things only, not their order or origin (decision 4):
is y other to MORE THAN HALF of what is present?  y is compared. It does not act.
Lean 4.15.0 core only. No `sorry`, no `native_decide`. Any size.
-/
namespace Enacted
variable {V : Type} (add : V → V → V) (B : V → V → Bool) (all : List V)
structure World (zero : V) : Prop where
  silent : ∀ x, B x x = false
  sym : ∀ x y, B x y = B y x
  addR : ∀ x y z, B x (add y z) = xor (B x y) (B x z)
  back : ∀ x u, add (add x u) u = x
  /-- `all` has every meaning, and adding u only reorders it -/
  full : ∀ x, x ∈ all
  shift : ∀ u, (all.map (fun s => add s u)).Perm all
  /-- different things are told apart: something is other to z and silent to y -/
  tell : ∀ y z, z ≠ y → z ≠ zero → ∃ u, B u y = false ∧ B u z = true
/-- one act: the result is kept beside everything else. A silent pair leaves nothing new. -/
def perform (R : List V) (p : V × V) : List V := if B p.1 p.2 then R ++ [add p.2 p.1] else R
/-- a trace is the list of acts performed, one after another -/
def after (h : List (V × V)) : List V := h.foldl (perform add B) all
/-- how many present things are other to y, and how many are silent to it -/
def others (R : List V) (y : V) : Nat := R.countP (fun s => B s y)
def silents (R : List V) (y : V) : Nat := R.countP (fun s => !B s y)
/-- the view: more than half -/
def Q (h : List (V × V)) (y : V) : Bool := decide (R_len h < 2 * others B (after add B all h) y)
  where R_len (h : List (V × V)) : Nat := (after add B all h).length
/-- the trace for a yes at y: y turns, once, each start thing that it is other to -/
def batch (y : V) : List (V × V) := (all.filter (fun s => B y s)).map (fun s => (y, s))
def traceOf (ys : List V) : List (V × V) := ys.flatMap (batch B all)
variable {add B all} {zero : V}
theorem addL (W : World add B all zero) (x y z : V) : B (add x y) z = xor (B x z) (B y z) := by rw [W.sym, W.addR, W.sym z x, W.sym z y]
theorem len (R : List V) (y : V) : R.length = others B R y + silents B R y := by
  unfold others silents; induction R with
  | nil => rfl
  | cons s R ih => simp only [List.length_cons, List.countP_cons, ih]; cases B s y <;> simp <;> omega
/-- **1. At the start everything but nothing is a tie.** -/
theorem tie (W : World add B all zero) (z : V) (hz : z ≠ zero) : others B all z = silents B all z := by
  obtain ⟨u, _, h⟩ := W.tell zero z hz hz
  have p := (W.shift u).countP_eq (fun s => B s z)
  rw [List.countP_map] at p
  unfold others silents; rw [← p]; congr 1; funext s; show B (add s u) z = _; rw [addL W, h]; cases B s z <;> rfl
/-- what one batch adds: the things other to y -/
def added (add : V → V → V) (B : V → V → Bool) (all : List V) (y : V) : List V := (all.filter (fun s => B y s)).map (fun s => add s y)
theorem added_self (W : World add B all zero) (y : V) : silents B (added add B all y) y = 0 := by
  unfold silents added; rw [List.countP_eq_zero]; intro t ht
  obtain ⟨s, hs, rfl⟩ := List.mem_map.mp ht
  have := (List.mem_filter.mp hs).2
  rw [addL W, W.silent, W.sym s y]; simp [this]
/-- **2. A batch by y leaves every other thing a tie.** -/
theorem added_other (W : World add B all zero) (y z : V) (h1 : z ≠ y) (h2 : z ≠ zero) : others B (added add B all y) z = silents B (added add B all y) z := by
  obtain ⟨u, k1, k2⟩ := W.tell y z h1 h2
  have p := (W.shift u).countP_eq (fun s => B (add s y) z && B y s)
  rw [List.countP_map] at p
  unfold others silents added
  rw [List.countP_map, List.countP_map, List.countP_filter, List.countP_filter]
  show List.countP (fun s => B (add s y) z && B y s) all = _
  rw [← p]; congr 1; funext s
  show (B (add (add s u) y) z && B y (add s u)) = (!B (add s y) z && B y s)
  rw [addL W, addL W, addL W, W.addR, k2, W.sym y u, k1]; cases B s z <;> cases B y z <;> cases B y s <;> rfl
theorem perform_batch (y : V) : ∀ (l : List V) (R : List V), (∀ s, s ∈ l → B y s = true) →
    (l.map (fun s => (y, s))).foldl (perform add B) R = R ++ l.map (fun s => add s y)
  | [], R, _ => by simp
  | s :: l, R, h => by
      have hs := h s (List.mem_cons_self _ _)
      simp only [List.map_cons, List.foldl_cons]
      rw [show perform add B R (y, s) = R ++ [add s y] by unfold perform; simp [hs], perform_batch y l _ (fun t ht => h t (List.mem_cons_of_mem _ ht))]
      simp
theorem after_trace (ys : List V) : ∀ R : List V, (traceOf B all ys).foldl (perform add B) R = R ++ ys.flatMap (added add B all) := by
  induction ys with
  | nil => intro R; simp [traceOf]
  | cons y ys ih =>
      intro R; unfold traceOf at ih ⊢
      rw [List.flatMap_cons, List.foldl_append, ih, batch, perform_batch y _ R (fun s hs => (List.mem_filter.mp hs).2)]
      simp [added]
theorem others_app (R K : List V) (y : V) : others B (R ++ K) y = others B R y + others B K y := by unfold others; rw [List.countP_append]
theorem silents_app (R K : List V) (y : V) : silents B (R ++ K) y = silents B R y + silents B K y := by unfold silents; rw [List.countP_append]
theorem balance (W : World add B all zero) (z : V) (hz : z ≠ zero) : ∀ ys : List V,
    silents B (ys.flatMap (added add B all)) z ≤ others B (ys.flatMap (added add B all)) z ∧
    (z ∈ ys ↔ silents B (ys.flatMap (added add B all)) z < others B (ys.flatMap (added add B all)) z) := by
  classical
  intro ys; induction ys with
  | nil => simp [others, silents]
  | cons y ys ih =>
    rw [List.flatMap_cons, others_app, silents_app, List.mem_cons]
    by_cases e : z = y
    · subst e
      have a := added_self W z
      have pos : 0 < others B (added add B all z) z := by
        obtain ⟨u, _, h⟩ := W.tell zero z hz hz
        unfold others; rw [List.countP_pos_iff]
        refine ⟨add u z, List.mem_map.mpr ⟨u, List.mem_filter.mpr ⟨W.full u, by rw [W.sym]; exact h⟩, rfl⟩, ?_⟩
        rw [addL W, W.silent, h]; rfl
      exact ⟨by omega, ⟨fun _ => by omega, fun _ => Or.inl rfl⟩⟩
    · have a := added_other W y z e hz
      refine ⟨by omega, ?_⟩
      constructor
      · intro h; rcases h with h | h
        · exact absurd h e
        · have := ih.2.mp h; omega
      · intro h; exact Or.inr (ih.2.mpr (by omega))
/-- **3. Any set of yes-answers is a trace that was really enacted.** -/
theorem yes_set (W : World add B all zero) (ys : List V) (z : V) (hz : z ≠ zero) : Q add B all (traceOf B all ys) z = true ↔ z ∈ ys := by
  have b := balance W z hz ys; have t := tie W z hz
  unfold Q Q.R_len after; rw [after_trace, decide_eq_true_iff, len (B := B) _ z, others_app, silents_app, b.2]; omega
/-- nothing is silent to everything, so it never says yes -/
theorem nothing_no (h0 : ∀ s, B s zero = false) (h : List (V × V)) : Q add B all h zero = false := by
  unfold Q others; rw [show List.countP (fun s => B s zero) (after add B all h) = 0 by rw [List.countP_eq_zero]; intro s _; simp [h0]]; simp

/-- the author's grammar (F4, F9): readings, `other`, `change` -/
inductive Query (V : Type) where
  | input (c : V) : Query V
  | other (p q : Query V) : Query V
  | change (p q : Query V) : Query V
def Query.val (B : V → V → Bool) (y : V) : Query V → Bool
  | .input c => B c y
  | .other p q => xor (p.val B y) (q.val B y)
  | .change p q => p.val B y && q.val B y
theorem val_zero (h0 : ∀ s, B s zero = false) : ∀ q : Query V, q.val B zero = false
  | .input c => h0 c
  | .other p q => by simp [Query.val, val_zero h0 p, val_zero h0 q]
  | .change p q => by simp [Query.val, val_zero h0 p]
/-- **F22 for F4 and F9, by an enacted trace.** For every query there is a list of acts, each by a start thing on a start thing that it is
other to, such that afterwards, for every y: y is other to more than half of what is present exactly when the query says yes. -/
theorem every_query_is_enacted (W : World add B all zero) (h0 : ∀ s, B s zero = false) (q : Query V) :
    ∃ h : List (V × V), (∀ p, p ∈ h → p.1 ∈ all ∧ p.2 ∈ all ∧ B p.1 p.2 = true) ∧ ∀ y, Q add B all h y = q.val B y := by
  classical
  refine ⟨traceOf B all (all.filter (fun y => q.val B y)), ?_, ?_⟩
  · intro p hp; obtain ⟨y, _, hy⟩ := List.mem_flatMap.mp hp
    obtain ⟨s, hs, rfl⟩ := List.mem_map.mp hy
    exact ⟨W.full _, W.full _, (List.mem_filter.mp hs).2⟩
  · intro y; by_cases e : y = zero
    · subst e; rw [nothing_no h0, val_zero h0]
    · have k := yes_set W (all.filter (fun y => q.val B y)) y e
      rw [List.mem_filter] at k
      cases v : q.val B y
      · cases w : Q add B all (traceOf B all (all.filter (fun y => q.val B y))) y
        · rfl
        · have := (k.mp w).2; simp [v] at this
      · exact k.mpr ⟨W.full y, by simpa using v⟩
/-- traces add up: doing one trace after another remembers both -/
theorem both (W : World add B all zero) (ys zs : List V) (z : V) (hz : z ≠ zero) :
    traceOf B all (ys ++ zs) = traceOf B all ys ++ traceOf B all zs ∧ (Q add B all (traceOf B all ys ++ traceOf B all zs) z = true ↔ z ∈ ys ∨ z ∈ zs) := by
  have e : traceOf B all (ys ++ zs) = traceOf B all ys ++ traceOf B all zs := by simp [traceOf, List.flatMap_append]
  exact ⟨e, by rw [← e, yes_set W _ z hz, List.mem_append]⟩

/-! ## The premises can be met: one pair and two pairs -/
def B1 (x y : Fin 4) : Bool := x != 0 && y != 0 && x != y
def a1 (x y : Fin 4) : Fin 4 := ⟨(x.val ^^^ y.val) % 4, Nat.mod_lt _ (by decide)⟩
def every1 : List (Fin 4) := [0, 1, 2, 3]
def pick1 (y z : Fin 4) : Fin 4 := (every1.find? (fun u => !B1 u y && B1 u z)).getD 0
theorem pick1_ok : ∀ y z : Fin 4, z ≠ y → z ≠ 0 → B1 (pick1 y z) y = false ∧ B1 (pick1 y z) z = true := by decide
theorem one_pair : World a1 B1 every1 0 :=
  ⟨by decide, by decide, by decide, by decide, by decide, by decide, fun y z h k => ⟨_, pick1_ok y z h k⟩⟩
def low (x : Fin 16) : Fin 4 := ⟨x.val % 4, Nat.mod_lt _ (by decide)⟩
def high (x : Fin 16) : Fin 4 := ⟨x.val / 4 % 4, Nat.mod_lt _ (by decide)⟩
def B2 (x y : Fin 16) : Bool := xor (B1 (low x) (low y)) (B1 (high x) (high y))
def a2 (x y : Fin 16) : Fin 16 := ⟨(x.val ^^^ y.val) % 16, Nat.mod_lt _ (by decide)⟩
def every2 : List (Fin 16) := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]
def pick2 (y z : Fin 16) : Fin 16 := (every2.find? (fun u => !B2 u y && B2 u z)).getD 0
set_option maxRecDepth 100000 in
theorem pick2_ok : ∀ y z : Fin 16, z ≠ y → z ≠ 0 → B2 (pick2 y z) y = false ∧ B2 (pick2 y z) z = true := by decide
set_option maxRecDepth 100000 in
theorem two_pairs : World a2 B2 every2 0 :=
  ⟨by decide, by decide, by decide, by decide, by decide, by decide, fun y z h k => ⟨_, pick2_ok y z h k⟩⟩
#print axioms both
#print axioms one_pair
#print axioms two_pairs
#print axioms tie
#print axioms yes_set
#print axioms every_query_is_enacted
end Enacted
