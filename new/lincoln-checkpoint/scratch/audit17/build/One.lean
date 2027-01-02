/-
One.lean -- one mark that only goes forward, one held thing, a finite mind: enough to make everything the law allows. Lean 4.15.0 core only. No `sorry`. Imports Past.
Sections 1 to 8: the machine and the proof. Section 9: without a hand it fails. Section 10: without making things again it fails. Section 11: two marks make nothing twice.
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
open Finite (lf)
/-! ## 10. The price: things are made again -/
/-- made of a start thing, of a thing in one of m hands, or of the thing at the mark -/
def Has (m : Nat) (r : Nat → Item) (g : Item) (u : Item) : Prop := (∃ i, u = .start i) ∨ (∃ j, j < m ∧ u = r j) ∨ u = g
theorem lf_fact (i : Nat) : (XY (lf 0 i) ∧ Allowed mean2 B2 (lf 0 i) ∧ mean2 (lf 0 i) = xx) ∧ (XY (lf 1 i) ∧ Allowed mean2 B2 (lf 1 i) ∧ mean2 (lf 1 i) = yy) := by
  have a := fun m (h : m < 3) => Finite.allowed add2 B2 mean2 (fun _ _ => rfl) (true, false) (false, true) rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl 0 m i h
  exact ⟨⟨(Past.T_facts 0 0 i).2.1, (a 0 (by decide)).1, (a 0 (by decide)).2⟩, ⟨(Past.T_facts 0 1 i).2.1, (a 1 (by decide)).1, (a 1 (by decide)).2⟩⟩
theorem lf_made' (m i : Nat) : ∀ k, lf m i ≠ .start k := fun k e => by have := Finite.combed_made _ (Finite.lf_combed m i); rw [e] at this; cases this
theorem nodup_map {A B : Type} {f : A → B} (inj : ∀ a b, a ≠ b → f a ≠ f b) : ∀ {l : List A}, l.Nodup → (l.map f).Nodup
  | [], _ => List.nodup_nil
  | a :: l, h => by
      have h := List.nodup_cons.mp h
      exact List.nodup_cons.mpr ⟨fun k => by obtain ⟨b, hb, e⟩ := List.mem_map.mp k; exact inj b a (fun q => h.1 (q ▸ hb)) e, nodup_map inj h.2⟩
/-- **If nothing is made twice, one mark that only goes forward is not enough, with any number of hands and whatever steers it.** At moment n the thing `s n` is made; the mark stands at place `g n` and never goes back; `r n` is what the m hands hold. -/
theorem once_each_misses (m : Nat) (s : Nat → Item) (g : Nat → Nat) (r : Nat → Nat → Item) (fwd : ∀ n, g n ≤ g (n+1))
    (act : ∀ n, (∃ i, s n = .start i) ∨ ∃ u v, Has m (r n) (s (g n)) u ∧ Has m (r n) (s (g n)) v ∧ s n = .made u v)
    (fill : ∀ n j, j < m → r (n+1) j = s n ∨ Has m (r n) (s (g n)) (r (n+1) j))
    (once : ∀ a b, s a = s b → (∀ i, s a ≠ .start i) → a = b) : ∃ x, XY x ∧ Allowed mean2 B2 x ∧ ∀ n, s n ≠ x := by
  apply Classical.byContradiction; intro no
  have all : ∀ x, XY x → Allowed mean2 B2 x → ∃ n, s n = x := fun x a b => Classical.byContradiction (fun c => no ⟨x, a, b, fun n e => c ⟨n, e⟩⟩)
  have mono : ∀ a k, g a ≤ g (a + k) := by intro a k; induction k with | zero => exact Nat.le_refl _ | succ k ih => exact Nat.le_trans ih (fwd _)
  -- all places but one are left behind, or never reached
  have away : ∃ c, ∀ p, p ≠ c → ∃ T, ∀ n, T ≤ n → g n ≠ p := by
    have alt : ∀ p, (∃ T, ∀ n, T ≤ n → g n ≠ p) ∨ ∃ T, ∀ n, T ≤ n → g n = p := by
      intro p; by_cases h : ∃ n, p < g n
      · obtain ⟨a, h⟩ := h; refine .inl ⟨a, fun n hn => ?_⟩; obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn; have := mono a k; omega
      · have h : ∀ n, g n ≤ p := fun n => Nat.le_of_not_lt (fun c => h ⟨n, c⟩)
        by_cases q : ∃ n, g n = p
        · obtain ⟨a, q⟩ := q; refine .inr ⟨a, fun n hn => ?_⟩; obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn; have := mono a k; have := h (a + k); omega
        · exact .inl ⟨0, fun n _ e => q ⟨n, e⟩⟩
    by_cases h : ∃ c T, ∀ n, T ≤ n → g n = c
    · obtain ⟨c, T, h⟩ := h
      refine ⟨c, fun p hp => (alt p).elim id (fun ⟨T', h'⟩ => absurd ((h' (max T T') (Nat.le_max_right _ _)).symm.trans (h _ (Nat.le_max_left _ _))) hp)⟩
    · exact ⟨0, fun p _ => (alt p).elim id (fun ⟨T, h'⟩ => absurd ⟨p, T, h'⟩ h)⟩
  obtain ⟨c, away⟩ := away
  let u : Nat → Item := lf 0
  have ex : ∀ j, ∃ p, s p = u j := fun j => all _ (lf_fact j).1.1 (lf_fact j).1.2.1
  -- a moment T after which none of m + 2 chosen things comes back to the mark (but for the one at place c) or is made again
  have late : ∀ k, ∃ T, ∀ j, j < k → ∀ p, s p = u j → p ≠ c → ∀ n, T ≤ n → g n ≠ p ∧ p < n := by
    intro k; induction k with
    | zero => exact ⟨0, fun j h => absurd h (Nat.not_lt_zero _)⟩
    | succ k ih =>
      obtain ⟨T, h⟩ := ih; obtain ⟨p, hp⟩ := ex k
      by_cases q : p = c
      · refine ⟨T, fun j hj p' hp' hc => ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hj with l | l
        · exact h j l p' hp' hc
        · subst l; exact absurd ((once p' p (hp'.trans hp.symm) (fun i e => lf_made' 0 j i (hp'.symm.trans e))).trans q) hc
      · obtain ⟨T', h'⟩ := away p q
        refine ⟨max T (max T' (p+1)), fun j hj p' hp' hc n hn => ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hj with l | l
        · exact h j l p' hp' hc n (by omega)
        · subst l; have e := once p' p (hp'.trans hp.symm) (fun i e => lf_made' 0 j i (hp'.symm.trans e)); subst e; exact ⟨h' n (by omega), by omega⟩
  obtain ⟨T, late⟩ := late (m+2)
  have inj : ∀ a i j, lf a i = lf a j → i = j := fun a i j e => by rw [← Finite.num_lf a i, e, Finite.num_lf]
  -- one of them is in no hand at T
  have lost : ∃ j, j < m+2 ∧ u j ≠ s c ∧ ∀ i, i < m → r T i ≠ u j := by
    apply Classical.byContradiction; intro no
    have := Finite.fits ((List.range (m+2)).map u) (s c :: (List.range m).map (r T)) (nodup_map (fun a b h e => h (inj 0 a b e)) (List.nodup_range _)) (fun x hx => by
      obtain ⟨j, hj, e⟩ := List.mem_map.mp hx; subst e
      apply Classical.byContradiction; intro q
      exact no ⟨j, List.mem_range.mp hj, fun e => q (e ▸ List.mem_cons_self _ _), fun i hi e => q (List.mem_cons_of_mem _ (List.mem_map.mpr ⟨i, List.mem_range.mpr hi, e⟩))⟩)
    simp at this
  obtain ⟨j, hj, hc, hr⟩ := lost
  obtain ⟨p, hp⟩ := ex j
  have pc : p ≠ c := fun e => hc (by rw [← hp, e])
  have ns : ∀ i, u j ≠ .start i := lf_made' 0 j
  have uniq : ∀ q, s q = u j → q = p := fun q e => once q p (e.trans hp.symm) (fun i h => ns i (e.symm.trans h))
  -- so it is never at hand again
  have gone : ∀ k, ∀ i, i < m → r (T+k) i ≠ u j := by
    intro k; induction k with
    | zero => exact hr
    | succ k ih =>
      intro i hi e
      have lt := late j hj p hp pc (T+k) (by omega)
      rcases fill (T+k) i hi with h | ⟨a, h⟩ | ⟨a, ha, h⟩ | h
      · have := uniq _ (h.symm.trans e); omega
      · exact ns a (e.symm.trans h)
      · exact ih a ha (h.symm.trans e)
      · exact lt.1 (uniq _ (h.symm.trans e))
  have never : ∀ n, T ≤ n → ∀ v, s n ≠ .made (u j) v := by
    intro n hn v e; obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
    have lt := late j hj p hp pc (T+k) (by omega)
    rcases act (T+k) with ⟨i, h⟩ | ⟨a, b, ha, _, h⟩
    · rw [e] at h; cases h
    · rw [e] at h; injection h with h1 _
      rcases ha with ⟨i, q⟩ | ⟨i, hi, q⟩ | q
      · exact ns i (h1.trans q)
      · exact gone k i hi (q.symm.trans h1.symm)
      · exact lt.1 (uniq _ (q.symm.trans h1.symm))
  -- but it has more partners than moments before T
  have tm : ∀ i, ∃ n, s n = .made (u j) (lf 1 i) := fun i => all _ ⟨(lf_fact j).1.1, (lf_fact i).2.1⟩ ⟨(lf_fact j).1.2.1, (lf_fact i).2.2.1, by show B2 (mean2 (lf 0 j)) (mean2 (lf 1 i)) = true; rw [(lf_fact j).1.2.2, (lf_fact i).2.2.2]; rfl⟩
  let τ : Nat → Nat := fun i => Classical.choose (tm i)
  have hτ : ∀ i, s (τ i) = .made (u j) (lf 1 i) := fun i => Classical.choose_spec (tm i)
  have := Finite.fits ((List.range (T+1)).map τ) (List.range T) (nodup_map (fun a b h e => h (by have q := hτ a; rw [e, hτ b] at q; injection q with _ q; exact (inj 1 b a q).symm)) (List.nodup_range _)) (fun x hx => by
    obtain ⟨i, _, e⟩ := List.mem_map.mp hx; subst e
    exact List.mem_range.mpr (Nat.lt_of_not_le (fun h => never _ h _ (hτ i))))
  simp at this; omega
/-! ## 11. Two marks make nothing twice -/
def pl (b i : Nat) : Item := (Past.kept b).getD i Finite.X
theorem origin : ∀ b u v, .made u v ∈ Past.kept b → ∃ i j, i < b ∧ j < b ∧ pl b i = u ∧ pl b j = v := by
  intro b; induction b with
  | zero => intro u v h; simp [Past.kept, Finite.X, Finite.Y] at h
  | succ b ih =>
    intro u v h
    have up : ∀ i, i ≤ b → pl (b+1) i = pl b i := fun i hi => Past.place_kept (Nat.le_succ b) (Nat.lt_of_le_of_lt hi (Past.long b))
    rcases List.mem_append.mp h with h | h
    · obtain ⟨i, j, hi, hj, e1, e2⟩ := ih u v h; exact ⟨i, j, by omega, by omega, by rw [up i (by omega), e1], by rw [up j (by omega), e2]⟩
    · obtain ⟨a, ha, h⟩ := List.mem_flatMap.mp h; have ha := List.mem_range.mp ha
      obtain ⟨_, e | e⟩ := Past.mem_pairs h <;> injection e with e1 e2
      · exact ⟨a, b, by omega, by omega, by rw [up a (by omega), e1]; rfl, by rw [up b (Nat.le_refl b), e2]; rfl⟩
      · exact ⟨b, a, by omega, by omega, by rw [up b (Nat.le_refl b), e1]; rfl, by rw [up a (by omega), e2]; rfl⟩
theorem pl_inj {b i j : Nat} (nd : (Past.kept b).Nodup) (hi : i < (Past.kept b).length) (hj : j < (Past.kept b).length) (e : pl b i = pl b j) : i = j := by
  unfold pl at e; rw [Past.getD_get _ _ hi, Past.getD_get _ _ hj] at e
  have p := List.pairwise_iff_getElem.mp nd
  rcases Nat.lt_trichotomy i j with l | l | l
  · exact absurd e (p i j hi hj l)
  · exact l
  · exact absurd e.symm (p j i hj hi l)
/-- **In the run of the two marks nothing is made twice.** -/
theorem kept_once : ∀ b, (Past.kept b).Nodup := by
  intro b; induction b with
  | zero => decide
  | succ b nd =>
    have lb := Past.long b
    have inj : ∀ i j, i ≤ b → j ≤ b → pl b i = pl b j → i = j := fun i j hi hj e => pl_inj nd (by omega) (by omega) e
    refine List.pairwise_append.mpr ⟨nd, ?_, fun x hx y hy e => ?_⟩
    · have go : ∀ n, n ≤ b → ((List.range n).flatMap (fun a => Past.pairs (Past.kept b) a b)).Nodup := by
        intro n; induction n with
        | zero => intro _; exact List.nodup_nil
        | succ n ih =>
          intro hn; rw [List.range_succ, List.flatMap_append]
          refine List.pairwise_append.mpr ⟨ih (by omega), ?_, fun x hx y hy e => ?_⟩
          · simp only [List.flatMap_cons, List.flatMap_nil, List.append_nil]; unfold Past.pairs; split
            · refine List.nodup_cons.mpr ⟨fun h => ?_, List.nodup_cons.mpr ⟨List.not_mem_nil _, List.nodup_nil⟩⟩
              have h := List.mem_singleton.mp h; injection h with h1 _
              have := inj n b (by omega) (Nat.le_refl b) h1; omega
            · exact List.nodup_nil
          · subst e
            simp only [List.flatMap_cons, List.flatMap_nil, List.append_nil] at hy
            obtain ⟨a, ha, hx⟩ := List.mem_flatMap.mp hx; have ha := List.mem_range.mp ha
            obtain ⟨_, e | e⟩ := Past.mem_pairs hx <;> obtain ⟨_, e' | e'⟩ := Past.mem_pairs hy <;> rw [e] at e' <;> injection e' with h1 h2
            · have := inj a n (by omega) (by omega) h1; omega
            · have := inj a b (by omega) (by omega) h1; omega
            · have := inj a b (by omega) (by omega) h2; omega
            · have := inj a n (by omega) (by omega) h2; omega
      exact go b (Nat.le_refl b)
    · subst e
      obtain ⟨a, ha, hy⟩ := List.mem_flatMap.mp hy; have ha := List.mem_range.mp ha
      obtain ⟨_, e | e⟩ := Past.mem_pairs hy <;> subst e <;> obtain ⟨i, j, hi, hj, h1, h2⟩ := origin b _ _ hx
      · have := inj j b (by omega) (Nat.le_refl b) h2; omega
      · have := inj i b (by omega) (Nat.le_refl b) h1; omega
#print axioms makes_all
#print axioms one_mark
#print axioms no_hand_misses
#print axioms both_allowed
#print axioms once_each_misses
#print axioms kept_once
end One
