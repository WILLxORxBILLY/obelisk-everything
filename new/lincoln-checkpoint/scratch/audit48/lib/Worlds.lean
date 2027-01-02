/-
Worlds.lean -- can there be two worlds that have nothing to do with each other, and could anyone tell? Lean 4.15.0 core only. No imports. No `sorry`.
D a b: a is other to b. Nothing is other to itself, what a is to b, b is to a; two others u and v make m u v, by the sum; silent ones make nothing. "Linked": one gets from a to b by steps from other to other. A part is all that is linked. Two parts: two worlds. "Tell" is said of those inside, and by comparing.
1. `to_tell_is_to_join`   whoever is other to something in both parts links them. So then there is one part.
2. `blind`                a thing is silent to all of another part: it answers all that is there as it answers nothing. `the_whole_hides_them`: also if one asks it about any number of them together.
3. `within_one_part`      let start items be given, in any number of parts. Each thing ever made is made of start items of one part only. So what is made in a part, and how it compares, is the same with and without the others.
   `never_join`           and two start items that are not linked by start items never get linked by what is made. Parts do not join, and do not split: `stays`.
4. `if_silence_made`      if silent ones made something too, by the sum, then u of the one part and v of the other would make a thing that links them. So "silence makes nothing" keeps worlds apart (with "only those two": `Audit42.apart_anyway`).
   `then_one`             then all that is other to anything at all would hang together: one world, whatever the start.
Not said here: if acts go one at a time by even chance, two worlds share the turn, and one of them stops for good (audit 42, `pace.cpp`). With "all of it", in every run, neither does.
-/
namespace Worlds
variable {U : Type} {D : U → U → Bool} {m : U → U → U}
structure World (D : U → U → Bool) (m : U → U → U) : Prop where
  self : ∀ a, D a a = false
  two : ∀ a b, D a b = D b a
  sum : ∀ u v, D u v = true → ∀ w, D (m u v) w = xor (D u w) (D v w)
/-- from a to b by steps from other to other, over things in S -/
inductive Linked (D : U → U → Bool) (S : U → Prop) (a : U) : U → Prop
  | here : Linked D S a a
  | step {b c : U} : Linked D S a b → S c → D b c = true → Linked D S a c
def Any : U → Prop := fun _ => True
theorem join {S : U → Prop} {a b c : U} (p : Linked D S a b) (q : Linked D S b c) : Linked D S a c := by
  induction q with
  | here => exact p
  | step _ s e ih => exact .step ih s e
theorem back {S : U → Prop} (two : ∀ a b, D a b = D b a) {a b : U} (sa : S a) (p : Linked D S a b) : Linked D S b a := by
  have : ∀ {b}, Linked D S a b → S b ∧ Linked D S b a := fun p => by
    induction p with
    | here => exact ⟨sa, .here⟩
    | step _ s e ih => exact ⟨s, join (.step .here ih.1 ((two _ _).trans e)) ih.2⟩
  exact (this p).2
/-! ## 1. To tell is to join -/
/-- **Whoever is other to something in both, links them.** -/
theorem to_tell_is_to_join (h : World D m) {w a b : U} (wa : D w a = true) (wb : D w b = true) : Linked D Any a b := .step (.step .here trivial ((h.two _ _).trans wa)) trivial wb
/-! ## 2. Blind -/
theorem blind {w b : U} (apart : ¬ Linked D Any w b) : D w b = false := by
  cases e : D w b with
  | false => rfl
  | true => exact (apart (.step .here trivial e)).elim
/-- what w answers to any number of things together: is it other to an odd number of them? -/
def together (D : U → U → Bool) (w : U) (l : List U) : Bool := l.foldr (fun b r => xor (D w b) r) false
theorem the_whole_hides_them {w : U} (mine others : List U) (apart : ∀ b, b ∈ others → ¬ Linked D Any w b) : together D w (others ++ mine) = together D w mine := by
  induction others with
  | nil => rfl
  | cons b l ih =>
    show xor (D w b) (together D w (l ++ mine)) = _
    rw [blind (apart b (List.mem_cons_self _ _)), ih fun c k => apart c (List.mem_cons_of_mem _ k), Bool.false_xor]
/-! ## 3. What is made -/
/-- what two others make is linked to both -/
theorem stays (h : World D m) {u v : U} (uv : D u v = true) : Linked D Any u (m u v) ∧ Linked D Any v (m u v) := by
  constructor
  · exact .step .here trivial (by rw [h.two, h.sum u v uv, h.self, h.two v u, uv]; rfl)
  · exact .step .here trivial (by rw [h.two, h.sum u v uv, h.self, uv]; rfl)
/-- all that is made of the start items S, only others make -/
inductive From (D : U → U → Bool) (m : U → U → U) (S : U → Prop) : U → Prop
  | start {a : U} : S a → From D m S a
  | made {u v : U} : From D m S u → From D m S v → D u v = true → From D m S (m u v)
/-- the start items that are linked to r by start items -/
def Part (D : U → U → Bool) (S : U → Prop) (r : U) : U → Prop := fun a => S a ∧ Linked D S r a
/-- things made of two parts that are not linked are silent to each other -/
theorem silent (h : World D m) {S : U → Prop} {r r' : U} (sr' : S r') (apart : ¬ Linked D S r r') {u v : U} (hu : From D m (Part D S r) u) (hv : From D m (Part D S r') v) : D u v = false := by
  induction hu with
  | @start a pa =>
    induction hv with
    | @start b pb =>
      cases e : D a b with
      | false => rfl
      | true => exact (apart (join (.step pa.2 pb.1 e) (back h.two sr' pb.2))).elim
    | @made p q _ _ pq ip iq => rw [h.two, h.sum p q pq, h.two p, h.two q, ip, iq]; rfl
  | @made p q _ _ pq ip iq => rw [h.sum p q pq, ip, iq]; rfl
theorem move {S : U → Prop} {r r' v : U} (l : Linked D S r r') (p : From D m (Part D S r') v) : From D m (Part D S r) v := by
  induction p with
  | start pb => exact .start ⟨pb.1, join l pb.2⟩
  | made _ _ e ip iq => exact .made ip iq e
/-- **Each thing is made within one part.** -/
theorem within_one_part (h : World D m) {S : U → Prop} {a : U} (ha : From D m S a) : ∃ r, S r ∧ From D m (Part D S r) a := by
  induction ha with
  | @start a sa => exact ⟨a, sa, .start ⟨sa, .here⟩⟩
  | @made u v _ _ uv iu iv =>
    obtain ⟨r, sr, pu⟩ := iu; obtain ⟨r', sr', pv⟩ := iv
    rcases Classical.em (Linked D S r r') with l | l
    · exact ⟨r, sr, .made pu (move l pv) uv⟩
    · rw [silent h sr' l pu pv] at uv; cases uv
/-- **Parts never join.** Two start items that get linked by all that is ever made were linked by the start items alone. -/
theorem never_join (h : World D m) {S : U → Prop} {a b : U} (sa : S a) (sb : S b) (l : Linked D (From D m S) a b) : Linked D S a b := by
  -- all that is linked to a is made within a's part
  have key : ∀ {c}, Linked D (From D m S) a c → From D m (Part D S a) c := fun l => by
    induction l with
    | here => exact .start ⟨sa, .here⟩
    | @step c d _ fd e ih =>
      obtain ⟨r, sr, pd⟩ := within_one_part h fd
      rcases Classical.em (Linked D S a r) with k | k
      · exact move k pd
      · rw [silent h sr k ih pd] at e; cases e
  rcases Classical.em (Linked D S a b) with k | k
  · exact k
  · exfalso
    -- the last step into b comes from a thing made within a's part, and that is silent to b
    cases l with
    | here => exact k .here
    | @step c _ lc _ e => rw [silent h sb k (key lc) (.start ⟨sb, .here⟩)] at e; cases e
/-! ## 4. If silence made something -/
/-- **Then worlds would join.** u is other to a, v to b, and the two parts are not linked. c is what the silent u and v would make. -/
theorem if_silence_made (h : World D m) {u v a b c : U} (apart : ¬ Linked D Any u v) (ua : D u a = true) (vb : D v b = true) (made : ∀ w, D c w = xor (D u w) (D v w)) : D c a = true ∧ D c b = true ∧ Linked D Any a b := by
  have va : D v a = false := blind fun l => apart (join (.step .here trivial ua) (back h.two trivial l))
  have ub : D u b = false := blind fun l => apart (join l (.step .here trivial ((h.two _ _).trans vb)))
  have ca : D c a = true := by rw [made, ua, va]; rfl
  have cb : D c b = true := by rw [made, ub, vb]; rfl
  exact ⟨ca, cb, to_tell_is_to_join h ca cb⟩
/-- **And there would be one world.** Let any two, silent or not, make something by the sum. Then any two things that are other to anything at all are linked. -/
theorem then_one (h : World D m) (loud : ∀ u v, ∃ c, ∀ w, D c w = xor (D u w) (D v w)) {a b : U} (sa : ∃ u, D u a = true) (sb : ∃ v, D v b = true) : Linked D Any a b := by
  obtain ⟨u, ua⟩ := sa; obtain ⟨v, vb⟩ := sb
  rcases Classical.em (Linked D Any u v) with l | l
  · exact join (join (.step .here trivial ((h.two _ _).trans ua)) l) (.step .here trivial vb)
  · obtain ⟨c, k⟩ := loud u v
    exact (if_silence_made h l ua vb k).2.2
#print axioms to_tell_is_to_join
#print axioms the_whole_hides_them
#print axioms stays
#print axioms within_one_part
#print axioms never_join
#print axioms if_silence_made
#print axioms then_one
end Worlds
