/-
AuditReach.lean -- audit 4. R1 proved again, from weaker premises, on concrete signed words, with the true link distance.
Lean 4.15.0 core only. No `sorry`, no `native_decide`, no axioms of its own.
Not used: the product rule for commutators, associativity of the product, any rule for squares, "the target keeps the trace", "every pair".
Used: both orders are treated alike and have opposite signs; a thing silent to both makers is silent to their trace; the law and the keeper read only the two meanings.
-/
namespace AuditReach
/-- signed words with a comparison -/
class Words (W : Type) where
  neg : W → W
  other : W → W → Bool
  prod : W → W → W
  symm : ∀ p q, other p q = other q p
  negL : ∀ p q, other (neg p) q = other p q
  prodNeg : ∀ p q, prod (neg p) q = neg (prod p q)
  flip : ∀ p q, other p q = true → prod q p = neg (prod p q)
  inherit : ∀ s p q, other s p = false → other s q = false → other s (prod p q) = false
open Words
variable {N W : Type} [Words W]
theorem negR (p q : W) : other p (neg q) = other p q := by rw [symm, negL, symm]

/-- a law (perform this ordered pair?) and a keeper (does the target keep the trace?), both reading only meanings, the law blind to the order -/
structure Law (W : Type) [Words W] where
  go : W → W → Bool
  tgt : W → W → Bool
  goSym : ∀ p q, go p q = go q p
  goNeg : ∀ p q, go (neg p) q = go p q
  tgtNegL : ∀ p q, tgt (neg p) q = tgt p q
  tgtNegR : ∀ p q, tgt p (neg q) = tgt p q
variable (L : Law W)
def row (i : N × W) : List (N × W) → List (N × W)
  | [] => []
  | j :: js => if other i.2 j.2 && L.go i.2 j.2 then ((if L.tgt i.2 j.2 then j.1 else i.1), prod i.2 j.2) :: row i js else row i js
def traces : List (N × W) → List (N × W) → List (N × W)
  | [], _ => []
  | i :: is, K => row L i K ++ traces is K
def run (st : List (N × W)) : Nat → List (N × W)
  | 0 => st
  | n + 1 => st ++ traces L (run st n) (run st n)
/-- sums over a list -/
def sum {A : Type} (h : A → Int) : List A → Int | [] => 0 | a :: l => h a + sum h l
theorem sum_app {A : Type} (h : A → Int) : ∀ l m, sum h (l ++ m) = sum h l + sum h m
  | [], _ => by simp [sum]
  | a :: l, m => by show h a + sum h (l ++ m) = h a + sum h l + sum h m; rw [sum_app h l m]; omega
theorem sum_add {A : Type} (g h : A → Int) : ∀ l, sum (fun a => g a + h a) l = sum g l + sum h l
  | [] => rfl
  | a :: l => by simp only [sum, sum_add g h l]; omega
theorem sum_neg {A : Type} (g : A → Int) : ∀ l, sum (fun a => - g a) l = - sum g l
  | [] => rfl
  | a :: l => by simp only [sum, sum_neg g l]; omega
theorem sum_zero {A : Type} : ∀ l : List A, sum (fun _ => 0) l = 0
  | [] => rfl
  | a :: l => by simp only [sum, sum_zero l]; omega
theorem sum_congr {A : Type} {g h : A → Int} : ∀ l, (∀ a, a ∈ l → g a = h a) → sum g l = sum h l
  | [], _ => rfl
  | a :: l, e => by simp only [sum]; rw [e a (List.mem_cons_self _ _), sum_congr l (fun x hx => e x (List.mem_cons_of_mem _ hx))]
theorem swap {A B : Type} (F : A → B → Int) (m : List B) : ∀ l, sum (fun a => sum (F a) m) l = sum (fun b => sum (fun a => F a b) l) m
  | [] => (sum_zero m).symm
  | a :: l => by simp only [sum, swap F m l]; rw [← sum_add]
def Odd (h : W → Int) : Prop := ∀ w, h (neg w) = - h w
/-- what one trace adds for a part f and a test h -/
def news (f : N → Bool) (h : W → Int) (i j : N × W) : Int :=
  if other i.2 j.2 && L.go i.2 j.2 then (if f (if L.tgt i.2 j.2 then j.1 else i.1) then h (prod i.2 j.2) else 0) else 0
def tot (f : N → Bool) (h : W → Int) (l : List (N × W)) : Int := sum (fun j => if f j.1 then h j.2 else 0) l
theorem row_tot (f : N → Bool) (h : W → Int) (i : N × W) : ∀ l, tot f h (row L i l) = sum (news L f h i) l
  | [] => rfl
  | j :: js => by
      have ih := row_tot f h i js
      unfold tot at ih ⊢
      cases c : (other i.2 j.2 && L.go i.2 j.2)
      · simp only [row, c, sum, news, ih, Bool.false_eq_true, if_false]; omega
      · simp only [row, c, sum, news, ih, if_true]
theorem traces_tot (f : N → Bool) (h : W → Int) (l : List (N × W)) : ∀ k, tot f h (traces L k l) = sum (fun i => sum (news L f h i) l) k
  | [] => rfl
  | i :: is => by
      have := traces_tot f h l is
      have r := row_tot L f h i l
      unfold tot at this r ⊢
      simp only [traces, sum_app, sum, this, r]
/-- the net effect on a part of start item i acting on an item with word q: +1 or -1 or 0 times the test of the trace -/
def eff (h : W → Int) (i q : W) : Int :=
  if other i q && L.go i q then ((if L.tgt i q then 1 else 0) - (if L.tgt q i then 0 else 1)) * h (prod i q) else 0
theorem eff_oddL {h : W → Int} (o : Odd h) (q : W) : Odd (fun i => eff L h i q) := by
  intro i
  show eff L h (neg i) q = - eff L h i q
  unfold eff
  rw [negL, L.goNeg, L.tgtNegL, L.tgtNegR, prodNeg, o]
  split <;> simp only [Int.mul_neg, Int.neg_zero]
theorem goNegR (L : Law W) (p q : W) : L.go p (neg q) = L.go p q := by rw [L.goSym, L.goNeg, L.goSym]
theorem eff_oddR {h : W → Int} (o : Odd h) (i : W) : Odd (fun q => eff L h i q) := by
  intro q
  show eff L h i (neg q) = - eff L h i q
  unfold eff
  rw [negR, goNegR, L.tgtNegL, L.tgtNegR]
  cases c : (other i q && L.go i q)
  · simp
  · have c' : other i q = true := by revert c; cases other i q <;> simp
    have e1 : prod q i = neg (prod i q) := flip i q c'
    have e2 : prod i (neg q) = neg (prod (neg q) i) := flip (neg q) i (by rw [negL, symm]; exact c')
    have e3 : h (prod i (neg q)) = - h (prod i q) := by
      rw [e2, o, prodNeg, o, e1, o]; omega
    simp only [if_true, e3, Int.mul_neg]
/-- split one ordered pair's news into the effect on the target's part and on the actor's part -/
theorem pair_news (f : N → Bool) {h : W → Int} (o : Odd h) (l : List (N × W)) :
    sum (fun i => sum (news L f h i) l) l = sum (fun j => if f j.1 then sum (fun i => eff L h i.2 j.2) l else 0) l := by
  have a : ∀ i j : N × W, news L f h i j =
      (if f j.1 then (if other i.2 j.2 && L.go i.2 j.2 then (if L.tgt i.2 j.2 then h (prod i.2 j.2) else 0) else 0) else 0) +
      (if f i.1 then (if other i.2 j.2 && L.go i.2 j.2 then (if L.tgt i.2 j.2 then 0 else h (prod i.2 j.2)) else 0) else 0) := by
    intro i j; unfold news
    cases (other i.2 j.2 && L.go i.2 j.2) <;> cases L.tgt i.2 j.2 <;> simp only [if_true, if_false, Bool.false_eq_true] <;>
      cases f i.1 <;> cases f j.1 <;> simp
  have e : ∀ i j : N × W, (if f j.1 then eff L h i.2 j.2 else 0) =
      (if f j.1 then (if other i.2 j.2 && L.go i.2 j.2 then (if L.tgt i.2 j.2 then h (prod i.2 j.2) else 0) else 0) else 0) +
      (if f j.1 then (if other j.2 i.2 && L.go j.2 i.2 then (if L.tgt j.2 i.2 then 0 else h (prod j.2 i.2)) else 0) else 0) := by
    intro i j
    cases f j.1
    · rfl
    · simp only [if_true]; unfold eff
      rw [symm j.2 i.2, L.goSym j.2 i.2]
      cases c : (other i.2 j.2 && L.go i.2 j.2)
      · rfl
      · have c' : other i.2 j.2 = true := by revert c; cases other i.2 j.2 <;> simp
        rw [flip i.2 j.2 c', o]
        cases L.tgt i.2 j.2 <;> cases L.tgt j.2 i.2 <;> simp only [if_true, if_false, Bool.false_eq_true] <;> omega
  have s1 : sum (fun i => sum (news L f h i) l) l = _ := sum_congr l (fun i _ => (sum_congr l (fun j _ => a i j)).trans (sum_add _ _ l))
  rw [s1, sum_add]
  have s2 : sum (fun j : N × W => if f j.1 then sum (fun i => eff L h i.2 j.2) l else 0) l
      = sum (fun j => sum (fun i : N × W => if f j.1 then eff L h i.2 j.2 else 0) l) l :=
    sum_congr l (fun j _ => by cases f j.1; · simp only [Bool.false_eq_true, if_false, sum_zero]
                               · simp only [if_true])
  rw [s2]
  have s3 := sum_congr (g := fun j : N × W => sum (fun i : N × W => if f j.1 then eff L h i.2 j.2 else 0) l) l
    (fun j _ => (sum_congr l (fun i _ => e i j)).trans (sum_add _ _ l))
  rw [s3, sum_add, swap (fun i j : N × W => if f j.1 then (if other i.2 j.2 && L.go i.2 j.2 then (if L.tgt i.2 j.2 then h (prod i.2 j.2) else 0) else 0) else 0) l l]
/-- the signed total of the whole is kept, for every law and keeper of this kind -/
theorem kept {h : W → Int} (o : Odd h) (st : List (N × W)) : ∀ n, sum (fun j => h j.2) (run L st n) = sum (fun j => h j.2) st
  | 0 => rfl
  | n + 1 => by
      have t := traces_tot L (fun _ : N => true) h (run L st n) (run L st n)
      unfold tot at t
      simp only [if_true] at t
      rw [run, sum_app, t]
      have a : ∀ i j : N × W, news L (fun _ => true) h j i = - news L (fun _ => true) h i j := by
        intro i j; unfold news
        rw [symm j.2 i.2, L.goSym j.2 i.2]
        cases c : (other i.2 j.2 && L.go i.2 j.2)
        · simp
        · have c' : other i.2 j.2 = true := by revert c; cases other i.2 j.2 <;> simp
          simp only [if_true, flip i.2 j.2 c', o _]
      have s := swap (fun i j : N × W => news L (fun _ => true) h i j) (run L st n) (run L st n)
      have u : sum (fun b => sum (fun a => news L (fun _ => true) h a b) (run L st n)) (run L st n)
          = - sum (fun b => sum (news L (fun _ => true) h b) (run L st n)) (run L st n) := by
        rw [← sum_neg]
        exact sum_congr _ (fun b _ => by rw [← sum_neg]; exact sum_congr _ (fun x _ => a b x))
      rw [u] at s
      have : sum (fun i => sum (news L (fun _ => true) h i) (run L st n)) (run L st n) = 0 := by
        have s' : sum (fun i => sum (news L (fun _ => true) h i) (run L st n)) (run L st n)
          = - sum (fun i => sum (news L (fun _ => true) h i) (run L st n)) (run L st n) := s
        omega
      rw [this]; omega
/-- the motion: only the START acts, and it acts linearly on the part -/
theorem motion {h : W → Int} (o : Odd h) (st : List (N × W)) (f : N → Bool) (n : Nat) :
    tot f h (run L st (n + 1)) = tot f h st + tot f (fun q => sum (fun i => eff L h i.2 q) st) (run L st n) := by
  have t := traces_tot L f h (run L st n) (run L st n)
  rw [pair_news L f o] at t
  unfold tot at t ⊢
  rw [run, sum_app, t]
  congr 1
  apply sum_congr
  intro j _
  have k := kept L (eff_oddL L o j.2) st n
  cases f j.1
  · rfl
  · simp only [if_true]; exact k
/-! ## Distance -/
variable (N) in
/-- words built from start items at most k links away -/
inductive Built (st : List (N × W)) (d : N → Nat) (k : Nat) : W → Prop
  | item (i : N × W) : i ∈ st → d i.1 ≤ k → Built st d k i.2
  | trace (p q : W) : Built st d k p → Built st d k q → Built st d k (prod p q)
theorem Built.mono {st : List (N × W)} {d : N → Nat} {k m : Nat} (h : k ≤ m) {w : W} (b : Built N st d k w) : Built N st d m w := by
  induction b with
  | item i a l => exact .item i a (Nat.le_trans l h)
  | trace p q _ _ x y => exact .trace p q x y
def Links (st : List (N × W)) (d : N → Nat) : Prop := ∀ i, i ∈ st → ∀ j, j ∈ st → other i.2 j.2 = true → d i.1 ≤ d j.1 + 1
theorem touch {st : List (N × W)} {d : N → Nat} (k : Links st d) {n : Nat} {i : N × W} (hi : i ∈ st) {w : W} (b : Built N st d n w) :
    other i.2 w = true → d i.1 ≤ n + 1 := by
  induction b with
  | item j hj l => intro o; have := k i hi j hj o; omega
  | trace p q _ _ x y =>
      intro o
      cases a : other i.2 p
      · cases c : other i.2 q
        · rw [inherit _ _ _ a c] at o; cases o
        · exact y c
      · exact x a
theorem oddSum {F : W → W → Int} (o : ∀ i, Odd (F i)) (st : List (N × W)) : Odd (fun q => sum (fun i => F i.2 q) st) := by
  intro w; show sum _ st = - sum _ st
  rw [← sum_neg]; exact sum_congr _ (fun i _ => o i.2 w)
/-- a test that is blind to everything within n links sees nothing in the part at round n -/
theorem blind (st : List (N × W)) (d : N → Nat) (k : Links st d) (f : N → Bool) (z : ∀ x, f x = true → d x = 0) :
    ∀ n (h : W → Int), Odd h → (∀ w, Built N st d n w → h w = 0) → tot f h (run L st n) = 0
  | 0, h, _, v => by
      show tot f h st = 0
      unfold tot
      rw [sum_congr (h := fun _ => 0) st, sum_zero]
      intro j hj
      cases c : f j.1
      · rfl
      · simp only [if_true]; exact v _ (.item j hj (by rw [z _ c]; exact Nat.le_refl 0))
  | n + 1, h, o, v => by
      rw [motion L o]
      have a : tot f h st = 0 := by
        unfold tot
        rw [sum_congr (h := fun _ => 0) st, sum_zero]
        intro j hj
        cases c : f j.1
        · rfl
        · simp only [if_true]; exact v _ (.item j hj (by rw [z _ c]; exact Nat.zero_le _))
      rw [a, blind st d k f z n _ (oddSum (fun i => eff_oddR L o i) st) ?_]; rfl
      intro w b
      show sum (fun i : N × W => eff L h i.2 w) st = 0
      rw [sum_congr (h := fun _ => 0) st, sum_zero]
      intro i hi
      unfold eff
      cases c : other i.2 w
      · simp
      · have t := v _ (.trace i.2 w (.item i hi (touch k hi b c)) (b.mono (Nat.le_succ n)))
        rw [t, Int.mul_zero]; split <;> rfl
def near (d : N → Nat) (m : Nat) (st : List (N × W)) : List (N × W) := st.filter (fun j => decide (d j.1 ≤ m))
omit [Words W] in
theorem sum_filter (g : N × W → Int) (c : N × W → Bool) : ∀ l, sum g (l.filter c) = sum (fun j => if c j then g j else 0) l
  | [] => rfl
  | j :: js => by
      cases e : c j
      · rw [List.filter_cons_of_neg (by simp [e])]; simp only [sum, e, sum_filter g c js, Bool.false_eq_true, if_false]; omega
      · rw [List.filter_cons_of_pos (by simp [e])]; simp only [sum, e, sum_filter g c js, if_true]
/-- **One link per round, from the weaker premises.** -/
theorem one_link_per_round (st : List (N × W)) (d : N → Nat) (k : Links st d) (f : N → Bool) (z : ∀ x, f x = true → d x = 0) (m : Nat) :
    ∀ n, n ≤ m → ∀ h : W → Int, Odd h → tot f h (run L (near d m st) n) = tot f h (run L st n)
  | 0, _, h, _ => by
      show tot f h (near d m st) = tot f h st
      unfold tot near
      rw [sum_filter]
      apply sum_congr
      intro j _
      cases c : f j.1
      · simp
      · simp [z _ c]
  | n + 1, le, h, o => by
      have base := one_link_per_round st d k f z m 0 (Nat.zero_le _) h o
      change tot f h (near d m st) = tot f h st at base
      rw [motion L o, motion L o, base]
      rw [one_link_per_round st d k f z m n (by omega) _ (oddSum (fun i => eff_oddR L o i) (near d m st))]
      -- the far start items act on nothing
      have far := blind L st d k f z n (fun q => sum (fun i : N × W => if decide (d i.1 ≤ m) then 0 else eff L h i.2 q) st)
        (by intro w; show sum _ st = - sum _ st; rw [← sum_neg]
            exact sum_congr _ (fun i _ => by split; · rfl
                                             · exact eff_oddR L o i.2 w))
        (by intro w b
            show sum _ st = 0
            rw [sum_congr (h := fun _ => 0) st, sum_zero]
            intro i hi
            split
            · rfl
            · rename_i nl
              unfold eff
              cases c : other i.2 w
              · simp
              · have := touch k hi b c; simp at nl; omega)
      have cut : tot f (fun q => sum (fun i : N × W => eff L h i.2 q) st) (run L st n)
          = tot f (fun q => sum (fun i : N × W => eff L h i.2 q) (near d m st)) (run L st n)
          + tot f (fun q => sum (fun i : N × W => if decide (d i.1 ≤ m) then 0 else eff L h i.2 q) st) (run L st n) := by
        unfold tot
        rw [← sum_add]
        apply sum_congr
        intro j _
        cases f j.1
        · rfl
        · simp only [if_true]
          unfold near
          rw [sum_filter, ← sum_add]
          apply sum_congr
          intro i _
          split <;> omega
      rw [cut, far]; omega

/-! ## Every distance in one: the true least number of links, cut off at m + 1 -/
def ball [DecidableEq N] (st : List (N × W)) (f : N → Bool) : Nat → N → Bool
  | 0, x => f x
  | n + 1, x => ball st f n x || st.any (fun i => decide (i.1 = x) && st.any (fun j => ball st f n j.1 && other i.2 j.2))
def dist [DecidableEq N] (st : List (N × W)) (f : N → Bool) : Nat → N → Nat
  | 0, x => if f x then 0 else 1
  | m + 1, x => if ball st f m x then dist st f m x else if ball st f (m + 1) x then m + 1 else m + 2
theorem ball_up [DecidableEq N] (st : List (N × W)) (f : N → Bool) (x : N) : ∀ {n m : Nat}, n ≤ m → ball st f n x = true → ball st f m x = true := by
  intro n m h; induction h with
  | refl => exact id
  | step _ ih => intro b; show (_ || _) = true; rw [ih b]; rfl
theorem dist_spec [DecidableEq N] (st : List (N × W)) (f : N → Bool) (x : N) : ∀ m n, n ≤ m → (dist st f m x ≤ n ↔ ball st f n x = true)
  | 0, n, h => by
      have : n = 0 := by omega
      subst this
      show (if f x then 0 else 1) ≤ 0 ↔ f x = true
      cases f x <;> simp
  | m + 1, n, h => by
      simp only [dist]
      cases b : ball st f m x
      · simp only [Bool.false_eq_true, if_false]
        have no : ∀ k, k ≤ m → ball st f k x ≠ true := fun k hk e => by rw [ball_up st f x hk e] at b; cases b
        cases c : ball st f (m + 1) x
        · simp only [Bool.false_eq_true, if_false]
          constructor
          · intro h'; omega
          · intro e; rw [ball_up st f x h e] at c; cases c
        · simp only [if_true]
          constructor
          · intro h'; have : n = m + 1 := by omega
            rw [this]; exact c
          · intro e; rcases Nat.lt_or_ge n (m + 1) with l | g
            · exact absurd e (no n (by omega))
            · exact g
      · simp only [if_true]
        rcases Nat.lt_or_ge n (m + 1) with l | g
        · exact dist_spec st f x m n (by omega)
        · have a := (dist_spec st f x m m (Nat.le_refl m)).2 b
          exact ⟨fun _ => ball_up st f x (by omega) b, fun _ => by omega⟩
theorem dist_top [DecidableEq N] (st : List (N × W)) (f : N → Bool) (x : N) : ∀ m, dist st f m x ≤ m + 1
  | 0 => by simp only [dist]; split <;> omega
  | m + 1 => by
      have := dist_top st f x m
      simp only [dist]
      split
      · omega
      · split <;> omega
theorem dist_links [DecidableEq N] (st : List (N × W)) (f : N → Bool) (m : Nat) : Links st (dist st f m) := by
  intro i hi j hj o
  rcases Nat.lt_or_ge (dist st f m j.1) m with l | g
  · have b := (dist_spec st f j.1 m (dist st f m j.1) (by omega)).1 (Nat.le_refl _)
    refine (dist_spec st f i.1 m (dist st f m j.1 + 1) (by omega)).2 ?_
    show (_ || _) = true
    rw [Bool.or_eq_true]; right
    refine List.any_eq_true.2 ⟨i, hi, ?_⟩
    simp only [decide_true, Bool.true_and]
    exact List.any_eq_true.2 ⟨j, hj, by rw [b, o]; rfl⟩
  · have := dist_top st f i.1 m; omega
/-- **R1 in words:** cut the start down to what can be reached from the part in at most m links. Up to round m, no signed count in the part changes.
No distance function is assumed: `ball` is computed from the start. Unreachable items are cut too. -/
theorem R1 [DecidableEq N] (st : List (N × W)) (f : N → Bool) (m n : Nat) (h : n ≤ m) (g : W → Int) (o : Odd g) :
    tot f g (run L (st.filter (fun j => ball st f m j.1)) n) = tot f g (run L st n) := by
  have e : st.filter (fun j => ball st f m j.1) = near (dist st f m) m st := by
    unfold near; congr 1; funext j
    have := dist_spec st f j.1 m m (Nat.le_refl m)
    cases b : ball st f m j.1
    · symm; rw [decide_eq_false_iff_not]; intro c; rw [this.1 c] at b; cases b
    · symm; rw [decide_eq_true_iff]; exact this.2 b
  rw [e]
  refine one_link_per_round L st _ (dist_links st f m) f ?_ m n h g o
  intro x hx
  have := (dist_spec st f x m 0 (Nat.zero_le m)).2 hx
  omega

/-! ## The premises are met: signed words on any number r of pairs, with ANY sign table that gives the two orders opposite signs -/
structure Word where
  s : Bool
  x : Nat → Bool
  z : Nat → Bool
def dot : Nat → (Nat → Bool) → (Nat → Bool) → Bool
  | 0, _, _ => false
  | r + 1, a, b => xor (a r && b r) (dot r a b)
theorem dot_symm (a b : Nat → Bool) : ∀ r, dot r a b = dot r b a
  | 0 => rfl
  | r + 1 => by simp only [dot, dot_symm a b r, Bool.and_comm]
theorem dot_add (a b c : Nat → Bool) : ∀ r, dot r a (fun k => xor (b k) (c k)) = xor (dot r a b) (dot r a c)
  | 0 => rfl
  | r + 1 => by simp only [dot, dot_add a b c r]; cases a r <;> cases b r <;> cases c r <;> cases dot r a b <;> cases dot r a c <;> rfl
def B (r : Nat) (p q : Word) : Bool := xor (dot r p.x q.z) (dot r p.z q.x)
/-- the usual words X^x Z^z: moving Z^z past X^x' costs the sign (-1)^(z.x') -/
instance signed (r : Nat) : Words Word where
  neg p := ⟨!p.s, p.x, p.z⟩
  other := B r
  prod p q := ⟨xor (xor p.s q.s) (dot r p.z q.x), fun k => xor (p.x k) (q.x k), fun k => xor (p.z k) (q.z k)⟩
  symm p q := by simp only [B, dot_symm p.x q.z, dot_symm p.z q.x, Bool.xor_comm]
  negL _ _ := rfl
  prodNeg p q := by simp only [Word.mk.injEq, and_true]; cases p.s <;> cases q.s <;> cases dot r p.z q.x <;> rfl
  flip p q o := by
    simp only [Word.mk.injEq]
    refine ⟨?_, funext fun k => Bool.xor_comm _ _, funext fun k => Bool.xor_comm _ _⟩
    have : xor (dot r p.x q.z) (dot r p.z q.x) = true := o
    rw [dot_symm p.x q.z] at this
    revert this; cases p.s <;> cases q.s <;> cases dot r q.z p.x <;> cases dot r p.z q.x <;> decide
  inherit s p q a b := by
    show xor (dot r s.x _) (dot r s.z _) = false
    rw [dot_add, dot_add]
    have a' : xor (dot r s.x p.z) (dot r s.z p.x) = false := a
    have b' : xor (dot r s.x q.z) (dot r s.z q.x) = false := b
    revert a' b'; cases dot r s.x p.z <;> cases dot r s.z p.x <;> cases dot r s.x q.z <;> cases dot r s.z q.x <;> decide
/-- the plain law: every positive pair, the target keeps -/
def plain (r : Nat) : @Law Word (signed r) := @Law.mk Word (signed r) (fun _ _ => true) (fun _ _ => true) (fun _ _ => rfl) (fun _ _ => rfl) (fun _ _ => rfl) (fun _ _ => rfl)
/-- a test that counts one meaning with its sign, on the first r pairs -/
def same (r : Nat) (a b : Nat → Bool) : Bool := (List.range r).all (fun k => a k == b k)
def count (r : Nat) (c : Word) (w : Word) : Int := if same r w.x c.x && same r w.z c.z then (if w.s then -1 else 1) else 0
theorem count_odd (r : Nat) (c : Word) : @Odd Word (signed r) (count r c) := by
  intro w; show (if same r w.x c.x && same r w.z c.z then (if !w.s then (-1 : Int) else 1) else 0) = - _
  unfold count; cases (same r w.x c.x && same r w.z c.z) <;> cases w.s <;> rfl
/-- **R1 for signed words on r pairs, for every r**: the signed count of every meaning c in every part f. -/
theorem R1_words (r : Nat) (st : List (Nat × Word)) (f : Nat → Bool) (m n : Nat) (h : n ≤ m) (c : Word) :
    tot f (count r c) (@run Nat Word (signed r) (plain r) (st.filter (fun j => @ball Nat Word (signed r) _ st f m j.1)) n)
      = tot f (count r c) (@run Nat Word (signed r) (plain r) st n) :=
  @R1 Nat Word (signed r) (plain r) _ st f m n h (count r c) (count_odd r c)
#print axioms one_link_per_round
#print axioms R1
#print axioms R1_words
end AuditReach
