/-
Audit41.lean -- audit of MANY.md and Many.lean (round 41). Lean 4.15.0, core only. No `sorry`. Imports Many.
1. `any_number_rule`     odd and even for ANY number of makers at once, from "a silent maker changes nothing" alone, if some two of them are other. They need not hang together.
   `some_two_needed`     three that are all silent to each other: there the rule is not forced.
2. `side_by_side`        THE point. What any number make at once is always this: some things made by twos, all silent to each other, laid side by side. One such thing: it is made by twos already. Two or more: it is what silent ones would make.
   `at_once_or_silent`   so: nothing, or made by twos, or at least two silent things laid together. If silent ones make nothing, however many they are, "by twos" is forced.
   `three_make_the_silent`  and back: what two silent ones would make, three at once do make. So "more than two at once" and "silent ones make too" (round 32) are one question.
3. `in_their_world`      two things that the makers answer alike are answered alike by all that can be made of the makers, at once or by twos. So "new to its own makers" and "new to someone in the makers' world" say the same.
4. `three_for_others`    but someone else may notice: x, y, z each other to the two others, and w other to all three: what x, y, z make at once is nothing to them, and other to w. It is x with [y, z], and those are silent.
-/
import Many
namespace Audit41
open Many
variable {U : Type} {D : U → U → Bool} {m : U → U → U}
theorem at_cons (a : U) (l : List U) (w : U) : at_once D (a :: l) w = xor (D a w) (at_once D l w) := rfl
/-! ## 1. Odd and even, for any number -/
/-- what the makers in l make at once: if one of them is silent to w, c is to w what the rest are, by odd and even -/
def Quiet (D : U → U → Bool) (l : List U) (c : U) : Prop := ∀ a, a ∈ l → ∀ w, D a w = false → D c w = at_once D l w
theorem at_sum (h : World D m) {w u : U} (wu : D w u = true) (l : List U) : at_once D l (m w u) = xor (at_once D l w) (at_once D l u) := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    rw [at_cons, at_cons, at_cons, ih, h.two a, h.sum w u wu, h.two w a, h.two u a]
    cases D a w <;> cases D a u <;> cases at_once D l w <;> cases at_once D l u <;> rfl
/-- **Any number at once: the odd ones.** -/
theorem any_number_rule (h : World D m) {l : List U} {c u v : U} (q : Quiet D l c) (hu : u ∈ l) (hv : v ∈ l) (uv : D u v = true) (w : U) : D c w = at_once D l w := by
  cases uw : D u w with
  | false => exact q u hu w uw
  | true =>
    cases vw : D v w with
    | false => exact q v hv w vw
    | true =>
      -- w is other to u and to v. Ask c of what w and u make: v is silent to that
      have wu : D w u = true := (h.two _ _).trans uw
      have p := h.sum w u wu
      have pv : D v (m w u) = false := by rw [h.two, p, h.two w v, vw, uv]; rfl
      have a := q v hv (m w u) pv
      have b := q u hu u (h.self u)
      rw [h.two, p, h.two w c, h.two u c, b, at_sum h wu] at a
      revert a; cases D c w <;> cases at_once D l w <;> cases at_once D l u <;> decide
/-- meanings over four items: 0 is other to 1, 2 and 3, and those are silent to each other -/
def star (i j : Fin 4) : Bool := (i == 0 && j != 0) || (j == 0 && i != 0)
/-- **Some two must be other.** 1, 2 and 3 at once: "nothing" meets the demand as well, though 0 is other to all three. -/
theorem some_two_needed : World (B star) plus ∧ Quiet (B star) [item 1, item 2, item 3] 0 ∧ B star 0 (item 0) = false ∧ at_once (B star) [item 1, item 2, item 3] (item 0) = true := by
  refine ⟨⟨by decide +kernel, by decide +kernel, by decide +kernel⟩, ?_, by decide, by decide⟩
  unfold Quiet; decide +kernel
/-! ## 2. Side by side -/
/-- made by twos, of others only, from the things of l -/
inductive ByTwo (D : U → U → Bool) (m : U → U → U) (l : List U) : U → Prop
  | there {a : U} : a ∈ l → ByTwo D m l a
  | made {a b : U} : ByTwo D m l a → ByTwo D m l b → D a b = true → ByTwo D m l (m a b)
/-- lay one more thing beside things that are silent to each other: join it with those it is other to, one by one -/
theorem lay (h : World D m) (l p : List U) : ∀ u, ByTwo D m l u → (∀ a, a ∈ p → ByTwo D m l a) → p.Pairwise (fun a b => D a b = false) →
    ∃ q : List U, (∀ a, a ∈ q → ByTwo D m l a) ∧ q.Pairwise (fun a b => D a b = false) ∧ (∀ w, at_once D q w = xor (D u w) (at_once D p w)) ∧ (∀ b, D b u = false → (∀ a, a ∈ p → D b a = false) → ∀ a, a ∈ q → D b a = false) ∧ q ≠ [] := by
  induction p with
  | nil => exact fun u hu _ _ => ⟨[u], fun a k => by rw [List.mem_singleton.1 k]; exact hu, List.pairwise_singleton _ _, fun _ => rfl, fun b bu _ a k => by rw [List.mem_singleton.1 k]; exact bu, by simp⟩
  | cons a p ih =>
    intro u hu hp pw
    have hp' : ∀ b, b ∈ p → ByTwo D m l b := fun b k => hp b (List.mem_cons_of_mem _ k)
    obtain ⟨ap, pw⟩ := List.pairwise_cons.1 pw
    cases ua : D u a with
    | true =>
      obtain ⟨q, h1, h2, h3, h4, h5⟩ := ih (m u a) (.made hu (hp a (List.mem_cons_self _ _)) ua) hp' pw
      refine ⟨q, h1, h2, fun w => ?_, fun b bu k => h4 b ?_ fun c kc => k c (List.mem_cons_of_mem _ kc), h5⟩
      · rw [h3, h.sum u a ua, at_cons]; cases D u w <;> cases D a w <;> cases at_once D p w <;> rfl
      · rw [h.two, h.sum u a ua, h.two u b, h.two a b, bu, k a (List.mem_cons_self _ _)]; rfl
    | false =>
      obtain ⟨q, h1, h2, h3, h4, h5⟩ := ih u hu hp' pw
      refine ⟨a :: q, fun b k => ?_, List.pairwise_cons.2 ⟨h4 a ((h.two _ _).trans ua) ap, h2⟩, fun w => ?_, fun b bu k c kc => ?_, by simp⟩
      · rcases List.mem_cons.1 k with e | k
        · rw [e]; exact hp a (List.mem_cons_self _ _)
        · exact h1 b k
      · rw [at_cons, h3, at_cons]; cases D u w <;> cases D a w <;> cases at_once D p w <;> rfl
      · rcases List.mem_cons.1 kc with e | kc
        · rw [e]; exact k a (List.mem_cons_self _ _)
        · exact h4 b bu (fun d kd => k d (List.mem_cons_of_mem _ kd)) c kc
/-- **What any number make at once is things made by twos, all silent to each other, side by side.** -/
theorem side_by_side (h : World D m) (l : List U) : ∃ p : List U, (∀ a, a ∈ p → ByTwo D m l a) ∧ p.Pairwise (fun a b => D a b = false) ∧ ∀ w, at_once D p w = at_once D l w := by
  have : ∀ k : List U, (∀ a, a ∈ k → a ∈ l) → ∃ p : List U, (∀ a, a ∈ p → ByTwo D m l a) ∧ p.Pairwise (fun a b => D a b = false) ∧ ∀ w, at_once D p w = at_once D k w := fun k => by
    induction k with
    | nil => exact fun _ => ⟨[], (fun _ k => nomatch k), List.Pairwise.nil, fun _ => rfl⟩
    | cons a k ih =>
      intro s
      obtain ⟨p, p1, p2, p3⟩ := ih fun b hb => s b (List.mem_cons_of_mem _ hb)
      obtain ⟨q, q1, q2, q3, _⟩ := lay h l p a (.there (s a (List.mem_cons_self _ _))) p1 p2
      exact ⟨q, q1, q2, fun w => by rw [q3, p3, at_cons]⟩
  exact this l fun _ h => h
/-- **So: nothing, or made by twos, or two or more silent things laid together.** -/
theorem at_once_or_silent (h : World D m) (l : List U) : (∀ w, at_once D l w = false) ∨ (∃ c, ByTwo D m l c ∧ ∀ w, D c w = at_once D l w) ∨
    ∃ a b p, (∀ e, e ∈ a :: b :: p → ByTwo D m l e) ∧ (a :: b :: p).Pairwise (fun a b => D a b = false) ∧ ∀ w, at_once D (a :: b :: p) w = at_once D l w := by
  obtain ⟨p, p1, p2, p3⟩ := side_by_side h l
  match p, p1, p2, p3 with
  | [], _, _, e => exact .inl fun w => (e w).symm
  | [c], k, _, e => exact .inr (.inl ⟨c, k c (List.mem_cons_self _ _), fun w => by rw [← e w, at_cons]; exact (Bool.xor_false _).symm⟩)
  | a :: b :: p, k, s, e => exact .inr (.inr ⟨a, b, p, k, s, e⟩)
/-- **And back.** a and c silent to each other, b other to a and to c. Three at once, a, b and [b, c], make just what the silent a and c would make. -/
theorem three_make_the_silent (h : World D m) {a b c : U} (bc : D b c = true) (w : U) : at_once D [a, b, m b c] w = xor (D a w) (D c w) := by
  show xor (D a w) (xor (D b w) (xor (D (m b c) w) false)) = _
  rw [h.sum b c bc]; cases D a w <;> cases D b w <;> cases D c w <;> rfl
/-! ## 3. The makers' world -/
/-- w is, to everything, what some of the makers in l are together. a and b are the same to each maker: then to w too. -/
theorem in_their_world (h : World D m) {l : List U} {a b : U} (alike : ∀ u, u ∈ l → D u a = D u b) : ∀ k : List U, (∀ u, u ∈ k → u ∈ l) → ∀ w, (∀ e, D w e = at_once D k e) → D a w = D b w := fun k s w hw => by
  have : at_once D k a = at_once D k b := by
    clear hw; induction k with
    | nil => rfl
    | cons u k ih => rw [at_cons, at_cons, alike u (s u (List.mem_cons_self _ _)), ih fun e he => s e (List.mem_cons_of_mem _ he)]
  rw [h.two a w, h.two b w, hw, hw, this]
/-! ## 4. Three, for others -/
theorem three_for_others : (∀ i : Fin 4, i ≠ 3 → at_once (B all) [item 0, item 1, item 2] (item i) = false) ∧ at_once (B all) [item 0, item 1, item 2] (item 3) = true ∧ B all (item 0) (plus (item 1) (item 2)) = false := by decide
end Audit41
#print axioms Audit41.any_number_rule
#print axioms Audit41.some_two_needed
#print axioms Audit41.side_by_side
#print axioms Audit41.at_once_or_silent
#print axioms Audit41.three_make_the_silent
#print axioms Audit41.in_their_world
#print axioms Audit41.three_for_others
