import One
namespace One
open Finite (Item Allowed)
open Past (mean2 B2 add2 XY)
/-! ## 5. One pass over the list -/
def Rch (st : St) (h : Item) (S : List Sym) : Prop := Ok st h ∧ ∃ m U, At m (.rd st) h U ∧ Spells S U
theorem rch_step {st : St} {h : Item} {s : Sym} {S : List Sym} (r : Rch st h (s :: S)) : Rch (stepS st h s).1 (stepS st h s).2.1 (S ++ (stepS st h s).2.2) := by
  obtain ⟨ok, m, U, a, sp⟩ := r; obtain ⟨m', U', a', sp'⟩ := sym_step a sp ok; exact ⟨ok_step st h s ok, m', U', a', sp'⟩
def pass (st : St) (h : Item) : List Sym → St × Item × List Sym
  | [] => (st, h, [])
  | s :: l => ((pass (stepS st h s).1 (stepS st h s).2.1 l).1, (pass (stepS st h s).1 (stepS st h s).2.1 l).2.1, (stepS st h s).2.2 ++ (pass (stepS st h s).1 (stepS st h s).2.1 l).2.2)
theorem rch_pass : ∀ l st h S, Rch st h (l ++ S) → Rch (pass st h l).1 (pass st h l).2.1 (S ++ (pass st h l).2.2)
  | [], _, _, _, r => by simpa [pass] using r
  | s :: l, st, h, S, r => by
      have := rch_pass l _ _ (S ++ (stepS st h s).2.2) (by rw [← List.append_assoc]; exact rch_step r)
      simpa [pass, List.append_assoc] using this
theorem pass_append : ∀ l1 l2 st h, pass st h (l1 ++ l2) = ((pass (pass st h l1).1 (pass st h l1).2.1 l2).1, (pass (pass st h l1).1 (pass st h l1).2.1 l2).2.1, (pass st h l1).2.2 ++ (pass (pass st h l1).1 (pass st h l1).2.1 l2).2.2)
  | [], _, _, _ => by simp [pass]
  | s :: l1, l2, st, h => by
      show ((pass _ _ (l1 ++ l2)).1, (pass _ _ (l1 ++ l2)).2.1, _ ++ (pass _ _ (l1 ++ l2)).2.2) = _; rw [pass_append l1 l2]; simp [pass, List.append_assoc]
theorem spells_mem {S : List Sym} {U : List Item} {x : Item} (sp : Spells S U) (h : .p x ∈ S) : x ∈ U := by
  induction sp with
  | nil => cases h
  | cons s a b z _ _ _ _ ih =>
    rcases List.mem_cons.mp h with e | h
    · subst e; simp [tail]
    · simp [ih h]
theorem made_of {st : St} {h : Item} {S : List Sym} {x : Item} (r : Rch st h S) (hx : .p x ∈ S) : ∃ n, x ∈ (run machine n).list := by
  obtain ⟨_, m, U, ⟨D, e⟩, sp⟩ := r; exact ⟨m, by rw [e]; exact List.mem_append.mpr (.inr (spells_mem sp hx))⟩
/-- the counter's digits in a list, and the work in it -/
def cs : List Sym → List Bool | [] => [] | .c d :: l => d :: cs l | .w _ :: l => cs l | .p _ :: l => cs l | .e :: l => cs l
def ws : List Sym → List Sym | [] => [] | .c _ :: l => ws l | .w d :: l => .w d :: ws l | .p x :: l => .p x :: ws l | .e :: l => ws l
theorem cs_append : ∀ a b, cs (a ++ b) = cs a ++ cs b | [], _ => rfl | s :: a, b => by cases s <;> simp [cs, cs_append a b]
theorem ws_append : ∀ a b, ws (a ++ b) = ws a ++ ws b | [], _ => rfl | s :: a, b => by cases s <;> simp [ws, ws_append a b]
def noe (l : List Sym) : Prop := ∀ s, s ∈ l → s ≠ .e
theorem noe_append {a b : List Sym} (h : noe a) (k : noe b) : noe (a ++ b) := fun s hs => (List.mem_append.mp hs).elim (h s) (k s)
def ups : N → Nat → N | n, 0 => n | n, k+1 => ups n.up k
theorem ups_add : ∀ a b n, ups n (a + b) = ups (ups n a) b | 0, _, _ => by simp [ups] | a+1, b, n => by rw [Nat.add_right_comm]; exact ups_add a b n.up
theorem nx_ups (k : Nat) : nx (ups .z k) = if 2 ≤ k then .red .p0 else .inc true := by
  have m : ∀ k, ups .m k = .m := by intro k; induction k with | zero => rfl | succ k ih => exact ih
  match k with
  | 0 => rfl
  | 1 => rfl
  | k+2 => rw [if_pos (by omega)]; show nx (ups .m k) = _; rw [m]; rfl
def pot : Ph → Nat | .p0 => 0 | .p1 _ => 1 | .p2 _ _ => 2 | .p3 => 1
theorem red_step (f : Ph) (n : N) (h : Item) (s : Sym) (hs : s ≠ .e) : ∃ f', (stepS ⟨.red f, n⟩ h s).1 = ⟨.red f', ups n (ws (stepS ⟨.red f, n⟩ h s).2.2).length⟩ ∧
    cs (stepS ⟨.red f, n⟩ h s).2.2 = cs [s] ∧ noe (stepS ⟨.red f, n⟩ h s).2.2 ∧ 2 * (ws (stepS ⟨.red f, n⟩ h s).2.2).length + pot f' = (ws [s]).length + pot f := by
  have jn : ∀ (a : V) (o : Bool) (b : V) (i : Option (V × V) → Item), ∃ f', (join n a o b).1 = ⟨.red f', ups n (ws ((join n a o b).2.1.map (inst (i (join n a o b).2.2.1)))).length⟩ ∧ cs ((join n a o b).2.1.map (inst (i (join n a o b).2.2.1))) = [] ∧
      noe ((join n a o b).2.1.map (inst (i (join n a o b).2.2.1))) ∧ 2 * (ws ((join n a o b).2.1.map (inst (i (join n a o b).2.2.1)))).length + pot f' = 3 := by
    intro a o b i; unfold join; split
    · exact ⟨.p3, rfl, rfl, by simp [noe, inst], rfl⟩
    · exact ⟨.p3, rfl, rfl, by simp [noe, inst], rfl⟩
  cases s with
  | e => exact absurd rfl hs
  | c d => cases f <;> exact ⟨_, rfl, rfl, by simp [noe, stepS, stepK, kind, inst], by simp [stepS, stepK, kind, inst, ws]⟩
  | w d =>
    cases f with
    | p0 => exact ⟨_, rfl, rfl, by simp [noe, stepS, stepK, kind], rfl⟩
    | p1 a => exact ⟨_, rfl, rfl, by simp [noe, stepS, stepK, kind], rfl⟩
    | p2 a o => exact jn a o (.d d) (mkI h (item (.w d)))
    | p3 => exact ⟨_, rfl, rfl, by simp [noe, stepS, stepK, kind, inst], rfl⟩
  | p x =>
    cases f with
    | p0 => exact ⟨_, rfl, rfl, by simp [noe, stepS, stepK, kind], rfl⟩
    | p1 a => exact ⟨_, rfl, rfl, by simp [noe, stepS, stepK, kind], rfl⟩
    | p2 a o => exact jn a o (.p (mean2 x)) (mkI h (item (.p x)))
    | p3 => exact ⟨_, rfl, rfl, by simp [noe, stepS, stepK, kind, inst], rfl⟩
/-- a working pass copies the counter and halves the work -/
theorem red_pass : ∀ l f n h, noe l → ∃ f', (pass ⟨.red f, n⟩ h l).1 = ⟨.red f', ups n (ws (pass ⟨.red f, n⟩ h l).2.2).length⟩ ∧
    cs (pass ⟨.red f, n⟩ h l).2.2 = cs l ∧ noe (pass ⟨.red f, n⟩ h l).2.2 ∧ 2 * (ws (pass ⟨.red f, n⟩ h l).2.2).length + pot f' = (ws l).length + pot f
  | [], f, n, h, _ => ⟨f, rfl, rfl, (by intro s hs; cases hs), by simp [pass, ws]⟩
  | s :: l, f, n, h, ne => by
      obtain ⟨f1, e1, c1, n1, k1⟩ := red_step f n h s (ne s (List.mem_cons_self _ _))
      obtain ⟨f2, e2, c2, n2, k2⟩ := red_pass l f1 (ups n (ws (stepS ⟨.red f, n⟩ h s).2.2).length) (stepS ⟨.red f, n⟩ h s).2.1 (fun t ht => ne t (List.mem_cons_of_mem _ ht))
      rw [← e1] at e2 c2 n2 k2
      have cw : (s :: l) = [s] ++ l := rfl
      refine ⟨f2, ?_, ?_, noe_append n1 n2, ?_⟩
      · show (pass _ _ l).1 = ⟨_, ups n (ws (_ ++ _)).length⟩; rw [e2, ws_append, List.length_append, ups_add]
      · show cs (_ ++ _) = _; rw [cs_append, c1, c2, cw, cs_append]
      · show 2 * (ws (_ ++ _)).length + _ = _; rw [ws_append, List.length_append, cw, ws_append, List.length_append]; omega
/-! ## 6. The work is a tree, and a pass does its lowest row -/
def Red (f : Ph) (h : Item) (W : List Sym) (f' : Ph) (h' : Item) (W' : List Sym) : Prop :=
  ∀ n l, noe l → ws l = W → (pass ⟨.red f, n⟩ h l).1.mode = .red f' ∧ (pass ⟨.red f, n⟩ h l).2.1 = h' ∧ ws (pass ⟨.red f, n⟩ h l).2.2 = W'
theorem skip (f : Ph) (n : N) (h : Item) (d : Bool) : stepS ⟨.red f, n⟩ h (.c d) = (⟨.red f, n⟩, h, [.c d]) := by cases f <;> rfl
theorem red_nil (f : Ph) (h : Item) : Red f h [] f h [] := by
  intro n l; induction l with
  | nil => exact fun _ _ => ⟨rfl, rfl, rfl⟩
  | cons s l ih =>
    intro ne w
    cases s with
    | c d => have := ih (fun t ht => ne t (List.mem_cons_of_mem _ ht)) w; simp only [pass, skip]; exact this
    | e => exact absurd rfl (ne _ (List.mem_cons_self _ _))
    | w d => cases w
    | p x => cases w
theorem red_one {f f' : Ph} {h h' : Item} {v : Sym} {W' : List Sym} (st : ∀ n, (stepS ⟨.red f, n⟩ h v).1.mode = .red f' ∧ (stepS ⟨.red f, n⟩ h v).2.1 = h' ∧ ws (stepS ⟨.red f, n⟩ h v).2.2 = W') : Red f h [v] f' h' W' := by
  intro n l; induction l with
  | nil => intro _ w; cases w
  | cons s l ih =>
    intro ne w
    have hit : s = v → ws l = [] → _ := fun e w' => by
      subst e; obtain ⟨a, b, c⟩ := st n
      have q : (stepS ⟨.red f, n⟩ h s).1 = ⟨.red f', (stepS ⟨.red f, n⟩ h s).1.n⟩ := by rw [← a]
      have := red_nil f' h' (stepS ⟨.red f, n⟩ h s).1.n l (fun t ht => ne t (List.mem_cons_of_mem _ ht)) w'
      rw [← q, ← b] at this
      exact (show (pass ⟨.red f, n⟩ h (s :: l)).1.mode = .red f' ∧ (pass ⟨.red f, n⟩ h (s :: l)).2.1 = h' ∧ ws (pass ⟨.red f, n⟩ h (s :: l)).2.2 = W' from
        ⟨this.1, this.2.1.trans b, by show ws (_ ++ _) = _; rw [ws_append, this.2.2, c, List.append_nil]⟩)
    cases s with
    | c d => have := ih (fun t ht => ne t (List.mem_cons_of_mem _ ht)) w; simp only [pass, skip]; exact this
    | e => exact absurd rfl (ne _ (List.mem_cons_self _ _))
    | w d => injection w with a b; exact hit a b
    | p x => injection w with a b; exact hit a b
theorem split_ws : ∀ l A B, ws l = A ++ B → ∃ l1 l2, l = l1 ++ l2 ∧ ws l1 = A ∧ ws l2 = B
  | l, [], B, h => ⟨[], l, rfl, rfl, h⟩
  | [], a :: A, B, h => by cases h
  | s :: l, a :: A, B, h => by
      have hit : ∀ t, ws (t :: l) = t :: ws l → s = t → ∃ l1 l2, s :: l = l1 ++ l2 ∧ ws l1 = a :: A ∧ ws l2 = B := by
        intro t e q; subst q; rw [e] at h; injection h with h1 h2
        obtain ⟨l1, l2, e1, e2, e3⟩ := split_ws l A B h2
        refine ⟨s :: l1, l2, by rw [e1]; rfl, ?_, e3⟩
        have : ws (s :: l1) = s :: ws l1 := by cases s <;> first | rfl | (simp [ws] at e; done) | (exfalso; have := congrArg List.length e; simp [ws] at this)
        rw [this, h1, e2]
      cases s with
      | c d => obtain ⟨l1, l2, e1, e2, e3⟩ := split_ws l (a :: A) B h; exact ⟨.c d :: l1, l2, by rw [e1]; rfl, e2, e3⟩
      | e => obtain ⟨l1, l2, e1, e2, e3⟩ := split_ws l (a :: A) B h; exact ⟨.e :: l1, l2, by rw [e1]; rfl, e2, e3⟩
      | w d => exact hit (.w d) rfl rfl
      | p x => exact hit (.p x) rfl rfl
theorem red_app {f f1 f2 : Ph} {h h1 h2 : Item} {W1 W1' W2 W2' : List Sym} (a : Red f h W1 f1 h1 W1') (b : Red f1 h1 W2 f2 h2 W2') : Red f h (W1 ++ W2) f2 h2 (W1' ++ W2') := by
  intro n l ne w
  obtain ⟨l1, l2, e, w1, w2⟩ := split_ws l W1 W2 w; subst e
  obtain ⟨a1, a2, a3⟩ := a n l1 (fun s hs => ne s (List.mem_append.mpr (.inl hs))) w1
  have q : (pass ⟨.red f, n⟩ h l1).1 = ⟨.red f1, (pass ⟨.red f, n⟩ h l1).1.n⟩ := by rw [← a1]
  obtain ⟨b1, b2, b3⟩ := b (pass ⟨.red f, n⟩ h l1).1.n l2 (fun s hs => ne s (List.mem_append.mpr (.inr hs))) w2
  rw [← q, ← a2] at b1 b2 b3
  rw [pass_append]; exact ⟨b1, b2, by show ws (_ ++ _) = _; rw [ws_append, a3, b3]⟩
/-- a value, as a thing -/
def iv : Sym → Item | .p x => x | .w true => Finite.Y | _ => Finite.X
def dg : Sym → Bool | .w d => d | _ => false
def isW : Sym → Bool | .w _ => true | .p _ => true | _ => false
/-- what a branching gives: digit 0 = let the two act if they are other; digit 1 = keep the left one if it is x or y -/
def ev (o : Bool) (a b : Sym) : Sym := if (!o && B2 (mean2 (iv a)) (mean2 (iv b))) = true then .p (.made (iv a) (iv b)) else .w (dg a)
theorem row (h : Item) (a b : Sym) (o : Bool) (ha : isW a = true) (hb : isW b = true) : ∃ h', Red .p0 h ([a] ++ ([.w o] ++ [b])) .p3 h' ([] ++ ([] ++ [ev o a b])) := by
  have last : ∀ (va : V) (h1 : Item), mean2 (iv a) = va.ch → dg a = va.dg → (∀ u, thing h1 u (whoA va) = iv a) → Red (.p2 va o) h1 [b] .p3 h1 [ev o a b] := by
    intro va h1 m g t
    have go : ∀ (vb : V) (u : Item), mean2 (iv b) = vb.ch → thing h1 u (whoB vb) = iv b → ∀ n, (join n va o vb).1.mode = .red .p3 ∧ (join n va o vb).2.2.2 = false ∧ ws ((join n va o vb).2.1.map (inst (mkI h1 u (join n va o vb).2.2.1))) = [ev o a b] := by
      intro vb u mb tb n
      unfold join ev; rw [m, mb]; split
      · refine ⟨rfl, rfl, ?_⟩; show [Sym.p (.made (thing h1 u (whoA va)) (thing h1 u (whoB vb)))] = _; rw [t, tb]
      · refine ⟨rfl, rfl, ?_⟩; rw [g]; rfl
    cases b with
    | c d => cases hb
    | e => cases hb
    | w d =>
      refine red_one (fun n => ?_)
      obtain ⟨g1, g2, g3⟩ := go (.d d) Finite.X (by cases d <;> rfl) (by cases d <;> rfl) n
      exact ⟨g1, by show (if (join n va o (.d d)).2.2.2 = true then _ else h1) = h1; simp [g2], g3⟩
    | p x =>
      refine red_one (fun n => ?_)
      obtain ⟨g1, g2, g3⟩ := go (.p (mean2 x)) x rfl rfl n
      exact ⟨g1, by show (if (join n va o (.p (mean2 x))).2.2.2 = true then _ else h1) = h1; simp [g2], g3⟩
  cases a with
  | c d => cases ha
  | e => cases ha
  | w d => exact ⟨h, red_app (red_one (f' := .p1 (.d d)) (fun n => ⟨rfl, rfl, rfl⟩)) (red_app (red_one (f' := .p2 (.d d) o) (fun n => ⟨rfl, rfl, rfl⟩)) (last (.d d) h (by cases d <;> rfl) rfl (fun u => by cases d <;> rfl)))⟩
  | p x => exact ⟨x, red_app (red_one (f' := .p1 (.p (mean2 x))) (fun n => ⟨rfl, rfl, rfl⟩)) (red_app (red_one (f' := .p2 (.p (mean2 x)) o) (fun n => ⟨rfl, rfl, rfl⟩)) (last (.p (mean2 x)) x rfl rfl (fun u => rfl)))⟩
inductive Tr | leaf (v : Sym) | node (l : Tr) (o : Bool) (r : Tr)
def ino : Tr → List Sym | .leaf v => [v] | .node l o r => ino l ++ ([.w o] ++ ino r)
def Perf : Tr → Nat → Prop | .leaf v, h => h = 0 ∧ isW v = true | .node l _ r, h => ∃ k, h = k + 1 ∧ Perf l k ∧ Perf r k
def evT : Tr → Sym | .leaf v => v | .node l o r => ev o (evT l) (evT r)
def coll : Tr → Tr | .leaf v => .leaf v | .node (.leaf a) o (.leaf b) => .leaf (ev o a b) | .node l o r => .node (coll l) o (coll r)
theorem ev_isW (o : Bool) (a b : Sym) : isW (ev o a b) = true := by unfold ev; split <;> rfl
theorem coll_ok : ∀ t k, Perf t (k+1) → Perf (coll t) k ∧ evT (coll t) = evT t ∧ ∀ h, ∃ h', Red .p0 h (ino t) .p3 h' (ino (coll t))
  | .leaf v, k, p => absurd p.1 (by omega)
  | .node l o r, 0, ⟨k, e, pl, pr⟩ => by
      have e : k = 0 := by omega
      subst e
      cases l with
      | node _ _ _ => obtain ⟨_, q, _⟩ := pl; omega
      | leaf a => cases r with
        | node _ _ _ => obtain ⟨_, q, _⟩ := pr; omega
        | leaf b => exact ⟨⟨rfl, ev_isW _ _ _⟩, rfl, fun h => row h a b o pl.2 pr.2⟩
  | .node l o r, j+1, ⟨k, e, pl, pr⟩ => by
      have e : k = j + 1 := by omega
      subst e
      obtain ⟨p1, e1, r1⟩ := coll_ok l j pl; obtain ⟨p2, e2, r2⟩ := coll_ok r j pr
      have c : coll (.node l o r) = .node (coll l) o (coll r) := by cases l with | node _ _ _ => rfl | leaf a => exact absurd pl.1 (by omega)
      rw [c]; refine ⟨⟨j, rfl, p1, p2⟩, by show ev o _ _ = ev o _ _; rw [e1, e2], fun h => ?_⟩
      obtain ⟨h1, q1⟩ := r1 h; obtain ⟨h2, q2⟩ := r2 h1
      exact ⟨h2, red_app q1 (red_app (red_one (f' := .p0) (fun n => ⟨rfl, rfl, rfl⟩)) q2)⟩
theorem ino_long : ∀ t k, Perf t (k+1) → 3 ≤ (ino t).length
  | .leaf v, k, p => absurd p.1 (by omega)
  | .node l o r, k, _ => by
      have pos : ∀ t, 1 ≤ (ino t).length := fun t => by cases t with | leaf v => exact Nat.le_refl _ | node a b c => simp [ino]; omega
      have := pos l; have := pos r; simp only [ino, List.length_append, List.length_cons, List.length_nil]; omega
/-! ## 7. The counter goes through every word -/
/-- at the start of a pass: mode, counter, work -/
def Beg (md : Mode) (C : List Bool) (W : List Sym) : Prop := ∃ h l, Rch ⟨md, .z⟩ h (l ++ [.e]) ∧ noe l ∧ cs l = C ∧ ws l = W
def nxt (W : List Sym) : Mode := if 2 ≤ W.length then .red .p0 else .inc true
theorem red_cycle {C : List Bool} {W : List Sym} (b : Beg (.red .p0) C W) : ∃ W', Beg (nxt W') C W' ∧ 2 * W'.length ≤ W.length ∧ ∀ t k, Perf t (k+1) → W = ino t → W' = ino (coll t) := by
  obtain ⟨h, l, r, ne, hc, hw⟩ := b
  obtain ⟨f', e, c', n', k'⟩ := red_pass l .p0 .z h ne
  have r1 := rch_pass l _ _ _ r
  have r2 := rch_step (S := (pass ⟨.red .p0, .z⟩ h l).2.2) r1
  refine ⟨ws (pass ⟨.red .p0, .z⟩ h l).2.2, ⟨(pass ⟨.red .p0, .z⟩ h l).2.1, (pass ⟨.red .p0, .z⟩ h l).2.2, ?_, n', c'.trans hc, rfl⟩, by rw [← hw]; simp only [pot] at k'; omega, fun t k p q => ?_⟩
  · have s : ∀ i n, stepS ⟨.red f', n⟩ i .e = (⟨nx n, .z⟩, i, [.e]) := fun i n => by cases f' <;> rfl
    rw [e, s] at r2; simp only at r2; rw [nx_ups] at r2; exact r2
  · obtain ⟨h', red⟩ := (coll_ok t k p).2.2 h; exact (red .z l ne (hw.trans q)).2.2
def incc : Bool → List Bool → List Bool | k, [] => if k then [false] else [] | k, d :: C => xor d k :: incc (d && k) C
theorem inc_pass : ∀ l k n h, noe l → ∃ k', (pass ⟨.inc k, n⟩ h l).1 = ⟨.inc k', ups n (cs (pass ⟨.inc k, n⟩ h l).2.2).length⟩ ∧ ws (pass ⟨.inc k, n⟩ h l).2.2 = (cs (pass ⟨.inc k, n⟩ h l).2.2).map .w ∧
    noe (pass ⟨.inc k, n⟩ h l).2.2 ∧ cs (pass ⟨.inc k, n⟩ h l).2.2 ++ (if k' then [false] else []) = incc k (cs l)
  | [], k, n, h, _ => ⟨k, rfl, rfl, (by intro s hs; cases hs), by cases k <;> rfl⟩
  | s :: l, k, n, h, ne => by
      have ne' : noe l := fun t ht => ne t (List.mem_cons_of_mem _ ht)
      cases s with
      | e => exact absurd rfl (ne _ (List.mem_cons_self _ _))
      | w d =>
        have q : stepS ⟨.inc k, n⟩ h (.w d) = (⟨.inc k, n⟩, h, []) := by cases k <;> rfl
        simp only [pass, q, List.nil_append]; exact inc_pass l k n h ne'
      | p x =>
        have q : stepS ⟨.inc k, n⟩ h (.p x) = (⟨.inc k, n⟩, h, []) := by cases k <;> rfl
        simp only [pass, q, List.nil_append]; exact inc_pass l k n h ne'
      | c d =>
        have q : stepS ⟨.inc k, n⟩ h (.c d) = (⟨.inc (d && k), n.up⟩, h, [.c (xor d k), .w (xor d k)]) := by cases k <;> rfl
        obtain ⟨k', e, w, n', c⟩ := inc_pass l (d && k) n.up h ne'
        refine ⟨k', ?_, ?_, ?_, ?_⟩
        · simp only [pass, q]; rw [e]; rfl
        · simp only [pass, q]; show Sym.w _ :: ws (pass ⟨.inc (d && k), n.up⟩ h l).2.2 = _; rw [w]; rfl
        · simp only [pass, q]; exact noe_append (by simp [noe]) n'
        · simp only [pass, q]; show xor d k :: (cs (pass ⟨.inc (d && k), n.up⟩ h l).2.2 ++ _) = _; rw [c]; rfl
theorem inc_cycle {C : List Bool} {W : List Sym} (b : Beg (.inc true) C W) : Beg (nxt ((incc true C).map .w)) (incc true C) ((incc true C).map .w) := by
  obtain ⟨h, l, r, ne, hc, _⟩ := b
  obtain ⟨k', e, w, n', c⟩ := inc_pass l true .z h ne
  have r2 := rch_step (S := (pass ⟨.inc true, .z⟩ h l).2.2) (rch_pass l _ _ _ r)
  rw [hc] at c
  cases k' with
  | false =>
    have c : cs (pass ⟨.inc true, .z⟩ h l).2.2 = incc true C := by simpa using c
    refine ⟨(pass ⟨.inc true, .z⟩ h l).2.1, (pass ⟨.inc true, .z⟩ h l).2.2, ?_, n', c, by rw [w, c]⟩
    rw [e] at r2; have r2 : Rch ⟨nx (ups .z _), .z⟩ _ (_ ++ [.e]) := r2
    rw [nx_ups, c] at r2; unfold nxt; rw [List.length_map]; exact r2
  | true =>
    have c : cs (pass ⟨.inc true, .z⟩ h l).2.2 ++ [false] = incc true C := by simpa using c
    refine ⟨(pass ⟨.inc true, .z⟩ h l).2.1, (pass ⟨.inc true, .z⟩ h l).2.2 ++ [.c false, .w false], ?_, noe_append n' (by simp [noe]), by rw [cs_append]; exact c, by rw [ws_append, w, ← c, List.map_append]; rfl⟩
    rw [e] at r2; have r2 : Rch ⟨nx (ups .z _).up, .z⟩ _ (_ ++ [.c false, .w false, .e]) := r2
    have u : ∀ a, (ups .z a).up = ups .z (a + 1) := fun a => by rw [ups_add]; rfl
    rw [u, nx_ups] at r2; unfold nxt; rw [List.length_map, ← c, List.length_append, List.append_assoc]; exact r2
theorem drain {C : List Bool} : ∀ m W, W.length ≤ m → Beg (nxt W) C W → ∃ W', Beg (.inc true) C W' := by
  intro m; induction m with
  | zero => intro W l b; unfold nxt at b; rw [if_neg (by omega)] at b; exact ⟨W, b⟩
  | succ m ih =>
    intro W l b
    by_cases c : 2 ≤ W.length
    · unfold nxt at b; rw [if_pos c] at b; obtain ⟨W', b', s, _⟩ := red_cycle b; exact ih W' (by omega) b'
    · unfold nxt at b; rw [if_neg c] at b; exact ⟨W, b⟩
def rank : List Bool → Nat | [] => 0 | d :: C => (if d then 2 else 1) + 2 * rank C
theorem rank_inc : ∀ C k, rank (incc k C) = rank C + (if k then 1 else 0)
  | [], k => by cases k <;> rfl
  | d :: C, k => by have := rank_inc C (d && k); simp only [incc, rank]; rw [this]; cases d <;> cases k <;> simp <;> omega
theorem rank_inj : ∀ C D, rank C = rank D → C = D
  | [], [], _ => rfl
  | [], d :: D, h => by simp only [rank] at h; cases d <;> simp at h <;> omega
  | c :: C, [], h => by simp only [rank] at h; cases c <;> simp at h <;> omega
  | c :: C, d :: D, h => by
      simp only [rank] at h
      cases c <;> cases d <;> simp at h
      · rw [rank_inj C D (by omega)]
      · omega
      · omega
      · rw [rank_inj C D (by omega)]
theorem boot : Beg (.inc true) [] [] := by
  let z : Item := .made Finite.X Finite.Y
  refine ⟨Finite.X, [], ⟨trivial, 3, [z, .made Finite.Y z, z], ⟨[Finite.X, Finite.Y, z], rfl⟩, ?_⟩, (by intro s hs; cases hs), rfl, rfl⟩
  exact .cons .e z (.made Finite.Y z) z rfl rfl rfl .nil
theorem words : ∀ r, ∃ C, rank C = r + 1 ∧ Beg (nxt (C.map .w)) C (C.map .w) := by
  intro r; induction r with
  | zero => exact ⟨_, rfl, inc_cycle boot⟩
  | succ r ih => obtain ⟨C, e, b⟩ := ih; obtain ⟨W', b'⟩ := drain _ _ (Nat.le_refl _) b; exact ⟨_, by rw [rank_inc, e]; rfl, inc_cycle b'⟩
theorem every_word (C : List Bool) (h : C ≠ []) : Beg (nxt (C.map .w)) C (C.map .w) := by
  have p : 0 < rank C := by cases C with | nil => exact absurd rfl h | cons d C => simp only [rank]; cases d <;> simp <;> omega
  obtain ⟨D, e, b⟩ := words (rank C - 1); rw [rank_inj C D (by omega)]; exact b
/-! ## 8. Every allowed thing has a word -/
def dep : Item → Nat | .start _ => 0 | .made u v => max (dep u) (dep v) + 1
def vl : Item → Sym | .start 0 => .w false | .start _ => .w true | .made u v => .p (.made u v)
theorem iv_vl : ∀ x, XY x → iv (vl x) = x
  | .start 0, _ => rfl
  | .start 1, _ => rfl
  | .start (n+2), h => absurd (show n + 2 < 2 from h) (by omega)
  | .made _ _, _ => rfl
theorem has_word : ∀ x, XY x → Allowed mean2 B2 x → ∀ k, dep x ≤ k → ∃ (t : Tr) (C : List Bool), Perf t k ∧ ino t = C.map .w ∧ evT t = vl x := by
  intro x; induction x with
  | start i =>
    intro _ _ k _
    have dig : ∃ d, vl (.start i) = .w d := by cases i with | zero => exact ⟨false, rfl⟩ | succ i => exact ⟨true, rfl⟩
    obtain ⟨d, e⟩ := dig; rw [e]
    induction k with
    | zero => exact ⟨.leaf (.w d), [d], ⟨rfl, rfl⟩, rfl, rfl⟩
    | succ k ih =>
      obtain ⟨t, C, p, w, v⟩ := ih (Nat.zero_le _)
      exact ⟨.node t true t, C ++ (true :: C), ⟨k, rfl, p, p⟩, by simp [ino, w], by show ev true _ _ = _; rw [v]; rfl⟩
  | made u v iu iv' =>
    intro xy a k le
    simp only [dep] at le
    obtain ⟨k, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
    obtain ⟨t1, C1, p1, w1, v1⟩ := iu xy.1 a.1 k (by omega); obtain ⟨t2, C2, p2, w2, v2⟩ := iv' xy.2 a.2.1 k (by omega)
    refine ⟨.node t1 false t2, C1 ++ (false :: C2), ⟨k, rfl, p1, p2⟩, by simp [ino, w1, w2], ?_⟩
    show ev false _ _ = _; rw [v1, v2]; unfold ev; rw [iv_vl u xy.1, iv_vl v xy.2]; simp only [Bool.not_false, Bool.true_and]; rw [if_pos a.2.2]; rfl
theorem build {C : List Bool} {x : Item} : ∀ k t, Perf t (k+1) → evT t = .p x → Beg (.red .p0) C (ino t) → ∃ n, x ∈ (run machine n).list := by
  intro k; induction k with
  | zero =>
    intro t p e b
    obtain ⟨W', ⟨h, l, r, _, _, hw⟩, _, c⟩ := red_cycle b
    have q := c t 0 p rfl; obtain ⟨p', e', _⟩ := coll_ok t 0 p
    cases ct : coll t with
    | node _ _ _ => rw [ct] at p'; obtain ⟨_, z, _⟩ := p'; omega
    | leaf v =>
      rw [ct] at q e'; have e' : v = .p x := e'.trans e
      have m : .p x ∈ ws l := by rw [hw, q, e']; exact List.mem_singleton.mpr rfl
      have sub : ∀ l s, s ∈ ws l → s ∈ l := by
        intro l; induction l with
        | nil => exact fun s h => h
        | cons a l il => intro s h; cases a <;> simp only [ws, List.mem_cons] at h ⊢ <;> first | exact .inr (il s h) | exact h.imp id (il s)
      exact made_of r (List.mem_append.mpr (.inl (sub l _ m)))
  | succ k ih =>
    intro t p e b
    obtain ⟨W', b', _, c⟩ := red_cycle b
    have q := c t (k+1) p rfl; obtain ⟨p', e', _⟩ := coll_ok t (k+1) p
    subst q; unfold nxt at b'; rw [if_pos (by have := ino_long _ _ p'; omega)] at b'
    exact ih _ p' (e'.trans e) b'
/-- **The machine makes every allowed thing.** -/
theorem makes_all (x : Item) (xy : XY x) (a : Allowed mean2 B2 x) : ∃ n, x ∈ (run machine n).list := by
  cases x with
  | start i =>
    have h : i < 2 := xy
    refine ⟨0, ?_⟩; show _ ∈ [Finite.X, Finite.Y]
    rcases (by omega : i = 0 ∨ i = 1) with e | e <;> subst e <;> simp [Finite.X, Finite.Y]
  | made u v =>
    obtain ⟨t, C, p, w, e⟩ := has_word _ xy a (max (dep u) (dep v) + 1) (Nat.le_refl _)
    have lg := ino_long t _ p
    have b := every_word C (by intro z; subst z; rw [w] at lg; simp at lg)
    rw [← w] at b; unfold nxt at b; rw [if_pos (by omega)] at b
    exact build _ t p e b
/-- **One mark that only goes forward, one held thing, and a finite mind that reads only the meaning at the mark: enough to leave nothing out, and nothing is made that is not allowed.** -/
theorem one_mark : ∃ (Q : Type) (M : Mind Q), Fine Q ∧ (∀ x, XY x → Allowed mean2 B2 x → ∃ n, x ∈ (run M n).list) ∧ ∀ n x, x ∈ (run M n).list → XY x ∧ Allowed mean2 B2 x :=
  ⟨Ctl, machine, fine, makes_all, only_allowed machine⟩
/-! ## 9. Neither the mark nor the hand can be left out -/
/-- [[x, y], [x, [x, y]]] -/
def both : Item := .made (.made Finite.X Finite.Y) (.made Finite.X (.made Finite.X Finite.Y))
theorem both_allowed : XY both ∧ Allowed mean2 B2 both := ⟨⟨⟨(by decide : 0 < 2), (by decide : 1 < 2)⟩, (by decide : 0 < 2), (by decide : 0 < 2), (by decide : 1 < 2)⟩, ⟨trivial, trivial, rfl⟩, ⟨trivial, ⟨trivial, trivial, rfl⟩, rfl⟩, rfl⟩
/-- **Without a hand:** if each act uses only start things and the one thing at the mark, then `both` is never made, wherever the mark goes and whatever steers it. -/
theorem no_hand_misses (g s : Nat → Item) (r : ∀ n, (∃ i, s n = .start i) ∨ ∃ u v, ((∃ i, u = .start i) ∨ u = g n) ∧ ((∃ i, v = .start i) ∨ v = g n) ∧ s n = .made u v) : ∀ n, s n ≠ both := by
  intro n e
  rcases r n with ⟨i, h⟩ | ⟨u, v, hu, hv, h⟩
  · rw [e] at h; cases h
  · rw [e] at h; injection h with a b
    rcases hu with ⟨i, hu⟩ | hu
    · rw [hu] at a; cases a
    · rcases hv with ⟨i, hv⟩ | hv
      · rw [hv] at b; cases b
      · rw [hu, ← hv, ← b] at a; injection a with _ c; cases c
#print axioms makes_all
#print axioms one_mark
#print axioms no_hand_misses
#print axioms both_allowed
end One
