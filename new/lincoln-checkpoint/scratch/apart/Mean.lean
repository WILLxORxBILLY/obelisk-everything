import Apart
namespace Apart
open Finite (Item Allowed)
open Past (mean2 B2 add2 XY oth kept)
open GoBack (Avail Now)
/-! ## 4. A mind that is told all the meanings at hand (decision 4), and nothing else -/
abbrev Ch := Bool × Bool
/-- what a mind can point at: a start thing (x is 0, y is 1), a hand by its number, the thing at the mark -/
inductive Who | st (y : Bool) | hand (j : Nat) | here
/-- what a hand holds next: something pointed at, or what two of those make -/
inductive Src | old (w : Who) | new (u v : Who)
/-- A mind with m hands. It is told the meaning of the thing at the mark and the meanings of all things in its hands. It says: next state, which pairs act, what each hand holds next, and where the mark goes (any rule of the mark's own place). -/
structure Mind (Q : Type) where
  start : Q
  next : Q → Ch → List Ch → Q × List (Who × Who) × (Nat → Src) × (Nat → Nat)
structure World (Q : Type) where
  q : Q
  hand : Nat → Item
  list : List Item
  place : Nat
def stt : Bool → Item | false => Finite.X | true => Finite.Y
def thing (m : Nat) (h : Nat → Item) (u : Item) : Who → Item | .st y => stt y | .hand j => if j < m then h j else Finite.X | .here => u
def get (m : Nat) (h : Nat → Item) (u : Item) : Src → Item | .old w => thing m h u w | .new a b => .made (thing m h u a) (thing m h u b)
def told (m : Nat) (h : Nat → Item) : List Ch := (List.range m).map (fun j => mean2 (h j))
/-- each thing is on the list once -/
def put (L : List Item) (w : Item) : List Item := if w ∈ L then L else L ++ [w]
def acts (m : Nat) (h : Nat → Item) (u : Item) (ps : List (Who × Who)) : List Item := (ps.filter (fun p => oth (thing m h u p.1) (thing m h u p.2))).map (fun p => .made (thing m h u p.1) (thing m h u p.2))
/-- one tick; at the end of the list nothing is told and nothing happens -/
def tick {Q : Type} (m : Nat) (M : Mind Q) (w : World Q) : World Q :=
  match w.list[w.place]? with
  | none => w
  | some u => let a := M.next w.q (mean2 u) (told m w.hand); ⟨a.1, fun j => get m w.hand u (a.2.2.1 j), (acts m w.hand u a.2.1).foldl put w.list, a.2.2.2 w.place⟩
def run {Q : Type} (m : Nat) (M : Mind Q) : Nat → World Q | 0 => ⟨M.start, fun _ => Finite.X, [Finite.X, Finite.Y], 0⟩ | n+1 => tick m M (run m M n)
theorem put_all : ∀ (N L : List Item), L.Nodup → (N.foldl put L).Nodup ∧ ∃ M, N.foldl put L = L ++ M ∧ ∀ w, w ∈ M → w ∈ N
  | [], L, h => ⟨h, [], by simp, fun w h => h⟩
  | a :: N, L, h => by
      by_cases c : a ∈ L
      · have e : put L a = L := by unfold put; rw [if_pos c]
        obtain ⟨n, M, q, s⟩ := put_all N L h
        show (N.foldl put (put L a)).Nodup ∧ ∃ M, N.foldl put (put L a) = _ ∧ _; rw [e]; exact ⟨n, M, q, fun w hw => List.mem_cons_of_mem _ (s w hw)⟩
      · have e : put L a = L ++ [a] := by unfold put; rw [if_neg c]
        have h' : (L ++ [a]).Nodup := List.pairwise_append.mpr ⟨h, List.nodup_cons.mpr ⟨List.not_mem_nil _, List.nodup_nil⟩, fun x hx y hy q => c (by rw [← List.mem_singleton.mp hy, ← q]; exact hx)⟩
        obtain ⟨n, M, q, s⟩ := put_all N _ h'
        show (N.foldl put (put L a)).Nodup ∧ ∃ M, N.foldl put (put L a) = _ ∧ _; rw [e]
        refine ⟨n, a :: M, by rw [q, List.append_assoc]; rfl, fun w hw => (List.mem_cons.mp hw).elim (fun q => q ▸ List.mem_cons_self _ _) (fun hw => List.mem_cons_of_mem _ (s w hw))⟩
theorem place_once {L : List Item} (nd : L.Nodup) {a b : Nat} {w : Item} (ha : L[a]? = some w) (hb : L[b]? = some w) : a = b := by
  obtain ⟨la, ea⟩ := List.getElem?_eq_some_iff.mp ha; obtain ⟨lb, eb⟩ := List.getElem?_eq_some_iff.mp hb
  have p := List.pairwise_iff_getElem.mp nd
  rcases Nat.lt_trichotomy a b with l | l | l
  · exact absurd (ea.trans eb.symm) (p a b la lb l)
  · exact l
  · exact absurd (eb.trans ea.symm) (p b a lb la l)
/-- there are finitely many lists of m meanings -/
theorem lists (m : Nat) : ∃ l : List (List Ch), ∀ c : List Ch, c.length = m → c ∈ l := by
  induction m with
  | zero => exact ⟨[[]], fun c h => by rw [List.eq_nil_of_length_eq_zero h]; exact List.mem_singleton.mpr rfl⟩
  | succ m ih =>
    obtain ⟨l, h⟩ := ih
    refine ⟨[(true, true), (true, false), (false, true), (false, false)].flatMap (fun a => l.map (a :: ·)), fun c hc => ?_⟩
    cases c with
    | nil => cases hc
    | cons a c => exact List.mem_flatMap.mpr ⟨a, by obtain ⟨p, q⟩ := a; cases p <;> cases q <;> simp, List.mem_map.mpr ⟨c, h c (by simpa using hc), rfl⟩⟩
def mw (ms : List Ch) (u : Ch) : Who → Ch | .st y => mean2 (stt y) | .hand j => ms.getD j (mean2 Finite.X) | .here => u
def ms' (ms : List Ch) (u : Ch) : Src → Ch | .old w => mw ms u w | .new a b => add2 (mw ms u a) (mw ms u b)
theorem mw_ok (m : Nat) (h : Nat → Item) (u : Item) (w : Who) : mean2 (thing m h u w) = mw (told m h) (mean2 u) w := by
  cases w with
  | st y => rfl
  | here => rfl
  | hand j =>
    show mean2 (if j < m then h j else Finite.X) = (told m h).getD j _; unfold told
    by_cases c : j < m
    · rw [if_pos c]; simp [List.getD, c]
    · rw [if_neg c, show (List.map (fun j => mean2 (h j)) (List.range m)).getD j (mean2 Finite.X) = mean2 Finite.X from by
        have q : (List.map (fun j => mean2 (h j)) (List.range m))[j]? = none := List.getElem?_eq_none (by rw [List.length_map, List.length_range]; omega)
        simp only [List.getD_eq_getElem?_getD, q]; rfl]
theorem ms_ok (m : Nat) (h : Nat → Item) (u : Item) (s : Src) : mean2 (get m h u s) = ms' (told m h) (mean2 u) s := by
  cases s with
  | old w => exact mw_ok m h u w
  | new a b => show add2 (mean2 _) (mean2 _) = _; rw [mw_ok, mw_ok]; rfl
/-- **Meanings are not enough.** Any finite mind, told the meanings of all that is at hand (the thing at the mark, the things in its m hands), with a mark it may send anywhere by any rule of the mark's own place: something the law allows is never made. -/
theorem meanings_miss {Q : Type} (l : List Q) (fin : ∀ q, q ∈ l) (m : Nat) (M : Mind Q) : ∃ x, XY x ∧ Allowed mean2 B2 x ∧ ∀ n, x ∉ (run m M n).list := by
  have nd : ∀ n, (run m M n).list.Nodup := by
    intro n; induction n with
    | zero => show [Finite.X, Finite.Y].Nodup; decide
    | succ n ih => show (tick m M (run m M n)).list.Nodup; unfold tick; split; exact ih; exact (put_all _ _ ih).1
  -- the mind together with the meanings in its hands is again a finite mind
  let Q' := {c : Q × List Ch // c.2.length = m}
  obtain ⟨lc, hc⟩ := lists m
  let S : Nat → Q' := fun n => ⟨((run m M n).q, told m (run m M n).hand), by simp [told]⟩
  let F : Q' → Nat → Item → Q' × Nat := fun c p u => (⟨((M.next c.1.1 (mean2 u) c.1.2).1, (List.range m).map (fun j => ms' c.1.2 (mean2 u) ((M.next c.1.1 (mean2 u) c.1.2).2.2.1 j))), by simp⟩, (M.next c.1.1 (mean2 u) c.1.2).2.2.2 p)
  have fin' : ∃ l' : List Q', ∀ q, q ∈ l' := by
    let all := l.flatMap (fun q => lc.map (fun c => (q, c)))
    refine ⟨all.filterMap (fun c => if h : c.2.length = m then some ⟨c, h⟩ else none), fun q => List.mem_filterMap.mpr ⟨q.1, List.mem_flatMap.mpr ⟨q.1.1, fin _, List.mem_map.mpr ⟨q.1.2, hc _ q.2, rfl⟩⟩, by rw [dif_pos q.2]⟩⟩
  have av : ∀ n u, (run m M n).list[(run m M n).place]? = some u → ∀ w, Avail 1 (run m M n).list ((List.range m).map (run m M n).hand) (fun _ => (run m M n).place) (thing m (run m M n).hand u w) := by
    intro n u e w; cases w with
    | st y => cases y; exact .inl ⟨0, by decide, rfl⟩; exact .inl ⟨1, by decide, rfl⟩
    | here => exact .inr (.inr ⟨0, by decide, e⟩)
    | hand j =>
      show Avail _ _ _ _ (if j < m then _ else _); split
      · next c => exact .inr (.inl (List.mem_map.mpr ⟨j, List.mem_range.mpr c, rfl⟩))
      · exact .inl ⟨0, by decide, rfl⟩
  obtain ⟨x, a, b, h⟩ := apart_misses 1 m (fun n => (run m M n).list) (fun n => (List.range m).map (run m M n).hand) (fun _ => Q') (fun _ => fin') (fun _ => F) (fun _ n => (S n, (run m M n).place))
    (fun _ _ n => by
      show (S (n+1), (tick m M (run m M n)).place) = _ ∨ _
      cases e : (run m M n).list[(run m M n).place]? with
      | none =>
        have t : run m M (n+1) = run m M n := by show tick m M (run m M n) = _; unfold tick; rw [e]
        have t' : tick m M (run m M n) = run m M n := t
        refine .inl ?_; rw [t']; exact Prod.ext (Subtype.ext (by show ((run m M (n+1)).q, told m (run m M (n+1)).hand) = _; rw [t])) rfl
      | some u =>
        refine .inr ⟨u, rfl, ?_⟩
        have t : run m M (n+1) = ⟨(M.next (run m M n).q (mean2 u) (told m (run m M n).hand)).1, fun j => get m (run m M n).hand u ((M.next (run m M n).q (mean2 u) (told m (run m M n).hand)).2.2.1 j), (acts m (run m M n).hand u (M.next (run m M n).q (mean2 u) (told m (run m M n).hand)).2.1).foldl put (run m M n).list, (M.next (run m M n).q (mean2 u) (told m (run m M n).hand)).2.2.2 (run m M n).place⟩ := by
          show tick m M (run m M n) = _; unfold tick; rw [e]
        have t' : tick m M (run m M n) = _ := t
        refine Prod.ext (Subtype.ext ?_) (by show (tick m M (run m M n)).place = _; rw [t'])
        show ((run m M (n+1)).q, told m (run m M (n+1)).hand) = _; rw [t]
        refine Prod.ext rfl ?_
        show told m _ = (List.range m).map _; unfold told; exact List.map_congr_left (fun j _ => ms_ok m _ u _))
    (fun n => by
      show ∃ N, (tick m M (run m M n)).list = _ ∧ _
      unfold tick; split
      · exact ⟨[], by simp, fun w h => absurd h (List.not_mem_nil _)⟩
      · next u e =>
        obtain ⟨N, q, s⟩ := (put_all (acts m (run m M n).hand u (M.next (run m M n).q (mean2 u) (told m (run m M n).hand)).2.1) _ (nd n)).2
        refine ⟨N, q, fun w hw => ?_⟩
        obtain ⟨p, _, e'⟩ := List.mem_map.mp (s w hw); exact .inr ⟨_, _, av n u e _, av n u e _, e'.symm⟩)
    (fun n w hw => by
      obtain ⟨j, hj, hw⟩ := List.mem_map.mp hw
      have hw : (tick m M (run m M n)).hand j = w := hw
      revert hw; unfold tick; split
      · exact fun hw => .inl (.inr (.inl (List.mem_map.mpr ⟨j, hj, hw⟩)))
      · next u e =>
        intro hw; have hw : get m (run m M n).hand u ((M.next (run m M n).q (mean2 u) (told m (run m M n).hand)).2.2.1 j) = w := hw
        rw [← hw]; cases (M.next (run m M n).q (mean2 u) (told m (run m M n).hand)).2.2.1 j with
        | old v => exact .inl (av n u e v)
        | new v1 v2 => exact .inr ⟨_, _, av n u e v1, av n u e v2, rfl⟩)
    (fun n => by simp) (fun n p q w _ e1 e2 => place_once (nd n) e1 e2)
  exact ⟨x, a, b, fun n => (h n).1⟩
/-! ## 5. The limit is sharp: told where the list ends, the same mark does everything -/
theorem one_inj {i j : Nat} (e : Past.one i = Past.one j) : i = j := by
  have a := Past.long (i+j)
  have li : i < (kept (i+j)).length := by omega
  have lj : j < (kept (i+j)).length := by omega
  rw [Past.one_at li, Past.one_at lj] at e; exact GoBack.pl_inj (GoBack.kept_once (i+j)) li lj e
inductive P4 | a | b | c | d
/-- list, hand, place, state of mind -/
structure E where
  L : List Item
  h : Item
  p : Nat
  q : P4
/-- States: a, walk to the end; there jump to place I. b: take the thing there. c: walk to the end; there jump to place J. d: the hand acts on the thing there. The route depends on the state, the place, and whether the list ends here. -/
def estep (I J : Nat → Nat) (w : E) : E := match w.q, w.L[w.p]? with
  | .a, none => ⟨w.L, w.h, I w.p, .b⟩
  | .a, some _ => ⟨w.L, w.h, w.p+1, .a⟩
  | .b, some u => ⟨w.L, u, w.p+1, .c⟩
  | .c, some _ => ⟨w.L, w.h, w.p+1, .c⟩
  | .c, none => ⟨w.L, w.h, J w.p, .d⟩
  | .d, some u => ⟨w.L ++ (if oth w.h u then [.made w.h u] else []), w.h, w.p+1, .a⟩
  | _, none => w
def erun (I J : Nat → Nat) : Nat → E | 0 => ⟨[Finite.X, Finite.Y], Finite.X, 0, .a⟩ | n+1 => estep I J (erun I J n)
def W (n : Nat) : List Item := (List.range n).map Past.one
theorem W_at {n p : Nat} (h : p < n) : (W n)[p]? = some (Past.one p) := by simp [W, h]
theorem W_end (n : Nat) : (W n)[n]? = none := by simp [W]
/-- **One mark, one hand, a mind with four states, told only its own place and whether the list ends there: every allowed thing is made, each once.** The two rules I and J are fixed; they read a place number and nothing else. -/
theorem told_the_end : ∃ I J : Nat → Nat, (∀ x, XY x → Allowed mean2 B2 x → ∃ n, x ∈ (erun I J n).L) ∧ ∀ n, (erun I J n).L.Nodup ∧ ∀ x, x ∈ (erun I J n).L → XY x ∧ Allowed mean2 B2 x := by
  have mk : ∀ n, ∃ i j, 2 ≤ n → i < n ∧ j < n ∧ oth (Past.one i) (Past.one j) = true ∧ Past.one n = .made (Past.one i) (Past.one j) := fun n => by
    rcases Past.a_run_makes_all.1 n with ⟨i, hi, e⟩ | ⟨i, j, h⟩
    · refine ⟨0, 0, fun h => ?_⟩
      rcases (by omega : i = 0 ∨ i = 1) with q | q <;> subst q
      · have := one_inj (i := n) (j := 0) e; omega
      · have := one_inj (i := n) (j := 1) (e.trans (by decide)); omega
    · exact ⟨i, j, fun _ => h⟩
  let I : Nat → Nat := fun n => Classical.choose (mk n)
  let J : Nat → Nat := fun n => Classical.choose (Classical.choose_spec (mk n))
  have hIJ : ∀ n, 2 ≤ n → I n < n ∧ J n < n ∧ oth (Past.one (I n)) (Past.one (J n)) = true ∧ Past.one n = .made (Past.one (I n)) (Past.one (J n)) := fun n => Classical.choose_spec (Classical.choose_spec (mk n))
  have w2 : W 2 = [Finite.X, Finite.Y] := by decide
  have W1 : ∀ n, W (n+1) = W n ++ [Past.one n] := fun n => by simp [W, List.range_succ]
  -- walking to the end
  have walk : ∀ (q : P4) (qa : q = .a ∨ q = .c) (n : Nat) (h : Item) (t k p : Nat), p + k = n → erun I J t = ⟨W n, h, p, q⟩ → erun I J (t+k) = ⟨W n, h, n, q⟩ := by
    intro q qa n h t k; induction k generalizing t with
    | zero => intro p e r; have e : p = n := e; subst e; exact r
    | succ k ih =>
      intro p e r
      have s : erun I J (t+1) = ⟨W n, h, p+1, q⟩ := by
        show estep I J (erun I J t) = _; rw [r]; unfold estep; simp only [W_at (show p < n by omega)]
        rcases qa with c | c <;> subst c <;> rfl
      have := ih (t+1) (p+1) (by omega) s; rw [show t + (k+1) = t + 1 + k by omega]; exact this
  -- from the end of W n to the end of W (n+1)
  have round : ∀ n t h, 2 ≤ n → erun I J t = ⟨W n, h, n, .a⟩ → ∃ t' h', erun I J t' = ⟨W (n+1), h', n+1, .a⟩ := by
    intro n t h le r
    obtain ⟨hi, hj, o, e⟩ := hIJ n le
    have r1 : erun I J (t+1) = ⟨W n, h, I n, .b⟩ := by show estep I J (erun I J t) = _; rw [r]; unfold estep; simp only [W_end]
    have r2 : erun I J (t+1+1) = ⟨W n, Past.one (I n), I n + 1, .c⟩ := by show estep I J (erun I J (t+1)) = _; rw [r1]; unfold estep; simp only [W_at hi]
    have r3 := walk .c (.inr rfl) n _ _ (n - (I n + 1)) _ (by omega) r2
    generalize t + 1 + 1 + (n - (I n + 1)) = t3 at r3
    have r4 : erun I J (t3+1) = ⟨W n, Past.one (I n), J n, .d⟩ := by show estep I J (erun I J t3) = _; rw [r3]; unfold estep; simp only [W_end]
    have r5 : erun I J (t3+1+1) = ⟨W (n+1), Past.one (I n), J n + 1, .a⟩ := by
      show estep I J (erun I J (t3+1)) = _; rw [r4]; unfold estep; simp only [W_at hj]; rw [if_pos o, W1, e]
    exact ⟨_, _, walk .a (.inl rfl) (n+1) _ _ (n + 1 - (J n + 1)) _ (by omega) r5⟩
  have reach : ∀ n, ∃ t h, erun I J t = ⟨W (n+2), h, n+2, .a⟩ := by
    intro n; induction n with
    | zero => exact ⟨_, _, walk .a (.inl rfl) 2 Finite.X 0 2 0 rfl (by rw [w2]; rfl)⟩
    | succ n ih => obtain ⟨t, h, r⟩ := ih; exact round (n+2) t h (by omega) r
  have grow : ∀ n k, ∃ M, (erun I J (n+k)).L = (erun I J n).L ++ M := by
    intro n k; induction k with
    | zero => exact ⟨[], by simp⟩
    | succ k ih =>
      obtain ⟨M, e⟩ := ih
      have s : ∀ w, ∃ M, (estep I J w).L = w.L ++ M := fun w => by
        unfold estep; split <;> first | exact ⟨_, rfl⟩ | exact ⟨[], (List.append_nil _).symm⟩
      obtain ⟨M', e'⟩ := s (erun I J (n+k)); exact ⟨M ++ M', by show (estep I J (erun I J (n+k))).L = _; rw [e', e, List.append_assoc]⟩
  -- every list in the run is the front part of some W n
  have pre : ∀ n, ∃ k M, W k = (erun I J n).L ++ M := by
    have late : ∀ n, ∃ t h, n ≤ t ∧ ∃ k, erun I J t = ⟨W k, h, k, .a⟩ := by
      intro n; induction n with
      | zero => obtain ⟨t, h, r⟩ := reach 0; exact ⟨t, h, Nat.zero_le _, 2, r⟩
      | succ n ih =>
        obtain ⟨t, h, le, k, r⟩ := ih
        rcases Nat.lt_or_ge n t with c | c
        · exact ⟨t, h, c, k, r⟩
        · have : t = n := by omega
          subst this
          have k2 : 2 ≤ k := by
            obtain ⟨M, e⟩ := grow 0 t; rw [Nat.zero_add, r] at e
            have := congrArg List.length e; simp [W, erun] at this; omega
          obtain ⟨t', h', r'⟩ := round k t h k2 r
          refine ⟨t', h', ?_, k+1, r'⟩
          rcases Nat.lt_or_ge t t' with d | d
          · exact d
          · exfalso; obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le d; obtain ⟨M, e⟩ := grow t' j; rw [r, r'] at e
            have := congrArg List.length e; simp [W] at this; omega
    intro n; obtain ⟨t, h, le, k, r⟩ := late n; obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le le; obtain ⟨M, e⟩ := grow n j; rw [r] at e; exact ⟨k, M, e⟩
  refine ⟨I, J, fun x xy a => ?_, fun n => ?_⟩
  · obtain ⟨n, e⟩ := Past.a_run_makes_all.2 x xy a; obtain ⟨t, h, r⟩ := reach n
    exact ⟨t, by rw [r]; exact List.mem_map.mpr ⟨n, List.mem_range.mpr (by omega), e⟩⟩
  · obtain ⟨k, M, e⟩ := pre n
    have nd : (W k).Nodup := GoBack.nodup_map (fun a b ne q => ne (one_inj q)) (List.nodup_range _)
    refine ⟨by rw [e] at nd; exact (List.pairwise_append.mp nd).1, fun x hx => ?_⟩
    have m : x ∈ W k := by rw [e]; exact List.mem_append.mpr (.inl hx)
    obtain ⟨i, _, q⟩ := List.mem_map.mp m
    obtain ⟨b, r⟩ := Past.marks_are_kept i
    refine Past.two_marks.2 b x ?_
    rw [r, ← q]; show Past.one i ∈ kept i; unfold Past.one; rw [Past.getD_get _ _ (Past.long i)]; exact List.getElem_mem _
#print axioms meanings_miss
#print axioms told_the_end
end Apart
