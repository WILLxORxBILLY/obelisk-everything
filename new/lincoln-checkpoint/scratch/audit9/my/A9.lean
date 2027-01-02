import Enacted
/- Audit 9. Own additions on top of Enacted.lean. Lean 4.15.0 core. -/
namespace Enacted
/-! ## 1. World exists for every number of pairs -/
abbrev P := Bool × Bool
def padd (p q : P) : P := (xor p.1 q.1, xor p.2 q.2)
def pB (p q : P) : Bool := xor (p.1 && q.2) (p.2 && q.1)
/-- what the premises come from: the comparison laws of F2, F7, F8 and a list with every meaning once -/
structure Core {V : Type} (add : V → V → V) (B : V → V → Bool) (all : List V) (zero : V) : Prop where
  silent : ∀ x, B x x = false
  sym : ∀ x y, B x y = B y x
  addR : ∀ x y z, B x (add y z) = xor (B x y) (B x z)
  back : ∀ x u, add (add x u) u = x
  zl : ∀ x, add zero x = x
  zr : ∀ x, B x zero = false
  nondeg : ∀ z, z ≠ zero → ∃ u, B u z = true
  full : ∀ x, x ∈ all
  shift : ∀ u, (all.map (fun s => add s u)).Perm all
theorem Core.world {V : Type} {add : V → V → V} {B : V → V → Bool} {all : List V} {zero : V} (C : Core add B all zero) : World add B all zero := by
  refine ⟨C.silent, C.sym, C.addR, C.back, C.full, C.shift, ?_⟩
  intro y z h k
  have aL : ∀ a b c, B (add a b) c = xor (B a c) (B b c) := fun a b c => by rw [C.sym, C.addR, C.sym c a, C.sym c b]
  obtain ⟨u, hu⟩ := C.nondeg z k
  cases e : B u y
  · exact ⟨u, e, hu⟩
  · have ne : add y z ≠ zero := by
      intro q; apply h; have := C.back y z; rw [q, C.zl] at this; exact this
    obtain ⟨v, hv⟩ := C.nondeg _ ne
    rw [C.addR] at hv
    cases f : B v y
    · rw [f] at hv; exact ⟨v, f, by simpa using hv⟩
    · rw [f] at hv; refine ⟨add u v, by rw [aL, e, f]; rfl, ?_⟩
      rw [aL, hu]; cases g : B v z
      · rfl
      · rw [g] at hv; simp at hv
def V' : Nat → Type | 0 => Unit | r+1 => V' r × P
def add' : (r : Nat) → V' r → V' r → V' r | 0, _, _ => () | r+1, x, y => (add' r x.1 y.1, padd x.2 y.2)
def B' : (r : Nat) → V' r → V' r → Bool | 0, _, _ => false | r+1, x, y => xor (B' r x.1 y.1) (pB x.2 y.2)
def zero' : (r : Nat) → V' r | 0 => () | r+1 => (zero' r, (false, false))
def block (r : Nat) (l : List (V' r)) (p : P) : List (V' (r+1)) := l.map (fun x => (x, p))
def all' : (r : Nat) → List (V' r) | 0 => [()] | r+1 => block r (all' r) (false,false) ++ (block r (all' r) (false,true) ++ (block r (all' r) (true,false) ++ block r (all' r) (true,true)))
theorem pair_core : ∀ p q s : P, pB p p = false ∧ pB p q = pB q p ∧ pB p (padd q s) = xor (pB p q) (pB p s) ∧ padd (padd p q) q = p ∧ padd (false,false) p = p ∧ pB p (false,false) = false ∧ pB (false,false) p = false := by
  rintro ⟨a, b⟩ ⟨c, d⟩ ⟨e, f⟩; revert a b c d e f; decide
theorem pair_nondeg : ∀ p : P, p ≠ (false,false) → pB (false,true) p = true ∨ pB (true,false) p = true := by
  rintro ⟨a, b⟩; revert a b; decide
theorem block_shift (r : Nat) (h : ∀ u, ((all' r).map (fun s => add' r s u)).Perm (all' r)) (u : V' r) (p q : P) :
    ((block r (all' r) p).map (fun s => add' (r+1) s (u, q))).Perm (block r (all' r) (padd p q)) := by
  have := (h u).map (fun x : V' r => (x, padd p q))
  unfold block; rw [List.map_map] at this ⊢; exact this
theorem core : ∀ r, Core (add' r) (B' r) (all' r) (zero' r)
  | 0 => ⟨fun _ => rfl, fun _ _ => rfl, fun _ _ _ => rfl, fun _ _ => rfl, fun _ => rfl, fun _ => rfl, fun _ h => absurd rfl h, fun _ => List.mem_cons_self _ _, fun _ => List.Perm.refl _⟩
  | r+1 => by
      have C := core r
      refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
      · intro x; show xor (B' r x.1 x.1) (pB x.2 x.2) = false; rw [C.silent, (pair_core x.2 x.2 x.2).1]; rfl
      · intro x y; show xor (B' r x.1 y.1) (pB x.2 y.2) = xor (B' r y.1 x.1) (pB y.2 x.2); rw [C.sym, (pair_core x.2 y.2 x.2).2.1]
      · intro x y z; show xor (B' r x.1 (add' r y.1 z.1)) (pB x.2 (padd y.2 z.2)) = xor (xor (B' r x.1 y.1) (pB x.2 y.2)) (xor (B' r x.1 z.1) (pB x.2 z.2))
        rw [C.addR, (pair_core x.2 y.2 z.2).2.2.1]; cases B' r x.1 y.1 <;> cases B' r x.1 z.1 <;> cases pB x.2 y.2 <;> cases pB x.2 z.2 <;> rfl
      · intro x u; show (add' r (add' r x.1 u.1) u.1, padd (padd x.2 u.2) u.2) = x; rw [C.back, (pair_core x.2 u.2 u.2).2.2.2.1]; rfl
      · intro x; show (add' r (zero' r) x.1, padd (false,false) x.2) = x; rw [C.zl, (pair_core x.2 x.2 x.2).2.2.2.2.1]; rfl
      · intro x; show xor (B' r x.1 (zero' r)) (pB x.2 (false,false)) = false; rw [C.zr, (pair_core x.2 x.2 x.2).2.2.2.2.2.1]; rfl
      · intro z h
        by_cases e : z.1 = zero' r
        · have k : z.2 ≠ (false,false) := fun q => h (Prod.ext e q)
          have z0 : ∀ p, xor (B' r (zero' r) z.1) (pB p z.2) = pB p z.2 := by intro p; rw [C.sym, C.zr]; simp
          rcases pair_nondeg z.2 k with g | g
          · exact ⟨(zero' r, (false,true)), by show xor (B' r (zero' r) z.1) (pB (false,true) z.2) = true; rw [z0, g]⟩
          · exact ⟨(zero' r, (true,false)), by show xor (B' r (zero' r) z.1) (pB (true,false) z.2) = true; rw [z0, g]⟩
        · obtain ⟨u, hu⟩ := C.nondeg _ e
          exact ⟨(u, (false,false)), by show xor (B' r u z.1) (pB (false,false) z.2) = true; rw [hu, (pair_core z.2 z.2 z.2).2.2.2.2.2.2]; rfl⟩
      · intro x; have m : ∀ p, (x.1, p) ∈ block r (all' r) p := fun p => List.mem_map.mpr ⟨x.1, C.full _, rfl⟩
        obtain ⟨a, b, c⟩ := x
        unfold all'; simp only [List.mem_append]
        cases b <;> cases c
        · exact Or.inl (m _)
        · exact Or.inr (Or.inl (m _))
        · exact Or.inr (Or.inr (Or.inl (m _)))
        · exact Or.inr (Or.inr (Or.inr (m _)))
      · rintro ⟨u, q⟩
        have s := fun p => block_shift r C.shift u p q
        have t := (s (false,false)).append ((s (false,true)).append ((s (true,false)).append (s (true,true))))
        unfold all'; rw [List.map_append, List.map_append, List.map_append]
        refine t.trans ?_
        generalize block r (all' r) = bl
        obtain ⟨b, c⟩ := q
        cases b <;> cases c <;> simp only [padd, Bool.xor_false, Bool.xor_true, Bool.false_xor, Bool.not_false, Bool.not_true, Bool.true_xor]
        · exact List.Perm.refl _
        · exact (List.perm_append_comm_assoc _ _ _).trans ((List.perm_append_comm.append_left _).append_left _)
        · refine List.Perm.trans ?_ (List.perm_append_comm.trans (List.Perm.of_eq (List.append_assoc _ _ _)))
          exact List.Perm.of_eq (List.append_assoc _ _ _).symm
        · refine (List.perm_append_comm.append_left _).append_left _ |>.trans ?_
          refine List.Perm.trans (List.Perm.of_eq (List.append_assoc _ _ _).symm) ?_
          refine List.perm_append_comm.trans ?_
          rw [List.append_assoc]; exact List.Perm.append_left _ (List.Perm.append_left _ List.perm_append_comm)
/-- the premises can be met for EVERY number of pairs -/
theorem world_for_every_size (r : Nat) : World (add' r) (B' r) (all' r) (zero' r) := (core r).world
theorem size : ∀ r, (all' r).length = 4 ^ r
  | 0 => rfl
  | r+1 => by simp only [all', block, List.length_append, List.length_map, size r]; omega
#print axioms world_for_every_size

/-! ## 2. Consequences of `World` that the note takes as extra premises -/
section
variable {V : Type} {add : V → V → V} {B : V → V → Bool} {all : List V} {zero : V}
theorem ext (W : World add B all zero) (x y : V) (h : ∀ u, B u x = B u y) : x = y := by
  apply Classical.byContradiction; intro n
  by_cases e : y = zero
  · obtain ⟨u, a, b⟩ := W.tell y x n (fun q => n (q.trans e.symm)); rw [h, a] at b; cases b
  · obtain ⟨u, a, b⟩ := W.tell x y (fun q => n q.symm) e; rw [h, b] at a; cases a
theorem self_zero (W : World add B all zero) (x : V) : add x x = zero := by
  apply Classical.byContradiction; intro n
  by_cases e : add x x = x
  · by_cases k : x = zero
    · exact n (e.trans k)
    · obtain ⟨u, _, b⟩ := W.tell zero x k k; rw [← e, W.addR] at b; cases c : B u x <;> rw [c] at b <;> cases b
  · obtain ⟨u, _, b⟩ := W.tell x (add x x) e n; rw [W.addR] at b; cases c : B u x <;> rw [c] at b <;> cases b
/-- `h0` in `every_query_is_enacted` follows from `World` -/
theorem h0_free (W : World add B all zero) (u : V) : B u zero = false := by
  rw [← self_zero W zero, W.addR]; cases B u zero <;> rfl
theorem comm (W : World add B all zero) (x y : V) : add x y = add y x := ext W _ _ fun u => by rw [W.addR, W.addR]; cases B u x <;> cases B u y <;> rfl
theorem zero_add (W : World add B all zero) (x : V) : add zero x = x := ext W _ _ fun u => by rw [W.addR, h0_free W]; simp
theorem no_h0 (W : World add B all zero) (q : Query V) :
    ∃ h : List (V × V), (∀ p, p ∈ h → p.1 ∈ all ∧ p.2 ∈ all ∧ B p.1 p.2 = true) ∧ ∀ y, Q add B all h y = q.val B y := every_query_is_enacted W (h0_free W) q
/-! ## 3. N2 leaves out one case: "nothing" is other to none of a batch, not to half -/
theorem nothing_in_batch (W : World add B all zero) (z : V) : others B (added add B all z) zero = 0 := by
  unfold others; rw [List.countP_eq_zero]; intro s _; rw [h0_free W]; simp
/-! ## 4. Fewer acts -/
theorem others_all (W : World add B all zero) (y : V) (h : y ≠ zero) : all.length = 2 * others B all y := by
  have := tie W y h; have := len (B := B) all y; omega
/-- one act answers any plain reading: make one more c -/
theorem reading_in_one_act (W : World add B all zero) (u v : V) (h : B u v = true) (y : V) : Q add B all [(u, v)] y = B (add v u) y := by
  by_cases e : y = zero
  · subst e; rw [nothing_no (h0_free W), h0_free W]
  · have t := others_all W y e
    unfold Q Q.R_len after; simp only [List.foldl, perform, h, if_true]
    rw [others_app]; unfold others at *; cases c : B (add v u) y <;> simp [List.countP_cons, c] <;> omega
/-- two acts answer "c and d", for any two makeable things, on any number of pairs -/
theorem and_in_two_acts (W : World add B all zero) (u v u' v' : V) (h : B u v = true) (h' : B u' v' = true) (y : V) :
    Q add B all [(u, v), (u', v')] y = (B (add v u) y && B (add v' u') y) := by
  by_cases e : y = zero
  · subst e; rw [nothing_no (h0_free W), h0_free W]; rfl
  · have t := others_all W y e
    unfold Q Q.R_len after; simp only [List.foldl, perform, h, h', if_true]
    rw [others_app, others_app]; unfold others at *
    cases c : B (add v u) y <;> cases d : B (add v' u') y <;> simp [List.countP_cons, c, d] <;> omega
/-! ## 5. A visitor turns EVERYTHING present: one exact rule, any list, any size -/
def bal (B : V → V → Bool) (R : List V) (y : V) : Int := (silents B R y : Int) - others B R y
def visit (add : V → V → V) (B : V → V → Bool) (R : List V) (z : V) : List V := R ++ (R.filter (fun t => B t z)).map (fun t => add t z)
theorem bal_cons (s : V) (R : List V) (y : V) : bal B (s :: R) y = (if B s y then -1 else 1) + bal B R y := by
  unfold bal silents others; rw [List.countP_cons, List.countP_cons]; cases B s y <;> simp <;> omega
theorem bal_app (R K : List V) (y : V) : bal B (R ++ K) y = bal B R y + bal B K y := by unfold bal; rw [others_app, silents_app]; omega
theorem half (W : World add B all zero) (z y : V) : ∀ R : List V, bal B R y - bal B R (add y z) = 2 * bal B (R.filter (fun t => B t z)) y
  | [] => rfl
  | s :: R => by
      have i := half W z y R
      rw [List.filter_cons, bal_cons, bal_cons, W.addR]
      cases c : B s z
      · simp; omega
      · simp only [if_true]; rw [bal_cons]; cases d : B s y <;> simp <;> omega
theorem moved (W : World add B all zero) (z y : V) : ∀ R : List V, bal B (R.map (fun t => add t z)) y = (if B z y then -1 else 1) * bal B R y
  | [] => by simp [bal, silents, others]
  | s :: R => by
      rw [List.map_cons, bal_cons, bal_cons, moved W z y R, addL W]
      cases B s y <;> cases B z y <;> simp <;> omega
theorem visit_law (W : World add B all zero) (R : List V) (z y : V) :
    2 * bal B (visit add B R z) y = 2 * bal B R y + (if B z y then -1 else 1) * (bal B R y - bal B R (add y z)) := by
  unfold visit; rw [bal_app, moved W, half W]; cases B z y <;> simp <;> omega
theorem start_bal (W : World add B all zero) (y : V) (h : y ≠ zero) : bal B all y = 0 := by unfold bal; have := tie W y h; omega
theorem start_zero (W : World add B all zero) : bal B all zero = all.length ∧ 0 < all.length := by
  have k : others B all zero = 0 := by unfold others; rw [List.countP_eq_zero]; intro s _; rw [h0_free W]; simp
  have := len (B := B) all zero; refine ⟨by unfold bal; omega, List.length_pos.mpr (List.ne_nil_of_mem (W.full zero))⟩
theorem add_zero_iff (W : World add B all zero) (y z : V) : add y z = zero ↔ y = z := by
  constructor
  · intro h; have := W.back y z; rw [h, zero_add W] at this; exact this.symm
  · rintro rfl; exact self_zero W y
/-- after one visit (twice the balance, n = number of meanings): +3n at nothing, -n at the visitor, 0 elsewhere -/
theorem one_visit (W : World add B all zero) (z : V) (hz : z ≠ zero) (y : V) :
    (y = zero → 2 * bal B (visit add B all z) y = 3 * (all.length : Int)) ∧ (y = z → 2 * bal B (visit add B all z) y = -(all.length : Int)) ∧
    (y ≠ zero → y ≠ z → 2 * bal B (visit add B all z) y = 0) := by
  have s0 := (start_zero W).1
  refine ⟨?_, ?_, ?_⟩
  · intro e; rw [visit_law W, show B z y = false by rw [e]; exact h0_free W z, show add y z = z by rw [e]; exact zero_add W z, start_bal W z hz, e, s0]; simp; omega
  · intro k; subst k; rw [visit_law W, W.silent, self_zero W, s0, start_bal W y hz]; simp
  · intro e k; rw [visit_law W, start_bal W y e, start_bal W (add y z) (fun q => k ((add_zero_iff W y z).mp q))]; simp
/-- **one visitor**: exactly the visitor is marked, made things included -/
theorem one_visitor (W : World add B all zero) (z : V) (hz : z ≠ zero) (y : V) : bal B (visit add B all z) y < 0 ↔ y = z := by
  classical
  obtain ⟨a, b, c⟩ := one_visit W z hz y; have p := (start_zero W).2
  by_cases k : y = z
  · have := b k; exact ⟨fun _ => k, fun _ => by omega⟩
  · refine ⟨fun h => ?_, fun h => absurd h k⟩
    by_cases e : y = zero
    · have := a e; omega
    · have := c e k; omega
/-- **two visitors**: the two are marked, and their sum exactly when they are other to each other -/
theorem two_visitors (W : World add B all zero) (z v : V) (hz : z ≠ zero) (hv : v ≠ zero) (hn : z ≠ v) (y : V) :
    bal B (visit add B (visit add B all z) v) y < 0 ↔ y = z ∨ y = v ∨ (B z v = true ∧ y = add z v) := by
  classical
  have a := visit_law W (visit add B all z) v y
  obtain ⟨b1, b2, b3⟩ := one_visit W z hz y
  obtain ⟨c1, c2, c3⟩ := one_visit W z hz (add y v)
  have p := (start_zero W).2
  have sgn : (if B v y then (-1 : Int) else 1) = -1 ∧ B v y = true ∨ (if B v y then (-1 : Int) else 1) = 1 ∧ B v y = false := by cases B v y <;> simp
  by_cases k : y = v
  · refine ⟨fun _ => Or.inr (Or.inl k), fun _ => ?_⟩
    have g : B v y = false := by rw [k]; exact W.silent v
    have t : add y v = zero := by rw [k]; exact self_zero W v
    have := b3 (k ▸ hv) (fun q => hn (q.symm.trans k)); have := c1 t; rw [g] at a; simp at a; omega
  · have n0 : add y v ≠ zero := fun q => k ((add_zero_iff W y v).mp q)
    by_cases m : y = z
    · refine ⟨fun _ => Or.inl m, fun _ => ?_⟩
      have n1 : add y v ≠ z := by
        intro q; apply hv; apply ext W; intro u; have h := congrArg (B u) q; rw [W.addR, m] at h; rw [h0_free W]; revert h; cases B u z <;> cases B u v <;> simp
      have := b2 m; have := c3 n0 n1
      rcases sgn with ⟨s, _⟩ | ⟨s, _⟩ <;> rw [s] at a <;> omega
    · by_cases w : y = add z v
      · have t : add y v = z := by rw [w]; exact W.back z v
        have g : B v y = B z v := by rw [w, W.addR, W.silent, W.sym v z]; simp
        have e : y ≠ zero := by rw [w]; exact fun q => hn ((add_zero_iff W z v).mp q)
        have := b3 e m; have := c2 t; rw [g] at a
        cases h : B z v
        · rw [h] at a; simp at a
          refine ⟨fun q => by omega, ?_⟩
          rintro (q | q | ⟨q, _⟩)
          · exact absurd q m
          · exact absurd q k
          · cases q
        · rw [h] at a; simp at a; exact ⟨fun _ => Or.inr (Or.inr ⟨rfl, w⟩), fun _ => by omega⟩
      · have t : add y v ≠ z := by intro q; apply w; rw [← q]; exact (W.back y v).symm
        have := c3 n0 t
        constructor
        · intro q; exfalso
          by_cases e : y = zero
          · have g : B v y = false := by rw [e]; exact h0_free W v
            have := b1 e; rw [g] at a; simp at a; omega
          · have := b3 e m; rcases sgn with ⟨s, _⟩ | ⟨s, _⟩ <;> rw [s] at a <;> omega
        · rintro (q | q | ⟨_, q⟩)
          · exact absurd q m
          · exact absurd q k
          · exact absurd q w
end
/-! ## 6. N4 fails for traces in general: one pair, two acts -/
theorem traces_do_not_add_up :
    Q a1 B1 every1 [(1,2)] 2 = true ∧ Q a1 B1 every1 [(1,3)] 3 = true ∧
    Q a1 B1 every1 ([(1,2)] ++ [(1,3)]) 2 = false ∧ Q a1 B1 every1 ([(1,2)] ++ [(1,3)]) 3 = false := by decide
#print axioms no_h0
#print axioms nothing_in_batch
#print axioms reading_in_one_act
#print axioms and_in_two_acts
#print axioms visit_law
#print axioms one_visitor
#print axioms two_visitors
#print axioms traces_do_not_add_up
end Enacted
