import Locality
import Reach
/-
Audit 4. The heart of R1 (`Reach.silent_far`: after n rounds a part is silent to everything n + 2 or more links away)
follows from the core's own theorem `outside_cone_commutes` in Obelisk/Readings/Locality.lean (copied unchanged).
Sites = the links between start items. Two links touch when they share an item. A start item lives on its own links.
-/
namespace CoreGivesReach
open Reach Tot Obelisk.Readings.Locality
variable {M : Type} [Tot M] {N W : Type} {other : W → W → Bool} {prod : W → W → W} {v : W → M}
abbrev Site (N W : Type) := (N × W) × (N × W)
/-- built, by positive comparisons, from start items all of whose links lie in X -/
inductive Blt (other : W → W → Bool) (prod : W → W → W) (st : List (N × W)) (X : Site N W → Prop) : W → Prop
  | item (i : N × W) : i ∈ st → (∀ j, j ∈ st → other i.2 j.2 = true → X (i, j) ∧ X (j, i)) → Blt other prod st X i.2
  | trace (p q : W) : other p q = true → Blt other prod st X p → Blt other prod st X q → Blt other prod st X (prod p q)
inductive Sp (other : W → W → Bool) (prod : W → W → W) (v : W → M) (st : List (N × W)) (X : Site N W → Prop) : M → Prop
  | zero : Sp other prod v st X 0
  | word (w : W) : Blt other prod st X w → Sp other prod v st X (v w)
  | add (a b : M) : Sp other prod v st X a → Sp other prod v st X b → Sp other prod v st X (a + b)
theorem Blt.mono {st : List (N × W)} {X Y : Site N W → Prop} (h : ∀ s, X s → Y s) {w : W} (b : Blt other prod st X w) : Blt other prod st Y w := by
  induction b with
  | item i a c => exact .item i a (fun j hj o => ⟨h _ (c j hj o).1, h _ (c j hj o).2⟩)
  | trace p q o _ _ x y => exact .trace p q o x y
theorem apart (H : Reads other prod v) (sym : ∀ p q, other p q = other q p) {st : List (N × W)} {X Y : Site N W → Prop} (dis : ∀ s, ¬ (X s ∧ Y s))
    {p : W} (a : Blt other prod st X p) : ∀ {q : W}, Blt other prod st Y q → br (v p) (v q) = 0 := by
  induction a with
  | item i hi c =>
      intro q b
      induction b with
      | item j hj e =>
          cases o : other i.2 j.2
          · exact H.neg _ _ o
          · exact absurd ⟨(c j hj o).1, (e i hi (by rw [sym]; exact o)).2⟩ (dis _)
      | trace r s o _ _ x y => rw [H.pos _ _ o, rule, x, y, br0L, br0R, addz]
  | trace r s o _ _ x y =>
      intro q b
      have t := rule (v r) (v s) (v q)
      rw [x b, y b, br0R, br0R, addz] at t
      rw [H.pos _ _ o]; exact t.symm
theorem span_br {P : M → Prop} (a : M) (z : P 0) (ad : ∀ x y, P x → P y → P (x + y)) {st : List (N × W)} {X : Site N W → Prop}
    (w : ∀ p, Blt other prod st X p → P (br a (v p))) {b : M} (s : Sp other prod v st X b) : P (br a b) := by
  induction s with
  | zero => rw [br0R]; exact z
  | word p h => exact w p h
  | add x y _ _ i j => rw [brR]; exact ad _ _ i j
theorem span_brL {P : M → Prop} (b : M) (z : P 0) (ad : ∀ x y, P x → P y → P (x + y)) {st : List (N × W)} {X : Site N W → Prop}
    (w : ∀ p, Blt other prod st X p → P (br (v p) b)) {a : M} (s : Sp other prod v st X a) : P (br a b) := by
  induction s with
  | zero => rw [br0L]; exact z
  | word p h => exact w p h
  | add x y _ _ i j => rw [brL]; exact ad _ _ i j
/-- otherness among the start items is a `LocalAlgebra` in the core's sense -/
def alg (H : Reads other prod v) (sym : ∀ p q, other p q = other q p) (st : List (N × W)) : LocalAlgebra (Site N W) M where
  zero := 0
  add := (· + ·)
  br := br
  SuppIn a X := Sp other prod v st X a
  mono h k := by
    induction h with
    | zero => exact .zero
    | word w b => exact .word w (b.mono k)
    | add _ _ _ _ x y => exact .add _ _ x y
  zero_supp _ := .zero
  add_supp a b := .add _ _ a b
  br_supp {a b X Y} ha hb := by
    refine span_brL b .zero (fun _ _ => .add _ _) (fun p hp => ?_) ha
    refine span_br (v p) .zero (fun _ _ => .add _ _) (fun q hq => ?_) hb
    cases o : other p q
    · rw [H.neg _ _ o]; exact .zero
    · rw [← H.pos _ _ o]
      exact .word _ (.trace p q o (hp.mono (fun _ h => Or.inl h)) (hq.mono (fun _ h => Or.inr h)))
  br_disjoint {a b X Y} ha hb dis := by
    refine span_brL (P := (· = 0)) b rfl (fun _ _ x y => by rw [x, y, addz]) (fun p hp => ?_) ha
    exact span_br (P := (· = 0)) (v p) rfl (fun _ _ x y => by rw [x, y, addz]) (fun q hq => apart H sym dis hp hq) hb
/-- two links touch when they share an item (and the second is a link of the start: its ends differ by at most one step) -/
def adj (d : N → Nat) (s t : Site N W) : Prop := (s.1 = t.1 ∨ s.1 = t.2 ∨ s.2 = t.1 ∨ s.2 = t.2) ∧ d t.1.1 ≤ d t.2.1 + 1 ∧ d t.2.1 ≤ d t.1.1 + 1
def links (other : W → W → Bool) (st : List (N × W)) (i : N × W) : Site N W → Prop :=
  fun s => s.1 ∈ st ∧ s.2 ∈ st ∧ other s.1.2 s.2.2 = true ∧ (s.1 = i ∨ s.2 = i)
/-- the start as the core's Hamiltonian: a list of terms, each with the sites it lives on -/
def ham (other : W → W → Bool) (v : W → M) (st l : List (N × W)) : List (M × (Site N W → Prop)) := l.map (fun i => (v i.2, links other st i))
theorem lives (sym : ∀ p q, other p q = other q p) (st : List (N × W)) (i : N × W) (hi : i ∈ st) : Blt other prod st (links other st i) i.2 :=
  .item i hi (fun j hj o => ⟨⟨hi, hj, o, Or.inl rfl⟩, ⟨hj, hi, by rw [sym]; exact o, Or.inr rfl⟩⟩)
theorem ham_local (H : Reads other prod v) (sym : ∀ p q, other p q = other q p) (st : List (N × W)) (d : N → Nat) (k : Links other st d) :
    ∀ t, t ∈ ham other v st st → (alg H sym st).SuppIn t.1 t.2 ∧ IsLocal (adj d) t.2 := by
  intro t ht
  obtain ⟨i, hi, rfl⟩ := List.mem_map.1 ht
  refine ⟨.word _ (lives sym st i hi), ?_⟩
  intro s u hs hu
  right
  refine ⟨?_, k _ hu.1 _ hu.2.1 hu.2.2.1, k _ hu.2.1 _ hu.1 (by rw [sym]; exact hu.2.2.1)⟩
  rcases hs.2.2.2 with a | a <;> rcases hu.2.2.2 with b | b
  · exact Or.inl (a.trans b.symm)
  · exact Or.inr (Or.inl (a.trans b.symm))
  · exact Or.inr (Or.inr (Or.inl (a.trans b.symm)))
  · exact Or.inr (Or.inr (Or.inr (a.trans b.symm)))
theorem ad_is (H : Reads other prod v) (sym : ∀ p q, other p q = other q p) (st : List (N × W)) (a : M) :
    ∀ l : List (N × W), ad (alg H sym st) (ham other v st l) a = br (tot v all l) a
  | [] => (br0L a).symm
  | i :: l => by
      show br (v i.2) a + ad (alg H sym st) (ham other v st l) a = _
      rw [ad_is H sym st a l]; simp only [tot, all, if_true, brL]
theorem ball_dist (d : N → Nat) (P : Site N W → Prop) (hP : ∀ s, P s → d s.1.1 ≤ 1 ∧ d s.2.1 ≤ 1) :
    ∀ k (s : Site N W), ball (adj d) k P s → d s.1.1 ≤ k + 1 ∧ d s.2.1 ≤ k + 1
  | 0, s, h => hP s h
  | k + 1, s, h => by
      rcases h with h | ⟨t, ht, ⟨a, b, c⟩⟩
      · have := ball_dist d P hP k s h; omega
      · have := ball_dist d P hP k t ht
        rcases a with e | e | e | e <;> rw [e] at this <;> omega
/-- the part's own links -/
def partLinks (other : W → W → Bool) (st : List (N × W)) (f : N → Bool) : Site N W → Prop := fun s => ∃ i, i ∈ st ∧ f i.1 = true ∧ links other st i s
theorem start_supp (H : Reads other prod v) (sym : ∀ p q, other p q = other q p) (st : List (N × W)) (f : N → Bool) :
    ∀ l : List (N × W), (∀ i, i ∈ l → i ∈ st) → (alg H sym st).SuppIn (tot v f l) (partLinks other st f)
  | [], _ => .zero
  | i :: l, h => by
      refine .add _ _ ?_ (start_supp H sym st f l (fun x hx => h x (List.mem_cons_of_mem _ hx)))
      cases c : f i.1
      · exact .zero
      · exact .word _ ((lives sym st i (h i (List.mem_cons_self _ _))).mono (fun s q => ⟨i, h i (List.mem_cons_self _ _), c, q⟩))
/-- the part at round n lives within n steps of its own links: the core's `ad_supp`, once per round -/
theorem run_supp (H : Reads other prod v) (sym : ∀ p q, other p q = other q p) (st : List (N × W)) (d : N → Nat) (k : Links other st d) (f : N → Bool) :
    ∀ n, (alg H sym st).SuppIn (tot v f (run other prod st n)) (ball (adj d) n (partLinks other st f))
  | 0 => start_supp H sym st f st (fun _ h => h)
  | n + 1 => by
      rw [motion H]
      refine (alg H sym st).add_supp ?_ ?_
      · exact (alg H sym st).mono (start_supp H sym st f st (fun _ h => h)) (fun s h => ball_mono (adj d) _ (Nat.zero_le (n + 1)) s h)
      · have := ad_supp (alg H sym st) (adj d) (ham other v st st) (ham_local H sym st d k) _ _ (run_supp H sym st d k f n)
        rw [ad_is H sym st] at this; exact this
/-- **`Reach.silent_far`, from the core's theorem.** Same bound, same premises, plus symmetry of the comparison. -/
theorem silent_far' (H : Reads other prod v) (sym : ∀ p q, other p q = other q p) (st : List (N × W)) (d : N → Nat) (k : Links other st d) (f : N → Bool)
    (z : ∀ x, f x = true → d x = 0) (n : Nat) (s : N × W) (hs : s ∈ st) (far : n + 2 ≤ d s.1) : br (v s.2) (tot v f (run other prod st n)) = 0 := by
  refine (alg H sym st).br_disjoint (.word _ (lives sym st s hs)) (run_supp H sym st d k f n) ?_
  intro t ⟨a, b⟩
  have := ball_dist d (partLinks other st f) (by
    intro u ⟨i, hi, c, l⟩
    have x := k _ l.1 _ l.2.1 l.2.2.1
    have y := k _ l.2.1 _ l.1 (by rw [sym]; exact l.2.2.1)
    have := z _ c
    rcases l.2.2.2 with e | e <;> rw [← e] at this <;> omega) n t b
  rcases a.2.2.2 with e | e <;> rw [e] at this <;> omega
#print axioms silent_far'
end CoreGivesReach
