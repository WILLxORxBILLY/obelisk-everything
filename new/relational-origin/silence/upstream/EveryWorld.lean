/-
EveryWorld.lean -- the world of one x and one y is in every world in which two are other, also where there is no beginning and where things go into their own making. Lean 4.15.0 core only. No `sorry`.
Imports OneStart (step 180) and Begins (`Past`, `Full`, `Into`, `Explains`).
A `World`: each thing was given or made of two others; comparison adds up; each two others make a thing ("Yes, all of it"). Nothing else is asked: pasts may go back without end, and things may go into their own making.
1. `copies`                 what is made of any two others a and d follows the world of one x and one y, step for step, with the same otherness. In a world with loops things may fall together there.
2. `a_copy_in_every_world`  but let a be other to anything at all, say to c. Then some d, made of a and c, starts with a TRUE copy, a and d being its x and y: no two things fall together.
   How. Look at the things that are other to a. When such a thing was made, exactly one of its two makers is other to a (`nx`). So there is just one way back among them, and it never meets a.
   Go up from c: b 0 = c, b (n+1) = [a, b n]. The way back from b n goes b n, ..., b 1, c, and on from c (or stays there, if c was given).
   If that way comes round to c after P steps, it misses b P, b 2P, b 3P, ... (`c_misses`). A fold would need a way back from c, or from a maker of a, to d. For d = b (P q) with q large there is none.
3. `no_way_back`            a world in which some past never stops does not go into any world made from a start.   `least_of_all`: both together.
4. `with_loops`             such worlds are there: three things, each made of the other two, and all that is made of them.   `explains_itself`: the list of those three holds the making of each. So `Begins.every_record_begins`, said of a list, does need
                            that nothing goes into its own making; the copy does not. No run makes such a list: `Audit31.no_run_makes_a_loop`.
-/
import OneStart
import Begins
namespace EveryWorld
open OnlyThoseTwo Thing Now Begins
variable {W : Type} {p : Past W} {B : W → W → Bool}
structure World (p : Past W) (B : W → W → Bool) : Prop where
  full : Full p B
  all : ∀ u v, B u v = true → ∃ c, p c = some (u, v)
/-! ## Step for step -/
/-- x goes to a, y to b, and what is made to what is made there -/
noncomputable def go (p : Past W) (a b : W) : Thing (Fin 4) → W
  | start m _ => if m = 1 then a else b
  | made u v => @dite _ (∃ c, p c = some (go p a b u, go p a b v)) (Classical.propDecidable _) (fun h => Classical.choose h) (fun _ => a)
theorem go_made (w : World p B) {a b : W} {u v : Thing (Fin 4)} (o : B (go p a b u) (go p a b v) = true) : p (go p a b (made u v)) = some (go p a b u, go p a b v) := by
  have h := w.all _ _ o
  have e : go p a b (made u v) = Classical.choose h := by rw [go]; exact dif_pos h
  rw [e]; exact Classical.choose_spec h
theorem x_or_y {c : Thing (Fin 4)} (h : c ∈ [x, y]) : c = x ∨ c = y := (List.mem_cons.1 h).imp id List.mem_singleton.1
/-- **Step for step.** -/
theorem copies (w : World p B) {a b : W} (o : B a b = true) : ∀ n c d, OneStart.size c + OneStart.size d ≤ n → From one [x, y] c → From one [x, y] d → B (go p a b c) (go p a b d) = one.B (mean one c) (mean one d) := by
  have r := w.full
  intro n; induction n with
  | zero => intro c d l; exact absurd (Nat.lt_of_lt_of_le (Nat.add_pos_left (OneStart.size_pos c) _) l) (Nat.lt_irrefl _)
  | succ n ih =>
    have left : ∀ u v d, OneStart.size (made u v) + OneStart.size d ≤ n + 1 → From one [x, y] (made u v) → From one [x, y] d → B (go p a b (made u v)) (go p a b d) = one.B (mean one (made u v)) (mean one d) := by
      intro u v d l h hd
      cases h with
      | there h => rcases x_or_y h with h | h <;> cases h
      | made hu hv b' =>
        have pu := OneStart.size_pos u; have pv := OneStart.size_pos v; have pd := OneStart.size_pos d
        have l : OneStart.size u + OneStart.size v + OneStart.size d ≤ n + 1 := l
        have uv := (ih u v (by omega) hu hv).trans b'
        rw [r.adds _ _ _ (go_made w uv), ih u d (by omega) hu hd, ih v d (by omega) hv hd]
        simp only [mean]; rw [one.symm (one.add _ _), one.B_add, one.symm (mean one d), one.symm (mean one d)]
    intro c d l hc hd
    cases c with
    | made u v => exact left u v d l hc hd
    | start m i => cases d with
      | made u v => rw [r.symm, one.symm]; exact left u v _ (by rw [Nat.add_comm]; exact l) hd hc
      | start m' i' =>
        have hc : (start m i : Thing (Fin 4)) = x ∨ start m i = y := by cases hc with | there h => exact x_or_y h
        have hd : (start m' i' : Thing (Fin 4)) = x ∨ start m' i' = y := by cases hd with | there h => exact x_or_y h
        rcases hc with e | e <;> rcases hd with e' | e' <;> rw [e, e']
        · exact r.self a
        · exact o
        · exact (r.symm b a).trans o
        · exact r.self b
theorem same (w : World p B) {a b : W} (o : B a b = true) {c d : Thing (Fin 4)} (hc : From one [x, y] c) (hd : From one [x, y] d) : B (go p a b c) (go p a b d) = one.B (mean one c) (mean one d) := copies w o _ c d (Nat.le_refl _) hc hd
theorem made_there (w : World p B) {a b : W} (o : B a b = true) {u v : Thing (Fin 4)} (h : From one [x, y] (made u v)) : From one [x, y] u ∧ From one [x, y] v ∧ one.B (mean one u) (mean one v) = true ∧ p (go p a b (made u v)) = some (go p a b u, go p a b v) := by
  cases h with
  | there h => rcases x_or_y h with h | h <;> cases h
  | made hu hv b' => exact ⟨hu, hv, b', go_made w ((same w o hu hv).trans b')⟩
/-! ## The one way back -/
/-- the maker of z that is other to a; z itself if z was given -/
def nx (p : Past W) (B : W → W → Bool) (a z : W) : W := match p z with | none => z | some m => if B a m.1 = true then m.1 else m.2
def it (f : W → W) : Nat → W → W | 0, z => z | n+1, z => it f n (f z)
theorem it_add (f : W → W) : ∀ m n z, it f (m + n) z = it f n (it f m z)
  | 0, n, z => by rw [Nat.zero_add]; rfl
  | m+1, n, z => by rw [Nat.succ_add]; exact it_add f m n (f z)
/-- made of a and d, and of nothing else -/
inductive Of2 (p : Past W) (a d : W) : W → Prop
  | a : Of2 p a d a
  | d : Of2 p a d d
  | made {z u v : W} : p z = some (u, v) → Of2 p a d u → Of2 p a d v → Of2 p a d z
theorem adds' (r : Full p B) {z u v : W} (h : p z = some (u, v)) (a : W) : B a z = xor (B a u) (B a v) := by rw [r.symm a z, r.adds z u v h, r.symm u, r.symm v]
/-- what is made of a and d, and is other to a, has d on its way back -/
theorem way_to_d (r : Full p B) {a d z : W} (h : Of2 p a d z) : B a z = true → ∃ k, it (nx p B a) k z = d := by
  induction h with
  | a => intro b; rw [r.self] at b; cases b
  | d => exact fun _ => ⟨0, rfl⟩
  | @made z u v e _ _ iu iv =>
    intro b
    cases hu : B a u with
    | true => obtain ⟨k, hk⟩ := iu hu; exact ⟨k+1, by show it _ k (nx p B a z) = d; rw [show nx p B a z = u by simp only [nx, e, hu, if_true]]; exact hk⟩
    | false =>
      rw [adds' r e, hu] at b
      obtain ⟨k, hk⟩ := iv (by simpa using b)
      exact ⟨k+1, by show it _ k (nx p B a z) = d; rw [show nx p B a z = v by simp [nx, e, hu]]; exact hk⟩
/-! ## Going up from c -/
/-- b 0 = c, and b (n+1) is made of a and b n, always on the same side -/
structure Up (p : Past W) (B : W → W → Bool) (a c : W) (b : Nat → W) : Prop where
  zero : b 0 = c
  other : ∀ n, B a (b n) = true
  side : (∀ n, p (b (n+1)) = some (a, b n)) ∨ ∀ n, p (b (n+1)) = some (b n, a)
  new : ∀ n, b (n+1) ≠ c
theorem up_other (w : World p B) {a : W} (l : Bool) (z : { z // B a z = true }) : ∃ z' : { z // B a z = true }, p z'.1 = some (if l then (a, z.1) else (z.1, a)) := by
  have r := w.full
  cases l with
  | true => obtain ⟨z', e⟩ := w.all a z.1 z.2
            exact ⟨⟨z', by rw [adds' r e, r.self, z.2]; rfl⟩, e⟩
  | false => obtain ⟨z', e⟩ := w.all z.1 a ((r.symm _ _).trans z.2)
             exact ⟨⟨z', by rw [adds' r e, r.self, z.2]; rfl⟩, e⟩
noncomputable def climbUp (w : World p B) {a c : W} (o : B a c = true) (l : Bool) : Nat → { z // B a z = true } | 0 => ⟨c, o⟩ | n+1 => Classical.choose (up_other w l (climbUp w o l n))
theorem climbUp_made (w : World p B) {a c : W} (o : B a c = true) (l : Bool) (n : Nat) : p (climbUp w o l (n+1)).1 = some (if l then (a, (climbUp w o l n).1) else ((climbUp w o l n).1, a)) := Classical.choose_spec (up_other w l (climbUp w o l n))
/-- not both sides can come round to c: c would be [a, _] and [_, a] -/
theorem there_is_up (w : World p B) {a c : W} (o : B a c = true) : ∃ b, Up p B a c b := by
  by_cases h : ∀ n, (climbUp w o true (n+1)).1 ≠ c
  · exact ⟨fun n => (climbUp w o true n).1, rfl, fun n => (climbUp w o true n).2, .inl fun n => climbUp_made w o true n, h⟩
  · refine ⟨fun n => (climbUp w o false n).1, rfl, fun n => (climbUp w o false n).2, .inr fun n => climbUp_made w o false n, fun n e => ?_⟩
    obtain ⟨m, e'⟩ := Classical.not_forall.1 h
    have e' := Classical.not_not.1 e'
    have h1 := climbUp_made w o true m; have h2 := climbUp_made w o false n
    rw [e'] at h1; rw [e] at h2
    have := h1.symm.trans h2
    simp only [if_true, Bool.false_eq_true, if_false, Option.some.injEq, Prod.mk.injEq] at this
    have k := (climbUp w o false n).2; rw [← this.1, w.full.self] at k; cases k
section
variable {a c : W} {b : Nat → W} (r : Full p B) (up : Up p B a c b)
include r up
theorem nx_up (n : Nat) : nx p B a (b (n+1)) = b n := by
  rcases up.side with s | s
  · simp [nx, s n, r.self]
  · simp [nx, s n, up.other n]
theorem down : ∀ i j, it (nx p B a) i (b (i + j)) = b j
  | 0, j => by rw [Nat.zero_add]; rfl
  | i+1, j => by show it _ i (nx p B a (b (i + 1 + j))) = b j; rw [show i + 1 + j = (i + j) + 1 by omega, nx_up r up]; exact down i j
theorem to_c (i : Nat) : it (nx p B a) i (b i) = c := by have := down r up i 0; rw [Nat.add_zero, up.zero] at this; exact this
/-- no two of the b's are one -/
theorem apart {i j : Nat} (e : b i = b (i + j)) : j = 0 := by
  cases j with
  | zero => rfl
  | succ j =>
    have h := to_c r up i; rw [e, down r up i (j+1)] at h
    exact absurd h (up.new j)
theorem same_place {i j : Nat} (e : b i = b j) : i = j := by
  rcases Nat.le_total i j with h | h
  · have := apart r up (i := i) (j := j - i) (by rw [Nat.add_sub_cancel' h]; exact e); omega
  · have := apart r up (i := j) (j := i - j) (by rw [Nat.add_sub_cancel' h]; exact e.symm); omega
/-- **The way back from c misses b P, b 2P, b 3P, ...** -/
theorem c_misses : ∃ P, 0 < P ∧ ∀ q, 0 < q → ∀ k, it (nx p B a) k c ≠ b (P * q) := by
  by_cases h : ∃ j k, 0 < j ∧ it (nx p B a) k c = b j
  · obtain ⟨j, k, hj, e⟩ := h
    have round : it (nx p B a) (k + j) c = c := by rw [it_add, e]; exact to_c r up j
    have rounds : ∀ q, it (nx p B a) ((k + j) * q) c = c := fun q => by
      induction q with
      | zero => rfl
      | succ q ih => rw [Nat.mul_succ, it_add, ih]; exact round
    refine ⟨k + j, Nat.add_pos_right k hj, fun q hq i e' => ?_⟩
    have h1 : it (nx p B a) (i + (k + j) * q) c = c := by rw [it_add, e']; exact to_c r up _
    have h2 : it (nx p B a) (i + (k + j) * q) c = b ((k + j) * q) := by rw [Nat.add_comm, it_add, rounds, e']
    have h3 : b 0 = b ((k + j) * q) := by rw [up.zero, ← h2, h1]
    have := same_place r up h3
    exact absurd this.symm (Nat.ne_of_gt (Nat.mul_pos (Nat.add_pos_right k hj) hq))
  · exact ⟨1, Nat.one_pos, fun q hq k e => h ⟨1 * q, k, by omega, e⟩⟩
/-- and so does the way back from any thing z, from some multiple of P on -/
theorem z_misses {P : Nat} (hP : 0 < P) (cm : ∀ q, 0 < q → ∀ k, it (nx p B a) k c ≠ b (P * q)) (z : W) : ∃ q, 0 < q ∧ ∀ k, it (nx p B a) k z ≠ b (P * q) := by
  by_cases h : ∃ k, it (nx p B a) k z = b P
  · obtain ⟨k, e⟩ := h
    refine ⟨k + 2, by omega, fun k' e' => ?_⟩
    have big : P + (k + 1) ≤ P * (k + 2) := by
      have : P * (k + 2) = P + P * (k + 1) := by rw [Nat.mul_succ, Nat.add_comm]
      rw [this]; exact Nat.add_le_add_left (Nat.le_mul_of_pos_left _ hP) _
    rcases Nat.le_total k' k with l | l
    · have h1 : it (nx p B a) (k - k') (b (P * (k + 2))) = b P := by rw [← e', ← it_add, Nat.add_sub_cancel' l]; exact e
      have h2 := down r up (k - k') (P * (k + 2) - (k - k')); rw [Nat.add_sub_cancel' (by omega)] at h2
      have := same_place r up (h2.symm.trans h1); omega
    · have h1 : it (nx p B a) (k' - k) (b P) = b (P * (k + 2)) := by rw [← e, ← it_add, Nat.add_sub_cancel' l]; exact e'
      rcases Nat.le_total (k' - k) P with m | m
      · have h2 := down r up (k' - k) (P - (k' - k)); rw [Nat.add_sub_cancel' m] at h2
        have := same_place r up (h2.symm.trans h1); omega
      · refine cm (k + 2) (by omega) (k' - k - P) ?_
        rw [← to_c r up P, ← it_add, Nat.add_sub_cancel' m]; exact h1
  · exact ⟨1, Nat.one_pos, fun k e => h ⟨k, by rw [Nat.mul_one] at e; exact e⟩⟩
end
/-! ## The copy -/
theorem go_of2 (w : World p B) {a d : W} (o : B a d = true) {t : Thing (Fin 4)} (h : From one [x, y] t) : Of2 p a d (go p a d t) := by
  induction h with
  | there h => rcases x_or_y h with rfl | rfl
               · exact .a
               · exact .d
  | made hu hv b iu iv => exact .made (made_there w o (.made hu hv b)).2.2.2 iu iv
/-- if neither a nor d is made of a and d, no two things fall together -/
theorem true_copy (w : World p B) {a d : W} (o : B a d = true) (na : ∀ u v, p a = some (u, v) → Of2 p a d u → Of2 p a d v → False) (nd : ∀ u v, p d = some (u, v) → Of2 p a d u → Of2 p a d v → False) :
    ∀ s t, From one [x, y] s → From one [x, y] t → go p a d s = go p a d t → s = t := by
  have ends : ∀ s ∈ [x, y], ∀ u v, From one [x, y] (made u v) → go p a d s ≠ go p a d (made u v) := fun s hs u v h e => by
    obtain ⟨hu, hv, _, e'⟩ := made_there w o h
    rw [← e] at e'
    rcases x_or_y hs with rfl | rfl
    · exact na _ _ e' (go_of2 w o hu) (go_of2 w o hv)
    · exact nd _ _ e' (go_of2 w o hu) (go_of2 w o hv)
  intro s; induction s with
  | start m i =>
    intro t hs ht e
    have hs' : (start m i : Thing (Fin 4)) ∈ [x, y] := by cases hs with | there h => exact h
    cases t with
    | made u v => exact absurd e (ends _ hs' u v ht)
    | start m' i' =>
      have ht' : (start m' i' : Thing (Fin 4)) ∈ [x, y] := by cases ht with | there h => exact h
      have k := same w o hs ht; rw [e, w.full.self] at k
      rcases x_or_y hs' with h | h <;> rcases x_or_y ht' with h' | h' <;> rw [h, h'] at k ⊢ <;> exact absurd k (by decide)
  | made u v iu iv =>
    intro t hs ht e
    cases t with
    | start m' i' => exact absurd e.symm (ends _ (by cases ht with | there h => exact h) u v hs)
    | made u' v' =>
      obtain ⟨hu, hv, _, h⟩ := made_there w o hs; obtain ⟨hu', hv', _, h'⟩ := made_there w o ht
      rw [e, h'] at h; injection h with h; injection h with h1 h2
      rw [iu _ hu hu' h1.symm, iv _ hv hv' h2.symm]
/-- **A copy in every world.** Loops or none, a beginning or none: if two are other, some two others start a true copy of the world of one x and one y. The one of them may be any thing that is other to something. -/
theorem a_copy_in_every_world (w : World p B) {a c : W} (o : B a c = true) :
    ∃ d, B a d = true ∧ (∀ u v, From one [x, y] (made u v) → p (go p a d (made u v)) = some (go p a d u, go p a d v)) ∧ (∀ s t, From one [x, y] s → From one [x, y] t → go p a d s = go p a d t → s = t) ∧
      ∀ s t, From one [x, y] s → From one [x, y] t → B (go p a d s) (go p a d t) = one.B (mean one s) (mean one t) := by
  have r := w.full
  obtain ⟨b, up⟩ := there_is_up w o
  obtain ⟨P, hP, cm⟩ := c_misses r up
  -- a maker of a, if a was made
  have : ∃ q, 0 < q ∧ ∀ u v, p a = some (u, v) → ∀ k, it (nx p B a) k u ≠ b (P * q) := by
    cases e : p a with
    | none => exact ⟨1, Nat.one_pos, fun u v h => by cases h⟩
    | some m => obtain ⟨q, hq, h⟩ := z_misses r up hP cm m.1
                exact ⟨q, hq, fun u v e' => by injection e' with e'; rw [show u = m.1 by rw [e']]; exact h⟩
  obtain ⟨q, hq, um⟩ := this
  have od := up.other (P * q)
  refine ⟨b (P * q), od, fun u v h => (made_there w od h).2.2.2, true_copy w od (fun u v e hu _ => ?_) (fun u v e hu hv => ?_), fun _ _ => same w od⟩
  · have bu : B a u = true := by rw [r.adds a u v e, r.self, r.symm, w.full.others a u v e]; rfl
    obtain ⟨k, hk⟩ := way_to_d r hu bu; exact um u v e k hk
  · obtain ⟨j, ej⟩ : ∃ j, P * q = j + 1 := ⟨P * q - 1, by have := Nat.mul_pos hP hq; omega⟩
    have back : Of2 p a (b (P * q)) (b j) := by
      rcases up.side with s | s
      · have := s j; rw [← ej, e] at this; injection this with this; injection this with _ h2; exact h2 ▸ hv
      · have := s j; rw [← ej, e] at this; injection this with this; injection this with h1 _; exact h1 ▸ hu
    obtain ⟨k, hk⟩ := way_to_d r back (up.other j)
    rcases Nat.le_total k j with l | l
    · have h2 := down r up k (j - k); rw [Nat.add_sub_cancel' l] at h2
      have := same_place r up (h2.symm.trans hk); omega
    · refine cm q hq (k - j) ?_
      rw [← to_c r up j, ← it_add, Nat.add_sub_cancel' l]; exact hk
/-- a was one of the two makers of c -/
def Mk (p : Past W) (a c : W) : Prop := ∃ u v, p c = some (u, v) ∧ (a = u ∨ a = v)
/-- **No way back.** If the things of a world go to written-out things, each made thing to what its makers go to, every past stops. -/
theorem no_way_back {M : Type} {g : W → Thing M} (k : ∀ c u v, p c = some (u, v) → g c = made (g u) (g v)) : ∀ c, Acc (Mk p) c := by
  have : ∀ n c, depth (g c) < n → Acc (Mk p) c := fun n => by
    induction n with
    | zero => exact fun _ h => absurd h (Nat.not_lt_zero _)
    | succ n ih =>
      refine fun c h => ⟨c, fun a m => ih a ?_⟩
      obtain ⟨u, v, e, m⟩ := m
      rw [k c u v e] at h
      have l := Nat.le_of_lt_succ h
      rcases m with rfl | rfl
      · exact Nat.lt_of_lt_of_le (Nat.lt_succ_of_le (Nat.le_max_left _ _)) l
      · exact Nat.lt_of_lt_of_le (Nat.lt_succ_of_le (Nat.le_max_right _ _)) l
  exact fun c => this _ c (Nat.lt_succ_self _)
/-- **The least of all worlds,** with no word on loops or on a beginning: it is in every world in which two are other, and no world with a past that never stops goes into it. -/
theorem least_of_all (w : World p B) {a c : W} (o : B a c = true) :
    (∃ f : Thing (Fin 4) → W, (∀ u v, From one [x, y] (made u v) → p (f (made u v)) = some (f u, f v)) ∧ (∀ s t, From one [x, y] s → From one [x, y] t → f s = f t → s = t) ∧
      ∀ s t, From one [x, y] s → From one [x, y] t → B (f s) (f t) = one.B (mean one s) (mean one t)) ∧
    ((∃ z, ¬ Acc (Mk p) z) → ¬ ∃ g : W → Thing (Fin 4), ∀ z u v, p z = some (u, v) → g z = made (g u) (g v)) := by
  obtain ⟨d, _, h1, h2, h3⟩ := a_copy_in_every_world w o
  exact ⟨⟨go p a d, h1, h2, h3⟩, fun ⟨z, h⟩ ⟨_, k⟩ => h (no_way_back k z)⟩
/-! ## There are such worlds -/
inductive T | a (i : Fin 3) | mk (u v : T)
def kind : T → Fin 3 | .a i => i | .mk u v => 0 - (kind u + kind v)
def Loop (u v : T) : Prop := ∃ i, u = .a (i + 1) ∧ v = .a (i + 2)
def There : T → Prop | .a _ => True | .mk u v => There u ∧ There v ∧ kind u ≠ kind v ∧ ¬ Loop u v
def V := { c : T // There c }
def makers : V → V × V
  | ⟨.a i, _⟩ => (⟨.a (i + 1), trivial⟩, ⟨.a (i + 2), trivial⟩)
  | ⟨.mk u v, h⟩ => (⟨u, h.1⟩, ⟨v, h.2.1⟩)
def otherV (c d : V) : Bool := kind c.1 != kind d.1
/-- **Three in a loop, and all that is made of them:** every rule, "all of it", nothing given; and a thing that went into its own making. -/
theorem with_loops : World (fun c => some (makers c)) otherV ∧ Into (fun c => some (makers c)) (⟨.a 0, trivial⟩ : V) ⟨.a 0, trivial⟩ := by
  have third : ∀ i j k : Fin 3, i ≠ j → (0 - (i + j) != k) = xor (i != k) (j != k) := by decide
  have step : ∀ i k : Fin 3, (i != k) = xor (i + 1 != k) (i + 2 != k) := by decide
  have two : ∀ i : Fin 3, (i + 1 != i + 2) = true := by decide
  refine ⟨⟨⟨fun c => by simp [otherV], fun c d => by simp only [otherV]; exact Bool.eq_iff_iff.2 (by simp [ne_comm]), fun c u v h d => ?_, fun c u v h => ?_⟩, fun u v h => ?_⟩, ?_⟩
  · have h : makers c = (u, v) := Option.some.inj h
    obtain ⟨c, hc⟩ := c
    cases c with
    | a i => injection h with h1 h2; subst h1; subst h2; exact step i (kind d.1)
    | mk s t => injection h with h1 h2; subst h1; subst h2; exact third _ _ _ hc.2.2.1
  · have h : makers c = (u, v) := Option.some.inj h
    obtain ⟨c, hc⟩ := c
    cases c with
    | a i => injection h with h1 h2; subst h1; subst h2; exact two i
    | mk s t => injection h with h1 h2; subst h1; subst h2; exact bne_iff_ne.2 hc.2.2.1
  · have ne : kind u.1 ≠ kind v.1 := bne_iff_ne.1 h
    by_cases l : Loop u.1 v.1
    · obtain ⟨i, e1, e2⟩ := l
      exact ⟨⟨.a i, trivial⟩, congrArg some (Prod.ext (Subtype.ext e1.symm) (Subtype.ext e2.symm))⟩
    · exact ⟨⟨.mk u.1 v.1, u.2, v.2, ne, l⟩, rfl⟩
  · exact .more (.one (u := ⟨.a 2, trivial⟩) (v := ⟨.a 0, trivial⟩) rfl (.inr rfl)) (.one (u := ⟨.a 1, trivial⟩) (v := ⟨.a 2, trivial⟩) rfl (.inl rfl))
/-- the list of the three holds the making of each: nothing in it is unexplained -/
theorem explains_itself : let P : List V := [⟨.a 0, trivial⟩, ⟨.a 1, trivial⟩, ⟨.a 2, trivial⟩]
    ∀ c ∈ P, Explains (fun c => some (makers c)) P c := by
  intro P c hc
  simp only [P, List.mem_cons, List.not_mem_nil, or_false] at hc
  rcases hc with rfl | rfl | rfl
  · exact ⟨⟨.a 1, trivial⟩, ⟨.a 2, trivial⟩, rfl, by simp [P], by simp [P]⟩
  · exact ⟨⟨.a 2, trivial⟩, ⟨.a 0, trivial⟩, rfl, by simp [P], by simp [P]⟩
  · exact ⟨⟨.a 0, trivial⟩, ⟨.a 1, trivial⟩, rfl, by simp [P], by simp [P]⟩
#print axioms copies
#print axioms c_misses
#print axioms a_copy_in_every_world
#print axioms no_way_back
#print axioms least_of_all
#print axioms with_loops
#print axioms explains_itself
end EveryWorld
