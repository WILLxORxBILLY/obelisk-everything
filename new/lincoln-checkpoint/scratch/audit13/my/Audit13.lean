/- Auditor's checks on Bit.lean. Lean 4.15.0 core, no `sorry`. -/
import Bit
namespace Audit13
open Bit
/-! ## 1. Is Bit.lean about anything? A concrete closed world that hangs together: one pair. -/
abbrev V := Bool × Bool
instance (p : V → Prop) [DecidablePred p] : Decidable (∀ x, p x) :=
  decidable_of_iff (p (false,false) ∧ p (true,false) ∧ p (false,true) ∧ p (true,true))
    ⟨fun ⟨a,b,c,d⟩ x => by rcases x with ⟨x, y⟩; cases x <;> cases y <;> assumption, fun h => ⟨h _, h _, h _, h _⟩⟩
def add (u v : V) : V := (xor u.1 v.1, xor u.2 v.2)
def B (u v : V) : Bool := xor (u.1 && v.2) (u.2 && v.1)
theorem rules : Rules add B := ⟨by decide, by decide, by decide, by decide, by decide, by decide⟩
def T (u : V) : Prop := u ≠ (false, false)
instance : DecidablePred T := fun u => inferInstanceAs (Decidable (u ≠ _))
theorem closed : Closed add B T := by unfold Closed T; decide
theorem hangs : Hangs B T := by
  intro P s u v hu hv pu
  by_cases e : u = v
  · rw [← e]; exact pu
  · have k : ∀ u v : V, u ≠ (false,false) → v ≠ (false,false) → u ≠ v → B u v = true := by decide
    exact s u v hu hv (k u v hu hv e) pu
/-- the hypotheses of `forced_for_ever` are met, by the law `every` -/
example : ∀ k x y, T x → T y → B x y = true → every B (run add B (every B) T k) x y = true :=
  forced_for_ever rules closed hangs (every B) (every_nameless rules) (u := (true,false)) (v := (false,true)) (by unfold T; decide) (by unfold T; decide) rfl rfl
/-! ## 2. One item of meaning 0 (or any silent item) and `Hangs` fails, so results 2 and 4 say nothing about that world. -/
theorem zero_breaks_hangs {W : Type} {C : W → W → Bool} {S : W → Prop} {o x : W} (ho : S o) (hx : S x) (ne : x ≠ o) (sil : ∀ y, C o y = false) : ¬ Hangs C S := by
  intro h
  exact ne (h (fun z => z = o) (fun u v _ _ uv e => by rw [e, sil] at uv; cases uv) o x ho hx rfl)
/-! ## 3. Repair: ask only that the two pairs lie in one part. Then 0, silent items and other parts may be present. -/
def Joined {W : Type} (C : W → W → Bool) (S : W → Prop) (u x : W) : Prop := ∀ P : W → Prop, (∀ a b, S a → S b → C a b = true → P a → P b) → P u → P x
theorem one_bit_per_part {W σ : Type} {ad : W → W → W} {C : W → W → Bool} (R : Rules ad C) {S : W → Prop} (c : Closed ad C S) (L : Law W σ) (n : Nameless ad C L) (s : W → σ)
    (even : ∀ a x, S a → s (turn ad C a x) = s x) {u v x y : W} (j : Joined C S u x) (hu : S u) (hv : S v) (uv : C u v = true) (_hx : S x) (hy : S y) (xy : C x y = true) : L s u v = L s x y := by
  have q : ∀ a p r, S a → S p → S r → ((L s (turn ad C a p) (turn ad C a r) = L s u v) ↔ (L s p r = L s u v)) := by
    intro a p r ha _ _
    have k := n a s p r
    rw [show (fun x => s (turn ad C a x)) = s from funext (fun x => even a x ha)] at k; rw [k]
  have step := j (fun z => ∀ w, S w → C z w = true → L s z w = L s u v) (fun a b ha hb ab pa w hw bw =>
    partners_alike R c (fun p r => L s p r = L s u v) q hb ha hw (by rw [R.sym]; exact ab) bw (Bit.flip R c (fun p r => L s p r = L s u v) q ha hb ab (pa b hb ab)))
    (fun w hw uw => partners_alike R c (fun p r => L s p r = L s u v) q hu hv hw uv uw rfl)
  exact (step y hy xy).symm
/-! ## 4. If the law may see how many, result 4 fails, even from an equal start. -/
/-- act on an other pair only while its sum is there at most once -/
def rare (s : V → Nat) (u v : V) : Bool := B u v && decide (s (add u v) ≤ 1)
theorem rare_nameless : Nameless add B rare := by
  intro a s u v
  have k : turn add B a (add (turn add B a u) (turn add B a v)) = add u v := by rw [turn_add rules, turn_twice rules, turn_twice rules]
  simp only [rare, k, turn_keeps rules]
/-- one round with counts: every ordered pair of entries the law acts on leaves one more item -/
def all : List V := [(false,false),(true,false),(false,true),(true,true)]
def nextN (L : (V → Nat) → V → V → Bool) (s : V → Nat) (w : V) : Nat :=
  s w + (all.map (fun u => (all.map (fun v => if L s u v = true ∧ add u v = w then s u * s v else 0)).sum)).sum
def ones : V → Nat := fun u => if u = (false,false) then 0 else 1
/-- closed start, each meaning once: `rare` acts on every other pair in round 0 and on none in round 1 -/
theorem counting_law_stops : (∀ u v, B u v = true → rare ones u v = true) ∧ (∀ u v, rare (nextN rare ones) u v = false) := by decide
/-- closed start, counts 2, 1, 1: a nameless counting law acts on one pair and never on the others. "act when both are there once" -/
def single (s : V → Nat) (u v : V) : Bool := B u v && decide (s u = 1) && decide (s v = 1)
theorem single_nameless : Nameless add B single := by
  intro a s u v; simp only [single, turn_twice rules, turn_keeps rules]
def twoOneOne : V → Nat := fun u => if u = (false,false) then 0 else if u = (true,true) then 2 else 1
theorem one_pair_only : single twoOneOne (true,false) (false,true) = true ∧ single twoOneOne (true,false) (true,true) = false ∧ single twoOneOne (true,true) (false,true) = false := by decide
/-! ## 5. The laws "act iff the sum is there" and "act iff it is not": both nameless, both read which meanings are present. -/
open Classical in
noncomputable def echo {W : Type} (ad : W → W → W) (C : W → W → Bool) : Law W Prop := fun s u v => C u v && decide (s (ad u v))
theorem echo_nameless {W : Type} {ad : W → W → W} {C : W → W → Bool} (R : Rules ad C) : Nameless ad C (echo ad C) := by
  intro a s u v
  have k : turn ad C a (ad (turn ad C a u) (turn ad C a v)) = ad u v := by rw [turn_add R, turn_twice R, turn_twice R]
  apply Bool.eq_iff_iff.mpr
  simp only [echo, Bool.and_eq_true, decide_eq_true_eq, turn_keeps R, k]
/-- `echo` never adds a meaning, from any start: so an open world stays open for ever, though the law acts wherever a sum is there -/
theorem echo_adds_nothing {W : Type} (ad : W → W → W) (C : W → W → Bool) (s : W → Prop) : ∀ k, run ad C (echo ad C) s k = s
  | 0 => rfl
  | k+1 => by
      show next ad C (echo ad C) (run ad C (echo ad C) s k) = s
      rw [echo_adds_nothing ad C s k]; funext w; apply propext; constructor
      · rintro (h | ⟨u, v, _, _, _, l, e⟩)
        · exact h
        · rw [e]; simp only [echo, Bool.and_eq_true, decide_eq_true_eq] at l; exact l.2
      · exact .inl
/-! ## 6. In a closed world, "the law does not see how many" and "every other pair acts, whatever the counts" are one statement, given no names and one act. -/
def Holds {W : Type} (S : W → Prop) (s : W → Nat) : Prop := ∀ x, S x ↔ s x ≠ 0
theorem blind_iff_every {W : Type} [DecidableEq W] {ad : W → W → W} {C : W → W → Bool} (R : Rules ad C) {S : W → Prop} [DecidablePred S] (c : Closed ad C S) (h : Hangs C S)
    (L : Law W Nat) (n : Nameless ad C L) {s0 : W → Nat} (p0 : Holds S s0) {u v : W} (hu : S u) (hv : S v) (uv : C u v = true) (did : L s0 u v = true) :
    (∀ s s', Holds S s → Holds S s' → ∀ x y, S x → S y → C x y = true → L s x y = L s' x y) ↔ (∀ s, Holds S s → ∀ x y, S x → S y → C x y = true → L s x y = true) := by
  constructor
  · intro blind s ps x y hx hy xy
    let i : W → Nat := fun z => if S z then 1 else 0
    have pi : Holds S i := fun z => by by_cases k : S z <;> simp [i, k]
    have even : ∀ a z, S a → i (turn ad C a z) = i z := by
      intro a z ha
      have k : S (turn ad C a z) ↔ S z := ⟨fun q => by have := turn_stays c R ha q; rw [turn_twice R] at this; exact this, turn_stays c R ha⟩
      by_cases q : S z
      · simp [i, q, k.mpr q]
      · have q' : ¬ S (turn ad C a z) := fun w => q (k.mp w)
        simp only [i, if_neg q, if_neg q']
    rw [blind s i ps pi x y hx hy xy, one_bit R c h L n i even hx hy xy hu hv uv, blind i s0 pi p0 u v hu hv uv, did]
  · intro all s s' ps ps' x y hx hy xy; rw [all s ps x y hx hy xy, all s' ps' x y hx hy xy]
#print axioms blind_iff_every
#print axioms one_bit_per_part
#print axioms zero_breaks_hangs
#print axioms counting_law_stops
#print axioms one_pair_only
#print axioms echo_adds_nothing
#print axioms echo_nameless
end Audit13
