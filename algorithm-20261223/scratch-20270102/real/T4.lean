/-! The switch reduction (3-studies/otherness/inevitability/boundary.md, lines 7 to 26). -/
namespace SwitchSAT
/-- A literal: (variable, positive?). A clause: three literals. -/
abbrev Lit := Nat × Bool
abbrev Clause := Lit × Lit × Lit
/-- Vertices: 0 = r (false), 1 = t (true), 2 = b (spare), 3 = s, 4 = s̄, then x_j = 5 + 2j and x̄_j = 6 + 2j,
    then 13 per clause. -/
def litv (l : Lit) : Nat := if l.2 then 5 + 2 * l.1 else 6 + 2 * l.1
def clauseEdges (β : Nat) (C : Clause) : List (Nat × Nat) :=
  [(β, 2), (β + 1, 2), (β, β + 1), (β + 2, 2), (β + 3, 2), (β + 2, β + 3),
   (β + 4, β + 5), (β + 5, β + 6), (β + 4, β + 6), (β + 4, 4), (β + 5, litv C.1), (β + 6, β),
   (β + 7, β + 8), (β + 8, β + 9), (β + 7, β + 9), (β + 7, β + 1), (β + 8, litv C.2.1), (β + 9, β + 2),
   (β + 10, β + 11), (β + 11, β + 12), (β + 10, β + 12), (β + 10, β + 3), (β + 11, litv C.2.2), (β + 12, 0)]
def clauseList (β : Nat) : List Clause → List (Nat × Nat)
  | [] => []
  | C :: F => clauseEdges β C ++ clauseList (β + 13) F
def varEdges (k : Nat) : List (Nat × Nat) := (List.range k).flatMap fun j => [(5 + 2 * j, 2), (6 + 2 * j, 2), (5 + 2 * j, 6 + 2 * j)]
/-- The graph G_F. -/
def edges (k : Nat) (F : List Clause) : List (Nat × Nat) :=
  [(0, 1), (1, 2), (0, 2), (3, 2), (4, 2), (3, 4)] ++ varEdges k ++ clauseList (5 + 2 * k) F
def Proper (E : List (Nat × Nat)) (c : Nat → Fin 3) : Prop := ∀ e ∈ E, c e.1 ≠ c e.2
def lit (α : Nat → Bool) (l : Lit) : Bool := if l.2 then α l.1 else !α l.1
def Sat (F : List Clause) (α : Nat → Bool) : Prop := ∀ C ∈ F, (lit α C.1 || lit α C.2.1 || lit α C.2.2) = true
/-- The triangle gadget T: three fresh corners, joined to a, b, c, can be coloured exactly when a, b, c are not all
    equal. -/
def allF : List (Fin 3) := [0, 1, 2]
theorem mem_allF : ∀ x : Fin 3, x ∈ allF := by decide
theorem tri_core : ∀ a b c : Fin 3,
    (∃ x ∈ allF, ∃ y ∈ allF, ∃ z ∈ allF, x ≠ y ∧ y ≠ z ∧ x ≠ z ∧ x ≠ a ∧ y ≠ b ∧ z ≠ c) ↔ ¬ (a = b ∧ b = c) := by
  decide
theorem tri_ok (a b c : Fin 3) :
    (∃ x y z : Fin 3, x ≠ y ∧ y ≠ z ∧ x ≠ z ∧ x ≠ a ∧ y ≠ b ∧ z ≠ c) ↔ ¬ (a = b ∧ b = c) := by
  rw [← tri_core]
  constructor
  · intro ⟨x, y, z, h⟩; exact ⟨x, mem_allF x, y, mem_allF y, z, mem_allF z, h⟩
  · intro ⟨x, _, y, _, z, _, h⟩; exact ⟨x, y, z, h⟩
/-- The clause gadget T(s̄, a, u), T(ū, b', v), T(v̄, c, r): it extends exactly when ¬s ∨ a ∨ b' ∨ c. -/
theorem clause_ok : ∀ s l1 l2 l3 : Bool, (∃ u v : Bool, ¬ ((!s) = l1 ∧ l1 = u) ∧ ¬ ((!u) = l2 ∧ l2 = v) ∧
    ¬ ((!v) = l3 ∧ l3 = false)) ↔ ((!s) || l1 || l2 || l3) = true := by decide
theorem edge_counts (k : Nat) (F : List Clause) : (edges k F).length = 6 + 3 * k + 24 * F.length := by
  have hv : ∀ k, (varEdges k).length = 3 * k := by
    intro k; induction k with
    | zero => rfl
    | succ k ih => simp [varEdges, List.range_succ, List.flatMap_append] at ih ⊢; omega
  have hc : ∀ (F : List Clause) β, (clauseList β F).length = 24 * F.length := by
    intro F; induction F with
    | nil => intro β; rfl
    | cons C F ih => intro β; simp [clauseList, clauseEdges, ih]; omega
  simp [edges, hv, hc]; omega

def WF (k : Nat) (F : List Clause) : Prop := ∀ C ∈ F, C.1.1 < k ∧ C.2.1.1 < k ∧ C.2.2.1 < k
theorem two_valued : ∀ p0 p1 p2 x : Fin 3, p0 ≠ p1 → p1 ≠ p2 → p0 ≠ p2 → x ≠ p2 → x = p0 ∨ x = p1 := by decide
theorem proper_append (E1 E2 : List (Nat × Nat)) (c : Nat → Fin 3) (h : Proper (E1 ++ E2) c) :
    Proper E1 c ∧ Proper E2 c :=
  ⟨fun e he => h e (List.mem_append_left _ he), fun e he => h e (List.mem_append_right _ he)⟩
/-- Colouring ⇒ satisfiable, one clause. -/
theorem clause_forced (c : Nat → Fin 3) (β : Nat) (C : Clause) (hP : Proper (clauseEdges β C) c)
    (h01 : c 0 ≠ c 1) (h12 : c 1 ≠ c 2) (h02 : c 0 ≠ c 2) (h4 : c 4 = c 0)
    (la lb lc : Bool) (hla : c (litv C.1) = if la then c 1 else c 0) (hlb : c (litv C.2.1) = if lb then c 1 else c 0)
    (hlc : c (litv C.2.2) = if lc then c 1 else c 0) : (la || lb || lc) = true := by
  have e : ∀ x ∈ clauseEdges β C, c x.1 ≠ c x.2 := hP
  simp only [clauseEdges, List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false, forall_eq_or_imp,
    forall_eq] at e
  obtain ⟨eu, eub, euu, ev, evb, evv, t1a, t1b, t1c, t1s, t1l, t1u, t2a, t2b, t2c, t2s, t2l, t2u,
    t3a, t3b, t3c, t3s, t3l, t3u⟩ := e
  have n1 := (tri_ok (c 4) (c (litv C.1)) (c β)).mp ⟨_, _, _, t1a, t1b, t1c, t1s, t1l, t1u⟩
  have n2 := (tri_ok (c (β + 1)) (c (litv C.2.1)) (c (β + 2))).mp ⟨_, _, _, t2a, t2b, t2c, t2s, t2l, t2u⟩
  have n3 := (tri_ok (c (β + 3)) (c (litv C.2.2)) (c 0)).mp ⟨_, _, _, t3a, t3b, t3c, t3s, t3l, t3u⟩
  -- read u and v as booleans
  have bu := two_valued _ _ _ _ h01 h12 h02 eu
  have bub := two_valued _ _ _ _ h01 h12 h02 eub
  have bv := two_valued _ _ _ _ h01 h12 h02 ev
  have bvb := two_valued _ _ _ _ h01 h12 h02 evb
  rw [h4] at n1; rw [hla] at n1; rw [hlb] at n2; rw [hlc] at n3
  apply Classical.byContradiction; intro hno
  have : la = false ∧ lb = false ∧ lc = false := by revert hno; cases la <;> cases lb <;> cases lc <;> simp
  obtain ⟨rfl, rfl, rfl⟩ := this
  simp only [Bool.false_eq_true, if_false] at n1 n2 n3
  rcases bu with hu | hu <;> rcases bub with hub | hub <;> rcases bv with hv | hv <;> rcases bvb with hvb | hvb <;>
    simp_all
theorem clauses_forced (c : Nat → Fin 3) (α : Nat → Bool) (h01 : c 0 ≠ c 1) (h12 : c 1 ≠ c 2) (h02 : c 0 ≠ c 2)
    (h4 : c 4 = c 0) : ∀ (F : List Clause) β,
    (∀ C ∈ F, ∀ l ∈ [C.1, C.2.1, C.2.2], c (litv l) = if lit α l then c 1 else c 0) →
    Proper (clauseList β F) c → Sat F α := by
  intro F
  induction F with
  | nil => intro β _ _ C hC; cases hC
  | cons C F ih =>
    intro β hlit hP D hD
    obtain ⟨h1, h2⟩ := proper_append _ _ c hP
    rcases List.mem_cons.mp hD with e | e
    · subst e
      have hl := hlit D (List.mem_cons_self D F)
      exact clause_forced c β D h1 h01 h12 h02 h4 _ _ _ (hl _ (by simp)) (hl _ (by simp)) (hl _ (by simp))
    · exact ih (β + 13) (fun C' hC' => hlit C' (List.mem_cons_of_mem C hC')) h2 D e

theorem var_mem (k j : Nat) (hj : j < k) : (5 + 2 * j, 2) ∈ varEdges k ∧ (6 + 2 * j, 2) ∈ varEdges k ∧
    (5 + 2 * j, 6 + 2 * j) ∈ varEdges k := by
  refine ⟨?_, ?_, ?_⟩ <;> exact List.mem_flatMap.mpr ⟨j, List.mem_range.mpr hj, by simp⟩
/-- Colouring with the switch true ⇒ F is satisfiable. -/
theorem forced_sat (k : Nat) (F : List Clause) (wf : WF k F) (c : Nat → Fin 3) (hP : Proper (edges k F) c)
    (hs : c 3 = c 1) : ∃ α, Sat F α := by
  have E : ∀ e ∈ edges k F, c e.1 ≠ c e.2 := hP
  have pal : ∀ e ∈ [((0 : Nat), (1 : Nat)), (1, 2), (0, 2), (3, 2), (4, 2), (3, 4)], c e.1 ≠ c e.2 :=
    fun e he => E e (List.mem_append_left _ (List.mem_append_left _ he))
  simp only [List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at pal
  obtain ⟨h01, h12, h02, h32, h42, h34⟩ := pal
  have vE : ∀ e ∈ varEdges k, c e.1 ≠ c e.2 := fun e he => E e (List.mem_append_left _ (List.mem_append_right _ he))
  let α : Nat → Bool := fun j => decide (c (5 + 2 * j) = c 1)
  have h4 : c 4 = c 0 := by
    rcases two_valued _ _ _ _ h01 h12 h02 h42 with h | h
    · exact h
    · exact absurd (hs.trans h.symm) h34
  have hvar : ∀ j, j < k → c (5 + 2 * j) = (if α j then c 1 else c 0) ∧ c (6 + 2 * j) = (if !α j then c 1 else c 0) := by
    intro j hj
    obtain ⟨m1, m2, m3⟩ := var_mem k j hj
    have a1 := vE _ m1; have a2 := vE _ m2; have a3 := vE _ m3
    simp only at a1 a2 a3
    rcases two_valued _ _ _ _ h01 h12 h02 a1 with x | x <;> rcases two_valued _ _ _ _ h01 h12 h02 a2 with y | y
    · exact absurd (x.trans y.symm) a3
    · have : α j = false := by simp [α, x, h01]
      simp [this, x, y]
    · have : α j = true := by simp [α, x]
      simp [this, x, y]
    · exact absurd (x.trans y.symm) a3
  refine ⟨α, clauses_forced c α h01 h12 h02 h4 F (5 + 2 * k) ?_ (fun e he => E e (List.mem_append_right _ he))⟩
  intro C hC l hl
  have w := wf C hC
  simp only [List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false] at hl
  have hlk : l.1 < k := by rcases hl with e | e | e <;> rw [e] <;> omega
  obtain ⟨p1, p2⟩ := hvar l.1 hlk
  unfold litv lit; cases l.2
  · simp only [Bool.false_eq_true, if_false]; exact p2
  · simp only [if_true]; exact p1
/-- Triangle corners for inputs that are not all equal, found by search. -/
def triples : List (Fin 3 × Fin 3 × Fin 3) :=
  allF.flatMap fun x => allF.flatMap fun y => allF.map fun z => (x, y, z)
def corners (a b c : Fin 3) : Fin 3 × Fin 3 × Fin 3 :=
  (triples.find? fun t => decide (t.1 ≠ t.2.1 ∧ t.2.1 ≠ t.2.2 ∧ t.1 ≠ t.2.2 ∧ t.1 ≠ a ∧ t.2.1 ≠ b ∧ t.2.2 ≠ c)).getD (0, 0, 0)
def fb (b : Bool) : Fin 3 := if b then 1 else 0
/-- The local colouring of one clause gadget, with the record's choice u = s ∧ ¬a, v = u ∧ ¬b'. -/
def localB (s la lb lc : Bool) (o : Nat) : Fin 3 :=
  let u := s && !la
  let v := u && !lb
  let t1 := corners (fb !s) (fb la) (fb u)
  let t2 := corners (fb !u) (fb lb) (fb v)
  let t3 := corners (fb !v) (fb lc) 0
  match o with
  | 0 => fb u | 1 => fb !u | 2 => fb v | 3 => fb !v
  | 4 => t1.1 | 5 => t1.2.1 | 6 => t1.2.2 | 7 => t2.1 | 8 => t2.2.1 | 9 => t2.2.2
  | 10 => t3.1 | 11 => t3.2.1 | _ => t3.2.2
theorem local_ok : ∀ s la lb lc : Bool, ((!s) || la || lb || lc) = true →
    let L := localB s la lb lc
    L 0 ≠ 2 ∧ L 1 ≠ 2 ∧ L 0 ≠ L 1 ∧ L 2 ≠ 2 ∧ L 3 ≠ 2 ∧ L 2 ≠ L 3 ∧
    L 4 ≠ L 5 ∧ L 5 ≠ L 6 ∧ L 4 ≠ L 6 ∧ L 4 ≠ fb (!s) ∧ L 5 ≠ fb la ∧ L 6 ≠ L 0 ∧
    L 7 ≠ L 8 ∧ L 8 ≠ L 9 ∧ L 7 ≠ L 9 ∧ L 7 ≠ L 1 ∧ L 8 ≠ fb lb ∧ L 9 ≠ L 2 ∧
    L 10 ≠ L 11 ∧ L 11 ≠ L 12 ∧ L 10 ≠ L 12 ∧ L 10 ≠ L 3 ∧ L 11 ≠ fb lc ∧ L 12 ≠ 0 := by decide

def clauseCol (s : Bool) (α : Nat → Bool) : List Clause → Nat → Nat → Fin 3
  | [], _, _ => 0
  | C :: F, β, v => if v < β + 13 then localB s (lit α C.1) (lit α C.2.1) (lit α C.2.2) (v - β)
                    else clauseCol s α F (β + 13) v
/-- The colouring built from an assignment α and a switch value s. -/
def col (k : Nat) (F : List Clause) (s : Bool) (α : Nat → Bool) (v : Nat) : Fin 3 :=
  if v = 0 then 0 else if v = 1 then 1 else if v = 2 then 2 else if v = 3 then fb s else if v = 4 then fb (!s)
  else if v < 5 + 2 * k then (if (v - 5) % 2 = 0 then fb (α ((v - 5) / 2)) else fb (!α ((v - 5) / 2)))
  else clauseCol s α F (5 + 2 * k) v
section
variable (k : Nat) (F : List Clause) (s : Bool) (α : Nat → Bool)
theorem col_x (j : Nat) (hj : j < k) : col k F s α (5 + 2 * j) = fb (α j) := by
  unfold col
  rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_pos (by omega),
    if_pos (by omega), show (5 + 2 * j - 5) / 2 = j by omega]
theorem col_xb (j : Nat) (hj : j < k) : col k F s α (6 + 2 * j) = fb (!α j) := by
  unfold col
  rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_pos (by omega),
    if_neg (by omega), show (6 + 2 * j - 5) / 2 = j by omega]
theorem col_lit (l : Lit) (hl : l.1 < k) : col k F s α (litv l) = fb (lit α l) := by
  unfold litv lit; cases l.2
  · simp only [Bool.false_eq_true, if_false]; exact col_xb k F s α l.1 hl
  · simp only [if_true]; exact col_x k F s α l.1 hl
theorem col_small : col k F s α 0 = 0 ∧ col k F s α 1 = 1 ∧ col k F s α 2 = 2 ∧ col k F s α 3 = fb s ∧
    col k F s α 4 = fb (!s) := by simp [col]
theorem region (G : List Clause) (β : Nat) (hβ : 5 + 2 * k ≤ β)
    (H : ∀ v, β ≤ v → col k F s α v = clauseCol s α G β v)
    (hG : ∀ C ∈ G, (C.1.1 < k ∧ C.2.1.1 < k ∧ C.2.2.1 < k) ∧
      ((!s) || lit α C.1 || lit α C.2.1 || lit α C.2.2) = true) :
    Proper (clauseList β G) (col k F s α) := by
  induction G generalizing β with
  | nil => intro e he; cases he
  | cons C G ih =>
    intro e he
    rcases List.mem_append.mp he with he | he
    · obtain ⟨⟨w1, w2, w3⟩, hc⟩ := hG C (List.mem_cons_self C G)
      have L := local_ok s _ _ _ hc
      have at_o : ∀ o, o < 13 → col k F s α (β + o) = localB s (lit α C.1) (lit α C.2.1) (lit α C.2.2) o := by
        intro o ho; rw [H _ (by omega)]; simp only [clauseCol]; rw [if_pos (by omega), show β + o - β = o by omega]
      have at0 : col k F s α β = localB s (lit α C.1) (lit α C.2.1) (lit α C.2.2) 0 := by
        have := at_o 0 (by omega); rwa [Nat.add_zero] at this
      obtain ⟨c0, c1, c2, c3, c4⟩ := col_small k F s α
      have l1 := col_lit k F s α C.1 w1; have l2 := col_lit k F s α C.2.1 w2; have l3 := col_lit k F s α C.2.2 w3
      simp only [clauseEdges, List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false] at he
      obtain ⟨L0, L1, L01, L2, L3, L23, A1, A2, A3, A4, A5, A6, B1, B2, B3, B4, B5, B6, D1, D2, D3, D4, D5, D6⟩ := L
      rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
        rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
        simp only [at0, at_o 1 (by omega), at_o 2 (by omega), at_o 3 (by omega), at_o 4 (by omega),
          at_o 5 (by omega), at_o 6 (by omega), at_o 7 (by omega), at_o 8 (by omega), at_o 9 (by omega),
          at_o 10 (by omega), at_o 11 (by omega), at_o 12 (by omega), c0, c2, c4, l1, l2, l3] <;> assumption
    · apply ih (β + 13) (by omega) _ (fun C' hC' => hG C' (List.mem_cons_of_mem C hC')) e he
      intro v hv; rw [H v (by omega)]; simp only [clauseCol]; rw [if_neg (by omega)]
/-- Satisfiable (or switch false) ⇒ a proper colouring with that switch value. -/
theorem construct (wf : WF k F) (h : ∀ C ∈ F, ((!s) || lit α C.1 || lit α C.2.1 || lit α C.2.2) = true) :
    Proper (edges k F) (col k F s α) ∧ col k F s α 3 = (if s then col k F s α 1 else col k F s α 0) := by
  obtain ⟨c0, c1, c2, c3, c4⟩ := col_small k F s α
  refine ⟨fun e he => ?_, by rw [c3, c1, c0]; cases s <;> rfl⟩
  rcases List.mem_append.mp he with he | he
  · rcases List.mem_append.mp he with he | he
    · simp only [List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false] at he
      rcases he with rfl | rfl | rfl | rfl | rfl | rfl <;> simp only [c0, c1, c2, c3, c4] <;> cases s <;> decide
    · obtain ⟨j, hj, he⟩ := List.mem_flatMap.mp he
      have hj' := List.mem_range.mp hj
      simp only [List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false] at he
      rcases he with rfl | rfl | rfl <;> simp only [col_x k F s α j hj', col_xb k F s α j hj', c2] <;>
        cases α j <;> decide
  · exact region k F s α F (5 + 2 * k) (Nat.le_refl _) (fun v hv => by
      unfold col; rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega),
        if_neg (by omega)]) (fun C hC => ⟨wf C hC, h C hC⟩) e he
end
/-- The switch theorem (the boxed law): the switch can be set true exactly when F is satisfiable. -/
theorem switch_true (k : Nat) (F : List Clause) (wf : WF k F) :
    (∃ c, Proper (edges k F) c ∧ c 3 = c 1) ↔ ∃ α, Sat F α := by
  constructor
  · intro ⟨c, hP, hs⟩; exact forced_sat k F wf c hP hs
  · intro ⟨α, hα⟩
    obtain ⟨hP, h3⟩ := construct k F true α wf (fun C hC => by have := hα C hC; simpa using this)
    exact ⟨_, hP, by simpa using h3⟩
/-- And the switch can always be set false (the fallback). -/
theorem switch_false (k : Nat) (F : List Clause) (wf : WF k F) : ∃ c, Proper (edges k F) c ∧ c 3 = c 0 := by
  obtain ⟨hP, h3⟩ := construct k F false (fun _ => false) wf (fun C _ => by simp)
  exact ⟨_, hP, by simpa using h3⟩
/-- The Force reading (advance 22): the switch is forced false exactly when F is unsatisfiable. -/
theorem forced_false_iff (k : Nat) (F : List Clause) (wf : WF k F) :
    (∀ c, Proper (edges k F) c → c 3 ≠ c 1) ↔ ¬ ∃ α, Sat F α := by
  rw [← switch_true k F wf]
  constructor
  · intro h ⟨c, hP, hs⟩; exact h c hP hs
  · intro h c hP hs; exact h ⟨c, hP, hs⟩
end SwitchSAT
/-! Realization (3-studies/otherness/inevitability/boundary.md, lines 84 to 92): every relabelling-invariant table of
    three-colour patterns occurs. Step 1: the test gadgets; step 2: the OR chain. -/
namespace Realize
open SwitchSAT
/-- Test gadget for "x differs from palette vertex a": internal vertices y, w1, w2, w3, w4 (offsets 1 to 5 after the
    bit b); palette colours fixed as 0, 1, 2. Edges are given on local names: 0 = x, 1 = b, 2..6 = y, w1..w4,
    7, 8, 9 = palette 0, 1, 2. -/
def testEdges : Fin 3 → List (Nat × Nat)
  | 0 => [(1, 9), (3, 0), (3, 1), (3, 9), (4, 0), (4, 1), (4, 8)]
  | 1 => [(2, 9), (3, 0), (3, 2), (3, 9), (4, 0), (4, 2), (4, 7), (1, 2), (1, 9)]
  | 2 => [(2, 7), (3, 0), (3, 2), (3, 7), (4, 0), (4, 2), (4, 8), (1, 9), (5, 2), (5, 1), (5, 9), (6, 2), (6, 1), (6, 7)]
/-- Local colouring: x, b, then y, w1..w4, then the palette. -/
def lc (x b y w1 w2 w3 w4 : Fin 3) : Nat → Fin 3
  | 0 => x | 1 => b | 2 => y | 3 => w1 | 4 => w2 | 5 => w3 | 6 => w4 | 7 => 0 | 8 => 1 | _ => 2
def okE (E : List (Nat × Nat)) (c : Nat → Fin 3) : Bool := E.all fun e => c e.1 != c e.2
/-- The test gadget for a forces b = [x ≠ a], in colours 0 (false) and 1 (true), and allows it. -/
theorem test_ok : ∀ a x b : Fin 3,
    (∃ y ∈ allF, ∃ w1 ∈ allF, ∃ w2 ∈ allF, ∃ w3 ∈ allF, ∃ w4 ∈ allF, okE (testEdges a) (lc x b y w1 w2 w3 w4) = true) ↔
    b = (if x = a then 0 else 1) := by decide
/-- The OR chain on booleans: incoming e, literals ls. -/
def chainB : Bool → List Bool → Prop
  | e, [] => e = true
  | e, [l] => ¬ (e = l ∧ l = false)
  | e, l :: ls => ∃ u : Bool, ¬ (e = l ∧ l = u) ∧ chainB (!u) ls
theorem chainB_iff : ∀ (ls : List Bool) (e : Bool), ls ≠ [] → (chainB e ls ↔ (e || ls.any id) = true)
  | [], _, h => absurd rfl h
  | [l], e, _ => by simp only [chainB, List.any_cons, List.any_nil]; cases e <;> cases l <;> simp
  | l :: l' :: ls, e, _ => by
    simp only [chainB]
    have ih := chainB_iff (l' :: ls) 
    constructor
    · intro ⟨u, h1, h2⟩
      have := (ih (!u) (by simp)).mp h2
      simp only [List.any_cons, id] at this ⊢
      revert h1 this; cases e <;> cases l <;> cases u <;> simp
    · intro h
      simp only [List.any_cons, id] at h
      by_cases hel : (e || l) = true
      · refine ⟨false, by revert hel; cases e <;> cases l <;> simp, (ih true (by simp)).mpr rfl⟩
      · refine ⟨true, by revert hel; cases e <;> cases l <;> simp, (ih false (by simp)).mpr ?_⟩
        revert h hel; cases e <;> cases l <;> simp
end Realize
namespace Realize
open SwitchSAT
/-- The OR chain on the graph: incoming vertex e, literal vertices, first free vertex pos; palette vertices p0, p2. -/
def chainEdges (p0 p2 : Nat) : Nat → List Nat → Nat → List (Nat × Nat)
  | _, [], _ => []
  | e, [l], pos => [(pos, pos + 1), (pos + 1, pos + 2), (pos, pos + 2), (pos, e), (pos + 1, l), (pos + 2, p0)]
  | e, l :: l' :: ls, pos =>
    [(pos, p2), (pos + 1, p2), (pos, pos + 1),
     (pos + 2, pos + 3), (pos + 3, pos + 4), (pos + 2, pos + 4), (pos + 2, e), (pos + 3, l), (pos + 4, pos)] ++
    chainEdges p0 p2 (pos + 1) (l' :: ls) (pos + 5)
theorem bool_of (x : Fin 3) (h : x ≠ 2) : x = 0 ∨ x = 1 := by revert x; decide
/-- Colouring ⇒ the chain law, with palette colours 0 (p0) and 2 (p2). -/
theorem chain_forced (c : Nat → Fin 3) (p0 p2 : Nat) (h0 : c p0 = 0) (h2 : c p2 = 2) :
    ∀ (lits : List Nat) (e pos : Nat), lits ≠ [] → c e ≠ 2 → (∀ l ∈ lits, c l ≠ 2) →
    Proper (chainEdges p0 p2 e lits pos) c → chainB (decide (c e = 1)) (lits.map fun l => decide (c l = 1))
  | [], _, _, h, _, _, _ => absurd rfl h
  | [l], e, pos, _, he, hl, hP => by
    have E : ∀ x ∈ chainEdges p0 p2 e [l] pos, c x.1 ≠ c x.2 := hP
    simp only [chainEdges, List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false, forall_eq_or_imp,
      forall_eq] at E
    obtain ⟨a, b, d, f, g, k⟩ := E
    have n := (tri_ok (c e) (c l) (c p0)).mp ⟨_, _, _, a, b, d, f, g, k⟩
    have hl' := hl l (List.mem_singleton_self l)
    simp only [List.map_cons, List.map_nil, chainB]
    rw [h0] at n
    rcases bool_of _ he with x | x <;> rcases bool_of _ hl' with y | y <;> simp_all
  | l :: l' :: ls, e, pos, _, he, hl, hP => by
    obtain ⟨hP1, hP2⟩ := proper_append _ _ c hP
    have E : ∀ x ∈ [(pos, p2), (pos + 1, p2), (pos, pos + 1), (pos + 2, pos + 3), (pos + 3, pos + 4), (pos + 2, pos + 4),
      (pos + 2, e), (pos + 3, l), (pos + 4, pos)], c x.1 ≠ c x.2 := hP1
    simp only [List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at E
    obtain ⟨u2, ub2, uub, a, b, d, f, g, k⟩ := E
    have n := (tri_ok (c e) (c l) (c pos)).mp ⟨_, _, _, a, b, d, f, g, k⟩
    have rest := chain_forced c p0 p2 h0 h2 (l' :: ls) (pos + 1) (pos + 5) (by simp) (by rw [h2] at ub2; exact ub2)
      (fun x hx => hl x (List.mem_cons_of_mem l hx)) hP2
    have hl' := hl l (List.mem_cons_self l _)
    rw [h2] at u2 ub2
    simp only [List.map_cons, chainB]
    refine ⟨decide (c pos = 1), ?_, ?_⟩
    · rcases bool_of _ he with x | x <;> rcases bool_of _ hl' with y | y <;> rcases bool_of _ u2 with z | z <;> simp_all
    · have : decide (c (pos + 1) = 1) = !decide (c pos = 1) := by
        rcases bool_of _ u2 with z | z <;> rcases bool_of _ ub2 with w | w <;> simp_all
      rw [← this]; simpa using rest
/-- The chain colouring: incoming value e, literal values, from position pos. -/
def chainCol (e : Bool) : List Bool → Nat → Nat → Fin 3
  | [], _, _ => 0
  | [l], pos, v => let t := corners (fb e) (fb l) 0
                   if v = pos then t.1 else if v = pos + 1 then t.2.1 else t.2.2
  | l :: l' :: ls, pos, v =>
    let u := !(e || l)
    let t := corners (fb e) (fb l) (fb u)
    if v = pos then fb u else if v = pos + 1 then fb (!u) else if v = pos + 2 then t.1 else if v = pos + 3 then t.2.1
    else if v = pos + 4 then t.2.2 else chainCol (!u) (l' :: ls) (pos + 5) v
theorem corners_ok : ∀ a b c : Fin 3, ¬ (a = b ∧ b = c) →
    (corners a b c).1 ≠ (corners a b c).2.1 ∧ (corners a b c).2.1 ≠ (corners a b c).2.2 ∧
    (corners a b c).1 ≠ (corners a b c).2.2 ∧ (corners a b c).1 ≠ a ∧ (corners a b c).2.1 ≠ b ∧
    (corners a b c).2.2 ≠ c := by decide
/-- The chain law ⇒ the chain colouring is proper, for any colouring that agrees with it on the chain vertices. -/
theorem chain_colour (c : Nat → Fin 3) (p0 p2 : Nat) (h0 : c p0 = 0) (h2 : c p2 = 2) :
    ∀ (lits : List Nat) (vals : List Bool) (e : Nat) (ev : Bool) (pos : Nat), lits.length = vals.length →
    c e = fb ev → (∀ i, i < lits.length → c (lits.getD i 0) = fb (vals.getD i false)) →
    (∀ v, pos ≤ v → v < pos + 5 * lits.length → c v = chainCol ev vals pos v) → (∀ l ∈ lits, l < pos) → e < pos →
    p0 < pos → p2 < pos →
    vals ≠ [] → chainB ev vals → Proper (chainEdges p0 p2 e lits pos) c
  | [], _, _, _, _, _, _, _, _, _, _, _, _, _, _ => fun x hx => by cases hx
  | [l], [lv], e, ev, pos, _, he, hl, hc, hlt, hepos, hp0, hp2, _, hch => by
    have hlv := hl 0 (by simp); simp only [List.getD_cons_zero] at hlv
    have nae : ¬ (fb ev = fb lv ∧ fb lv = 0) := by simp only [chainB] at hch; revert hch; cases ev <;> cases lv <;> decide
    have K := corners_ok (fb ev) (fb lv) 0 nae
    have c0 : c pos = (corners (fb ev) (fb lv) 0).1 := by rw [hc pos (Nat.le_refl _) (by simp)]; simp [chainCol]
    have c1 : c (pos + 1) = (corners (fb ev) (fb lv) 0).2.1 := by rw [hc _ (by omega) (by simp)]; simp [chainCol]
    have c2 : c (pos + 2) = (corners (fb ev) (fb lv) 0).2.2 := by rw [hc _ (by omega) (by simp)]; simp [chainCol]
    intro x hx
    simp only [chainEdges, List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl | rfl <;> simp only [c0, c1, c2, he, hlv, h0] <;> simp only [K, ne_eq, not_false_eq_true]
  | [_], [], _, _, _, h, _, _, _, _, _, _, _, _, _ => by simp at h
  | [_], _ :: _ :: _, _, _, _, h, _, _, _, _, _, _, _, _, _ => by simp at h
  | l :: l' :: ls, lv :: vs, e, ev, pos, hlen, he, hl, hc, hlt, hepos, hp0, hp2, _, hch => by
    obtain ⟨lv', vs', rfl⟩ : ∃ lv' vs', vs = lv' :: vs' := by
      cases vs with
      | nil => simp at hlen
      | cons a b => exact ⟨a, b, rfl⟩
    have hlv := hl 0 (by simp); simp only [List.getD_cons_zero] at hlv
    let u := !(ev || lv)
    have nae : ¬ (fb ev = fb lv ∧ fb lv = fb u) := by
      show ¬ (fb ev = fb lv ∧ fb lv = fb (!(ev || lv))); cases ev <;> cases lv <;> decide
    have K := corners_ok (fb ev) (fb lv) (fb u) nae
    have L5 : ∀ j, j < 5 → pos + j < pos + 5 * (l :: l' :: ls).length := fun j hj => by simp; omega
    have cu : c pos = fb u := by rw [hc pos (Nat.le_refl _) (by have := L5 0 (by omega); omega)]; simp [chainCol, u]
    have cub : c (pos + 1) = fb (!u) := by rw [hc _ (by omega) (L5 1 (by omega))]; simp [chainCol, u]
    have k0 : c (pos + 2) = (corners (fb ev) (fb lv) (fb u)).1 := by rw [hc _ (by omega) (L5 2 (by omega))]; simp [chainCol, u]
    have k1 : c (pos + 3) = (corners (fb ev) (fb lv) (fb u)).2.1 := by rw [hc _ (by omega) (L5 3 (by omega))]; simp [chainCol, u]
    have k2 : c (pos + 4) = (corners (fb ev) (fb lv) (fb u)).2.2 := by rw [hc _ (by omega) (L5 4 (by omega))]; simp [chainCol, u]
    have hch' : chainB (!u) (lv' :: vs') := by
      simp only [chainB] at hch
      obtain ⟨w, hw1, hw2⟩ := hch
      have := (chainB_iff (lv' :: vs') (!w) (by simp)).mp hw2
      apply (chainB_iff (lv' :: vs') (!u) (by simp)).mpr
      show ((!(!(ev || lv))) || _) = true
      revert hw1 this; cases ev <;> cases lv <;> cases w <;> simp
    intro x hx
    rcases List.mem_append.mp hx with hx | hx
    · simp only [List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
        simp only [cu, cub, k0, k1, k2, he, hlv, h2] <;> simp only [K, ne_eq, not_false_eq_true] <;>
        (try (cases u <;> decide))
    · exact chain_colour c p0 p2 h0 h2 (l' :: ls) (lv' :: vs') (pos + 1) (!u) (pos + 5) (by simpa using hlen) cub
        (fun i hi => by have := hl (i + 1) (by simp at hi ⊢; omega); simpa using this)
        (fun v hv hv' => by
          rw [hc v (by omega) (by simp at hv' ⊢; omega)]; simp only [chainCol, u]; rw [if_neg (by omega), if_neg (by omega),
          if_neg (by omega), if_neg (by omega), if_neg (by omega)])
        (fun x hx => by have := hlt x (List.mem_cons_of_mem l hx); omega) (by omega) (by omega) (by omega) (by simp) hch' x hx
end Realize
namespace Realize
open SwitchSAT
def bitOf (a x : Fin 3) : Fin 3 := if x = a then 0 else 1
/-- Internal colours (y, w1, w2, w3, w4) of the test gadget, found by search. -/
def tsearch : Fin 3 → Fin 3 → Fin 3 × Fin 3 × Fin 3 × Fin 3 × Fin 3
  | 0, 0 => (0, 1, 2, 0, 0) | 0, 1 => (0, 0, 0, 0, 0) | 0, 2 => (0, 0, 0, 0, 0)
  | 1, 0 => (0, 1, 1, 0, 0) | 1, 1 => (1, 0, 2, 0, 0) | 1, 2 => (0, 1, 1, 0, 0)
  | 2, 0 => (1, 2, 2, 0, 2) | 2, 1 => (1, 2, 0, 0, 2) | 2, 2 => (2, 1, 0, 1, 1)
theorem tsearch_ok : ∀ a x : Fin 3, okE (testEdges a) (lc x (bitOf a x) (tsearch a x).1 (tsearch a x).2.1
    (tsearch a x).2.2.1 (tsearch a x).2.2.2.1 (tsearch a x).2.2.2.2) = true := by decide
theorem bitOf_fb : ∀ a x : Fin 3, bitOf a x = fb (decide (x ≠ a)) := by decide
theorem test_small : ∀ a : Fin 3, ∀ e ∈ testEdges a, e.1 ≤ 9 ∧ e.2 ≤ 9 := by decide
theorem okE_congr (E : List (Nat × Nat)) (f g : Nat → Fin 3) (hE : ∀ e ∈ E, e.1 ≤ 9 ∧ e.2 ≤ 9)
    (h : ∀ v, v ≤ 9 → f v = g v) : okE E f = okE E g := by
  unfold okE
  induction E with
  | nil => rfl
  | cons e E ih =>
    simp only [List.all_cons]
    rw [h e.1 (hE e (List.mem_cons_self e E)).1, h e.2 (hE e (List.mem_cons_self e E)).2,
      ih (fun e' he' => hE e' (List.mem_cons_of_mem e he'))]
/-- Local test-gadget names to the graph: x ↦ input i, b ↦ β + 6i, y, w1..w4 ↦ β + 6i + 1..5, palette ↦ n, n+1, n+2. -/
def embT (n β i : Nat) (v : Nat) : Nat := if v = 0 then i else if v ≤ 6 then β + 6 * i + (v - 1) else n + (v - 7)
def blockEdges (n : Nat) (f : List (Fin 3)) (β : Nat) : List (Nat × Nat) :=
  ((List.range n).flatMap fun i => (testEdges (f.getD i 0)).map fun e => (embT n β i e.1, embT n β i e.2)) ++
  chainEdges n (n + 2) n ((List.range n).map fun i => β + 6 * i) (β + 6 * n)
def blocks (n : Nat) : Nat → List (List (Fin 3)) → List (Nat × Nat)
  | _, [] => []
  | β, f :: fs => blockEdges n f β ++ blocks n (β + 11 * n) fs
def pats : Nat → List (List (Fin 3))
  | 0 => [[]]
  | n + 1 => (pats n).flatMap fun p => allF.map fun a => a :: p
/-- The graph for a table R on n inputs (vertices 0..n-1): a palette triangle n, n+1, n+2, and one block per
    forbidden word. -/
def graph (n : Nat) (R : List (Fin 3) → Bool) : List (Nat × Nat) :=
  [(n, n + 1), (n + 1, n + 2), (n, n + 2)] ++ blocks n (n + 3) ((pats n).filter fun f => !R f)
theorem mem_pats : ∀ (n : Nat) (w : List (Fin 3)), w.length = n → w ∈ pats n
  | 0, [], _ => List.mem_singleton_self _
  | n + 1, a :: p, h => List.mem_flatMap.mpr ⟨p, mem_pats n p (by simpa using h), List.mem_map.mpr ⟨a, mem_allF a, rfl⟩⟩
theorem pats_len : ∀ (n : Nat) (w : List (Fin 3)), w ∈ pats n → w.length = n
  | 0, w, h => by simp [pats] at h; simp [h]
  | n + 1, w, h => by
    obtain ⟨p, hp, hw⟩ := List.mem_flatMap.mp h
    obtain ⟨a, _, rfl⟩ := List.mem_map.mp hw
    simp [pats_len n p hp]
theorem pat_ext : ∀ (w f : List (Fin 3)), w.length = f.length → (∀ i, i < w.length → w.getD i 0 = f.getD i 0) → w = f
  | [], [], _, _ => rfl
  | a :: w, b :: f, hl, h => by
    have h0 := h 0 (by simp); simp only [List.getD_cons_zero] at h0
    rw [h0, pat_ext w f (by simpa using hl) (fun i hi => by have := h (i + 1) (by simp; omega); simpa using this)]
  | [], _ :: _, hl, _ => by simp at hl
  | _ :: _, [], hl, _ => by simp at hl
theorem getD_range_map {α : Type} (g : Nat → α) (n i : Nat) (d : α) (hi : i < n) :
    ((List.range n).map g).getD i d = g i := by
  simp [List.getD_eq_getElem?_getD, List.getElem?_map, List.getElem?_range hi]
/-- The test gadget, inside the graph, forces bit i to be [x_i ≠ a]. -/
theorem test_forced (n β i : Nat) (a : Fin 3) (c : Nat → Fin 3) (h0 : c n = 0) (h1 : c (n + 1) = 1) (h2 : c (n + 2) = 2)
    (hP : Proper ((testEdges a).map fun e => (embT n β i e.1, embT n β i e.2)) c) :
    c (β + 6 * i) = bitOf a (c i) := by
  let g : Nat → Fin 3 := fun v => c (embT n β i v)
  have ok : okE (testEdges a) g = true := by
    unfold okE; rw [List.all_eq_true]; intro e he
    have := hP _ (List.mem_map.mpr ⟨e, he, rfl⟩); simpa [g] using this
  have agree : ∀ v, v ≤ 9 → g v = lc (g 0) (g 1) (g 2) (g 3) (g 4) (g 5) (g 6) v := by
    intro v hv
    match v, hv with
    | 0, _ => rfl | 1, _ => rfl | 2, _ => rfl | 3, _ => rfl | 4, _ => rfl | 5, _ => rfl | 6, _ => rfl
    | 7, _ => simp [g, embT, lc, h0] | 8, _ => simp [g, embT, lc, h1] | 9, _ => simp [g, embT, lc, h2]
  rw [okE_congr _ _ _ (test_small a) agree] at ok
  have := (test_ok a (g 0) (g 1)).mp ⟨_, mem_allF _, _, mem_allF _, _, mem_allF _, _, mem_allF _, _, mem_allF _, ok⟩
  have e0 : g 0 = c i := by simp [g, embT]
  have e1 : g 1 = c (β + 6 * i) := by simp [g, embT]
  rw [← e1, this, e0]; rfl
/-- Colouring ⇒ the block's forbidden word is avoided. -/
theorem block_forced (n : Nat) (hn : 1 ≤ n) (f : List (Fin 3)) (β : Nat) (c : Nat → Fin 3)
    (h0 : c n = 0) (h1 : c (n + 1) = 1) (h2 : c (n + 2) = 2) (hP : Proper (blockEdges n f β) c) :
    ∃ i, i < n ∧ c i ≠ f.getD i 0 := by
  obtain ⟨hT, hC⟩ := proper_append _ _ c hP
  have bit : ∀ i, i < n → c (β + 6 * i) = bitOf (f.getD i 0) (c i) := fun i hi =>
    test_forced n β i _ c h0 h1 h2 (fun e he => hT e (List.mem_flatMap.mpr ⟨i, List.mem_range.mpr hi, he⟩))
  have ch := chain_forced c n (n + 2) h0 h2 ((List.range n).map fun i => β + 6 * i) n (β + 6 * n)
    (by cases n with | zero => omega | succ k => simp [List.range_succ_eq_map]) (by rw [h0]; decide)
    (fun l hl => by
      obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hl
      rw [bit i (List.mem_range.mp hi)]; unfold bitOf; split <;> decide) hC
  rw [h0, chainB_iff _ _ (by cases n with | zero => omega | succ k => simp [List.range_succ_eq_map])] at ch
  simp only [List.any_map, List.any_eq_true, List.mem_range, Function.comp, id, decide_eq_true_eq] at ch
  obtain ⟨i, hi, hci⟩ := by simpa using ch
  refine ⟨i, hi, fun he => ?_⟩
  rw [bit i hi, he] at hci; simp [bitOf] at hci
namespace Realize
open SwitchSAT
def bitVals (n : Nat) (w f : List (Fin 3)) : List Bool := (List.range n).map fun i => decide (w.getD i 0 ≠ f.getD i 0)
/-- The block's colouring for input word w. -/
def blockCol (n : Nat) (w f : List (Fin 3)) (β v : Nat) : Fin 3 :=
  if v < β + 6 * n then
    let i := (v - β) / 6
    let r := (v - β) % 6
    let a := f.getD i 0
    let x := w.getD i 0
    let t := tsearch a x
    if r = 0 then bitOf a x else if r = 1 then t.1 else if r = 2 then t.2.1 else if r = 3 then t.2.2.1
    else if r = 4 then t.2.2.2.1 else t.2.2.2.2
  else chainCol false (bitVals n w f) (β + 6 * n) v
theorem block_colour (n : Nat) (hn : 1 ≤ n) (w f : List (Fin 3)) (β : Nat) (hβ : n + 3 ≤ β) (c : Nat → Fin 3)
    (hin : ∀ i, i < n → c i = w.getD i 0) (h0 : c n = 0) (h1 : c (n + 1) = 1) (h2 : c (n + 2) = 2)
    (hreg : ∀ v, β ≤ v → v < β + 11 * n → c v = blockCol n w f β v)
    (hdiff : ∃ i, i < n ∧ w.getD i 0 ≠ f.getD i 0) : Proper (blockEdges n f β) c := by
  have bitc : ∀ i, i < n → c (β + 6 * i) = bitOf (f.getD i 0) (w.getD i 0) := by
    intro i hi
    rw [hreg _ (by omega) (by omega)]; unfold blockCol
    rw [if_pos (by omega), show (β + 6 * i - β) / 6 = i by omega, show (β + 6 * i - β) % 6 = 0 by omega]; rfl
  intro e he
  rcases List.mem_append.mp he with he | he
  · obtain ⟨i, hi, he⟩ := List.mem_flatMap.mp he
    have hi' := List.mem_range.mp hi
    obtain ⟨e', he', rfl⟩ := List.mem_map.mp he
    let a := f.getD i 0
    let x := w.getD i 0
    let t := tsearch a x
    have agree : ∀ v, v ≤ 9 → c (embT n β i v) = lc x (bitOf a x) t.1 t.2.1 t.2.2.1 t.2.2.2.1 t.2.2.2.2 v := by
      have r : ∀ r, 1 ≤ r → r ≤ 5 → c (β + 6 * i + r) = blockCol n w f β (β + 6 * i + r) :=
        fun r _ _ => hreg _ (by omega) (by omega)
      have q : ∀ r, r ≤ 5 → (β + 6 * i + r - β) / 6 = i ∧ (β + 6 * i + r - β) % 6 = r := fun r _ => ⟨by omega, by omega⟩
      have lt : ∀ r, r ≤ 5 → β + 6 * i + r < β + 6 * n := fun r _ => by omega
      intro v hv
      match v, hv with
      | 0, _ => simp [embT, lc, hin i hi', x]
      | 1, _ => simp only [embT, lc]; simp; exact bitc i hi'
      | 2, _ => simp only [embT, lc]; simp; rw [show β + 6 * i + 1 = β + 6 * i + 1 from rfl, r 1 (by omega) (by omega)]
                unfold blockCol; rw [if_pos (lt 1 (by omega)), (q 1 (by omega)).1, (q 1 (by omega)).2]; rfl
      | 3, _ => simp only [embT, lc]; simp; rw [r 2 (by omega) (by omega)]
                unfold blockCol; rw [if_pos (lt 2 (by omega)), (q 2 (by omega)).1, (q 2 (by omega)).2]; rfl
      | 4, _ => simp only [embT, lc]; simp; rw [r 3 (by omega) (by omega)]
                unfold blockCol; rw [if_pos (lt 3 (by omega)), (q 3 (by omega)).1, (q 3 (by omega)).2]; rfl
      | 5, _ => simp only [embT, lc]; simp; rw [r 4 (by omega) (by omega)]
                unfold blockCol; rw [if_pos (lt 4 (by omega)), (q 4 (by omega)).1, (q 4 (by omega)).2]; rfl
      | 6, _ => simp only [embT, lc]; simp; rw [r 5 (by omega) (by omega)]
                unfold blockCol; rw [if_pos (lt 5 (by omega)), (q 5 (by omega)).1, (q 5 (by omega)).2]; rfl
      | 7, _ => simp [embT, lc, h0]
      | 8, _ => simp [embT, lc, h1]
      | 9, _ => simp [embT, lc, h2]
    have ok := tsearch_ok a x
    have hs := test_small a e' he'
    have := List.all_eq_true.mp ok e' he'
    simp only [bne_iff_ne, ne_eq] at this
    show c (embT n β i e'.1) ≠ c (embT n β i e'.2)
    rw [agree _ hs.1, agree _ hs.2]; exact this
  · have hne : bitVals n w f ≠ [] := by cases n with | zero => omega | succ k => simp [bitVals, List.range_succ_eq_map]
    refine chain_colour c n (n + 2) h0 h2 ((List.range n).map fun i => β + 6 * i) (bitVals n w f) n false (β + 6 * n)
      (by simp [bitVals]) (by rw [h0]; rfl) ?_ ?_ ?_ (by omega) (by omega) (by omega) hne ?_ e he
    · intro i hi
      simp only [List.length_map, List.length_range] at hi
      rw [getD_range_map _ _ _ _ hi, bitVals, getD_range_map _ _ _ _ hi, bitc i hi, bitOf_fb]
    · intro v hv hv'
      simp only [List.length_map, List.length_range] at hv'
      rw [hreg v (by omega) (by omega)]; unfold blockCol; rw [if_neg (by omega)]
    · intro l hl; obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hl; have := List.mem_range.mp hi; omega
    · rw [chainB_iff _ _ hne]
      obtain ⟨i, hi, hd⟩ := hdiff
      simp only [Bool.false_or, bitVals, List.any_map, List.any_eq_true, List.mem_range, Function.comp, id,
        decide_eq_true_eq]
      exact ⟨i, hi, hd⟩
def blocksCol (n : Nat) (w : List (Fin 3)) : List (List (Fin 3)) → Nat → Nat → Fin 3
  | [], _, _ => 0
  | f :: fs, β, v => if v < β + 11 * n then blockCol n w f β v else blocksCol n w fs (β + 11 * n) v
def gcol (n : Nat) (w : List (Fin 3)) (fs : List (List (Fin 3))) (v : Nat) : Fin 3 :=
  if v < n then w.getD v 0 else if v = n then 0 else if v = n + 1 then 1 else if v = n + 2 then 2
  else blocksCol n w fs (n + 3) v
theorem blocks_colour (n : Nat) (hn : 1 ≤ n) (w : List (Fin 3)) (fs0 : List (List (Fin 3))) (c : Nat → Fin 3)
    (hin : ∀ i, i < n → c i = w.getD i 0) (h0 : c n = 0) (h1 : c (n + 1) = 1) (h2 : c (n + 2) = 2) :
    ∀ (fs : List (List (Fin 3))) β, n + 3 ≤ β → (∀ v, β ≤ v → c v = blocksCol n w fs β v) →
    (∀ f ∈ fs, ∃ i, i < n ∧ w.getD i 0 ≠ f.getD i 0) → Proper (blocks n β fs) c
  | [], _, _, _, _ => fun e he => by cases he
  | f :: fs, β, hβ, H, hd => by
    intro e he
    rcases List.mem_append.mp he with he | he
    · exact block_colour n hn w f β hβ c hin h0 h1 h2
        (fun v hv hv' => by rw [H v hv]; simp only [blocksCol]; rw [if_pos hv'])
        (hd f (List.mem_cons_self f fs)) e he
    · exact blocks_colour n hn w fs0 c hin h0 h1 h2 fs (β + 11 * n) (by omega)
        (fun v hv => by rw [H v (by omega)]; simp only [blocksCol]; rw [if_neg (by omega)])
        (fun g hg => hd g (List.mem_cons_of_mem f hg)) e he
theorem blocks_forced (n : Nat) (hn : 1 ≤ n) (c : Nat → Fin 3) (h0 : c n = 0) (h1 : c (n + 1) = 1)
    (h2 : c (n + 2) = 2) : ∀ (fs : List (List (Fin 3))) β, Proper (blocks n β fs) c →
    ∀ f ∈ fs, ∃ i, i < n ∧ c i ≠ f.getD i 0
  | [], _, _ => fun f hf => by cases hf
  | g :: fs, β, hP => by
    obtain ⟨hg, hr⟩ := proper_append _ _ c hP
    intro f hf
    rcases List.mem_cons.mp hf with rfl | hf
    · exact block_forced n hn f β c h0 h1 h2 hg
    · exact blocks_forced n hn c h0 h1 h2 fs (β + 11 * n) hr f hf
/-- Relabelling the palette back to 0, 1, 2. -/
def relab (a b : Fin 3) (x : Fin 3) : Fin 3 := if x = a then 0 else if x = b then 1 else 2
theorem relab_inj : ∀ a b d : Fin 3, a ≠ b → b ≠ d → a ≠ d → ∀ x y, relab a b x = relab a b y → x = y := by decide
theorem relab_vals : ∀ a b d : Fin 3, a ≠ b → b ≠ d → a ≠ d → relab a b a = 0 ∧ relab a b b = 1 ∧ relab a b d = 2 := by
  decide
/-- **Realization.** Every relabelling-invariant table R of three-colour patterns on n ≥ 1 inputs is exactly the set of
    input patterns of the proper 3-colourings of `graph n R`. -/
theorem realize (n : Nat) (hn : 1 ≤ n) (R : List (Fin 3) → Bool)
    (inv : ∀ σ : Fin 3 → Fin 3, (∀ x y, σ x = σ y → x = y) → ∀ w, R (w.map σ) = R w)
    (w : List (Fin 3)) (hw : w.length = n) :
    (∃ c, Proper (graph n R) c ∧ ∀ i, i < n → c i = w.getD i 0) ↔ R w = true := by
  constructor
  · intro ⟨c, hP, hin⟩
    obtain ⟨hT, hB⟩ := proper_append _ _ c hP
    have t := fun e he => hT e he
    simp only [List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at t
    obtain ⟨d01, d12, d02⟩ := t
    let ρ := relab (c n) (c (n + 1))
    have inj := relab_inj _ _ _ d01 d12 d02
    obtain ⟨r0, r1, r2⟩ := relab_vals _ _ _ d01 d12 d02
    let c' : Nat → Fin 3 := fun v => ρ (c v)
    have hP' : Proper (blocks n (n + 3) ((pats n).filter fun f => !R f)) c' :=
      fun e he h => hB e he (inj _ _ h)
    have avoid := blocks_forced n hn c' r0 r1 r2 _ _ hP'
    let w' := w.map ρ
    have hw' : w'.length = n := by simp [w', hw]
    have key : R w' = true := by
      apply Classical.byContradiction; intro hR
      have : w' ∈ (pats n).filter fun f => !R f := List.mem_filter.mpr ⟨mem_pats n w' hw', by simpa using hR⟩
      obtain ⟨i, hi, hne⟩ := avoid w' this
      apply hne
      show ρ (c i) = (w.map ρ).getD i 0
      rw [hin i hi, List.getD_eq_getElem?_getD, List.getD_eq_getElem?_getD, List.getElem?_map]
      rw [List.getElem?_eq_getElem (by omega)]; rfl
    rw [← inv ρ inj w]; exact key
  · intro hR
    let fs := (pats n).filter fun f => !R f
    refine ⟨gcol n w fs, ?_, fun i hi => by simp [gcol, hi]⟩
    have g0 : gcol n w fs n = 0 := by simp [gcol]
    have g1 : gcol n w fs (n + 1) = 1 := by unfold gcol; rw [if_neg (by omega), if_neg (by omega), if_pos rfl]
    have g2 : gcol n w fs (n + 2) = 2 := by
      unfold gcol; rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_pos rfl]
    intro e he
    rcases List.mem_append.mp he with he | he
    · simp only [List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false] at he
      rcases he with rfl | rfl | rfl <;> simp only [g0, g1, g2] <;> decide
    · refine blocks_colour n hn w fs (gcol n w fs) (fun i hi => by simp [gcol, hi]) g0 g1 g2 fs (n + 3) (Nat.le_refl _)
        (fun v hv => by simp only [gcol]; rw [if_neg (by omega), if_neg (by omega), if_neg (by omega),
          if_neg (by omega)]) ?_ e he
      intro f hf
      obtain ⟨hfp, hfR⟩ := List.mem_filter.mp hf
      have hfl := pats_len n f hfp
      apply Classical.byContradiction; intro hno
      have : w = f := pat_ext w f (by rw [hw, hfl]) (fun i hi => by
        apply Classical.byContradiction; intro h; exact hno ⟨i, by omega, h⟩)
      subst this; simp [hR] at hfR
/-- And only invariant tables occur: the input patterns of any graph are closed under relabelling the colours. -/
theorem only_invariant (E : List (Nat × Nat)) (n : Nat) (σ : Fin 3 → Fin 3) (hσ : ∀ x y, σ x = σ y → x = y)
    (w : List (Fin 3)) (hw : ∃ c, Proper E c ∧ ∀ i, i < n → c i = w.getD i 0) (hl : w.length = n) :
    ∃ c, Proper E c ∧ ∀ i, i < n → c i = (w.map σ).getD i 0 := by
  obtain ⟨c, hP, hin⟩ := hw
  refine ⟨fun v => σ (c v), fun e he h => hP e he (hσ _ _ h), fun i hi => ?_⟩
  show σ (c i) = _
  rw [hin i hi, List.getD_eq_getElem?_getD, List.getD_eq_getElem?_getD, List.getElem?_map,
    List.getElem?_eq_getElem (by omega)]; rfl
end Realize
#print axioms Realize.realize
#print axioms Realize.only_invariant
