/-
One.lean -- one mark that only goes forward, one held thing, a finite mind: enough to make everything the law allows. Lean 4.15.0 core only. No `sorry`. Imports Past.
-/
import Past
namespace One
open Finite (Item Allowed)
open Past (mean2 B2 add2 XY)
abbrev Ch := Bool × Bool
def xx : Ch := (true, false)
def yy : Ch := (false, true)
def zz : Ch := (true, true)
/-! ## 1. The rules -/
/-- the four things a mind can point at: x, y, the thing in the hand, the thing at the mark -/
inductive Who | x | y | held | here
/-- A mind: from its state and the MEANING of the thing at the mark it says: next state, which pairs act (in order), and whether the hand takes the thing at the mark. It is told nothing else. -/
structure Mind (Q : Type) where
  start : Q
  next : Q → Ch → Q × List (Who × Who) × Bool
structure World (Q : Type) where
  q : Q
  hand : Item
  list : List Item
  place : Nat
def thing (h u : Item) : Who → Item | .x => Finite.X | .y => Finite.Y | .held => h | .here => u
/-- the law: the two act only if they are other -/
def act (h u : Item) (p : Who × Who) : List Item := if B2 (mean2 (thing h u p.1)) (mean2 (thing h u p.2)) = true then [.made (thing h u p.1) (thing h u p.2)] else []
/-- One tick: read the meaning at the mark; what is made goes to the end of the list; the mark goes on by one. The mark never goes back. (At the end of the list it waits.) -/
def tick {Q : Type} (M : Mind Q) (w : World Q) : World Q :=
  match w.list[w.place]? with
  | none => w
  | some u => ⟨(M.next w.q (mean2 u)).1, if (M.next w.q (mean2 u)).2.2 then u else w.hand, w.list ++ (M.next w.q (mean2 u)).2.1.flatMap (act w.hand u), w.place + 1⟩
def run {Q : Type} (M : Mind Q) : Nat → World Q | 0 => ⟨M.start, Finite.X, [Finite.X, Finite.Y], 0⟩ | n+1 => tick M (run M n)
/-- finitely many states -/
def Fine (Q : Type) : Prop := ∃ l : List Q, ∀ q, q ∈ l
def Good (x : Item) : Prop := XY x ∧ Allowed mean2 B2 x
theorem good_tick {Q : Type} (M : Mind Q) (w : World Q) (g : Good w.hand ∧ ∀ x, x ∈ w.list → Good x) : Good (tick M w).hand ∧ ∀ x, x ∈ (tick M w).list → Good x := by
  unfold tick; split
  · exact g
  · next u e =>
    have hu := g.2 u (List.mem_of_getElem? e)
    have ht : ∀ v, Good (thing w.hand u v) := fun v => by cases v; exact ⟨(by decide : 0 < 2), trivial⟩; exact ⟨(by decide : 1 < 2), trivial⟩; exact g.1; exact hu
    refine ⟨by show Good (if _ then u else _); split; exact hu; exact g.1, fun x h => ?_⟩
    rcases List.mem_append.mp h with h | h
    · exact g.2 x h
    · obtain ⟨p, _, h⟩ := List.mem_flatMap.mp h
      unfold act at h; split at h
      · next o => rw [List.mem_singleton.mp h]; exact ⟨⟨(ht _).1, (ht _).1⟩, (ht _).2, (ht _).2, o⟩
      · cases h
/-- whatever the mind, only allowed things are made -/
theorem only_allowed {Q : Type} (M : Mind Q) : ∀ n x, x ∈ (run M n).list → XY x ∧ Allowed mean2 B2 x := by
  have go : ∀ n, Good (run M n).hand ∧ ∀ x, x ∈ (run M n).list → Good x := by
    intro n; induction n with
    | zero =>
      refine ⟨⟨(by decide : 0 < 2), trivial⟩, fun x h => ?_⟩
      have h : x = Finite.X ∨ x = Finite.Y := by simpa [run] using h
      rcases h with e | e <;> subst e
      · exact ⟨(by decide : 0 < 2), trivial⟩
      · exact ⟨(by decide : 1 < 2), trivial⟩
    | succ n ih => exact good_tick M _ ih
  exact fun n => (go n).2
/-! ## 2. The machine -/
/-- symbols: a digit of the counter; a digit of the work; a made thing that means m, in the work; the end -/
inductive K | c (d : Bool) | w (d : Bool) | p (m : Ch) | e
/-- a value in the work: x or y (a digit), or a made thing -/
inductive V | d (b : Bool) | p (m : Ch)
def V.ch : V → Ch | .d false => xx | .d true => yy | .p m => m
def V.dg : V → Bool | .d b => b | .p _ => false
inductive Ph | p0 | p1 (a : V) | p2 (a : V) (o : Bool) | p3
inductive Mode | inc (carry : Bool) | red (f : Ph)
inductive N | z | o | m
def N.up : N → N | .z => .o | _ => .m
structure St where
  mode : Mode
  n : N
def nx : N → Mode | .m => .red .p0 | _ => .inc true
def join (n : N) (a : V) (o : Bool) (b : V) : St × List K × Option (V × V) × Bool :=
  if (!o && B2 a.ch b.ch) = true then (⟨.red .p3, n.up⟩, [.p (add2 a.ch b.ch)], some (a, b), false) else (⟨.red .p3, n.up⟩, [.w a.dg], none, false)
/-- one symbol read: next state, symbols to write, the makers of the new thing if there is one, whether the hand takes the thing -/
def stepK (st : St) (k : K) : St × List K × Option (V × V) × Bool :=
  match st.mode, k with
  | .inc true, .e => (⟨nx st.n.up, .z⟩, [.c false, .w false, .e], none, false)
  | .inc false, .e => (⟨nx st.n, .z⟩, [.e], none, false)
  | .inc c, .c d => (⟨.inc (d && c), st.n.up⟩, [.c (xor d c), .w (xor d c)], none, false)
  | .inc _, _ => (st, [], none, false)
  | .red _, .e => (⟨nx st.n, .z⟩, [.e], none, false)
  | .red _, .c d => (st, [.c d], none, false)
  | .red .p0, .w d => (⟨.red (.p1 (.d d)), st.n⟩, [], none, false)
  | .red .p0, .p m => (⟨.red (.p1 (.p m)), st.n⟩, [], none, true)
  | .red (.p1 a), .w d => (⟨.red (.p2 a d), st.n⟩, [], none, false)
  | .red (.p1 a), .p _ => (⟨.red (.p2 a true), st.n⟩, [], none, false)
  | .red (.p2 a o), .w d => join st.n a o (.d d)
  | .red (.p2 a o), .p m => join st.n a o (.p m)
  | .red .p3, .w d => (⟨.red .p0, st.n.up⟩, [.w d], none, false)
  | .red .p3, .p _ => (⟨.red .p0, st.n.up⟩, [.w false], none, false)
/-- a symbol is written as two meanings, then x + y, then the made thing if it has one -/
def code : K → Ch × Ch
  | .c false => (xx, xx) | .c true => (xx, yy) | .w false => (yy, xx) | .w true => (yy, yy) | .e => (zz, xx)
  | .p (true, false) => (xx, zz) | .p (false, true) => (yy, zz) | .p (true, true) => (zz, zz) | .p (false, false) => (zz, yy)
def dec : Ch → Ch → K
  | (true, false), (true, false) => .c false | (true, false), (false, true) => .c true | (false, true), (true, false) => .w false | (false, true), (false, true) => .w true
  | (true, true), (true, false) => .e | (true, false), _ => .p xx | (false, true), _ => .p yy | (true, true), (true, true) => .p zz | _, _ => .p (false, false)
theorem dec_code (k : K) : dec (code k).1 (code k).2 = k := by
  cases k with
  | c d => cases d <;> rfl
  | w d => cases d <;> rfl
  | p m => obtain ⟨a, b⟩ := m; cases a <;> cases b <;> rfl
  | e => rfl
/-- when a thing that means x + y is at the mark, a thing of any wanted meaning can be made: [y, it], [x, it], [x, y] -/
def ent : Ch → Who × Who | (true, false) => (.y, .here) | (false, true) => (.x, .here) | _ => (.x, .y)
def wr (k : K) : List (Who × Who) := [ent (code k).1, ent (code k).2, (.x, .y)]
def whoA : V → Who | .d false => .x | .d true => .y | .p _ => .held
def whoB : V → Who | .d false => .x | .d true => .y | .p _ => .here
def mkA : Option (V × V) → List (Who × Who) | none => [] | some (a, b) => [(whoA a, whoB b)]
inductive Ctl | b0 | b1 | b2 | rd (st : St) | r1 (st : St) (m : Ch) | r2 (st : St) (k : K) | pay (st : St) (mk : Option (V × V)) (take : Bool)
def machine : Mind Ctl where
  start := .b0
  next q m := match q with
    | .b0 => (.b1, [(.x, .y)], false)
    | .b1 => (.b2, [], false)
    | .b2 => (.rd ⟨.inc true, .z⟩, wr .e, false)
    | .rd st => (.r1 st m, [], false)
    | .r1 st m' => (.r2 st (dec m' m), [], false)
    | .r2 st (.p j) => (.pay (stepK st (.p j)).1 (stepK st (.p j)).2.2.1 (stepK st (.p j)).2.2.2, (stepK st (.p j)).2.1.flatMap wr, false)
    | .r2 st k => (.rd (stepK st k).1, (stepK st k).2.1.flatMap wr ++ mkA (stepK st k).2.2.1, false)
    | .pay st mk take => (.rd st, mkA mk, take)
/-- its mind is finite -/
theorem fine : Fine Ctl := by
  have fb : Fine Bool := ⟨[true, false], fun b => by cases b <;> simp⟩
  have im : ∀ {A B : Type} (f : A → B), Fine A → ∃ l : List B, ∀ a, f a ∈ l := fun f ⟨l, h⟩ => ⟨l.map f, fun a => List.mem_map.mpr ⟨a, h a, rfl⟩⟩
  have pr : ∀ {A B : Type}, Fine A → Fine B → Fine (A × B) := fun ⟨l, h⟩ ⟨m, k⟩ => ⟨l.flatMap (fun a => m.map (fun b => (a, b))), fun (a, b) => List.mem_flatMap.mpr ⟨a, h a, List.mem_map.mpr ⟨b, k b, rfl⟩⟩⟩
  have op : ∀ {A : Type}, Fine A → Fine (Option A) := fun ⟨l, h⟩ => ⟨none :: l.map some, fun a => by cases a with | none => simp | some a => simp [h a]⟩
  have fc : Fine Ch := pr fb fb
  have fv : Fine V := by
    obtain ⟨l, h⟩ := im V.d fb; obtain ⟨m, k⟩ := im V.p fc
    exact ⟨l ++ m, fun v => by cases v; exact List.mem_append.mpr (.inl (h _)); exact List.mem_append.mpr (.inr (k _))⟩
  have fk : Fine K := by
    obtain ⟨l1, h1⟩ := im K.c fb; obtain ⟨l2, h2⟩ := im K.w fb; obtain ⟨l3, h3⟩ := im K.p fc
    exact ⟨K.e :: (l1 ++ (l2 ++ l3)), fun v => by cases v <;> simp [h1, h2, h3]⟩
  have fp : Fine Ph := by
    obtain ⟨l1, h1⟩ := im Ph.p1 fv; obtain ⟨l2, h2⟩ := im (fun ab : V × Bool => Ph.p2 ab.1 ab.2) (pr fv fb)
    exact ⟨Ph.p0 :: Ph.p3 :: (l1 ++ l2), fun v => by
      cases v with
      | p0 => simp
      | p1 a => simp [h1]
      | p2 a o => have := h2 (a, o); simp only at this; simp [this]
      | p3 => simp⟩
  have fm : Fine Mode := by
    obtain ⟨l1, h1⟩ := im Mode.inc fb; obtain ⟨l2, h2⟩ := im Mode.red fp
    exact ⟨l1 ++ l2, fun v => by cases v <;> simp [h1, h2]⟩
  have fn : Fine N := ⟨[.z, .o, .m], fun v => by cases v <;> simp⟩
  have fs : Fine St := by
    obtain ⟨l, h⟩ := im (fun ab : Mode × N => St.mk ab.1 ab.2) (pr fm fn); exact ⟨l, fun ⟨a, b⟩ => h (a, b)⟩
  obtain ⟨l1, h1⟩ := im Ctl.rd fs; obtain ⟨l2, h2⟩ := im (fun ab : St × Ch => Ctl.r1 ab.1 ab.2) (pr fs fc)
  obtain ⟨l3, h3⟩ := im (fun ab : St × K => Ctl.r2 ab.1 ab.2) (pr fs fk); obtain ⟨l4, h4⟩ := im (fun ab : St × Option (V × V) × Bool => Ctl.pay ab.1 ab.2.1 ab.2.2) (pr fs (pr (op (pr fv fv)) fb))
  refine ⟨.b0 :: .b1 :: .b2 :: (l1 ++ (l2 ++ (l3 ++ l4))), fun q => ?_⟩
  cases q with
  | b0 => simp
  | b1 => simp
  | b2 => simp
  | rd st => simp [h1]
  | r1 st m => have := h2 (st, m); simp only at this; simp [this]
  | r2 st k => have := h3 (st, k); simp only at this; simp [this]
  | pay st mk t => have := h4 (st, mk, t); simp only at this; simp [this]
/-! ## 3. Symbols with their things -/
inductive Sym | c (d : Bool) | w (d : Bool) | p (x : Item) | e
def kind : Sym → K | .c d => .c d | .w d => .w d | .p x => .p (mean2 x) | .e => .e
def item : Sym → Item | .p x => x | _ => Finite.X
def tail : Sym → List Item | .p x => [x] | _ => []
def mkI (h u : Item) : Option (V × V) → Item | none => Finite.X | some (a, b) => .made (thing h u (whoA a)) (thing h u (whoB b))
def inst (i : Item) : K → Sym | .c d => .c d | .w d => .w d | .p _ => .p i | .e => .e
def stepS (st : St) (h : Item) (s : Sym) : St × Item × List Sym :=
  ((stepK st (kind s)).1, if (stepK st (kind s)).2.2.2 then item s else h, (stepK st (kind s)).2.1.map (inst (mkI h (item s) (stepK st (kind s)).2.2.1)))
/-- what the mind believes about the hand is true -/
def Ok (st : St) (h : Item) : Prop := match st.mode with | .red (.p1 (.p m)) => mean2 h = m | .red (.p2 (.p m) _) => mean2 h = m | _ => True
/-- a list of things that spells a list of symbols -/
inductive Spells : List Sym → List Item → Prop where
  | nil : Spells [] []
  | cons {S U} (s : Sym) (a b z : Item) : mean2 a = (code (kind s)).1 → mean2 b = (code (kind s)).2 → mean2 z = zz → Spells S U → Spells (s :: S) (a :: b :: z :: (tail s ++ U))
theorem spells_append {S T U W} (h : Spells S U) (k : Spells T W) : Spells (S ++ T) (U ++ W) := by
  induction h with
  | nil => exact k
  | cons s a b z ha hb hz _ ih => have := Spells.cons s a b z ha hb hz ih; simpa [List.append_assoc] using this
theorem act_ent (h u : Item) (hu : mean2 u = zz) (m : Ch) (hm : m = xx ∨ m = yy ∨ m = zz) : ∃ i, act h u (ent m) = [i] ∧ mean2 i = m := by
  have ex : mean2 Finite.X = xx := rfl
  have ey : mean2 Finite.Y = yy := rfl
  rcases hm with e | e | e <;> subst e
  · refine ⟨.made Finite.Y u, ?_, ?_⟩
    · show (if B2 (mean2 Finite.Y) (mean2 u) = true then _ else _) = _; rw [ey, hu]; rfl
    · show add2 (mean2 Finite.Y) (mean2 u) = _; rw [ey, hu]; rfl
  · refine ⟨.made Finite.X u, ?_, ?_⟩
    · show (if B2 (mean2 Finite.X) (mean2 u) = true then _ else _) = _; rw [ex, hu]; rfl
    · show add2 (mean2 Finite.X) (mean2 u) = _; rw [ex, hu]; rfl
  · exact ⟨.made Finite.X Finite.Y, rfl, rfl⟩
theorem code_ok (k : K) : ((code k).1 = xx ∨ (code k).1 = yy ∨ (code k).1 = zz) ∧ ((code k).2 = xx ∨ (code k).2 = yy ∨ (code k).2 = zz) := by
  cases k with
  | c d => cases d <;> simp [code]
  | w d => cases d <;> simp [code]
  | p m => obtain ⟨a, b⟩ := m; cases a <;> cases b <;> simp [code]
  | e => simp [code]
theorem wr_writes (h u : Item) (hu : mean2 u = zz) (k : K) : ∃ a b z, (wr k).flatMap (act h u) = [a, b, z] ∧ mean2 a = (code k).1 ∧ mean2 b = (code k).2 ∧ mean2 z = zz := by
  obtain ⟨a, ea, ma⟩ := act_ent h u hu _ (code_ok k).1; obtain ⟨b, eb, mb⟩ := act_ent h u hu _ (code_ok k).2
  refine ⟨a, b, .made Finite.X Finite.Y, ?_, ma, mb, rfl⟩
  have ez : act h u (.x, .y) = [.made Finite.X Finite.Y] := rfl
  unfold wr; simp only [List.flatMap_cons, List.flatMap_nil, ea, eb, ez]; rfl
def isP : K → Bool | .p _ => true | _ => false
theorem writes_all (h u i : Item) (hu : mean2 u = zz) : ∀ l : List K, (∀ k, k ∈ l → isP k = false) → Spells (l.map (inst i)) ((l.flatMap wr).flatMap (act h u))
  | [], _ => .nil
  | k :: l, np => by
      obtain ⟨a, b, z, e, ma, mb, mz⟩ := wr_writes h u hu k
      have ih := writes_all h u i hu l (fun j hj => np j (List.mem_cons_of_mem _ hj))
      have q := np k (List.mem_cons_self _ _)
      rw [List.flatMap_cons, List.flatMap_append, e]
      have t : tail (inst i k) = [] ∧ kind (inst i k) = k := by cases k <;> first | exact ⟨rfl, rfl⟩ | cases q
      have := Spells.cons (inst i k) a b z (by rw [t.2]; exact ma) (by rw [t.2]; exact mb) mz ih
      rw [t.1] at this; exact this
def vk : V → K | .d b => .w b | .p m => .p m
/-- a thing is made only at a join, and then it is the one symbol written -/
theorem shape (st : St) (k : K) : ((stepK st k).2.2.1 = none ∧ ∀ j, j ∈ (stepK st k).2.1 → isP j = false) ∨
    ∃ a o b, st.mode = .red (.p2 a o) ∧ k = vk b ∧ B2 a.ch b.ch = true ∧ (stepK st k).2.1 = [.p (add2 a.ch b.ch)] ∧ (stepK st k).2.2.1 = some (a, b) ∧ (stepK st k).2.2.2 = false := by
  have jn : ∀ a o b, ((join st.n a o b).2.2.1 = none ∧ ∀ j, j ∈ (join st.n a o b).2.1 → isP j = false) ∨
      (B2 a.ch b.ch = true ∧ (join st.n a o b).2.1 = [.p (add2 a.ch b.ch)] ∧ (join st.n a o b).2.2.1 = some (a, b) ∧ (join st.n a o b).2.2.2 = false) := by
    intro a o b; unfold join; split
    · next c => exact .inr ⟨by simp at c; exact c.2, rfl, rfl, rfl⟩
    · exact .inl ⟨rfl, fun j hj => by rw [List.mem_singleton.mp hj]; rfl⟩
  obtain ⟨md, n⟩ := st
  cases md with
  | inc c => cases c <;> cases k <;> exact .inl ⟨rfl, by simp [stepK, isP]⟩
  | red f =>
    cases f with
    | p2 a o =>
      cases k with
      | w d => exact (jn a o (.d d)).imp id (fun ⟨h1, h2, h3, h4⟩ => ⟨a, o, .d d, rfl, rfl, h1, h2, h3, h4⟩)
      | p m => exact (jn a o (.p m)).imp id (fun ⟨h1, h2, h3, h4⟩ => ⟨a, o, .p m, rfl, rfl, h1, h2, h3, h4⟩)
      | c d => exact .inl ⟨rfl, by simp [stepK, isP]⟩
      | e => exact .inl ⟨rfl, by simp [stepK, isP]⟩
    | _ => cases k <;> exact .inl ⟨rfl, by simp [stepK, isP]⟩
theorem no_take (st : St) (k : K) (h : isP k = false) : (stepK st k).2.2.2 = false := by
  rcases shape st k with ⟨_, _⟩ | ⟨_, _, _, _, _, _, _, _, t⟩
  · obtain ⟨md, n⟩ := st
    cases md with
    | inc c => cases c <;> cases k <;> first | rfl | cases h
    | red f => cases f <;> cases k <;> first | rfl | (simp only [stepK, join]; split <;> rfl) | cases h
  · exact t
theorem ok_step (st : St) (h : Item) (s : Sym) (ok : Ok st h) : Ok (stepS st h s).1 (stepS st h s).2.1 := by
  have nxo : ∀ (n : N) (i : Item), Ok ⟨nx n, .z⟩ i := fun n i => by cases n <;> trivial
  have jo : ∀ n a o b (i : Item), Ok (join n a o b).1 i := fun n a o b i => by unfold join; split <;> trivial
  obtain ⟨md, n⟩ := st
  cases md with
  | inc c => cases c <;> cases s <;> first | trivial | exact nxo _ _
  | red f =>
    cases f with
    | p0 => cases s <;> first | trivial | exact nxo _ _ | rfl
    | p1 a => cases a <;> cases s <;> first | trivial | exact nxo _ _ | exact ok
    | p2 a o => cases s <;> first | exact ok | exact nxo _ _ | exact jo _ _ _ _ _
    | p3 => cases s <;> first | trivial | exact nxo _ _
/-! ## 4. The machine does what the symbols say -/
/-- at moment m the mind is in state q, holds h, and U is the part of the list from the mark on -/
def At (m : Nat) (q : Ctl) (h : Item) (U : List Item) : Prop := ∃ D, run machine m = ⟨q, h, D ++ U, D.length⟩
theorem at_tick {m : Nat} {q : Ctl} {h u : Item} {U : List Item} (a : At m q h (u :: U)) :
    At (m+1) (machine.next q (mean2 u)).1 (if (machine.next q (mean2 u)).2.2 then u else h) (U ++ (machine.next q (mean2 u)).2.1.flatMap (act h u)) := by
  obtain ⟨D, e⟩ := a
  refine ⟨D ++ [u], ?_⟩
  show tick machine (run machine m) = _; rw [e]; unfold tick
  have g : (D ++ u :: U)[D.length]? = some u := by rw [List.getElem?_append_right (Nat.le_refl _)]; simp
  simp only [g]; simp [List.append_assoc]
theorem sym_step {m : Nat} {st : St} {h : Item} {s : Sym} {S : List Sym} {U : List Item} (a : At m (.rd st) h U) (sp : Spells (s :: S) U) (ok : Ok st h) :
    ∃ m' U', At m' (.rd (stepS st h s).1) (stepS st h s).2.1 U' ∧ Spells (S ++ (stepS st h s).2.2) U' := by
  cases sp with
  | @cons _ U1 _ a1 b1 z1 ma mb mz sp1 =>
    have t1 := at_tick a
    have t1 : At (m+1) (.r1 st (code (kind s)).1) h (b1 :: z1 :: (tail s ++ U1)) := by rw [ma] at t1; simpa [machine] using t1
    have t2 := at_tick t1
    have t2 : At (m+2) (.r2 st (kind s)) h (z1 :: (tail s ++ U1)) := by rw [mb] at t2; simpa [machine, dec_code] using t2
    have t3 := at_tick t2
    -- the new thing, if there is one
    have mkd : ∀ u, (∀ x, s = .p x → u = x) → ∀ a o b, st.mode = .red (.p2 a o) → kind s = vk b → B2 a.ch b.ch = true →
        act h u (whoA a, whoB b) = [mkI h (item s) (some (a, b))] ∧ mean2 (mkI h (item s) (some (a, b))) = add2 a.ch b.ch := by
      intro u hu a o b md kb o'
      have ea : mean2 (thing h u (whoA a)) = a.ch ∧ thing h (item s) (whoA a) = thing h u (whoA a) := by
        cases a with
        | d d => cases d <;> exact ⟨rfl, rfl⟩
        | p j => unfold Ok at ok; rw [md] at ok; exact ⟨ok, rfl⟩
      have eb : mean2 (thing h u (whoB b)) = b.ch ∧ thing h (item s) (whoB b) = thing h u (whoB b) := by
        cases b with
        | d d => cases d <;> exact ⟨rfl, rfl⟩
        | p j =>
          cases s with
          | p x => have := hu x rfl; subst this; simp only [kind, vk, K.p.injEq] at kb; exact ⟨kb, rfl⟩
          | _ => cases kb
      constructor
      · show (if B2 (mean2 (thing h u (whoA a))) (mean2 (thing h u (whoB b))) = true then _ else _) = _
        rw [ea.1, eb.1, if_pos o']; show _ = [Item.made (thing h (item s) (whoA a)) (thing h (item s) (whoB b))]; rw [ea.2, eb.2]
      · show add2 (mean2 (thing h (item s) (whoA a))) (mean2 (thing h (item s) (whoB b))) = _; rw [ea.2, eb.2, ea.1, eb.1]
    -- what is written spells the symbols
    have wrt : ∀ u, (∀ x, s = .p x → u = x) → Spells (stepS st h s).2.2 (((stepK st (kind s)).2.1.flatMap wr).flatMap (act h z1) ++ (mkA (stepK st (kind s)).2.2.1).flatMap (act h u)) := by
      intro u hu
      rcases shape st (kind s) with ⟨n0, np⟩ | ⟨a, o, b, md, kb, o', w1, w2, _⟩
      · have := writes_all h z1 (mkI h (item s) (stepK st (kind s)).2.2.1) mz _ np
        rw [n0] at this ⊢; simpa [stepS, mkA, n0] using this
      · obtain ⟨m1, m2⟩ := mkd u hu a o b md kb o'
        obtain ⟨a2, b2, z2, e, ma2, mb2, mz2⟩ := wr_writes h z1 mz (.p (add2 a.ch b.ch))
        have := Spells.cons (.p (mkI h (item s) (some (a, b)))) a2 b2 z2 (by show _ = (code (.p (mean2 _))).1; rw [m2]; exact ma2) (by show _ = (code (.p (mean2 _))).2; rw [m2]; exact mb2) mz2 .nil
        simp only [stepS, w1, w2, mkA, List.flatMap_cons, List.flatMap_nil, List.append_nil, List.map_cons, List.map_nil, inst, m1, e]
        simpa [tail] using this
    cases s with
    | p x =>
      have t3 : At (m+3) (.pay (stepK st (.p (mean2 x))).1 (stepK st (.p (mean2 x))).2.2.1 (stepK st (.p (mean2 x))).2.2.2) h (x :: (U1 ++ ((stepK st (.p (mean2 x))).2.1.flatMap wr).flatMap (act h z1))) := by
        simpa [machine, kind, tail] using t3
      have t4 := at_tick t3
      refine ⟨m+4, _, t4, ?_⟩
      have := spells_append sp1 (wrt x (fun y e => by cases e; rfl)); rw [List.append_assoc]; exact this
    | c d =>
      have nt := no_take st (.c d) rfl
      refine ⟨m+3, _, ?_, spells_append sp1 (wrt z1 (fun y e => by cases e))⟩
      simp only [stepS, kind, nt]; simpa [machine, kind, tail, List.flatMap_append] using t3
    | w d =>
      have nt := no_take st (.w d) rfl
      refine ⟨m+3, _, ?_, spells_append sp1 (wrt z1 (fun y e => by cases e))⟩
      simp only [stepS, kind, nt]; simpa [machine, kind, tail, List.flatMap_append] using t3
    | e =>
      have nt := no_take st (.e) rfl
      refine ⟨m+3, _, ?_, spells_append sp1 (wrt z1 (fun y e => by cases e))⟩
      simp only [stepS, kind, nt]; simpa [machine, kind, tail, List.flatMap_append] using t3
end One
