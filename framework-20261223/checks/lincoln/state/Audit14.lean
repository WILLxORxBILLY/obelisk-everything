/- Audit 14: checks on State.lean and Own.lean. Lean 4.15.0 core, no `sorry`. Written by the auditor. -/
import State
import Own
namespace Audit14
open Bit Start State Own
variable {V σ : Type} {add : V → V → V} {B : V → V → Bool}

/-! ## 1. F22's state, with F21's own condition: "∀t ranges over *admitted* continuations". What is admitted is A1, the law itself. -/
/-- a continuation the law itself admits -/
def CanL (here : σ → Prop) (B : V → V → Bool) (act : (V → σ) → V × V → V → σ) (L : Law V σ) : (V → σ) → List (V × V) → Prop
  | _, [] => True
  | s, p :: t => (here (s p.1) ∧ here (s p.2) ∧ B p.1 p.2 = true ∧ L s p.1 p.2 = true) ∧ CanL here B act L (act s p) t
/-- same futures: the same admitted continuations, and the same view after each of them. The view is still "which meanings are present". -/
def SameOwn (here : σ → Prop) (B : V → V → Bool) (act : (V → σ) → V × V → V → σ) (L : Law V σ) (s s' : V → σ) : Prop :=
  ∀ t, (CanL here B act L s t ↔ CanL here B act L s' t) ∧ (CanL here B act L s t → Seen here (go act s t) = Seen here (go act s' t))
/-- **Then every law reads its own present state only.** (The one condition: it says yes only to other pairs that are present.) So decision 4, with that state, excludes nothing. -/
theorem every_law_reads_its_state (here : σ → Prop) (act : (V → σ) → V × V → V → σ) (L : Law V σ)
    (only : ∀ s u v, L s u v = true → here (s u) ∧ here (s v) ∧ B u v = true) (s s' : V → σ) (h : SameOwn here B act L s s') : L s = L s' := by
  funext u v
  have k := (h [(u, v)]).1
  apply Bool.eq_iff_iff.mpr
  constructor
  · intro l; have o := only s u v l; exact (k.mp ⟨⟨o.1, o.2.1, o.2.2, l⟩, trivial⟩).1.2.2.2
  · intro l; have o := only s' u v l; exact (k.mpr ⟨⟨o.1, o.2.1, o.2.2, l⟩, trivial⟩).1.2.2.2

/-! ## 2. "Only the rarest pairs act": it meets all five premises with that state, and breaks the conclusion. -/
def pos : Nat → Prop := fun n => 0 < n
def Ok (B : V → V → Bool) (s : V → Nat) (p q : V) : Prop := 0 < s p ∧ 0 < s q ∧ B p q = true
def Rare (B : V → V → Bool) (s : V → Nat) (u v : V) : Prop := Ok B s u v ∧ ∀ p q, Ok B s p q → s u + s v ≤ s p + s q
noncomputable def rarest (B : V → V → Bool) : Law V Nat := fun s u v => @decide (Rare B s u v) (Classical.propDecidable _)
theorem rarest_iff (s : V → Nat) (u v : V) : rarest B s u v = true ↔ Rare B s u v := ⟨@of_decide_eq_true _ (Classical.propDecidable _), @decide_eq_true _ (Classical.propDecidable _)⟩
theorem rarest_only (s : V → Nat) (u v : V) (l : rarest B s u v = true) : 0 < s u ∧ 0 < s v ∧ B u v = true := ((rarest_iff s u v).mp l).1
theorem rarest_nameless (R : Rules add B) : Nameless add B (rarest B) := by
  intro a s u v
  have ok : ∀ p q, Ok B (fun x => s (turn add B a x)) p q ↔ Ok B s (turn add B a p) (turn add B a q) := fun p q => by unfold Ok; rw [turn_keeps R]
  apply Bool.eq_iff_iff.mpr; rw [rarest_iff, rarest_iff]
  constructor
  · rintro ⟨h, m⟩
    refine ⟨by have := (ok _ _).mp h; rwa [turn_twice R, turn_twice R] at this, fun p q o => ?_⟩
    have := m (turn add B a p) (turn add B a q) ((ok _ _).mpr (by rwa [turn_twice R, turn_twice R]))
    simpa only [turn_twice R] using this
  · rintro ⟨h, m⟩
    refine ⟨(ok _ _).mpr (by rwa [turn_twice R, turn_twice R]), fun p q o => ?_⟩
    simpa only [turn_twice R] using m _ _ ((ok _ _).mp o)
theorem rarest_starts : Starts pos B (rarest B) := by
  intro s ⟨u, v, hu, hv, uv⟩
  have go : ∀ n p q, s p + s q ≤ n → Ok B s p q → ∃ x y, Ok B s x y ∧ ∀ p q, Ok B s p q → s x + s y ≤ s p + s q := by
    intro n; induction n with
    | zero => intro p q le o; have := o.1; omega
    | succ n ih =>
      intro p q le o
      by_cases h : ∃ p' q', Ok B s p' q' ∧ s p' + s q' < s p + s q
      · obtain ⟨p', q', o', lt⟩ := h; exact ih p' q' (by omega) o'
      · exact ⟨p, q, o, fun p' q' o' => by
          rcases Nat.lt_or_ge (s p' + s q') (s p + s q) with k | k
          · exact absurd ⟨p', q', o', k⟩ h
          · exact k⟩
  obtain ⟨x, y, o, m⟩ := go _ u v (Nat.le_refl _) ⟨hu, hv, uv⟩
  exact ⟨x, y, o.1, o.2.1, o.2.2, (rarest_iff _ _ _).mpr ⟨o, m⟩⟩

/-! one pair, written out -/
abbrev W := Bool × Bool
instance (p : W → Prop) [DecidablePred p] : Decidable (∀ x, p x) :=
  decidable_of_iff (p (false,false) ∧ p (true,false) ∧ p (false,true) ∧ p (true,true))
    ⟨fun ⟨a,b,c,d⟩ x => by rcases x with ⟨x, y⟩; cases x <;> cases y <;> assumption, fun h => ⟨h _, h _, h _, h _⟩⟩
def ad (u v : W) : W := (xor u.1 v.1, xor u.2 v.2)
def C (u v : W) : Bool := xor (u.1 && v.2) (u.2 && v.1)
theorem rules : Rules ad C := ⟨by decide, by decide, by decide, by decide, by decide, by decide⟩
def x : W := (true, false)
def y : W := (false, true)
def z : W := (true, true)
def T (u : W) : Prop := u ≠ (false, false)
instance : DecidablePred T := fun u => inferInstanceAs (Decidable (u ≠ _))
theorem closed : Closed ad C T := by unfold Closed T; decide
theorem hangs : Hangs C T := by
  intro P s u v hu hv pu
  by_cases e : u = v
  · rw [← e]; exact pu
  · have k : ∀ u v : W, u ≠ (false,false) → v ≠ (false,false) → u ≠ v → C u v = true := by decide
    exact s u v hu hv (k u v hu hv e) pu
/-- counts x : 1, y : 1, x + y : 2 -/
def c112 : W → Nat := fun u => if u = x then 1 else if u = y then 1 else if u = z then 2 else 0
def c110 : W → Nat := fun u => if u = x then 1 else if u = y then 1 else 0
def c111 : W → Nat := fun u => if u = x then 1 else if u = y then 1 else if u = z then 1 else 0
theorem present : ∀ w, pos (c112 w) ↔ T w := by unfold pos; decide
/-- it is reached from F2's least start by two acts the law itself allows: (x, y), then (y, x) -/
theorem reached : (rarest C c110 x y = true) ∧ State.many ad c110 (x, y) = c111 ∧ (rarest C c111 y x = true) ∧ State.many ad c111 (y, x) = c112 := by
  refine ⟨(rarest_iff _ _ _).mpr ⟨by unfold Ok; decide, fun p q => ?_⟩, by funext w; revert w; decide, (rarest_iff _ _ _).mpr ⟨by unfold Ok; decide, fun p q => ?_⟩, by funext w; revert w; decide⟩
  · revert p q; unfold Ok; decide
  · revert p q; unfold Ok; decide
/-- **There x and x + y are other and present, and the law says no.** -/
theorem refused : rarest C c112 x z = false := by
  cases h : rarest C c112 x z
  · rfl
  · exact absurd (((rarest_iff _ _ _).mp h).2 x y (by unfold Ok; decide)) (by decide)
/-- so START's result 4 fails when F22's state is taken over the continuations the law admits -/
theorem one_law_fails_with_own_state : Nameless ad C (rarest C) ∧ Adds pos ad (State.many ad) ∧ (∀ s s', SameOwn pos C (State.many ad) (rarest C) s s' → rarest C s = rarest C s') ∧ Starts pos C (rarest C)
    ∧ Closed ad C T ∧ Hangs C T ∧ (∀ w, pos (c112 w) ↔ T w) ∧ T x ∧ T z ∧ C x z = true ∧ rarest C c112 x z = false :=
  ⟨rarest_nameless rules, State.many_adds, fun s s' => every_law_reads_its_state pos (State.many ad) (rarest C) (fun s u v l => rarest_only s u v l) s s', rarest_starts,
   closed, hangs, present, by unfold T; decide, by unfold T; decide, by decide, refused⟩

/-! ## 3. Result 3 holds for every view that an act updates by itself: it returns the view that was put in. -/
theorem state_is_the_view {Q : Type} (here : σ → Prop) (act : (V → σ) → V × V → V → σ) (view : (V → σ) → Q) (nxt : Q → V × V → Q) (up : ∀ s p, view (act s p) = nxt (view s) p)
    (sees : ∀ s s', view s = view s' → ∀ w, here (s w) ↔ here (s' w)) (s s' : V → σ) :
    (∀ t, (Can here B act s t ↔ Can here B act s' t) ∧ view (go act s t) = view (go act s' t)) ↔ view s = view s' := by
  constructor
  · intro h; exact (h []).2
  · intro h t
    induction t generalizing s s' with
    | nil => exact ⟨Iff.rfl, h⟩
    | cons p t ih =>
      have k := ih (act s p) (act s' p) (by rw [up, up, h])
      have e := sees s s' h
      exact ⟨by show (_ ∧ _) ↔ (_ ∧ _); rw [e, e, k.1], k.2⟩
/-- for example: with the counts as the view, the state is the counts -/
theorem counts_state [DecidableEq V] (s s' : V → Nat) :
    (∀ t, (Can pos B (State.many add) s t ↔ Can pos B (State.many add) s' t) ∧ go (State.many add) s t = go (State.many add) s' t) ↔ s = s' :=
  state_is_the_view pos (State.many add) (fun s => s) (State.many add) (fun _ _ => rfl) (fun _ _ h w => by have h := congrFun h w; simp only at h; rw [h]) s s'

/-! ## 3b. The view is idle; `Can` does the work. Drop the view: what can be done from a world already fixes which meanings with an other partner are present, and nothing about how many. -/
def Active (here : σ → Prop) (B : V → V → Bool) (s : V → σ) (w : V) : Prop := here (s w) ∧ ∃ r, here (s r) ∧ B w r = true
theorem no_view_needed (R : Rules add B) (here : σ → Prop) (act : (V → σ) → V × V → V → σ) (ade : Adds here add act) (s s' : V → σ) :
    (∀ t, Can here B act s t ↔ Can here B act s' t) ↔ (∀ w, Active here B s w ↔ Active here B s' w) := by
  constructor
  · intro h w
    have one : ∀ a b, (here (s a) ∧ here (s b) ∧ B a b = true) ↔ (here (s' a) ∧ here (s' b) ∧ B a b = true) := fun a b => by
      have k := h [(a, b)]
      exact ⟨fun x => (k.mp ⟨x, trivial⟩).1, fun x => (k.mpr ⟨x, trivial⟩).1⟩
    constructor
    · rintro ⟨a, r, b, c⟩; have k := (one w r).mp ⟨a, b, c⟩; exact ⟨k.1, r, k.2.1, k.2.2⟩
    · rintro ⟨a, r, b, c⟩; have k := (one w r).mpr ⟨a, b, c⟩; exact ⟨k.1, r, k.2.1, k.2.2⟩
  · intro h t
    have grow : ∀ (s : V → σ) (p : V × V), here (s p.1) → here (s p.2) → B p.1 p.2 = true → ∀ w, Active here B (act s p) w ↔ Active here B s w ∨ w = add p.1 p.2 := by
      intro s p hu hv uv w
      obtain ⟨vu, uz, vz, zu, zv⟩ := reads R uv
      constructor
      · rintro ⟨a, r, b, c⟩
        rcases (ade s p w).mp a with a | a
        · refine .inl ⟨a, ?_⟩
          rcases (ade s p r).mp b with b | b
          · exact ⟨r, b, c⟩
          · rw [b, R.addR] at c
            cases k : B w p.1
            · rw [k] at c; exact ⟨p.2, hv, by simpa using c⟩
            · exact ⟨p.1, hu, k⟩
        · exact .inr a
      · rintro (⟨a, r, b, c⟩ | e)
        · exact ⟨(ade s p w).mpr (.inl a), r, (ade s p r).mpr (.inl b), c⟩
        · rw [e]; exact ⟨(ade s p _).mpr (.inr rfl), p.1, (ade s p _).mpr (.inl hu), zu⟩
    have pair : ∀ (s s' : V → σ), (∀ w, Active here B s w ↔ Active here B s' w) → ∀ a b, here (s a) ∧ here (s b) ∧ B a b = true → here (s' a) ∧ here (s' b) ∧ B a b = true := fun s s' h a b ⟨x, y, c⟩ =>
      ⟨((h a).mp ⟨x, b, y, c⟩).1, ((h b).mp ⟨y, a, x, by rw [R.sym]; exact c⟩).1, c⟩
    induction t generalizing s s' with
    | nil => exact Iff.rfl
    | cons p t ih =>
      constructor
      · rintro ⟨o, k⟩
        have o' := pair s s' h _ _ o
        exact ⟨o', (ih (act s p) (act s' p) (fun w => by rw [grow s p o.1 o.2.1 o.2.2, grow s' p o'.1 o'.2.1 o'.2.2, h])).mp k⟩
      · rintro ⟨o, k⟩
        have o' := pair s' s (fun w => (h w).symm) _ _ o
        exact ⟨o', (ih (act s p) (act s' p) (fun w => by rw [grow s p o'.1 o'.2.1 o'.2.2, grow s' p o.1 o.2.1 o.2.2, h])).mpr k⟩

/-! ## 4. At a closed world, premise 1 and the conclusion are one statement (given the other premises). -/
theorem premise_is_conclusion (R : Rules add B) {T : V → Prop} (c : Closed add B T) (h : Hangs B T) (L : Law V Prop) (n : Nameless add B L) {u v : V} (hu : T u) (hv : T v) (uv : B u v = true) :
    (∃ p q, T p ∧ T q ∧ B p q = true ∧ L T p q = true) ↔ (∀ p q, T p → T q → B p q = true → L T p q = true) := by
  constructor
  · rintro ⟨p, q, hp, hq, pq, l⟩ a b ha hb ab
    exact forced_for_ever R c h L n hp hq pq l 0 a b ha hb ab
  · exact fun k => ⟨u, v, hu, hv, uv, k u v hu hv uv⟩

/-! ## 5. Repair of result 4: other items silent to the pairs (0 among them) may be present. Ask only that all other pairs lie in one part. -/
def Joined (B : V → V → Bool) (S : V → Prop) (u x : V) : Prop := ∀ P : V → Prop, (∀ a b, S a → S b → B a b = true → P a → P b) → P u → P x
theorem one_law_one_part (R : Rules add B) (here : σ → Prop) (act : (V → σ) → V × V → V → σ) (ade : Adds here add act) (L : Law V σ)
    (n : Nameless add B L) (d4 : ReadsState here B act L) (d1 : Starts here B L)
    {T : V → Prop} (c : Closed add B T) (one : ∀ p q a b, T p → T q → T a → T b → B p q = true → B a b = true → Joined B T p a) (s : V → σ) (e : ∀ w, here (s w) ↔ T w)
    {a b : V} (ha : T a) (hb : T b) (ab : B a b = true) : L s a b = true := by
  obtain ⟨p, q, hp, hq, pq, l⟩ := d1 s ⟨a, b, (e a).mpr ha, (e b).mpr hb, ab⟩
  have hp := (e p).mp hp; have hq := (e q).mp hq
  have inv : ∀ g u v, T g → T u → T v → (L s (turn add B g u) (turn add B g v) = true ↔ L s u v = true) := by
    intro g u v hg _ _
    have w : L (fun z => s (turn add B g z)) = L s := d4 _ _ ((state_is_which here act ade _ _).mpr (by
      funext z; apply propext; show here (s (turn add B g z)) ↔ here (s z); rw [e, e]
      exact ⟨fun k => by have := turn_stays c R hg k; rw [turn_twice R] at this; exact this, turn_stays c R hg⟩))
    have k := n g s u v; rw [w] at k; rw [k]
  have step := one p q a b hp hq ha hb pq ab (fun z => ∀ w, T w → B z w = true → L s z w = true)
    (fun u v hu hv uv pu w hw vw => partners_alike R c (fun p r => L s p r = true) inv hv hu hw (by rw [R.sym]; exact uv) vw (Bit.flip R c (fun p r => L s p r = true) inv hu hv uv (pu v hv uv)))
    (fun w hw pw => partners_alike R c (fun p r => L s p r = true) inv hp hq hw pq pw l)
  exact step b hb ab

/-! ## 6. OWN.md -/
/-- **its premise 4 and its conclusion are one statement** (given its premises 1 to 3) -/
theorem four_is_the_conclusion (R : Rules add B) {u v s : V} (uv : B u v = true) (sil : ∀ w, B w s = false) (L : (V → Prop) → V → V → Prop) (o : OwnProbes B L) :
    (ActsAt B L (two u v) ∧ ActsAt B L (three add u v) ∧ ActsAt B L (plus (two u v) s) ∧ ActsAt B L (plus (three add u v) s)) ↔ (∀ M x y, B x y = true → L M x y) :=
  ⟨fun ⟨a, b, c, d⟩ => four_starts R uv sil L o a b c d,
   fun k => ⟨⟨u, v, .inl rfl, .inr rfl, uv, k _ _ _ uv⟩, ⟨u, v, .inl rfl, .inr (.inl rfl), uv, k _ _ _ uv⟩, ⟨u, v, .inl (.inl rfl), .inl (.inr rfl), uv, k _ _ _ uv⟩, ⟨u, v, .inl (.inl rfl), .inl (.inr (.inl rfl)), uv, k _ _ _ uv⟩⟩⟩
/-- "act unless something silent to both is there" -/
def noSilent (B : V → V → Bool) : (V → Prop) → V → V → Prop := fun M p q => ¬ Neither B M p q
/-- **"One plain question" is not enough.** This law meets premises 1 to 3, acts at x, y and at x, y, x + y (on every other pair there), and does nothing at all once a bystander is present. -/
theorem yes_at_three_is_not_enough (R : Rules add B) {u v s : V} (uv : B u v = true) (sil : ∀ w, B w s = false) :
    OwnProbes B (noSilent B) ∧ ActsAt B (noSilent B) (two u v) ∧ ActsAt B (noSilent B) (three add u v) ∧ ¬ ActsAt B (noSilent B) (plus (two u v) s) ∧ ¬ ActsAt B (noSilent B) (plus (three add u v) s) := by
  obtain ⟨vu, uz, vz, zu, zv⟩ := reads R uv
  refine ⟨⟨fun _ b => ¬ b, fun _ _ _ _ => Iff.rfl⟩, ⟨u, v, .inl rfl, .inr rfl, uv, ?_⟩, ⟨u, v, .inl rfl, .inr (.inl rfl), uv, ?_⟩, ?_, ?_⟩
  · rintro ⟨w, h | h, a, b⟩ <;> subst h
    · rw [vu] at b; cases b
    · rw [uv] at a; cases a
  · rintro ⟨w, h | h | h, a, b⟩ <;> subst h
    · rw [vu] at b; cases b
    · rw [uv] at a; cases a
    · rw [uz] at a; cases a
  · rintro ⟨p, q, _, _, _, l⟩; exact l ⟨s, .inr rfl, sil p, sil q⟩
  · rintro ⟨p, q, _, _, _, l⟩; exact l ⟨s, .inr rfl, sil p, sil q⟩
/-- **`noCopy` is not a law of OWN's kind** as soon as something that is not 0 is silent to the pair: a, b, a+b and a, b, a+b+c look the same to a's and b's queries, and `noCopy` answers differently. -/
def noCopyP (add : V → V → V) : (V → Prop) → V → V → Prop := fun M p q => ¬ M (add p q)
theorem noCopy_is_not_own (R : Rules add B) {a b c w : V} (ab : B a b = true) (ac : B a c = false) (bc : B b c = false) (wc : B w c = true) : ¬ OwnProbes B (noCopyP add) := by
  rintro ⟨f, h⟩
  obtain ⟨ba, az, bz, za, zb⟩ := reads R ab
  have l : ∀ p q r, B (add p q) r = xor (B p r) (B q r) := fun p q r => by rw [R.sym, R.addR, R.sym r p, R.sym r q]
  let d := add (add a b) c
  have ad' : B a d = true := by show B a (add (add a b) c) = true; rw [R.addR, az, ac]; rfl
  have bd : B b d = true := by show B b (add (add a b) c) = true; rw [R.addR, bz, bc]; rfl
  let M : V → Prop := fun w => w = a ∨ w = b ∨ w = d
  have h1 := h (three add a b) a b ab
  have h2 := h M a b ab
  have y1 : Both B (three add a b) a b = True := propext ⟨fun _ => trivial, fun _ => ⟨_, .inr (.inr rfl), az, bz⟩⟩
  have y2 : Both B M a b = True := propext ⟨fun _ => trivial, fun _ => ⟨_, .inr (.inr rfl), ad', bd⟩⟩
  have n1 : Neither B (three add a b) a b = False := propext ⟨by rintro ⟨w, k | k | k, p, q⟩ <;> subst k <;> simp_all, False.elim⟩
  have n2' : ¬ Neither B M a b := by
    rintro ⟨w, k | k | k, p, q⟩
    · subst k; rw [ba] at q; cases q
    · subst k; rw [ab] at p; cases p
    · subst k; rw [ad'] at p; cases p
  have n2 : Neither B M a b = False := propext ⟨n2', False.elim⟩
  rw [y1, n1] at h1; rw [y2, n2] at h2
  have no : ¬ noCopyP add (three add a b) a b := fun k => k (.inr (.inr rfl))
  have yes : noCopyP add M a b := by
    rintro (k | k | k)
    · rw [k, R.silent] at az; cases az
    · rw [k, R.silent] at bz; cases bz
    · have e : B w (add a b) = B w d := by rw [← k]
      rw [show B w d = xor (B w (add a b)) (B w c) from R.addR _ _ _, wc] at e
      cases q : B w (add a b) <;> rw [q] at e <;> cases e
  exact no (h1.mpr (h2.mp yes))
/-- F2's symmetry: asking a present w by the pair's two queries is asking the pair by w's one query. So "no third anchor" and "every present item as a probe" pull apart only in words. -/
theorem probe_is_anchor (R : Rules add B) (M : V → Prop) (u v : V) : Both B M u v ↔ ∃ w, M w ∧ B w u = true ∧ B w v = true := by
  unfold Both; simp only [R.sym u, R.sym v]

#print axioms every_law_reads_its_state
#print axioms one_law_fails_with_own_state
#print axioms reached
#print axioms state_is_the_view
#print axioms counts_state
#print axioms no_view_needed
#print axioms premise_is_conclusion
#print axioms one_law_one_part
#print axioms four_is_the_conclusion
#print axioms yes_at_three_is_not_enough
#print axioms noCopy_is_not_own
#print axioms probe_is_anchor
end Audit14
