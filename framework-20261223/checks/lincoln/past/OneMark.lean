/-
OneMark.lean -- one mark and one held thing make every allowed thing made of x and y, if the steering may remember
where things are and a thing may be made again. Written by the framework session, Dec 29, 2026. Lean 4.15.0 core.
Imports Past (and so Finite), from the Lincoln session.
A state is the kept list and the held thing. A step either takes up x or y as the held thing, or lets the held thing h act
with a thing b on the list (b is where the mark is), if the two are other; [h, b] is put at the end and becomes the held thing.
-/
import Past
namespace OneMark
open Finite (Item Allowed)
open Past (mean2 B2 XY oth)
structure St where
  L : List Item
  h : Item
inductive Step : St → St → Prop where
  | take (s : St) (i : Nat) : i < 2 → Step s ⟨s.L, .start i⟩
  | act (s : St) (b : Item) : b ∈ s.L → oth s.h b = true → Step s ⟨s.L ++ [.made s.h b], .made s.h b⟩
inductive Reach : St → St → Prop where
  | refl (s : St) : Reach s s
  | step {s t u : St} : Step s t → Reach t u → Reach s u
theorem Reach.trans {s t u : St} (a : Reach s t) (b : Reach t u) : Reach s u := by
  induction a with
  | refl => exact b
  | step st _ ih => exact .step st (ih b)
theorem Reach.snoc {s t u : St} (a : Reach s t) (b : Step t u) : Reach s u := a.trans (.step b (.refl u))
theorem step_grows {s t : St} (h : Step s t) : ∀ x, x ∈ s.L → x ∈ t.L := by
  cases h with
  | take => exact fun _ k => k
  | act => exact fun _ k => List.mem_append.mpr (.inl k)
theorem grows {s t : St} (h : Reach s t) : ∀ x, x ∈ s.L → x ∈ t.L := by
  induction h with
  | refl => exact fun _ k => k
  | step st _ ih => exact fun x k => ih x (step_grows st x k)
/-- what remaking w needs on the list: the right maker at every step down the left side -/
def Req (L : List Item) : Item → Prop
  | .start _ => True
  | .made a b => Req L a ∧ b ∈ L
theorem Req.mono {L L' : List Item} (m : ∀ x, x ∈ L → x ∈ L') : ∀ w, Req L w → Req L' w
  | .start _, _ => trivial
  | .made a _, ⟨r, hb⟩ => ⟨Req.mono m a r, m _ hb⟩
/-- **Remake.** If the list has what `Req` asks, w can be made again into the held place, by allowed acts only. -/
theorem remake : ∀ w, XY w → Allowed mean2 B2 w → ∀ s : St, Req s.L w →
    ∃ t, Reach s t ∧ t.h = w ∧ (∀ x, x ∈ s.L → x ∈ t.L) ∧ ∀ a b, w = .made a b → w ∈ t.L
  | .start i, xy, _, s, _ => ⟨⟨s.L, .start i⟩, .step (.take s i xy) (.refl _), rfl, fun _ k => k, fun _ _ e => by cases e⟩
  | .made a b, xy, al, s, ⟨ra, hb⟩ => by
      obtain ⟨t, rt, th, tg, _⟩ := remake a xy.1 al.1 s ra
      have o : oth t.h b = true := by rw [th]; exact al.2.2
      have st := Step.act t b (tg b hb) o
      refine ⟨_, rt.snoc st, by rw [th], fun x k => List.mem_append.mpr (.inl (tg x k)), fun _ _ _ => ?_⟩
      show Finite.Item.made a b ∈ t.L ++ [Finite.Item.made t.h b]
      rw [th]; exact List.mem_append.mpr (.inr (List.mem_singleton.mpr rfl))
/-- every made part of w is on the list -/
def AllIn (L : List Item) : Item → Prop
  | .start _ => True
  | .made a b => AllIn L a ∧ AllIn L b ∧ Item.made a b ∈ L
theorem AllIn.mono {L L' : List Item} (m : ∀ x, x ∈ L → x ∈ L') : ∀ w, AllIn L w → AllIn L' w
  | .start _, _ => trivial
  | .made a b, ⟨p, q, k⟩ => ⟨AllIn.mono m a p, AllIn.mono m b q, m _ k⟩
theorem on_list {L : List Item} (st : ∀ i, i < 2 → Item.start i ∈ L) : ∀ w, XY w → AllIn L w → w ∈ L
  | .start i, xy, _ => st i xy
  | .made _ _, _, ⟨_, _, k⟩ => k
theorem req_of_all {L : List Item} (st : ∀ i, i < 2 → Item.start i ∈ L) : ∀ w, XY w → AllIn L w → Req L w
  | .start _, _, _ => trivial
  | .made a b, xy, ⟨p, q, _⟩ => ⟨req_of_all st a xy.1 p, on_list st b xy.2 q⟩
/-- **Nothing is left out.** From any state whose list holds x and y, every allowed thing made of x and y, with all its parts, comes onto the list. -/
theorem all_made : ∀ w, XY w → Allowed mean2 B2 w → ∀ s : St, (∀ i, i < 2 → Item.start i ∈ s.L) →
    ∃ t, Reach s t ∧ (∀ x, x ∈ s.L → x ∈ t.L) ∧ AllIn t.L w
  | .start _, _, _, s, _ => ⟨s, .refl s, fun _ k => k, trivial⟩
  | .made a b, xy, al, s, st => by
      obtain ⟨t1, r1, g1, i1⟩ := all_made a xy.1 al.1 s st
      have st1 : ∀ i, i < 2 → Item.start i ∈ t1.L := fun i h => g1 _ (st i h)
      obtain ⟨t2, r2, g2, i2⟩ := all_made b xy.2 al.2.1 t1 st1
      have st2 : ∀ i, i < 2 → Item.start i ∈ t2.L := fun i h => g2 _ (st1 i h)
      have ia := AllIn.mono g2 a i1
      have req : Req t2.L (.made a b) := ⟨req_of_all st2 a xy.1 ia, on_list st2 b xy.2 i2⟩
      obtain ⟨t3, r3, _, g3, k3⟩ := remake (.made a b) xy al t2 req
      exact ⟨t3, (r1.trans r2).trans r3, fun x k => g3 _ (g2 _ (g1 _ k)),
        ⟨AllIn.mono g3 a ia, AllIn.mono g3 b i2, k3 a b rfl⟩⟩
/-- the start: x and y on the list, x held -/
def init : St := ⟨[.start 0, .start 1], .start 0⟩
/-- **One mark is enough** for a steering that remembers: every allowed thing made of x and y is on the list after finitely many steps. -/
theorem one_mark : ∀ w, XY w → Allowed mean2 B2 w → ∃ t, Reach init t ∧ w ∈ t.L := by
  intro w xy al
  have st : ∀ i, i < 2 → Item.start i ∈ init.L := by
    intro i h; rcases (by omega : i = 0 ∨ i = 1) with e | e <;> subst e <;> simp [init]
  obtain ⟨t, r, g, a⟩ := all_made w xy al init st
  exact ⟨t, r, on_list (fun i h => g _ (st i h)) w xy a⟩
/-- and nothing is made that is not allowed -/
def Good (s : St) : Prop := (XY s.h ∧ Allowed mean2 B2 s.h) ∧ ∀ x, x ∈ s.L → XY x ∧ Allowed mean2 B2 x
theorem step_good {s t : St} (g : Good s) (h : Step s t) : Good t := by
  cases h with
  | take i hi => exact ⟨⟨hi, trivial⟩, g.2⟩
  | act b hb o =>
    have gb := g.2 b hb
    have new : XY (Item.made s.h b) ∧ Allowed mean2 B2 (Item.made s.h b) := ⟨⟨g.1.1, gb.1⟩, g.1.2, gb.2, o⟩
    refine ⟨new, fun x k => ?_⟩
    rcases List.mem_append.mp k with k | k
    · exact g.2 x k
    · rw [List.mem_singleton.mp k]; exact new
theorem only_allowed {s t : St} (r : Reach s t) (g : Good s) : Good t := by
  induction r with
  | refl => exact g
  | step st _ ih => exact ih (step_good g st)
theorem init_good : Good init := by
  refine ⟨⟨(by decide : 0 < 2), trivial⟩, fun x k => ?_⟩
  simp only [init, List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false] at k
  rcases k with e | e <;> subst e
  · exact ⟨(by decide : 0 < 2), trivial⟩
  · exact ⟨(by decide : 1 < 2), trivial⟩
end OneMark
#print axioms OneMark.remake
#print axioms OneMark.all_made
#print axioms OneMark.one_mark
#print axioms OneMark.only_allowed
