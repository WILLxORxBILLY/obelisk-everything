/-
Audit21.lean -- audit of TwoForward.lean (round 21). Lean 4.15.0, core only. No `sorry`. Imports TwoForward.
1. `hands_are_marks`    any finite mind with marks J that only go forward and hands K: the hands can go. Each hand becomes one more copy of the marks, (|K| + 1) · |J| marks in all.
                        So one mark and k hands become k + 1 marks. For any things, any start, anything told of a thing, any things always at hand. The lists are the same, both ways.
2. `second_must_act`    if the second mark may only read and never be a maker, something allowed is never made.
3. `one_mark_misses`    one mark and no hand, in the same terms: something allowed is never made. So two is the least number, when x and y are always at hand.
4. `three_marks_miss`   if x and y are NOT always at hand, three marks that only go forward are not enough, whatever steers them. 5. `four_marks_do`: four are.
-/
import TwoForward
namespace Audit21
open One (Fine)
/-! ## 1. Hands are marks -/
section General
variable {I C A J K Q : Type}
/-- what a mind can point at: a thing always at hand, the thing in a hand, the thing at a mark -/
inductive W (A J K : Type) | start (a : A) | held (i : K) | here (j : J)
/-- what a mind says: next state; which pairs act; which marks go on by one (the others wait); which hands take the thing at which mark -/
structure Step (A J K Q : Type) where
  q : Q
  acts : List (W A J K × W A J K)
  go : J → Bool
  take : K → Option J
/-- it is told its state and what is told of the things at the marks. Nothing else: not what is in a hand, not whether two marks are at one place. -/
structure Mind (C A J K Q : Type) where
  start : Q
  next : Q → (J → C) → Step A J K Q
structure World (I J K Q : Type) where
  q : Q
  hand : K → I
  list : List I
  place : J → Nat
variable (tell : I → C) (val : A → I) (make : I → I → List I) (s : I) (S : List I)
def thing (h : K → I) (u : J → I) : W A J K → I | .start a => val a | .held i => h i | .here j => u j
def On (L : List I) (p : J → Nat) : Prop := ∀ j, p j < L.length
def see (L : List I) (p : J → Nat) : J → I := fun j => (L[p j]?).getD s
def adv (go : J → Bool) (p : J → Nat) : J → Nat := fun j => if go j then p j + 1 else p j
def says (M : Mind C A J K Q) (w : World I J K Q) : Step A J K Q := M.next w.q fun j => tell (see s w.list w.place j)
open Classical in
/-- One tick. If a mark is past the end of the list, all wait. What is made goes to the end of the list. No mark goes back. -/
noncomputable def tick (M : Mind C A J K Q) (w : World I J K Q) : World I J K Q :=
  if On w.list w.place then
    ⟨(says tell s M w).q, fun i => match (says tell s M w).take i with | some j => see s w.list w.place j | none => w.hand i,
      w.list ++ (says tell s M w).acts.flatMap fun p => make (thing val w.hand (see s w.list w.place) p.1) (thing val w.hand (see s w.list w.place) p.2), adv (says tell s M w).go w.place⟩
  else w
/-- all marks begin at the first thing of the list, and every hand holds it -/
noncomputable def run (M : Mind C A J K Q) : Nat → World I J K Q | 0 => ⟨M.start, fun _ => s, s :: S, fun _ => 0⟩ | n+1 => tick tell val make s M (run M n)
inductive St | idle | skip | walk
/-- the state of the mind without hands. For each hand i: c i, the state the old mind was in when hand i took last; tk i, the mark it took from; st i, whether its marks are looking for a newer place -/
structure SS (J K Q : Type) where
  first : Bool
  acted : Bool
  q : Q
  c : K → Q
  tk : K → J
  st : K → St
def conv (tk : K → J) : W A J K → W A (Option K × J) Empty | .start a => .start a | .held i => .here (some i, tk i) | .here j => .here (none, j)
/-- what the copy for hand i would do now -/
def cp (M : Mind C A J K Q) (x : SS J K Q) (m : Option K × J → C) (i : K) : Step A J K Q := M.next (x.c i) fun j => m (some i, j)
def moves (M : Mind C A J K Q) (x : SS J K Q) (m : Option K × J → C) (i : K) : Bool := match x.st i with | .idle => false | .skip => true | .walk => ((cp M x m i).take i).isNone
def st' (M : Mind C A J K Q) (x : SS J K Q) (m : Option K × J → C) (i : K) : St := match x.st i with | .idle => .idle | .skip => .walk | .walk => if ((cp M x m i).take i).isNone then .walk else .idle
def tk' (M : Mind C A J K Q) (x : SS J K Q) (m : Option K × J → C) (i : K) : J := match x.st i with | .walk => ((cp M x m i).take i).getD (x.tk i) | _ => x.tk i
open Classical in
/-- The same mind without hands. It acts as the old one does. Then, for each hand that takes, the copy marks of that hand run the old mind again from where the hand took last, until it says "take" for that hand. Then the old marks go on. -/
noncomputable def noHands (M : Mind C A J K Q) (j0 : J) : Mind C A (Option K × J) Empty (SS J K Q) where
  start := ⟨true, false, M.start, fun _ => M.start, fun _ => j0, fun _ => .idle⟩
  next x m :=
    if x.acted = false then
      ⟨{x with acted := true, st := fun i => if x.first = false ∧ ((M.next x.q fun j => m (none, j)).take i).isSome then .skip else .idle},
        (M.next x.q fun j => m (none, j)).acts.map fun p => (conv x.tk p.1, conv x.tk p.2), fun _ => false, fun _ => none⟩
    else if ∀ i, x.st i = .idle then
      ⟨{x with acted := false, first := false, q := (M.next x.q fun j => m (none, j)).q}, [], fun j => match j.1 with | none => (M.next x.q fun j => m (none, j)).go j.2 | some _ => false, fun _ => none⟩
    else
      ⟨{x with c := fun i => if moves M x m i then (cp M x m i).q else x.c i, tk := tk' M x m, st := st' M x m}, [],
        fun j => match j.1 with | none => false | some i => if moves M x m i then (cp M x m i).go j.2 else false, fun _ => none⟩

variable {tell val make s S}
theorem see_old {L N : List I} {p : J → Nat} (o : On L p) : see s (L ++ N) p = see s L p := by
  funext j; unfold see; rw [List.getElem?_append_left (o j)]
theorem on_more {L N : List I} {p : J → Nat} (o : On L p) : On (L ++ N) p := fun j => by rw [List.length_append]; exact Nat.lt_add_right _ (o j)
theorem tick_on {M : Mind C A J K Q} {w : World I J K Q} (o : On w.list w.place) : tick tell val make s M w = ⟨(says tell s M w).q, fun i => match (says tell s M w).take i with | some j => see s w.list w.place j | none => w.hand i,
      w.list ++ (says tell s M w).acts.flatMap fun p => make (thing val w.hand (see s w.list w.place) p.1) (thing val w.hand (see s w.list w.place) p.2), adv (says tell s M w).go w.place⟩ := if_pos o
theorem tick_off {M : Mind C A J K Q} {w : World I J K Q} (o : ¬ On w.list w.place) : tick tell val make s M w = w := if_neg o
theorem grows (M : Mind C A J K Q) (w : World I J K Q) : ∃ N, (tick tell val make s M w).list = w.list ++ N := by
  by_cases o : On w.list w.place
  · rw [tick_on o]; exact ⟨_, rfl⟩
  · rw [tick_off o]; exact ⟨[], (List.append_nil _).symm⟩
theorem grows_le (M : Mind C A J K Q) {t n : Nat} (h : t ≤ n) : ∃ N, (run tell val make s S M n).list = (run tell val make s S M t).list ++ N := by
  induction n with
  | zero => rw [Nat.le_zero.1 h]; exact ⟨[], (List.append_nil _).symm⟩
  | succ n ih =>
    rcases Nat.lt_or_ge t (n+1) with l | l
    · obtain ⟨N, e⟩ := ih (Nat.le_of_lt_succ l); obtain ⟨N', e'⟩ := grows (tell := tell) (val := val) (make := make) (s := s) M (run tell val make s S M n)
      exact ⟨N ++ N', by show (tick tell val make s M _).list = _; rw [e', e, List.append_assoc]⟩
    · rw [Nat.le_antisymm h l]; exact ⟨[], (List.append_nil _).symm⟩
/-- once a mark is past the end, nothing changes any more; so if they are on the list now, they always were -/
theorem live (M : Mind C A J K Q) {n : Nat} (o : On (run tell val make s S M n).list (run tell val make s S M n).place) : ∀ t, t ≤ n → On (run tell val make s S M t).list (run tell val make s S M t).place := by
  intro t h; apply Classical.byContradiction; intro no
  have : ∀ k, run tell val make s S M (t+k) = run tell val make s S M t := fun k => by
    induction k with
    | zero => rfl
    | succ k ih => show tick tell val make s M (run tell val make s S M (t+k)) = _; rw [ih]; exact tick_off no
  have e := this (n-t); rw [Nat.add_sub_cancel' h] at e; rw [e] at o; exact no o
/-- does hand i take at tick t? -/
def Takes (tell : I → C) (val : A → I) (make : I → I → List I) (s : I) (S : List I) (M : Mind C A J K Q) (t : Nat) (i : K) : Prop := On (run tell val make s S M t).list (run tell val make s S M t).place ∧ ((says tell s M (run tell val make s S M t)).take i).isNone = false
/-- the marks and the copied state of hand i are those of the old mind at tick t -/
structure At (M : Mind C A J K Q) (w : World I (Option K × J) Empty (SS J K Q)) (tell : I → C) (val : A → I) (make : I → I → List I) (s : I) (S : List I) (t : Nat) (i : K) : Prop where
  on : On (run tell val make s S M t).list (run tell val make s S M t).place
  c : w.q.c i = (run tell val make s S M t).q
  place : ∀ j, w.place (some i, j) = (run tell val make s S M t).place j
/-- hand i, just before tick n: its marks are where it took last -/
def Held (tell : I → C) (val : A → I) (make : I → I → List I) (s : I) (S : List I) (M : Mind C A J K Q) (w : World I (Option K × J) Empty (SS J K Q)) (n : Nat) (i : K) : Prop :=
  ∃ t, (t < n ∨ (t = 0 ∧ n = 0)) ∧ At M w tell val make s S t i ∧ (run tell val make s S M n).hand i = see s (run tell val make s S M t).list (run tell val make s S M t).place (w.q.tk i) ∧
    ∀ t', t < t' → t' < n → ¬ Takes tell val make s S M t' i
/-- just before tick n of the old mind -/
structure Before (tell : I → C) (val : A → I) (make : I → I → List I) (s : I) (S : List I) (M : Mind C A J K Q) (n : Nat) (w : World I (Option K × J) Empty (SS J K Q)) : Prop where
  list : w.list = (run tell val make s S M n).list
  acted : w.q.acted = false
  first : w.q.first = true ↔ n = 0
  q : w.q.q = (run tell val make s S M n).q
  place : ∀ j, w.place (none, j) = (run tell val make s S M n).place j
  held : ∀ i, Held tell val make s S M w n i
/-- the acts of tick n are done; some copies are still looking, for at most d more steps -/
structure Within (tell : I → C) (val : A → I) (make : I → I → List I) (s : I) (S : List I) (M : Mind C A J K Q) (n d : Nat) (w : World I (Option K × J) Empty (SS J K Q)) : Prop where
  list : w.list = (run tell val make s S M (n+1)).list
  acted : w.q.acted = true
  on : On (run tell val make s S M n).list (run tell val make s S M n).place
  q : w.q.q = (run tell val make s S M n).q
  place : ∀ j, w.place (none, j) = (run tell val make s S M n).place j
  held : ∀ i, (w.q.st i = .idle ∧ Held tell val make s S M w (n+1) i) ∨
    (∃ t, t < n ∧ w.q.st i = .skip ∧ At M w tell val make s S t i ∧ (∀ t', t < t' → t' < n → ¬ Takes tell val make s S M t' i) ∧ Takes tell val make s S M n i ∧ n - t < d) ∨
    (∃ t, t ≤ n ∧ w.q.st i = .walk ∧ At M w tell val make s S t i ∧ (∀ t', t ≤ t' → t' < n → ¬ Takes tell val make s S M t' i) ∧ Takes tell val make s S M n i ∧ n - t < d)
variable {M : Mind C A J K Q} {j0 : J}
/-- what the copy of hand i reads and says is what the old mind read and said at tick t -/
theorem At.says {w : World I (Option K × J) Empty (SS J K Q)} {t n : Nat} {i : K} (a : At M w tell val make s S t i) (le : t ≤ n) (l : w.list = (run tell val make s S M n).list) :
    cp M w.q (fun j => tell (see s w.list w.place j)) i = Audit21.says tell s M (run tell val make s S M t) := by
  obtain ⟨N, e⟩ := grows_le (tell := tell) (val := val) (make := make) (s := s) (S := S) M le
  unfold cp Audit21.says; rw [a.c]; congr 1; funext j
  have : see s w.list w.place (some i, j) = see s (run tell val make s S M t).list (run tell val make s S M t).place j := by
    rw [← see_old (N := N) a.on, ← e, ← l]; unfold see; rw [a.place]
  show tell _ = tell _; rw [this]
theorem At.onList {w : World I (Option K × J) Empty (SS J K Q)} {t n : Nat} {i : K} (a : At M w tell val make s S t i) (le : t ≤ n) (l : w.list = (run tell val make s S M n).list) (j : J) : w.place (some i, j) < w.list.length := by
  obtain ⟨N, e⟩ := grows_le (tell := tell) (val := val) (make := make) (s := s) (S := S) M le
  rw [a.place, l, e]; exact on_more a.on j
theorem main_says {w : World I (Option K × J) Empty (SS J K Q)} {n k : Nat} (o : On (run tell val make s S M n).list (run tell val make s S M n).place) (le : n ≤ k)
    (l : w.list = (run tell val make s S M k).list) (q : w.q.q = (run tell val make s S M n).q) (p : ∀ j, w.place (none, j) = (run tell val make s S M n).place j) :
    (M.next w.q.q fun j => tell (see s w.list w.place (none, j))) = says tell s M (run tell val make s S M n) := by
  obtain ⟨N, e⟩ := grows_le (tell := tell) (val := val) (make := make) (s := s) (S := S) M le
  unfold says; rw [q]; congr 1; funext j
  show tell _ = tell _; congr 1; rw [← see_old (N := N) o, ← e, ← l]; unfold see; rw [p]
theorem run_on {n : Nat} (o : On (run tell val make s S M n).list (run tell val make s S M n).place) : run tell val make s S M (n+1) = ⟨(says tell s M (run tell val make s S M n)).q,
      fun i => match (says tell s M (run tell val make s S M n)).take i with | some j => see s (run tell val make s S M n).list (run tell val make s S M n).place j | none => (run tell val make s S M n).hand i,
      (run tell val make s S M n).list ++ (says tell s M (run tell val make s S M n)).acts.flatMap fun p => make (thing val (run tell val make s S M n).hand (see s (run tell val make s S M n).list (run tell val make s S M n).place) p.1)
        (thing val (run tell val make s S M n).hand (see s (run tell val make s S M n).list (run tell val make s S M n).place) p.2), adv (says tell s M (run tell val make s S M n)).go (run tell val make s S M n).place⟩ := tick_on o
theorem hand_keeps {n : Nat} {i : K} (h : ¬ Takes tell val make s S M n i) : (run tell val make s S M (n+1)).hand i = (run tell val make s S M n).hand i := by
  by_cases o : On (run tell val make s S M n).list (run tell val make s S M n).place
  · rw [run_on o]; show (match (says tell s M _).take i with | some j => _ | none => _) = _
    cases e : (says tell s M (run tell val make s S M n)).take i with
    | none => rfl
    | some j => exact absurd ⟨o, by rw [e]; rfl⟩ h
  · show (tick tell val make s M _).hand i = _; rw [tick_off o]
theorem on_zero : On (run tell val make s S M 0).list (run tell val make s S M 0).place := fun _ => Nat.succ_pos _
/-- one tick, just before tick n -/
theorem Before.tick {n : Nat} {w : World I (Option K × J) Empty (SS J K Q)} (b : Before tell val make s S M n w) :
    Before tell val make s S M (n+1) (Audit21.tick tell val make s (noHands M j0) w) ∨ Within tell val make s S M n (n+1) (Audit21.tick tell val make s (noHands M j0) w) := by
  by_cases o : On (run tell val make s S M n).list (run tell val make s S M n).place
  · right
    have o2 : On w.list w.place := fun ⟨a, j⟩ => by
      cases a with
      | none => rw [b.place, b.list]; exact o j
      | some i => obtain ⟨t, le, a, _⟩ := b.held i; exact a.onList (by omega) b.list j
    have e := main_says o (Nat.le_refl _) b.list b.q b.place
    have n1 := run_on (tell := tell) (val := val) (make := make) (s := s) (S := S) o
    rw [tick_on o2]; unfold Audit21.says; unfold noHands; simp only [b.acted, if_true, e]
    have thg : ∀ x : W A J K, thing val w.hand (see s w.list w.place) (conv w.q.tk x) = thing val (run tell val make s S M n).hand (see s (run tell val make s S M n).list (run tell val make s S M n).place) x := by
      intro x; cases x with
      | start => rfl
      | here j => show see s w.list w.place (none, j) = see s _ _ j; unfold see; rw [b.place, b.list]
      | held i =>
        obtain ⟨t, le, a, h, _⟩ := b.held i
        obtain ⟨N, g⟩ := grows_le (tell := tell) (val := val) (make := make) (s := s) (S := S) M (show t ≤ n by omega)
        show see s w.list w.place (some i, w.q.tk i) = (run tell val make s S M n).hand i
        rw [h, ← see_old (N := N) a.on, ← g, ← b.list]; unfold see; rw [a.place]
    refine ⟨?_, rfl, o, b.q, fun j => b.place j, fun i => ?_⟩
    · show w.list ++ List.flatMap (List.map _ _) _ = _
      rw [n1, List.flatMap_map]; show w.list ++ _ = (run tell val make s S M n).list ++ _; rw [b.list]; congr 1; rw [← b.list]; congr 1; funext p
      show make (thing val w.hand (see s w.list w.place) (conv w.q.tk p.1)) (thing val w.hand (see s w.list w.place) (conv w.q.tk p.2)) = _
      rw [thg, thg]; try rw [b.list]
    · show (( if _ then _ else _ : St) = _ ∧ _) ∨ _
      obtain ⟨t, le, a, h, qt⟩ := b.held i
      have a' : ∀ w' : World I (Option K × J) Empty (SS J K Q), w'.q.c = w.q.c → (∀ j, w'.place (some i, j) = w.place (some i, j)) → At M w' tell val make s S t i := fun w' e1 e2 => ⟨a.on, by rw [e1]; exact a.c, fun j => by rw [e2]; exact a.place j⟩
      by_cases tk : w.q.first = false ∧ ((says tell s M (run tell val make s S M n)).take i).isSome = true
      · right; left
        have n0 : n ≠ 0 := fun z => by have := b.first.2 z; rw [tk.1] at this; cases this
        refine ⟨t, by omega, if_pos tk, a' _ rfl fun j => rfl, qt, ⟨o, ?_⟩, by omega⟩
        cases k : (says tell s M (run tell val make s S M n)).take i with
        | none => rw [k] at tk; cases tk.2
        | some => rfl
      · left; refine ⟨if_neg tk, t, by omega, a' _ rfl fun j => rfl, ?_, fun t' l l' => ?_⟩
        · by_cases z : n = 0
          · -- the first tick: what a mark sees is what the hand holds
            subst z; have t0 : t = 0 := by omega
            subst t0
            have se : ∀ j, see s (run tell val make s S M 0).list (run tell val make s S M 0).place j = s := fun j => by simp [see, run]
            rw [n1]; show (match (says tell s M _).take i with | some j => _ | none => _) = _
            rw [se]; split
            · exact se _
            · rfl
          · rw [hand_keeps, h]; intro ⟨_, k⟩
            apply tk; refine ⟨?_, ?_⟩
            · cases f : w.q.first with
              | false => rfl
              | true => exact absurd (b.first.1 f) z
            · cases k' : (says tell s M (run tell val make s S M n)).take i with
              | none => rw [k'] at k; cases k
              | some => rfl
        · rcases Nat.lt_or_ge t' n with x | x
          · exact qt t' l x
          · have : t' = n := by omega
            subst this; intro ⟨_, k⟩
            apply tk; refine ⟨?_, ?_⟩
            · cases f : w.q.first with
              | false => rfl
              | true => have := b.first.1 f; omega
            · cases k' : (says tell s M (run tell val make s S M t')).take i with
              | none => rw [k'] at k; cases k
              | some => rfl
  · left
    have o2 : ¬ On w.list w.place := fun h => o fun j => by have := h (none, j); rw [b.place, b.list] at this; exact this
    have st : run tell val make s S M (n+1) = run tell val make s S M n := tick_off o
    have n0 : n ≠ 0 := fun z => o (z ▸ on_zero)
    rw [tick_off o2]
    refine ⟨by rw [st]; exact b.list, b.acted, ⟨fun h => absurd (b.first.1 h) n0, fun h => by cases h⟩, by rw [st]; exact b.q, by rw [st]; exact b.place, fun i => ?_⟩
    obtain ⟨t, le, a, h, qt⟩ := b.held i
    refine ⟨t, by omega, a, by rw [st]; exact h, fun t' l l' => ?_⟩
    rcases Nat.lt_or_ge t' n with x | x
    · exact qt t' l x
    · have : t' = n := by omega
      subst this; exact fun h => o h.1
/-- one tick, within tick n: all copies have found their place and the old marks go on, or each copy still looking comes one step nearer -/
theorem Within.tick {n d : Nat} {w : World I (Option K × J) Empty (SS J K Q)} (b : Within tell val make s S M n d w) :
    Before tell val make s S M (n+1) (Audit21.tick tell val make s (noHands M j0) w) ∨ (∃ d', d = d' + 1 ∧ Within tell val make s S M n d' (Audit21.tick tell val make s (noHands M j0) w)) := by
  have at' : ∀ i, ∃ t, t ≤ n ∧ At M w tell val make s S t i := fun i => by
    rcases b.held i with ⟨_, t, l, a, _⟩ | ⟨t, l, _, a, _⟩ | ⟨t, l, _, a, _⟩
    · exact ⟨t, by omega, a⟩
    · exact ⟨t, by omega, a⟩
    · exact ⟨t, l, a⟩
  have o2 : On w.list w.place := fun ⟨a, j⟩ => by
    cases a with
    | none =>
      obtain ⟨N, e⟩ := grows_le (tell := tell) (val := val) (make := make) (s := s) (S := S) M (Nat.le_succ n)
      rw [b.place, b.list, e]; exact on_more b.on j
    | some i => obtain ⟨t, le, a⟩ := at' i; exact a.onList (by omega) b.list j
  have e := main_says b.on (Nat.le_succ _) b.list b.q b.place
  have n1 := run_on (tell := tell) (val := val) (make := make) (s := s) (S := S) b.on
  rw [tick_on o2]; unfold Audit21.says; unfold noHands; simp only [b.acted, if_neg (show ¬ true = false by decide)]
  by_cases all : ∀ i, w.q.st i = .idle
  · left; simp only [if_pos all, e, List.flatMap_nil, List.append_nil]
    refine ⟨b.list, rfl, ⟨fun h => (by cases h), fun h => (by cases h)⟩, by rw [n1], fun j => ?_, fun i => ?_⟩
    · rw [n1]; simp only [adv, b.place]
    · rcases b.held i with ⟨_, t, l, a, h⟩ | ⟨_, _, k, _⟩ | ⟨_, _, k, _⟩
      · exact ⟨t, l, ⟨a.on, a.c, fun j => by simp only [adv, Bool.false_eq_true, if_false]; exact a.place j⟩, h⟩
      · rw [all i] at k; cases k
      · rw [all i] at k; cases k
  · right; simp only [if_neg all, List.flatMap_nil, List.append_nil]
    obtain ⟨d', hd⟩ : ∃ d', d = d' + 1 := by
      cases d with
      | succ d => exact ⟨d, rfl⟩
      | zero =>
        refine absurd (fun i => ?_) all
        rcases b.held i with ⟨h, _⟩ | ⟨_, _, _, _, _, _, l⟩ | ⟨_, _, _, _, _, _, l⟩
        · exact h
        · omega
        · omega
    subst hd
    refine ⟨d', rfl, ⟨b.list, rfl, b.on, b.q, fun j => ?_, fun i => ?_⟩⟩
    · simp only [adv, Bool.false_eq_true, if_false]; exact b.place j
    · -- one step of the copy of hand i
      have go : ∀ t, t < n → At M w tell val make s S t i → moves M w.q (fun j => tell (see s w.list w.place j)) i = true →
          ∀ w' : World I (Option K × J) Empty (SS J K Q), w'.q.c i = (if moves M w.q (fun j => tell (see s w.list w.place j)) i then (cp M w.q (fun j => tell (see s w.list w.place j)) i).q else w.q.c i) →
          (∀ j, w'.place (some i, j) = if (if moves M w.q (fun j => tell (see s w.list w.place j)) i then (cp M w.q (fun j => tell (see s w.list w.place j)) i).go j else false) then w.place (some i, j) + 1 else w.place (some i, j)) →
          At M w' tell val make s S (t+1) i := by
        intro t l a mv w' c p
        have sy := a.says (show t ≤ n+1 by omega) b.list
        have nx := run_on (tell := tell) (val := val) (make := make) (s := s) (S := S) a.on
        refine ⟨live M b.on _ l, ?_, fun j => ?_⟩
        · rw [c, if_pos mv, sy, nx]
        · rw [p, nx]; simp only [mv, if_true, sy, a.place]; rfl
      rcases b.held i with ⟨st, t, l, a, h⟩ | ⟨t, l, st, a, qt, tk, dd⟩ | ⟨t, l, st, a, qt, tk, dd⟩
      · have mv : moves M w.q (fun j => tell (see s w.list w.place j)) i = false := by unfold moves; rw [st]
        left; refine ⟨by show st' _ _ _ _ = _; unfold st'; rw [st], t, l, ⟨a.on, ?_, fun j => ?_⟩, ?_, h.2⟩
        · show (if _ then _ else _) = _; rw [if_neg (by rw [mv]; decide)]; exact a.c
        · simp only [adv, mv, Bool.false_eq_true, if_false]; exact a.place j
        · show _ = see s _ _ (tk' _ _ _ _); unfold tk'; rw [st]; exact h.1
      · have mv : moves M w.q (fun j => tell (see s w.list w.place j)) i = true := by unfold moves; rw [st]
        right; right
        exact ⟨t+1, l, by show st' _ _ _ _ = _; unfold st'; rw [st], go t l a mv _ rfl fun j => rfl, fun t' x y => qt t' x y, tk, by omega⟩
      · have sy := a.says (show t ≤ n+1 by omega) b.list
        cases k : (says tell s M (run tell val make s S M t)).take i with
        | none =>
          have ne : t ≠ n := fun e => by subst e; have := tk.2; rw [k] at this; cases this
          have mv : moves M w.q (fun j => tell (see s w.list w.place j)) i = true := by unfold moves; rw [st]; show (Option.isNone _) = _; rw [sy, k]; rfl
          right; right
          exact ⟨t+1, by omega, by show st' _ _ _ _ = _; unfold st'; rw [st]; show (if Option.isNone _ = true then _ else _) = _; rw [sy, k]; rfl, go t (by omega) a mv _ rfl fun j => rfl, fun t' x y => qt t' (by omega) y, tk, by omega⟩
        | some j =>
          have e : t = n := by
            rcases Nat.lt_or_ge t n with x | x
            · exact absurd ⟨a.on, by rw [k]; rfl⟩ (qt t (Nat.le_refl _) x)
            · omega
          subst e
          have mv : moves M w.q (fun j => tell (see s w.list w.place j)) i = false := by unfold moves; rw [st]; show (Option.isNone _) = _; rw [sy, k]; rfl
          left; refine ⟨by show st' _ _ _ _ = _; unfold st'; rw [st]; show (if Option.isNone _ = true then _ else _) = _; rw [sy, k]; rfl, t, .inl (Nat.lt_succ_self _), ⟨a.on, ?_, fun j => ?_⟩, ?_, fun t' x y => by omega⟩
          · show (if _ then _ else _) = _; rw [if_neg (by rw [mv]; decide)]; exact a.c
          · simp only [adv, mv, Bool.false_eq_true, if_false]; exact a.place j
          · rw [run_on a.on]; show (match (says tell s M _).take i with | some j => _ | none => _) = see s _ _ (tk' _ _ _ _)
            unfold tk'; rw [st]; show _ = see s _ _ (Option.getD _ _); rw [sy, k]; rfl
/-- **Hands are marks.** Take any mind with marks J that only go forward (each tick, each goes on by one or waits) and hands K. It is told only what is told of the things at its marks. Then the mind `noHands M`,
with the marks of the old one and one more copy of them for each hand, and with no hand, makes the same list: every list of the old one is a list of the new one, and every list of the new one is a list of the old one. -/
theorem hands_are_marks (M : Mind C A J K Q) (j0 : J) :
    (∀ n, ∃ m, (run tell val make s S (noHands M j0) m).list = (run tell val make s S M n).list) ∧ ∀ m, ∃ n, (run tell val make s S (noHands M j0) m).list = (run tell val make s S M n).list := by
  have zero : Before tell val make s S M 0 (run tell val make s S (noHands M j0) 0) :=
    ⟨rfl, rfl, ⟨fun _ => rfl, fun _ => rfl⟩, rfl, fun _ => rfl, fun i => ⟨0, .inr ⟨rfl, rfl⟩, ⟨on_zero, rfl, fun _ => rfl⟩, by simp [see, run], fun t' _ l => absurd l (Nat.not_lt_zero _)⟩⟩
  constructor
  · intro n
    have go : ∀ n, ∃ m, Before tell val make s S M n (run tell val make s S (noHands M j0) m) := by
      intro n; induction n with
      | zero => exact ⟨0, zero⟩
      | succ n ih =>
        obtain ⟨m, b⟩ := ih
        rcases b.tick (j0 := j0) with b | b
        · exact ⟨m+1, b⟩
        · have : ∀ d m, Within tell val make s S M n d (run tell val make s S (noHands M j0) m) → ∃ m, Before tell val make s S M (n+1) (run tell val make s S (noHands M j0) m) := by
            intro d; induction d with
            | zero => intro m b; rcases b.tick (j0 := j0) with b | ⟨d', e, _⟩
                      · exact ⟨m+1, b⟩
                      · omega
            | succ d ih => intro m b; rcases b.tick (j0 := j0) with b | ⟨d', e, b⟩
                           · exact ⟨m+1, b⟩
                           · exact ih (m+1) (by rw [show d = d' by omega]; exact b)
          exact this _ (m+1) b
    obtain ⟨m, b⟩ := go n; exact ⟨m, b.list⟩
  · have go : ∀ m, (∃ n, Before tell val make s S M n (run tell val make s S (noHands M j0) m)) ∨ ∃ n d, Within tell val make s S M n d (run tell val make s S (noHands M j0) m) := by
      intro m; induction m with
      | zero => exact .inl ⟨0, zero⟩
      | succ m ih =>
        rcases ih with ⟨n, b⟩ | ⟨n, d, b⟩
        · rcases b.tick (j0 := j0) with b | b
          · exact .inl ⟨_, b⟩
          · exact .inr ⟨_, _, b⟩
        · rcases b.tick (j0 := j0) with b | ⟨d', _, b⟩
          · exact .inl ⟨_, b⟩
          · exact .inr ⟨_, _, b⟩
    intro m; rcases go m with ⟨n, b⟩ | ⟨n, d, b⟩
    · exact ⟨n, b.list⟩
    · exact ⟨n+1, b.list⟩
/-- finitely many hands, marks and states: the new mind is finite too -/
theorem fine_fun {X Y : Type} (fx : Fine X) (fy : Fine Y) : Fine (X → Y) := by
  classical
  obtain ⟨l, hl⟩ := fx; obtain ⟨m, hm⟩ := fy
  have : ∀ l : List X, ∃ F : List (X → Y), ∀ g : X → Y, ∃ h ∈ F, ∀ x ∈ l, h x = g x := by
    intro l; induction l with
    | nil =>
      by_cases n : Nonempty (X → Y)
      · obtain ⟨h⟩ := n; exact ⟨[h], fun g => ⟨h, List.mem_cons_self _ _, fun x hx => by cases hx⟩⟩
      · exact ⟨[], fun g => absurd ⟨g⟩ n⟩
    | cons a l ih =>
      obtain ⟨F, hF⟩ := ih
      refine ⟨F.flatMap fun h => m.map fun y x => if x = a then y else h x, fun g => ?_⟩
      obtain ⟨h, h1, h2⟩ := hF g
      refine ⟨_, List.mem_flatMap.2 ⟨h, h1, List.mem_map.2 ⟨g a, hm _, rfl⟩⟩, fun x hx => ?_⟩
      by_cases e : x = a
      · simp [e]
      · simp only [if_neg e]; exact h2 x ((List.mem_cons.1 hx).resolve_left e)
  obtain ⟨F, hF⟩ := this l
  exact ⟨F, fun g => by obtain ⟨h, a, b⟩ := hF g; rw [← show h = g from funext fun x => b x (hl x)]; exact a⟩
theorem fine_pair {X Y : Type} (fx : Fine X) (fy : Fine Y) : Fine (X × Y) := by
  obtain ⟨l, h⟩ := fx; obtain ⟨m, k⟩ := fy
  exact ⟨l.flatMap fun a => m.map fun b => (a, b), fun (a, b) => List.mem_flatMap.2 ⟨a, h a, List.mem_map.2 ⟨b, k b, rfl⟩⟩⟩
theorem fine_new (fq : Fine Q) (fj : Fine J) (fk : Fine K) : Fine (SS J K Q) := by
  have fb : Fine Bool := ⟨[true, false], fun b => by cases b <;> simp⟩
  have fs : Fine St := ⟨[.idle, .skip, .walk], fun b => by cases b <;> simp⟩
  obtain ⟨l, h⟩ := fine_pair (fine_pair fb fb) (fine_pair fq (fine_pair (fine_fun fk fq) (fine_pair (fine_fun fk fj) (fine_fun fk fs))))
  exact ⟨l.map fun x => ⟨x.1.1, x.1.2, x.2.1, x.2.2.1, x.2.2.2.1, x.2.2.2.2⟩, fun x => List.mem_map.2 ⟨((x.first, x.acted), (x.q, (x.c, (x.tk, x.st)))), h _, rfl⟩⟩
end General

/-! ## 2, 3. What the second mark is for -/
open Finite (Item Allowed X Y)
open Past (mean2 B2 XY)
open One (Ch both both_allowed Good)
/-- the law: two that are other make one new thing; two that are not make nothing -/
def law (u v : Item) : List Item := if B2 (mean2 u) (mean2 v) = true then [.made u v] else []
theorem mem_law {u v w : Item} (h : w ∈ law u v) : w = .made u v ∧ B2 (mean2 u) (mean2 v) = true := by
  unfold law at h; split at h
  · next b => exact ⟨List.mem_singleton.1 h, b⟩
  · cases h
/-- x and y at hand -/
def xy : Bool → Item | false => X | true => Y
/-- Any marks, any hands, any mind (its states need not be finite), told anything (`tell`). If every act uses only x, y and the thing at ONE mark j1, then `both` = [[x, y], [x, [x, y]]] is never made.
The other marks and the hands may read as much as they like. -/
theorem second_must_act {C J K Q : Type} (tell : Item → C) (M : Mind C Bool J K Q) (j1 : J)
    (one : ∀ q m p, p ∈ (M.next q m).acts → ((∃ a, p.1 = .start a) ∨ p.1 = .here j1) ∧ ((∃ a, p.2 = .start a) ∨ p.2 = .here j1)) : ∀ n, both ∉ (run tell xy law X [Y] M n).list := by
  intro n; induction n with
  | zero => show both ∉ [X, Y]; decide
  | succ n ih =>
    intro h
    have h : both ∈ (tick tell xy law X M (run tell xy law X [Y] M n)).list := h
    by_cases o : On (run tell xy law X [Y] M n).list (run tell xy law X [Y] M n).place
    · rw [tick_on o] at h
      rcases List.mem_append.1 h with h | h
      · exact ih h
      · obtain ⟨p, hp, h⟩ := List.mem_flatMap.1 h
        obtain ⟨a, b⟩ := one _ _ p hp
        have e := (mem_law h).1
        have st : ∀ a, ∃ i, xy a = .start i := fun a => by cases a; exact ⟨0, rfl⟩; exact ⟨1, rfl⟩
        injection e with e1 e2
        rcases a with ⟨a, ha⟩ | ha
        · obtain ⟨i, k⟩ := st a; rw [ha] at e1; have e1 : _ = xy a := e1; rw [k] at e1; cases e1
        · rcases b with ⟨a, hb⟩ | hb
          · obtain ⟨i, k⟩ := st a; rw [hb] at e2; have e2 : _ = xy a := e2; rw [k] at e2; cases e2
          · rw [ha] at e1; rw [hb] at e2; have := e1.trans e2.symm; injection this with _ c; cases c
    · rw [tick_off o] at h; exact ih h
/-- **One mark and no hand, x and y at hand:** something allowed is never made. So with x and y at hand two is the least. -/
theorem one_mark_misses {C Q : Type} (tell : Item → C) (M : Mind C Bool Unit Empty Q) : (XY both ∧ Allowed mean2 B2 both) ∧ ∀ n, both ∉ (run tell xy law X [Y] M n).list := by
  have all : ∀ p : W Bool Unit Empty, (∃ a, p = .start a) ∨ p = .here () := fun p => by
    cases p with
    | start a => exact .inl ⟨a, rfl⟩
    | held i => cases i
    | here j => exact .inr rfl
  exact ⟨both_allowed, second_must_act tell M () fun _ _ p _ => ⟨all _, all _⟩⟩

/-! ## 4. If x and y are not at hand -/
def sz : Item → Nat | .start _ => 1 | .made u v => sz u + sz v
/-- [p, [p, ... [p, z]]] -/
def rake (p z : Item) : Nat → Item | 0 => z | k+1 => .made p (rake p z k)
theorem sz_pos : ∀ x, 0 < sz x | .start _ => Nat.one_pos | .made u v => by have := sz_pos u; show 0 < sz u + sz v; omega
theorem rake_big (p z : Item) : ∀ k, k < sz (rake p z k) | 0 => sz_pos _ | k+1 => by have := rake_big p z k; have := sz_pos p; show k+1 < sz p + sz (rake p z k); omega
theorem rake_ok {p z : Item} (hp : Good p) (hz : Good z) (o : B2 (mean2 p) (mean2 z) = true) : ∀ k, Good (rake p z k) ∧ B2 (mean2 p) (mean2 (rake p z k)) = true
  | 0 => ⟨hz, o⟩
  | k+1 => by
    obtain ⟨a, b⟩ := rake_ok hp hz o k
    refine ⟨⟨⟨hp.1, a.1⟩, hp.2, a.2, b⟩, ?_⟩
    show B2 (mean2 p) (Past.add2 (mean2 p) (mean2 (rake p z k))) = true
    revert b; generalize mean2 p = m; generalize mean2 (rake p z k) = l; obtain ⟨a, b⟩ := m; obtain ⟨c, d⟩ := l
    cases a <;> cases b <;> cases c <;> cases d <;> decide
theorem small (L : List Item) : ∃ D, ∀ w ∈ L, sz w ≤ D := by
  induction L with
  | nil => exact ⟨0, fun _ h => by cases h⟩
  | cons a L ih => obtain ⟨D, h⟩ := ih; exact ⟨D + sz a, fun w hw => by rcases List.mem_cons.1 hw with e | e; rw [e]; omega; have := h w e; omega⟩
theorem at0 (T : List Item) : (X :: Y :: T)[0]? = some X := by simp
theorem at1 (T : List Item) : (X :: Y :: T)[1]? = some Y := by simp
theorem at2 (T : List Item) (p : Nat) : (X :: Y :: T)[p+2]? = T[p]? := by simp
/-- **Three marks that only go forward are not enough if x and y are not at hand.** L is the list, g j n the place of mark j after n steps. Whatever steers the marks, whatever it is told, and however it remembers: something allowed is never made.
(One mark must stay on x for ever and one on y, and then one is left.) -/
theorem three_marks_miss (L : Nat → List Item) (g : Fin 3 → Nat → Nat) (l0 : L 0 = [X, Y]) (fwd : ∀ j n, g j n ≤ g j (n+1))
    (step : ∀ n, ∃ N, L (n+1) = L n ++ N ∧ ∀ w ∈ N, ∃ i j u v, w = .made u v ∧ (L n)[g i n]? = some u ∧ (L n)[g j n]? = some v) : ∃ x, XY x ∧ Allowed mean2 B2 x ∧ ∀ n, x ∉ L n := by
  apply Classical.byContradiction; intro no
  have all : ∀ x, Good x → ∃ n, x ∈ L n := fun x h => Classical.byContradiction fun k => no ⟨x, h.1, h.2, fun n m => k ⟨n, m⟩⟩
  have mono : ∀ j n k, g j n ≤ g j (n+k) := fun j n k => by induction k with
    | zero => exact Nat.le_refl _
    | succ k ih => exact Nat.le_trans ih (fwd _ _)
  have pre : ∀ n, ∃ T, L n = X :: Y :: T ∧ ∀ w ∈ T, ∃ u v, w = .made u v := fun n => by induction n with
    | zero => exact ⟨[], l0, fun _ h => by cases h⟩
    | succ n ih =>
      obtain ⟨T, e, h⟩ := ih; obtain ⟨N, e', h'⟩ := step n
      refine ⟨T ++ N, by rw [e', e]; rfl, fun w hw => ?_⟩
      rcases List.mem_append.1 hw with hw | hw
      · exact h w hw
      · obtain ⟨_, _, u, v, e, _⟩ := h' w hw; exact ⟨u, v, e⟩
  -- a thing that is not there at n but comes later is made at some step from n on
  have first : ∀ n u v, Item.made u v ∉ L n → (∃ m, Item.made u v ∈ L m) → ∃ k i j, (L (n+k))[g i (n+k)]? = some u ∧ (L (n+k))[g j (n+k)]? = some v := by
    intro n u v h ⟨m, hm⟩
    have grow : ∀ a k, ∀ w ∈ L a, w ∈ L (a+k) := fun a k w hw => by induction k with
      | zero => exact hw
      | succ k ih => obtain ⟨N, e, _⟩ := step (a+k); show w ∈ L (a+k+1); rw [e]; exact List.mem_append.2 (.inl ih)
    have go : ∀ k, Item.made u v ∈ L (n+k) → ∃ k i j, (L (n+k))[g i (n+k)]? = some u ∧ (L (n+k))[g j (n+k)]? = some v := by
      intro k; induction k with
      | zero => intro q; exact absurd q h
      | succ k ih =>
        intro q; obtain ⟨N, e, s⟩ := step (n+k); have q : _ ∈ L (n+k+1) := q; rw [e] at q
        rcases List.mem_append.1 q with q | q
        · exact ih q
        · obtain ⟨i, j, u', v', e, a, b⟩ := s _ q; injection e with e1 e2; exact ⟨k, i, j, by rw [e1]; exact a, by rw [e2]; exact b⟩
    exact go m (by rw [Nat.add_comm]; exact grow m n _ hm)
  -- so at endlessly many steps a mark stands on p, for p = x and p = y
  have often : ∀ p z, Good p → Good z → B2 (mean2 p) (mean2 z) = true → ∀ n, ∃ k i, (L (n+k))[g i (n+k)]? = some p := by
    intro p z hp hz o n
    obtain ⟨D, hD⟩ := small (L n)
    obtain ⟨k, i, j, a, _⟩ := first n p (rake p z D) (fun h => by have := hD _ h; have := rake_big p z (D+1); simp only [rake] at this; omega) (all (rake p z (D+1)) (rake_ok hp hz o _).1)
    exact ⟨k, i, a⟩
  have gx : Good X := ⟨(by decide : 0 < 2), trivial⟩
  have gy : Good Y := ⟨(by decide : 1 < 2), trivial⟩
  have low : ∀ n, ∃ i j : Fin 3, i ≠ j ∧ g i n ≤ 1 ∧ g j n ≤ 1 := by
    intro n
    obtain ⟨k, i, a⟩ := often Y X gy gx (by decide) n
    obtain ⟨k', j, b⟩ := often X Y gx gy (by decide) (n+k)
    have pl : ∀ m p, (L m)[p]? = some Y → p = 1 := fun m p h => by
      obtain ⟨T, e, t⟩ := pre m; rw [e] at h
      match p, h with
      | 0, h => rw [at0] at h; injection h with h; exact absurd h (by decide)
      | 1, _ => rfl
      | p+2, h => rw [at2] at h; obtain ⟨u, v, e⟩ := t _ (List.mem_of_getElem? h); cases e
    have pl0 : ∀ m p, (L m)[p]? = some X → p = 0 := fun m p h => by
      obtain ⟨T, e, t⟩ := pre m; rw [e] at h
      match p, h with
      | 0, _ => rfl
      | 1, h => rw [at1] at h; injection h with h; exact absurd h (by decide)
      | p+2, h => rw [at2] at h; obtain ⟨u, v, e⟩ := t _ (List.mem_of_getElem? h); cases e
    have a := pl _ _ a; have b := pl0 _ _ b
    have b' := mono j (n+k) k'; have a1 := mono i n k; have b1 := mono j n k
    exact ⟨i, j, fun e => by subst e; omega, by omega, by omega⟩
  obtain ⟨k, a, b, ha, hb⟩ := first 0 (.made X Y) (.made X (.made X Y)) (by rw [l0]; decide) (all both both_allowed)
  obtain ⟨i, j, ne, hi, hj⟩ := low (0+k)
  have hi2 : ∀ (c : Fin 3) u v, (L (0+k))[g c (0+k)]? = some (Item.made u v) → 2 ≤ g c (0+k) := fun c u v h => by
    obtain ⟨T, e, _⟩ := pre (0+k); rw [e] at h
    match q : g c (0+k), h with
    | 0, h => rw [at0] at h; cases h
    | 1, h => rw [at1] at h; cases h
    | p+2, _ => omega
  have h1 := hi2 a _ _ ha; have h2 := hi2 b _ _ hb
  have c1 : a ≠ i := fun e => by subst e; omega
  have c2 : a ≠ j := fun e => by subst e; omega
  have c3 : b ≠ i := fun e => by subst e; omega
  have c4 : b ≠ j := fun e => by subst e; omega
  have e : a = b := by apply Fin.ext; have := fun h => c1 (Fin.ext h); have := fun h => c2 (Fin.ext h); have := fun h => c3 (Fin.ext h); have := fun h => c4 (Fin.ext h); have := fun h => ne (Fin.ext h); omega
  rw [e, hb] at ha; exact absurd (Option.some.inj ha) (by decide)

/-! ## 5. Four are enough -/
inductive Four | px | py | m1 | m2
def to4 : One.Who → W Empty Four Empty | .x => .here .px | .y => .here .py | .held => .here .m2 | .here => .here .m1
/-- two marks go to x and y and stay there; the other two do what the two marks of `TwoForward` do -/
def four {Q : Type} (M : TwoForward.Mind2 Q) : Mind Ch Empty Four Empty (Option Q) where
  start := none
  next q m := match q with
    | none => ⟨some M.start, [], fun j => match j with | .py => true | _ => false, fun _ => none⟩
    | some q => ⟨some (M.next q (m .m1) (m .m2)).1, (M.next q (m .m1) (m .m2)).2.1.map fun p => (to4 p.1, to4 p.2), fun j => match j with | .m1 => (M.next q (m .m1) (m .m2)).2.2.1 | .m2 => (M.next q (m .m1) (m .m2)).2.2.2 | _ => false, fun _ => none⟩
noncomputable abbrev run4 {Q : Type} (M : Mind Ch Empty Four Empty Q) := run mean2 (fun a : Empty => a.elim) law X [Y] M
theorem four_runs {Q : Type} (M : TwoForward.Mind2 Q) : ∀ n, (∃ T, (TwoForward.run2 M n).list = X :: Y :: T) ∧ (run4 (four M) (n+1)).q = some (TwoForward.run2 M n).q ∧ (run4 (four M) (n+1)).list = (TwoForward.run2 M n).list ∧
    (run4 (four M) (n+1)).place .px = 0 ∧ (run4 (four M) (n+1)).place .py = 1 ∧ (run4 (four M) (n+1)).place .m1 = (TwoForward.run2 M n).p1 ∧ (run4 (four M) (n+1)).place .m2 = (TwoForward.run2 M n).p2 := by
  intro n; induction n with
  | zero =>
    have e := run_on (tell := mean2) (val := fun a : Empty => a.elim) (make := law) (s := X) (S := [Y]) (M := four M) (n := 0) on_zero
    refine ⟨⟨[], rfl⟩, ?_⟩; unfold run4; rw [e]; exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩
  | succ n ih =>
    obtain ⟨⟨T, t⟩, q, l, px, py, p1, p2⟩ := ih
    generalize e2 : TwoForward.run2 M n = w at *; obtain ⟨wq, wl, w1, w2⟩ := w
    have nx : TwoForward.run2 M (n+1) = TwoForward.tick2 M ⟨wq, wl, w1, w2⟩ := by show TwoForward.tick2 M (TwoForward.run2 M n) = _; rw [e2]
    simp only at t q l p1 p2
    show (∃ T, _) ∧ (tick mean2 _ law X (four M) (run4 (four M) (n+1))).q = _ ∧ (tick mean2 _ law X (four M) (run4 (four M) (n+1))).list = _ ∧ (tick mean2 _ law X (four M) (run4 (four M) (n+1))).place _ = 0 ∧ (tick mean2 _ law X (four M) (run4 (four M) (n+1))).place _ = 1 ∧ (tick mean2 _ law X (four M) (run4 (four M) (n+1))).place _ = _ ∧ (tick mean2 _ law X (four M) (run4 (four M) (n+1))).place _ = _
    rw [nx]; generalize run4 (four M) (n+1) = v at *; obtain ⟨vq, vh, vl, vp⟩ := v
    simp only at q l px py p1 p2; subst q; subst l
    cases a : vl[w1]? with
    | none =>
      have o : ¬ On vl vp := fun o => by have := o .m1; rw [p1] at this; rw [List.getElem?_eq_getElem this] at a; cases a
      rw [tick_off o]; have : TwoForward.tick2 M ⟨wq, vl, w1, w2⟩ = ⟨wq, vl, w1, w2⟩ := by unfold TwoForward.tick2; simp only [a]
      rw [this]; exact ⟨⟨T, t⟩, rfl, rfl, px, py, p1, p2⟩
    | some u =>
      cases b : vl[w2]? with
      | none =>
        have o : ¬ On vl vp := fun o => by have := o .m2; rw [p2] at this; rw [List.getElem?_eq_getElem this] at b; cases b
        rw [tick_off o]; have : TwoForward.tick2 M ⟨wq, vl, w1, w2⟩ = ⟨wq, vl, w1, w2⟩ := by unfold TwoForward.tick2; simp only [a, b]
        rw [this]; exact ⟨⟨T, t⟩, rfl, rfl, px, py, p1, p2⟩
      | some h =>
        have lt : ∀ {p : Nat} {x : Item}, vl[p]? = some x → p < vl.length := fun {p x} e => by
          apply Classical.byContradiction; intro k; rw [List.getElem?_eq_none (Nat.le_of_not_lt k)] at e; cases e
        have o : On vl vp := fun j => by cases j with
          | px => rw [px, t]; exact Nat.succ_pos _
          | py => rw [py, t]; exact Nat.succ_lt_succ (Nat.succ_pos _)
          | m1 => rw [p1]; exact lt a
          | m2 => rw [p2]; exact lt b
        have s1 : see X vl vp .m1 = u := by unfold see; rw [p1, a]; rfl
        have s2 : see X vl vp .m2 = h := by unfold see; rw [p2, b]; rfl
        have s3 : see X vl vp .px = X := by unfold see; rw [px, t, at0]; rfl
        have s4 : see X vl vp .py = Y := by unfold see; rw [py, t, at1]; rfl
        have th : ∀ (vh : Empty → Item) x, thing (fun a : Empty => a.elim) vh (see X vl vp) (to4 x) = One.thing h u x := fun vh x => by
          cases x; exact s3; exact s4; exact s2; exact s1
        have k : TwoForward.tick2 M ⟨wq, vl, w1, w2⟩ = ⟨(M.next wq (mean2 u) (mean2 h)).1, vl ++ (M.next wq (mean2 u) (mean2 h)).2.1.flatMap (One.act h u), if (M.next wq (mean2 u) (mean2 h)).2.2.1 then w1 + 1 else w1, if (M.next wq (mean2 u) (mean2 h)).2.2.2 then w2 + 1 else w2⟩ := by
          unfold TwoForward.tick2; simp only [a, b]
        rw [k, tick_on o]; simp only [says, four, s1, s2]
        refine ⟨⟨T ++ _, by rw [t]; rfl⟩, trivial, ?_, ?_, ?_, ?_, ?_⟩
        · congr 1; rw [List.flatMap_map]; congr 1; funext p
          show law (thing _ _ _ (to4 p.1)) (thing _ _ _ (to4 p.2)) = _; rw [th, th]; rfl
        · simp only [adv, Bool.false_eq_true, if_false]; exact px
        · simp only [adv, Bool.false_eq_true, if_false]; exact py
        · simp only [adv, p1]
        · simp only [adv, p2]
/-- **Nothing at hand but what the marks stand on: four marks that only go forward, no hand, a finite mind told meanings only. Nothing is left out.** With `three_marks_miss`, four is the least. -/
theorem four_marks_do : ∃ (Q : Type) (M : Mind Ch Empty Four Empty Q), Fine Q ∧ (∀ x, XY x → Allowed mean2 B2 x → ∃ n, x ∈ (run4 M n).list) ∧ ∀ n x, x ∈ (run4 M n).list → XY x ∧ Allowed mean2 B2 x := by
  obtain ⟨Q, M, ⟨l, f⟩, all, only⟩ := TwoForward.two_forward_marks
  refine ⟨Option Q, four M, ⟨none :: l.map some, fun q => by cases q with | none => simp | some q => simp [f q]⟩, fun x a b => ?_, fun n x h => ?_⟩
  · obtain ⟨n, h⟩ := all x a b; exact ⟨n+1, by rw [(four_runs M n).2.2.1]; exact h⟩
  · cases n with
    | zero => exact only 0 x h
    | succ n => rw [(four_runs M n).2.2.1] at h; exact only n x h
end Audit21
#print axioms Audit21.hands_are_marks
#print axioms Audit21.fine_new
#print axioms Audit21.second_must_act
#print axioms Audit21.one_mark_misses
#print axioms Audit21.three_marks_miss
#print axioms Audit21.four_marks_do
