/-
State.lean -- what is "the present state", by F21 and F22, and what law is left? Lean 4.15.0 core only. No `sorry`. Any size, any number of pairs. No rounds: one act after another (F20).
F21: Q_h(t) = view(ht). F22: "The state is the equivalence class of traces with identical observable futures".
The view here is what probes read: which meanings are present. (Not derivations: O13.1, "no observable distinguishes a from [[a,b],b] except cost and trace".)
A world s : V → σ may hold counts or anything else at each meaning; `here` says when something is present.
-/
import Start
namespace State
open Bit Start
variable {V σ : Type} {add : V → V → V} {B : V → V → Bool}
/-- the view: which meanings are present -/
def Seen (here : σ → Prop) (s : V → σ) : V → Prop := fun w => here (s w)
/-- an act on (u, v) adds something with the meaning u + v and takes nothing away (decision 2). How it is counted is left open. -/
def Adds (here : σ → Prop) (add : V → V → V) (act : (V → σ) → V × V → V → σ) : Prop := ∀ s p w, here (act s p w) ↔ here (s w) ∨ w = add p.1 p.2
/-- a continuation t can be done from s: each act is on an other pair that is present by then -/
def Can (here : σ → Prop) (B : V → V → Bool) (act : (V → σ) → V × V → V → σ) : (V → σ) → List (V × V) → Prop
  | _, [] => True
  | s, p :: t => (here (s p.1) ∧ here (s p.2) ∧ B p.1 p.2 = true) ∧ Can here B act (act s p) t
def go (act : (V → σ) → V × V → V → σ) (s : V → σ) (t : List (V × V)) : V → σ := t.foldl act s
/-- F21, F22: the same futures. Every continuation can be done from both or from neither, and the view after it is the same. -/
def SameState (here : σ → Prop) (B : V → V → Bool) (act : (V → σ) → V × V → V → σ) (s s' : V → σ) : Prop :=
  ∀ t, (Can here B act s t ↔ Can here B act s' t) ∧ Seen here (go act s t) = Seen here (go act s' t)
/-- **1. The state is which meanings are present.** Nothing less and nothing more: not how many, not how made. -/
theorem state_is_which (here : σ → Prop) (act : (V → σ) → V × V → V → σ) (ad : Adds here add act) (s s' : V → σ) : SameState here B act s s' ↔ Seen here s = Seen here s' := by
  constructor
  · intro h; exact (h []).2
  · intro h t
    induction t generalizing s s' with
    | nil => exact ⟨Iff.rfl, h⟩
    | cons p t ih =>
      have e : ∀ w, here (s w) ↔ here (s' w) := fun w => iff_of_eq (congrFun h w)
      have n : Seen here (act s p) = Seen here (act s' p) := by
        funext w; apply propext; show here (act s p w) ↔ here (act s' p w); rw [ad, ad, e]
      have k := ih (act s p) (act s' p) n
      exact ⟨by show (_ ∧ _) ↔ (_ ∧ _); rw [e, e, k.1], k.2⟩
/-- decision 4: the law reads the present state only -/
def ReadsState (here : σ → Prop) (B : V → V → Bool) (act : (V → σ) → V × V → V → σ) (L : Law V σ) : Prop := ∀ s s', SameState here B act s s' → L s = L s'
/-- **2. One law.** Names do not matter; the law reads the present state only; at every start some other pair may act.
Then in every world whose meanings are closed and hang together, every other pair may act, both ways round, however many items there are and however they were made. -/
theorem one_law (R : Rules add B) (here : σ → Prop) (act : (V → σ) → V × V → V → σ) (ad : Adds here add act) (L : Law V σ)
    (n : Nameless add B L) (d4 : ReadsState here B act L) (d1 : Starts here B L)
    {T : V → Prop} (c : Closed add B T) (h : Hangs B T) (s : V → σ) (e : ∀ w, here (s w) ↔ T w) {x y : V} (hx : T x) (hy : T y) (xy : B x y = true) : L s x y = true := by
  obtain ⟨p, q, hp, hq, pq, l⟩ := d1 s ⟨x, y, (e x).mpr hx, (e y).mpr hy, xy⟩
  have inv : ∀ a u v, T a → T u → T v → (L s (turn add B a u) (turn add B a v) = true ↔ L s u v = true) := by
    intro a u v ha _ _
    have w : L (fun z => s (turn add B a z)) = L s := d4 _ _ ((state_is_which here act ad _ _).mpr (by
      funext z; apply propext; show here (s (turn add B a z)) ↔ here (s z); rw [e, e]
      exact ⟨fun k => by have := turn_stays c R ha k; rw [turn_twice R] at this; exact this, turn_stays c R ha⟩))
    have k := n a s u v; rw [w] at k; rw [k]
  exact all_alike R c h (fun u v => L s u v = true) inv ((e p).mp hp) ((e q).mp hq) pq hx hy xy l
/-- **3. The same from F2's least start:** two meanings, other to each other, any number of items of each. The act makes the third, and then 2 holds for ever. -/
theorem least (R : Rules add B) (here : σ → Prop) (act : (V → σ) → V × V → V → σ) (ad : Adds here add act) (L : Law V σ)
    (n : Nameless add B L) (d4 : ReadsState here B act L) (d1 : Starts here B L) {u v : V} (uv : B u v = true) (s : V → σ) (e : ∀ w, here (s w) ↔ two u v w) :
    L s u v = true ∧ L s v u = true := by
  have t1 : turn add B (add u v) u = v := by rw [turn_on (reads R uv).2.2.2.1]; exact (sums R u v).1
  have t2 : turn add B (add u v) v = u := by rw [turn_on (reads R uv).2.2.2.2]; exact (sums R u v).2.1
  have w : L (fun z => s (turn add B (add u v) z)) = L s := d4 _ _ ((state_is_which here act ad _ _).mpr (by
    funext z; apply propext; show here (s (turn add B (add u v) z)) ↔ here (s z); rw [e, e]; constructor
    · intro k
      have b := turn_twice R (add u v) z
      rcases k with k | k <;> rw [k] at b
      · rw [t1] at b; exact .inr b.symm
      · rw [t2] at b; exact .inl b.symm
    · intro k; rcases k with k | k <;> subst k
      · exact .inr t1
      · exact .inl t2))
  have sw : L s v u = L s u v := by have := n (add u v) s u v; rw [w, t1, t2] at this; exact this
  obtain ⟨p, q, hp, hq, pq, l⟩ := d1 s ⟨u, v, (e u).mpr (.inl rfl), (e v).mpr (.inr rfl), uv⟩
  rcases (e p).mp hp with a | a <;> rcases (e q).mp hq with b | b <;> subst a <;> subst b
  · rw [R.silent] at pq; cases pq
  · exact ⟨l, sw.trans l⟩
  · exact ⟨sw.symm.trans l, l⟩
  · rw [R.silent] at pq; cases pq
/-- and whatever is done from a closed world, one act after another in any order, the meanings stay T: so 2 holds at every later moment -/
theorem stays_T (here : σ → Prop) (act : (V → σ) → V × V → V → σ) (ad : Adds here add act) {T : V → Prop} (c : Closed add B T) :
    ∀ (t : List (V × V)) (s : V → σ), (∀ w, here (s w) ↔ T w) → Can here B act s t → ∀ w, here (go act s t w) ↔ T w := by
  intro t; induction t with
  | nil => exact fun s e _ => e
  | cons p t ih =>
    intro s e k
    refine ih (act s p) (fun w => ?_) k.2
    rw [ad, e]; exact ⟨fun a => a.elim id (fun a => a ▸ c _ _ ((e _).mp k.1.1) ((e _).mp k.1.2.1) k.1.2.2), .inl⟩
/-- the premises agree with each other: the law "every other pair" meets them all, with counts, and so there is exactly one -/
def many (add : V → V → V) [DecidableEq V] : (V → Nat) → V × V → V → Nat := fun s p w => if w = add p.1 p.2 then s w + 1 else s w
theorem many_adds [DecidableEq V] : Adds (fun n : Nat => 0 < n) add (many add) := by
  intro s p w; unfold many; by_cases h : w = add p.1 p.2 <;> simp [h]
theorem met [DecidableEq V] (R : Rules add B) : Nameless (σ := Nat) add B (fun _ u v => B u v) ∧ ReadsState (fun n : Nat => 0 < n) B (many add) (fun _ u v => B u v) ∧ Starts (fun n : Nat => 0 < n) B (fun _ u v => B u v) :=
  ⟨fun a _ u v => turn_keeps R a u v, fun _ _ _ => rfl, fun _ ⟨u, v, hu, hv, uv⟩ => ⟨u, v, hu, hv, uv, uv⟩⟩
#print axioms state_is_which
#print axioms one_law
#print axioms least
#print axioms stays_T
#print axioms met
end State
