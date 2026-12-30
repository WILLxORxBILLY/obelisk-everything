/-
EveryRun.lean -- nothing left out in EVERY run: then chance may decide when, within a deadline, and never whether. Lean 4.15.0 core only. No `sorry`. Imports Now.
A run is any endless path through what may happen, also one that has chance 0.
1. `deadline`          finitely many things may happen at each beat, and no run waits for ever: then there is a number of beats, fixed beforehand, within which the waiting ends in every run.
2. `never_full`        at each beat some of the ready ones go, any so many of them: if it is never all of them, some run leaves a given one out.
3. `none_may_wait`     whether a ready comparison may be passed over now depends on the two only, by meaning, with no names: if any two may be passed over, some run leaves [x, y] out. So with "every run" none may be passed over: all that is ready goes at each beat.
-/
import Now
namespace EveryRun
/-! ## 1. A deadline -/
section
variable {H : Type}
/-- `Wait next U d h`: from h one can go on for d beats with U all the way -/
inductive Wait (next : H → List H) (U : H → Prop) : Nat → H → Prop
  | now {h : H} : U h → Wait next U 0 h
  | on {d : Nat} {h h' : H} : U h → h' ∈ next h → Wait next U d h' → Wait next U (d+1) h
theorem Wait.less {next : H → List H} {U : H → Prop} : ∀ {d h}, Wait next U (d+1) h → Wait next U d h
  | 0, _, .on u _ _ => .now u
  | _+1, _, .on u m w => .on u m w.less
theorem Wait.le {next : H → List H} {U : H → Prop} {d e : Nat} {h : H} (l : d ≤ e) (w : Wait next U e h) : Wait next U d h := by
  induction e with
  | zero => rw [Nat.le_zero.1 l]; exact w
  | succ e ih => rcases Nat.lt_or_ge d (e+1) with x | x
                 · exact ih (Nat.le_of_lt_succ x) w.less
                 · rw [Nat.le_antisymm l x]; exact w
theorem Wait.here {next : H → List H} {U : H → Prop} {d : Nat} {h : H} : Wait next U d h → U h | .now u => u | .on u _ _ => u
/-- if one can wait any number of beats from h, then also from one of the things that may come next -/
theorem step {next : H → List H} {U : H → Prop} {h : H} (w : ∀ d, Wait next U d h) : ∃ h', h' ∈ next h ∧ ∀ d, Wait next U d h' := by
  apply Classical.byContradiction; intro no
  have each : ∀ h' ∈ next h, ∃ d, ¬ Wait next U d h' := fun h' m => Classical.byContradiction fun k => no ⟨h', m, fun d => Classical.byContradiction fun q => k ⟨d, q⟩⟩
  have all : ∀ l : List H, (∀ h' ∈ l, ∃ d, ¬ Wait next U d h') → ∃ D, ∀ h' ∈ l, ¬ Wait next U D h' := by
    intro l; induction l with
    | nil => exact fun _ => ⟨0, fun _ m => by cases m⟩
    | cons a l ih =>
      intro e; obtain ⟨D, hD⟩ := ih fun h' m => e h' (List.mem_cons_of_mem _ m); obtain ⟨d, hd⟩ := e a (List.mem_cons_self _ _)
      refine ⟨max D d, fun h' m q => ?_⟩
      rcases List.mem_cons.1 m with rfl | m
      · exact hd (q.le (Nat.le_max_right _ _))
      · exact hD h' m (q.le (Nat.le_max_left _ _))
  obtain ⟨D, hD⟩ := all _ each
  cases w (D+1) with | on _ m q => exact hD _ m q
/-- **A deadline.** At each beat finitely many things may happen (`next`). U says that a given one still waits. If in every run from h the waiting ends, then there is a number d, fixed at h, such that it ends within d beats, whatever happens. (Kőnig's lemma.) -/
theorem deadline {next : H → List H} {U : H → Prop} {h : H} (every : ∀ f : Nat → H, f 0 = h → (∀ n, f (n+1) ∈ next (f n)) → ∃ n, ¬ U (f n)) : ∃ d, ¬ Wait next U d h := by
  apply Classical.byContradiction; intro no
  have w : ∀ d, Wait next U d h := fun d => Classical.byContradiction fun q => no ⟨d, q⟩
  let T := {h : H // ∀ d, Wait next U d h}
  let g : T → T := fun t => ⟨Classical.choose (step t.2), (Classical.choose_spec (step t.2)).2⟩
  let f : Nat → T := fun n => Nat.rec ⟨h, w⟩ (fun _ t => g t) n
  obtain ⟨n, hn⟩ := every (fun n => (f n).1) rfl fun n => (Classical.choose_spec (step (f n).2)).1
  exact hn ((f n).2 0).here
/-- and a deadline is enough -/
theorem deadline_enough {next : H → List H} {U : H → Prop} : ∀ {d h}, ¬ Wait next U d h → ∀ f : Nat → H, f 0 = h → (∀ n, f (n+1) ∈ next (f n)) → ∃ n, n ≤ d ∧ ¬ U (f n) := by
  intro d; induction d with
  | zero => intro h no f e _; exact ⟨0, Nat.le_refl _, fun u => no (.now (e ▸ u))⟩
  | succ d ih =>
    intro h no f e r
    by_cases u : U h
    · obtain ⟨n, l, k⟩ := ih (h := f 1) (fun q => no (.on u (e ▸ r 0) q)) (fun n => f (n+1)) rfl fun n => r (n+1)
      exact ⟨n+1, Nat.succ_le_succ l, k⟩
    · exact ⟨0, Nat.zero_le _, by rw [e]; exact u⟩
end
/-! ## 2. All alike -/
/-- **If it is never all of them, some run leaves p out.** `ready h` is what is ready at the record h, `m h` how many go (it may look at everything), `go h b` the record after the batch b. Any so many of the ready ones may be the batch. What is not done stays ready. -/
theorem never_full {H A : Type} (ready : H → List A) (m : H → Nat) (go : H → List A → H) {p : A} (keeps : ∀ h b, p ∈ ready h → p ∉ b → p ∈ ready (go h b)) (once : ∀ h, (ready h).Nodup)
    (never : ∀ h, p ∈ ready h → m h < (ready h).length) {h0 : H} (r0 : p ∈ ready h0) :
    ∃ f : Nat → H, f 0 = h0 ∧ (∀ n, ∃ b : List A, b.Nodup ∧ (∀ x ∈ b, x ∈ ready (f n)) ∧ b.length = m (f n) ∧ f (n+1) = go (f n) b) ∧ ∀ n, p ∈ ready (f n) := by
  classical
  let b : H → List A := fun h => ((ready h).erase p).take (m h)
  have nb : ∀ h, p ∉ b h := fun h q => (List.Nodup.not_mem_erase (once h)) (List.mem_of_mem_take q)
  let f : Nat → H := fun n => Nat.rec h0 (fun _ h => go h (b h)) n
  have stay : ∀ n, p ∈ ready (f n) := fun n => by
    induction n with
    | zero => exact r0
    | succ n ih => exact keeps (f n) _ ih (nb _)
  refine ⟨f, rfl, fun n => ⟨b (f n), ((once _).erase p).sublist (List.take_sublist _ _), fun x hx => List.mem_of_mem_erase (List.mem_of_mem_take hx), ?_, rfl⟩, stay⟩
  show (((ready (f n)).erase p).take (m (f n))).length = _
  have := never (f n) (stay n); rw [List.length_take, List.length_erase_of_mem (stay n)]; omega
/-! ## 3. Only the two -/
open OnlyThoseTwo Thing Now
variable {M : Type} (F : Frame M)
/-- **None may wait.** P R u v says: at the record R, u with v may be passed over now. It depends on the two only, reads what they mean and names nothing. If some two others may be passed over, then from any start with two others x, y, [x, y] not there, there is a run in which [x, y] is never made: at each beat all the others that are ready may go, or not (`rest`), and x with y is passed over.
So if no run is to leave anything out, no two others may ever be passed over: all that is ready goes at each beat, and nothing is left to chance. -/
theorem none_may_wait {P : Law M} (two : OnlyTwo P) (mg : ByMeaning F P) (nn : NoNames F P) (some : Acts F P) (rest : Rec M → Rec M) {S : Rec M} {x y : Thing M} (b : F.B (mean F x) (mean F y) = true) (new : made x y ∉ S)
    (ok : ∀ R c, c ∈ rest R → c ≠ made x y) :
    ∃ R : Nat → Rec M, R 0 = S ∧ (∀ n, R (n+1) = R n ++ rest (R n)) ∧ (∀ n, P (R n) x y) ∧ ∀ n, made x y ∉ R n := by
  refine ⟨fun n => Nat.rec S (fun _ R => R ++ rest R) n, rfl, fun _ => rfl, fun n => every_other F two mg nn some _ _ _ b, fun n => ?_⟩
  induction n with
  | zero => exact new
  | succ n ih => intro h; rcases List.mem_append.1 h with h | h
                 · exact ih h
                 · exact ok _ _ h rfl
#print axioms deadline
#print axioms deadline_enough
#print axioms never_full
#print axioms none_may_wait
end EveryRun
