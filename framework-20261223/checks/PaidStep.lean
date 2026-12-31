/-
PaidStep.lean -- where does the paid step come from? Lean 4.15.0 core only. No `sorry`. Imports WhatComesOut.
Agent-written, Dec 31, 2026 (Maldacena session). Step 216. In any world of the list of step 208 (`Frame`). p(x) is "a is other to x", q(x) is "b is other to x".
1. `paid`: let x turn a. Then a's answer to b has changed just when both a and b are other to x. So D5's change(p, q)(x) = p(x) q(x) is one turn, by x, read by one comparing.
   `placed`: the turn by x puts x on a just when p(x) (F9's R1, "scaling an axis by an input-dependent bit").       `either`: x turned by a and x turned by b are other just when p or q (a, b other).
2. `once`: let x be turned by any fixed things, one after the other, and then be compared with a fixed thing. That is one question D(b', x). `once_sum`: no sum of such questions is the paid step.
   `once_const`: nor with a constant added, but where every two others x, y have p(x) q(y) differ from p(y) q(x) (three things, up to alike). So x has to be there twice: as what is asked about and as what acts.
3. `every`: every yes-or-no function of any finite number of answers p1(x), ..., pn(x) is a sum of comparings after turns, in every world. The constant too: it is the comparing of two fixed others.
4. `chain`: for n+1 questions silent to each other, "all of them" is n turns and one comparing.
-/
import WhatComesOut
namespace PaidStep
open WhatComesOut
variable {U : Type} {E : U → U → Bool}
/-- **The paid step is a turn.** -/
theorem paid (F : Frame E) (a b x : U) : xor (E (turn F x a) b) (E a b) = (E a x && E b x) := by
  rw [turn_is F, F.sym x a, F.sym x b]; cases E a b <;> cases E a x <;> cases E b x <;> rfl
/-- where a is silent to x it stays; where it is other, it is what x and a make -/
theorem placed (F : Frame E) (a x : U) : (E a x = false → turn F x a = a) ∧ (E a x = true → Sum E x a (turn F x a)) := by
  constructor
  · intro h; unfold turn; rw [dif_neg (by rw [F.sym x a, h]; decide)]
  · intro h w; rw [turn_is F, F.sym x a, h]; cases E x w <;> cases E a w <;> rfl
theorem either (F : Frame E) {a b : U} (ab : E a b = true) (x : U) : E (turn F a x) (turn F b x) = (E a x || E b x) := by
  rw [turn_is F a, F.sym x, turn_is F b, F.self x, F.sym a (turn F b x), turn_is F b, F.sym x a, F.sym b a, ab]; cases E a x <;> cases E b x <;> rfl
/-! ## x used once -/
/-- x turned by fixed things, one after the other -/
noncomputable def turns (F : Frame E) : List U → U → U | [], x => x | u :: l, x => turns F l (turn F u x)
theorem once (F : Frame E) (l : List U) (b : U) : ∃ b', ∀ x, E (turns F l x) b = E b' x := by
  induction l generalizing b with
  | nil => exact ⟨b, fun x => F.sym x b⟩
  | cons u l ih =>
    obtain ⟨c, h⟩ := ih b
    refine ⟨turn F u c, fun x => (h (turn F u x)).trans ?_⟩
    rw [F.sym c, turn_is F, turn_is F, F.sym u x, F.sym u c, F.sym x c]; cases E c x <;> cases E x u <;> cases E c u <;> rfl
/-- the sum of fixed questions -/
def ask (E : U → U → Bool) : List U → U → Bool | [], _ => false | b :: l, x => xor (E b x) (ask E l x)
theorem ask_sum (F : Frame E) {u v c : U} (h : Sum E u v c) (l : List U) : ask E l c = xor (ask E l u) (ask E l v) := by
  induction l with
  | nil => rfl
  | cons b l ih => show xor (E b c) _ = xor (xor _ _) (xor _ _); rw [ih, F.sym b c, h b, F.sym u b, F.sym v b]; cases E b u <;> cases E b v <;> cases ask E l u <;> cases ask E l v <;> rfl
theorem once_sum (F : Frame E) {a b : U} (ab : E a b = true) : ¬ ∃ l, ∀ x, ask E l x = (E a x && E b x) := fun ⟨l, h⟩ => by
  obtain ⟨c, m⟩ := F.makes a b ab
  have k := ask_sum F m l
  rw [h c, h a, h b, F.sym a c, F.sym b c, m a, m b, F.self a, F.self b, F.sym b a, ab] at k; cases k
theorem once_const (F : Frame E) {a b x y : U} (ab : E a b = true) (xy : E x y = true) (flat : (E a x && E b y) = (E a y && E b x)) : ¬ ∃ l t, ∀ z, xor t (ask E l z) = (E a z && E b z) := fun ⟨l, t, h⟩ => by
  obtain ⟨c, m⟩ := F.makes a b ab; obtain ⟨d, n⟩ := F.makes x y xy
  have k := ask_sum F m l; have j := ask_sum F n l
  have ha := h a; have hb := h b; have hc := h c; have hx := h x; have hy := h y; have hd := h d
  rw [F.self a, F.sym b a, ab] at ha; rw [F.self b, ab] at hb
  rw [k, F.sym a c, F.sym b c, m a, m b, F.self a, F.self b, F.sym b a, ab] at hc
  rw [j, F.sym a d, F.sym b d, n a, n b, F.sym x a, F.sym y a, F.sym x b, F.sym y b] at hd
  revert ha hb hc hx hy hd flat
  cases t <;> cases ask E l a <;> cases ask E l b <;> cases ask E l x <;> cases ask E l y <;> cases E a x <;> cases E a y <;> cases E b x <;> cases E b y <;> decide
/-! ## x used more than once -/
/-- what is reached from x and fixed things by turning -/
inductive Act (U : Type) | x | fixed (u : U) | turned (by_ : Act U) (what : Act U)
noncomputable def Act.at (F : Frame E) (x : U) : Act U → U | .x => x | .fixed u => u | .turned s t => turn F (s.at F x) (t.at F x)
/-- comparings, and the sum of them -/
inductive Ask (U : Type) | compare (s t : Act U) | other (p q : Ask U)
noncomputable def Ask.at (F : Frame E) (x : U) : Ask U → Bool | .compare s t => E (s.at F x) (t.at F x) | .other p q => xor (p.at F x) (q.at F x)
/-- x turns the last of the list, that turns the one before it, and so on -/
def along : List U → Act U | [] => .x | a :: l => .turned (along l) (.fixed a)
/-- how much of x is in it, and what else it answers -/
def e (E : U → U → Bool) : List U → U → Bool × (U → Bool)
  | [], _ => (true, fun _ => false)
  | a :: l, x => let r := e E l x; let f := xor (r.1 && E a x) (r.2 a); (f && r.1, fun b => xor (E a b) (f && r.2 b))
theorem along_is (F : Frame E) (l : List U) (x b : U) : E ((along l).at F x) b = xor ((e E l x).1 && E b x) ((e E l x).2 b) := by
  induction l generalizing b with
  | nil => show E x b = _; rw [F.sym x b]; show _ = xor (true && _) false; cases E b x <;> rfl
  | cons a l ih =>
    show E (turn F ((along l).at F x) a) b = _
    rw [turn_is F, ih a, ih b]
    show _ = xor ((xor ((e E l x).1 && E a x) ((e E l x).2 a) && (e E l x).1) && E b x) (xor (E a b) (xor ((e E l x).1 && E a x) ((e E l x).2 a) && (e E l x).2 b))
    cases E a b <;> cases (e E l x).1 <;> cases E a x <;> cases (e E l x).2 a <;> cases (e E l x).2 b <;> cases E b x <;> rfl
/-- the answers of the list to x -/
def ans (E : U → U → Bool) (l : List U) (x : U) : List Bool := l.map fun a => E a x
/-- h goes by the answers of the list alone -/
def Of (E : U → U → Bool) (l : List U) (h : U → Bool) : Prop := ∃ g : List Bool → Bool, ∀ x, h x = g (ans E l x)
theorem of_two {l : List U} {h k : U → Bool} (op : Bool → Bool → Bool) : Of E l h → Of E l k → Of E l fun x => op (h x) (k x) :=
  fun ⟨g, p⟩ ⟨g', p'⟩ => ⟨fun s => op (g s) (g' s), fun x => by show op _ _ = _; rw [p, p']⟩
theorem of_cons {l : List U} {h : U → Bool} (a : U) : Of E l h → Of E (a :: l) h := fun ⟨g, p⟩ => ⟨fun s => g s.tail, p⟩
theorem of_head (a : U) (l : List U) : Of E (a :: l) (E a) := ⟨fun s => s.headD false, fun _ => rfl⟩
theorem of_e (l : List U) : Of E l (fun x => (e E l x).1) ∧ ∀ b, Of E l (fun x => (e E l x).2 b) := by
  induction l with
  | nil => exact ⟨⟨fun _ => true, fun _ => rfl⟩, fun _ => ⟨fun _ => false, fun _ => rfl⟩⟩
  | cons a l ih =>
    have f := of_two xor (of_two and (of_cons a ih.1) (of_head a l)) (of_cons a (ih.2 a))
    exact ⟨of_two and f (of_cons a ih.1), fun b => of_two xor ⟨fun _ => E a b, fun _ => rfl⟩ (of_two and f (of_cons a (ih.2 b)))⟩
theorem of_sub {l' l : List U} (s : l'.Sublist l) : ∃ r : List Bool → List Bool, ∀ x, ans E l' x = r (ans E l x) := by
  induction s with
  | slnil => exact ⟨id, fun _ => rfl⟩
  | cons a _ ih => obtain ⟨r, h⟩ := ih; exact ⟨fun s => r s.tail, h⟩
  | cons₂ a _ ih => obtain ⟨r, h⟩ := ih; exact ⟨fun s => s.headD false :: r s.tail, fun x => congrArg (E a x :: ·) (h x)⟩
theorem of_mono {l' l : List U} {h : U → Bool} (s : l'.Sublist l) : Of E l' h → Of E l h := fun ⟨g, p⟩ => by
  obtain ⟨r, q⟩ := of_sub (E := E) s; exact ⟨fun t => g (r t), fun x => by rw [p, q]⟩
/-- sums of "how much of x" along parts of the list -/
inductive Span (E : U → U → Bool) (l : List U) : (U → Bool) → Prop
  | none : Span E l fun _ => false
  | more {h : U → Bool} {l' : List U} : l'.Sublist l → Span E l h → Span E l fun x => xor (h x) (e E l' x).1
theorem Span.same {l : List U} {h k : U → Bool} (s : Span E l h) (p : ∀ x, k x = h x) : Span E l k := (funext p : k = h) ▸ s
theorem Span.add {l : List U} {h k : U → Bool} (s : Span E l h) (t : Span E l k) : Span E l fun x => xor (h x) (k x) := by
  induction t with
  | none => exact s.same fun x => by cases h x <;> rfl
  | @more k l' m _ ih =>
    refine (Span.more m ih).same fun x => ?_
    show xor (h x) (xor (k x) (e E l' x).1) = xor (xor (h x) (k x)) (e E l' x).1
    cases h x <;> cases k x <;> cases (e E l' x).1 <;> rfl
theorem Span.wide {a : U} {l : List U} {h : U → Bool} (s : Span E l h) : Span E (a :: l) h := by
  induction s with
  | none => exact .none
  | more m _ ih => exact .more (m.cons a) ih
/-- one answer more -/
theorem split (g : List Bool → Bool) (s : List Bool) (t : Bool) : g (t :: s) = xor (g (false :: s)) (t && xor (g (false :: s)) (g (true :: s))) := by
  cases t <;> cases g (false :: s) <;> cases g (true :: s) <;> rfl
theorem all_span (l : List U) : ∀ h, Of E l h → Span E l h := by
  induction l with
  | nil =>
    intro h ⟨g, p⟩
    cases k : g [] with
    | true => exact (Span.more (List.Sublist.refl []) .none).same fun x => (p x).trans k
    | false => exact Span.none.same fun x => (p x).trans k
  | cons a l ih =>
    intro h ⟨g, p⟩
    have times : ∀ k, Span E l k → Span E (a :: l) fun x => E a x && k x := by
      intro k s
      induction s with
      | none => exact Span.none.same fun x => by cases E a x <;> rfl
      | @more k l' m _ jh =>
        have rest := (ih _ (of_mono m (of_two and ((of_e l').2 a) (of_e l').1))).wide (a := a)
        exact ((jh.add rest).more (m.cons₂ a)).same fun x => by
          show (E a x && xor (k x) (e E l' x).1) = xor (xor (E a x && k x) ((e E l' x).2 a && (e E l' x).1)) ((xor ((e E l' x).1 && E a x) ((e E l' x).2 a)) && (e E l' x).1)
          cases E a x <;> cases k x <;> cases (e E l' x).1 <;> cases (e E l' x).2 a <;> rfl
    have h0 := ih (fun x => g (false :: ans E l x)) ⟨fun s => g (false :: s), fun _ => rfl⟩
    have h1 := ih (fun x => xor (g (false :: ans E l x)) (g (true :: ans E l x))) ⟨fun s => xor (g (false :: s)) (g (true :: s)), fun _ => rfl⟩
    exact (h0.wide.add (times _ h1)).same fun x => (p x).trans (split g _ _)
/-- **Every function of any number of answers is a sum of comparings after turns.** -/
theorem every (F : Frame E) {u v : U} (uv : E u v = true) (l : List U) : ∀ g : List Bool → Bool, ∃ q : Ask U, ∀ x, q.at F x = g (ans E l x) := by
  induction l with
  | nil =>
    intro g
    cases k : g [] with
    | true => exact ⟨.compare (.fixed u) (.fixed v), fun x => uv.trans k.symm⟩
    | false => exact ⟨.compare (.fixed u) (.fixed u), fun x => (F.self u).trans k.symm⟩
  | cons b l ih =>
    intro g
    have times : ∀ k, Span E l k → ∃ q : Ask U, ∀ x, q.at F x = (E b x && k x) := by
      intro k s
      induction s with
      | none => exact ⟨.compare (.fixed u) (.fixed u), fun x => (F.self u).trans (by cases E b x <;> rfl)⟩
      | @more k l' m _ jh =>
        obtain ⟨q, h⟩ := jh
        obtain ⟨g', p'⟩ := of_mono m ((of_e (E := E) l').2 b)
        obtain ⟨r, h'⟩ := ih g'
        have p'' : ∀ x, (e E l' x).2 b = g' (ans E l x) := p'
        refine ⟨.other q (.other (.compare (along l') (.fixed b)) r), fun x => ?_⟩
        show xor (q.at F x) (xor (E ((along l').at F x) b) (r.at F x)) = (E b x && xor (k x) (e E l' x).1)
        rw [h, h', ← p'' x, along_is F]; cases E b x <;> cases k x <;> cases (e E l' x).1 <;> cases (e E l' x).2 b <;> rfl
    obtain ⟨q0, h0⟩ := ih fun s => g (false :: s)
    obtain ⟨q1, h1⟩ := times _ (all_span l (fun x => xor (g (false :: ans E l x)) (g (true :: ans E l x))) ⟨fun s => xor (g (false :: s)) (g (true :: s)), fun _ => rfl⟩)
    refine ⟨.other q0 q1, fun x => ?_⟩
    show xor (q0.at F x) (q1.at F x) = _
    rw [h0, h1]; exact (split g _ _).symm
/-- **"All of them", for questions silent to each other: one turn for each question but one.** -/
theorem chain (F : Frame E) (l : List U) (b : U) (s : (b :: l).Pairwise fun a c => E a c = false) (x : U) : E ((along l).at F x) b = (E b x && (ans E l x).all id) := by
  have key : ∀ l : List U, l.Pairwise (fun a c => E a c = false) → (e E l x).1 = (ans E l x).all id ∧ ∀ b, (∀ a ∈ l, E b a = false) → (e E l x).2 b = false := by
    intro l
    induction l with
    | nil => exact fun _ => ⟨rfl, fun _ _ => rfl⟩
    | cons a l ih =>
      intro s; cases s with | cons s1 s2 =>
      obtain ⟨i, j⟩ := ih s2
      refine ⟨?_, fun b h => ?_⟩
      · show (xor ((e E l x).1 && E a x) ((e E l x).2 a) && (e E l x).1) = (E a x && (ans E l x).all id); rw [j a s1, ← i]; cases E a x <;> cases (e E l x).1 <;> rfl
      · show xor (E a b) (_ && (e E l x).2 b) = false
        rw [F.sym a b, h a (List.mem_cons_self a l), j b fun c m => h c (List.mem_cons_of_mem a m), Bool.and_false]; rfl
  cases s with | cons s1 s2 =>
  obtain ⟨i, j⟩ := key l s2
  rw [along_is F, i, j b s1]; cases E b x <;> cases (ans E l x).all id <;> rfl
#print axioms paid
#print axioms placed
#print axioms either
#print axioms once
#print axioms once_sum
#print axioms once_const
#print axioms every
#print axioms chain
end PaidStep
