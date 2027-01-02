/-
Audit31.lean -- audit of EVERYWORLD.md and EveryWorld.lean (round 31). Lean 4.15.0, core only. No `sorry`. Imports EveryWorld and Audit30.
1. `one_for_each_two`   the world with the three-loop obeys the first half of decision 2: each two others make one thing only.
2. `no_clock`           but if anything went into its own making, no count puts each thing after its makers.
3. `not_every_two`      and not every two others start a true copy: A and B there do not.
4. `three_make_all`     all of that world is made of three of its things, and no past in it stops. So `Audit29.few_make_all` needs that there are no loops.
5. `begins_or_loops`    any finite record that holds a difference begins with two others it does not explain, or has a whole loop inside it. Loops elsewhere in the world do no harm.
6. `Run`                a record as F20 has it: first things, then acts, each on two things that are there, each adding a thing that is new (decision 2).
   `a_run_begins`       every run in which there was an act begins with two others that it did not make. In every world, loops or none.
   `no_run_makes_a_loop` no run makes all the things of a loop: one of them was there at the start.
-/
import EveryWorld
import Audit30
namespace Audit31
open OnlyThoseTwo Thing Now Begins EveryWorld
/-! ## 1 to 4. The world with a three-loop -/
abbrev q : Past V := fun c => some (makers c)
def A : V := ⟨.a 0, trivial⟩
def Bb : V := ⟨.a 1, trivial⟩
def Cc : V := ⟨.a 2, trivial⟩
theorem one_for_each_two : ∀ c d : V, q c = q d → c = d := fun c d h => by
  have h : makers c = makers d := Option.some.inj h
  obtain ⟨c, hc⟩ := c; obtain ⟨d, hd⟩ := d
  cases c with
  | a i => cases d with
    | a j => injection h with h1 _; have h1 := congrArg Subtype.val h1; injection h1 with e
             have ij : ∀ i j : Fin 3, i + 1 = j + 1 → i = j := by decide
             have := ij _ _ e; subst this; rfl
    | mk s t => injection h with h1 h2; have h1 := congrArg Subtype.val h1; have h2 := congrArg Subtype.val h2
                exact absurd ⟨i, h1.symm, h2.symm⟩ hd.2.2.2
  | mk s t => cases d with
    | a j => injection h with h1 h2; have h1 := congrArg Subtype.val h1; have h2 := congrArg Subtype.val h2
             exact absurd ⟨j, h1, h2⟩ hc.2.2.2
    | mk s' t' => injection h with h1 h2; have h1 := congrArg Subtype.val h1; have h2 := congrArg Subtype.val h2
                  have h1 : s = s' := h1; have h2 : t = t' := h2
                  subst h1; subst h2; rfl
theorem no_clock {W : Type} {p : Past W} {c : W} (i : Into p c c) : ¬ ∃ t : W → Int, ∀ c u v, p c = some (u, v) → t u < t c ∧ t v < t c := fun ⟨t, h⟩ => by
  have lt : ∀ {a c}, Into p a c → t a < t c := fun i => by
    induction i with
    | one e m => exact m.elim (fun k => k ▸ (h _ _ _ e).1) fun k => k ▸ (h _ _ _ e).2
    | more _ _ i j => exact Int.lt_trans i j
  exact Int.lt_irrefl _ (lt i)
theorem not_every_two : otherV A Bb = true ∧ go q A Bb (made y (made x y)) = go q A Bb x := by
  have w := with_loops.1
  have o : otherV A Bb = true := by decide
  have fx : From one [x, y] x := .there (.head _)
  have fy : From one [x, y] y := .there (.tail _ (.head _))
  have h1 := (made_there w o (.made fx fy (by decide))).2.2.2
  have e1 : go q A Bb (made x y) = Cc := one_for_each_two _ _ (h1.trans rfl)
  have h2 := (made_there w o (.made fy (.made fx fy (by decide)) (by decide))).2.2.2
  rw [e1] at h2
  exact ⟨o, one_for_each_two _ _ (h2.trans rfl)⟩
/-- made of the things in S, there -/
inductive Of {W : Type} (p : Past W) (S : List W) : W → Prop
  | there {c : W} : c ∈ S → Of p S c
  | made {c u v : W} : p c = some (u, v) → Of p S u → Of p S v → Of p S c
theorem three_make_all : (∀ c, Of q [A, Bb, Cc] c) ∧ ∀ c, ¬ Acc (Mk q) c := by
  constructor
  · rintro ⟨c, hc⟩
    induction c with
    | a i => refine .there ?_
             match i with
             | 0 => exact .head _
             | 1 => exact .tail _ (.head _)
             | 2 => exact .tail _ (.tail _ (.head _))
    | mk s t is it => exact .made (u := ⟨s, hc.1⟩) (v := ⟨t, hc.2.1⟩) rfl (is hc.1) (it hc.2.1)
  · intro c h
    induction h with
    | intro c _ ih => exact ih (makers c).1 ⟨_, _, rfl, .inl rfl⟩
/-! ## 5. A finite record begins, or has a whole loop in it -/
section
variable {W : Type} {p : Past W} {B : W → W → Bool}
theorem begins_or_loops (f : Full p B) (P : List W) {a b : W} (ha : a ∈ P) (hb : b ∈ P) (o : B a b = true) :
    (∃ s ∈ P, ∃ t ∈ P, B s t = true ∧ ¬ Explains p P s ∧ ¬ Explains p P t) ∨ ∃ c, Into (Audit30.cut p P) c c := by
  by_cases l : ∃ c, Into (Audit30.cut p P) c c
  · exact .inr l
  · have f' : Full (Audit30.cut p P) B := ⟨f.self, f.symm, fun c u v h => f.adds c u v (Audit30.cut_some.1 h).1, fun c u v h => f.others c u v (Audit30.cut_some.1 h).1⟩
    have ex : ∀ {c}, Explains p P c → Explains (Audit30.cut p P) P c := fun ⟨u, v, e, hu, hv⟩ => ⟨u, v, Audit30.cut_some.2 ⟨e, hu, hv⟩, hu, hv⟩
    obtain ⟨s, hs, t, ht, bst, _, _, ns, nt⟩ := Audit30.a_difference_begins f' (fun c i => l ⟨c, i⟩) P ha hb o
    exact .inl ⟨s, hs, t, ht, bst, fun e => ns (ex e), fun e => nt (ex e)⟩
/-! ## 6. Runs -/
/-- a run from S: each act takes two things that are there and adds the thing made of them, which was not there -/
inductive Run (p : Past W) (S : List W) : List W → Prop
  | first : Run p S S
  | act {P : List W} {c u v : W} : Run p S P → p c = some (u, v) → u ∈ P → v ∈ P → c ∉ P → Run p S (c :: P)
theorem kept {S P : List W} (r : Run p S P) : ∀ s ∈ S, s ∈ P := by
  induction r with
  | first => exact fun _ h => h
  | act _ _ _ _ _ ih => exact fun s h => .tail _ (ih s h)
/-- **Every run begins,** loops or none: if anything was added, two others were there that it did not make. -/
theorem a_run_begins (f : Full p B) {S P : List W} (r : Run p S P) (n : P ≠ S) : ∃ s ∈ S, ∃ t ∈ S, B s t = true := by
  induction r with
  | first => exact absurd rfl n
  | @act P c u v _ e hu hv _ ih =>
    by_cases h : P = S
    · subst h; exact ⟨u, hu, v, hv, f.others c u v e⟩
    · exact ih h
/-- **No run makes a loop.** If each thing in L has a maker in L, and a run holds one of them, then one of them was there at the start. -/
theorem no_run_makes_a_loop {S P L : List W} (loop : ∀ c ∈ L, ∀ u v, p c = some (u, v) → u ∈ L ∨ v ∈ L) (r : Run p S P) : (∃ c ∈ L, c ∈ P) → ∃ c ∈ L, c ∈ S := by
  induction r with
  | first => exact id
  | @act P c u v _ e hu hv _ ih =>
    rintro ⟨d, hd, k⟩
    rcases List.mem_cons.1 k with k | k
    · subst k; exact (loop d hd u v e).elim (fun h => ih ⟨u, h, hu⟩) fun h => ih ⟨v, h, hv⟩
    · exact ih ⟨d, hd, k⟩
/-- of the three in a loop, two were there at the start of any run that holds them all -/
theorem two_were_there {S P : List V} (r : Run q S P) : A ∈ P ∧ Bb ∈ P ∧ Cc ∈ P → (A ∈ S ∧ Bb ∈ S) ∨ (Bb ∈ S ∧ Cc ∈ S) ∨ (Cc ∈ S ∧ A ∈ S) := by
  -- as soon as one of the three is made, the two others are there
  have key : ∀ {P}, Run q S P → (∀ c ∈ P, (c = A ∨ c = Bb ∨ c = Cc) → c ∈ S) ∨ (A ∈ S ∧ Bb ∈ S) ∨ (Bb ∈ S ∧ Cc ∈ S) ∨ (Cc ∈ S ∧ A ∈ S) := fun r => by
    induction r with
    | first => exact .inl fun _ h _ => h
    | @act P c u v _ e hu hv _ ih =>
      rcases ih with ih | ih
      · by_cases h : c = A ∨ c = Bb ∨ c = Cc
        · refine .inr ?_
          rcases h with rfl | rfl | rfl
          · have e : ((Bb, Cc) : V × V) = (u, v) := Option.some.inj e
            injection e with e1 e2; subst e1; subst e2; exact .inr (.inl ⟨ih _ hu (.inr (.inl rfl)), ih _ hv (.inr (.inr rfl))⟩)
          · have e : ((Cc, A) : V × V) = (u, v) := Option.some.inj e
            injection e with e1 e2; subst e1; subst e2; exact .inr (.inr ⟨ih _ hu (.inr (.inr rfl)), ih _ hv (.inl rfl)⟩)
          · have e : ((A, Bb) : V × V) = (u, v) := Option.some.inj e
            injection e with e1 e2; subst e1; subst e2; exact .inl ⟨ih _ hu (.inl rfl), ih _ hv (.inr (.inl rfl))⟩
        · refine .inl fun d hd k => ?_
          rcases List.mem_cons.1 hd with e | hd
          · subst e; exact absurd k h
          · exact ih d hd k
      · exact .inr ih
  rintro ⟨ha, hb, _⟩
  rcases key r with h | h
  · exact .inl ⟨h _ ha (.inl rfl), h _ hb (.inr (.inl rfl))⟩
  · exact h
end
end Audit31
#print axioms Audit31.one_for_each_two
#print axioms Audit31.no_clock
#print axioms Audit31.not_every_two
#print axioms Audit31.three_make_all
#print axioms Audit31.begins_or_loops
#print axioms Audit31.a_run_begins
#print axioms Audit31.no_run_makes_a_loop
#print axioms Audit31.two_were_there
