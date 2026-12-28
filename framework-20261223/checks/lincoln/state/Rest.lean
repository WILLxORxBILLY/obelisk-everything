/-
Rest.lean -- one act at a time runs dry whenever what the picker reads comes to rest. Lean 4.15.0 core only. No `sorry`.
Stronger than `Final.settles` (the auditor's suggestion, audit 15): the picker may read any finite list of yes/no facts that stay true once they are true.
Such facts: "something means w"; "at least k things mean w" (counts up to a cap); "[x, y] has been made" (a memory of finitely many things).
-/
import Final
namespace Rest
open Bit Start State Final
variable {V : Type} {add : V → V → V} {B : V → V → Bool}
/-- finitely many facts that stay true once true come to rest -/
theorem facts_rest {A : Type} (l : List A) (fin : ∀ a, a ∈ l) (F : Nat → A → Prop) (stay : ∀ n a, F n a → F (n+1) a) : ∃ N, ∀ k, F (N+k) = F N := by
  obtain ⟨N, hN⟩ := rests (fun n => lack l (F n)) (fun n => lack_le _ _ (stay n) l)
  have still : ∀ n, N ≤ n → F (n+1) = F n := by
    intro n hn; funext a; apply propext; refine ⟨fun h => ?_, stay n a⟩
    apply Classical.byContradiction; intro c
    have a' := lack_lt (F n) (F (n+1)) (stay n) a c h l (fin a)
    have b := hN n hn; have d := hN (n+1) (by omega); omega
  refine ⟨N, fun k => ?_⟩
  induction k with
  | zero => rfl
  | succ k ih => rw [← ih]; exact still (N+k) (by omega)
/-- one act at a time; the picker reads `view n`, whatever that is, and names two meanings or waits -/
structure Picks {I Q : Type} (add : V → V → V) (B : V → V → Bool) (mean : I → V) (made : I → I → I) (view : Nat → Q) (pick : Q → Option (V × V)) (R : Nat → I → Prop) : Prop where
  step : ∀ n, (pick (view n) = none ∧ R (n+1) = R n) ∨
    ∃ i j, pick (view n) = some (mean i, mean j) ∧ R n i ∧ R n j ∧ B (mean i) (mean j) = true ∧ ∀ x, R (n+1) x ↔ R n x ∨ x = made i j
/-- **1. If what the picker reads comes to rest, only finitely many new things are made,** waiting allowed or not, whatever chooses among the things of one meaning. -/
theorem runs_dry {I Q : Type} (R0 : Rules add B) (mean : I → V) (made : I → I → I) (mm : ∀ i j, mean (made i j) = add (mean i) (mean j))
    (view : Nat → Q) (pick : Q → Option (V × V)) (R : Nat → I → Prop) (run : Picks add B mean made view pick R) (start : List I) (s0 : ∀ x, R 0 x ↔ x ∈ start)
    (rest : ∃ N, ∀ k, view (N+k) = view N) : ∃ N, ∀ n, N ≤ n → R n = R N := by
  obtain ⟨N, same⟩ := rest
  have up : ∀ n x, R n x → R (n+1) x := by
    intro n x h
    rcases run.step n with ⟨_, e⟩ | ⟨i, j, _, _, _, _, e⟩
    · rw [e]; exact h
    · exact (e x).mpr (.inl h)
  have finite : ∀ n, ∃ l : List I, ∀ x, R n x ↔ x ∈ l := by
    intro n; induction n with
    | zero => exact ⟨start, s0⟩
    | succ n ih =>
      obtain ⟨l, h⟩ := ih
      rcases run.step n with ⟨_, e⟩ | ⟨i, j, _, _, _, _, e⟩
      · exact ⟨l, by rw [e]; exact h⟩
      · exact ⟨made i j :: l, fun x => by rw [e, h, List.mem_cons]; exact or_comm⟩
  cases g : pick (view N) with
  | none =>
    refine ⟨N, fun n hn => ?_⟩
    obtain ⟨k, rfl⟩ : ∃ k, n = N + k := ⟨n - N, by omega⟩
    induction k with
    | zero => rfl
    | succ k ih =>
      rcases run.step (N+k) with ⟨_, e⟩ | ⟨i, j, p, _⟩
      · exact e.trans (ih (by omega))
      · rw [same k, g] at p; cases p
  | some pq =>
    obtain ⟨p, q⟩ := pq
    obtain ⟨l, hl⟩ := finite N
    have old : ∀ k, ∃ i j, R N i ∧ R N j ∧ ∀ x, R (N+k+1) x ↔ R (N+k) x ∨ x = made i j := by
      have back : ∀ k x, R (N+k) x → (mean x = p ∨ mean x = q) → R N x := by
        intro k; induction k with
        | zero => exact fun x h _ => h
        | succ k ih =>
          intro x h m
          rcases run.step (N+k) with ⟨_, e⟩ | ⟨i, j, g', hi, hj, b, e⟩
          · exact ih x (by rw [← e]; exact h) m
          · rw [same k, g] at g'
            have e1 : p = mean i := congrArg Prod.fst (Option.some.inj g')
            have e2 : q = mean j := congrArg Prod.snd (Option.some.inj g')
            rcases (e x).mp h with a | a
            · exact ih x a m
            · exfalso; rw [a, mm, ← e1, ← e2] at m; rw [← e1, ← e2] at b
              have r := reads R0 b
              rcases m with m | m
              · have := r.2.1; rw [m, R0.silent] at this; cases this
              · have := r.2.2.1; rw [m, R0.silent] at this; cases this
      intro k
      rcases run.step (N+k) with ⟨g', _⟩ | ⟨i, j, g', hi, hj, b, e⟩
      · rw [same k, g] at g'; cases g'
      · rw [same k, g] at g'
        exact ⟨i, j, back k i hi (.inl (congrArg Prod.fst (Option.some.inj g')).symm), back k j hj (.inr (congrArg Prod.snd (Option.some.inj g')).symm), e⟩
    let P : List (I × I) := l.flatMap (fun i => l.map (fun j => (i, j)))
    obtain ⟨M, hM⟩ := rests (fun k => lack P (fun ij => R (N+k) (made ij.1 ij.2))) (fun k => lack_le _ _ (fun ij h => up (N+k) _ h) P)
    have rest : ∀ k, M ≤ k → R (N+k+1) = R (N+k) := by
      intro k hk
      obtain ⟨i, j, hi, hj, e⟩ := old k
      by_cases c : R (N+k) (made i j)
      · funext x; apply propext; rw [e]; exact ⟨fun h => h.elim id (fun h => h ▸ c), .inl⟩
      · have m : (i, j) ∈ P := List.mem_flatMap.mpr ⟨i, (hl i).mp hi, List.mem_map.mpr ⟨j, (hl j).mp hj, rfl⟩⟩
        have a := lack_lt (fun ij : I × I => R (N+k) (made ij.1 ij.2)) (fun ij => R (N+(k+1)) (made ij.1 ij.2)) (fun ij h => up (N+k) _ h) (i, j) c ((e _).mpr (.inr rfl)) P m
        have b := hM k hk; have d := hM (k+1) (by omega); simp only at b d; omega
    refine ⟨N+M, fun n hn => ?_⟩
    obtain ⟨k, rfl⟩ : ∃ k, n = N + M + k := ⟨n - (N+M), by omega⟩
    induction k with
    | zero => rfl
    | succ k ih => have := rest (M+k) (by omega); rw [← Nat.add_assoc] at this; exact this.trans (ih (by omega))
/-- **2. So a memory of finitely many lasting facts is not enough.** The picker reads a finite list of facts about the record that stay true when things are added. -/
theorem finite_memory_runs_dry {I A : Type} (R0 : Rules add B) (mean : I → V) (made : I → I → I) (mm : ∀ i j, mean (made i j) = add (mean i) (mean j))
    (l : List A) (fin : ∀ a, a ∈ l) (fact : A → (I → Prop) → Prop) (lasting : ∀ a (S T : I → Prop), (∀ x, S x → T x) → fact a S → fact a T)
    (pick : (A → Prop) → Option (V × V)) (R : Nat → I → Prop) (run : Picks add B mean made (fun n a => fact a (R n)) pick R) (start : List I) (s0 : ∀ x, R 0 x ↔ x ∈ start) : ∃ N, ∀ n, N ≤ n → R n = R N := by
  refine runs_dry R0 mean made mm _ pick R run start s0 (facts_rest l fin (fun n a => fact a (R n)) (fun n a h => lasting a _ _ (fun x hx => ?_) h))
  rcases run.step n with ⟨_, e⟩ | ⟨i, j, _, _, _, _, e⟩
  · rw [e]; exact hx
  · exact (e x).mpr (.inl hx)
/-- "at least k things mean w" is such a fact -/
def AtLeast {I : Type} (mean : I → V) (w : V) (k : Nat) (S : I → Prop) : Prop := ∃ l : List I, l.Nodup ∧ l.length = k ∧ ∀ x, x ∈ l → S x ∧ mean x = w
theorem atLeast_lasts {I : Type} (mean : I → V) (w : V) (k : Nat) (S T : I → Prop) (h : ∀ x, S x → T x) : AtLeast mean w k S → AtLeast mean w k T :=
  fun ⟨l, a, b, c⟩ => ⟨l, a, b, fun x hx => ⟨h x (c x hx).1, (c x hx).2⟩⟩
/-- "this thing has been made" is such a fact -/
theorem made_lasts {I : Type} (i : I) (S T : I → Prop) (h : ∀ x, S x → T x) : S i → T i := h i
#print axioms runs_dry
#print axioms finite_memory_runs_dry
#print axioms atLeast_lasts
end Rest
