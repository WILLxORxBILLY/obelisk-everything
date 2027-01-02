/-
Silence.lean -- when two things that are silent to each other are compared, is anything made? Lean 4.15.0 core only. No `sorry`. Imports EveryWorld (and with it OneStart, Begins, Now).
Step 51 has "only two others make something" from "no constant"; under weaker conditions step 81 calls it a separate premise. "Yes, all of it" says that silent ones get compared too, and not whether that leaves anything.
`All`: everything that can be made if silent ones make too. `From`: only others make. The ground for "only others" is 1 with "only those two" and "a made thing is really new" (step 184): `Audit32.told_from_nothing`.
1. `its_makers_see`      what u and v make is other to u, and to v, just when u and v are other. So two silent ones can not tell what they made from nothing.
2. `on_one_pair`         from one x and one y nobody can: each thing made in the other way means what a thing of `From` means, or is silent to everything there is. So on the least start no comparison, now or later, tells the two readings apart. (Counts do: `Audit32.never_equal`.)
3. `two_pairs_tell`      with two pairs a third thing can: in a row a, b, c, d the silent a and c would make a thing that d is other to, and nothing in `From` has that meaning.
4. `the_world_tells`     if only others make, and all of them do, then what was made tells who is other to whom: u is other to v just when [u, v] is there. The world is the full record of its own comparisons.
   `silence_hides`       if silent ones make too, the makings alone do not tell: with the same things made, "nothing is other to anything" obeys every rule of comparison but F2's third line. The start's net has to be kept beside them, and
                         that is enough (`Audit32.start_tells_all`).
   `one_law`             of the four laws "make or not, by the outcome", one makes something of others and leaves the outcome in what is there: make just for others.
5. `grows_from_nothing`  if silent ones make too, one single thing gives endlessly many, as deep as one likes, and no two of them are other.
6. `joined_at_once`      and any two start items, however far apart, are joined in the first step; if only others make, only those that are other.
-/
import EveryWorld
namespace Silence
open OnlyThoseTwo Thing Now EveryWorld Begins
variable {M : Type} (F : Frame M)
/-- all that can be made if silent ones make too: it does not ask who is other to whom -/
inductive All (S : Rec M) : Thing M → Prop
  | there {c : Thing M} : c ∈ S → All S c
  | made {u v : Thing M} : All S u → All S v → All S (made u v)
theorem from_all {S : Rec M} {c : Thing M} (h : From F S c) : All S c := by
  induction h with
  | there h => exact .there h
  | made _ _ _ iu iv => exact .made iu iv
/-! ## 1. The two can not tell -/
theorem its_makers_see (u v : Thing M) : F.B (mean F (made u v)) (mean F u) = F.B (mean F u) (mean F v) ∧ F.B (mean F (made u v)) (mean F v) = F.B (mean F u) (mean F v) := by
  simp only [mean, B_add', F.self]
  exact ⟨by rw [F.symm (mean F v)]; cases F.B (mean F u) (mean F v) <;> rfl, by cases F.B (mean F u) (mean F v) <;> rfl⟩
/-! ## 2. On one pair nobody can -/
theorem on_one_pair (t : Thing (Fin 4)) : (∃ c, From one [x, y] c ∧ mean one c = mean one t) ∨ ∀ m, one.B (mean one t) m = false := by
  have fx : From one [x, y] x := .there (.head _)
  have fy : From one [x, y] y := .there (.tail _ (.head _))
  have four : ∀ m : Fin 4, m = 0 ∨ m = 1 ∨ m = 2 ∨ m = 3 := by decide
  rcases four (mean one t) with h | h | h | h <;> rw [h]
  · exact .inr (by decide)
  · exact .inl ⟨x, fx, rfl⟩
  · exact .inl ⟨y, fy, rfl⟩
  · exact .inl ⟨made x y, .made fx fy (by decide), rfl⟩
/-! ## 3. With two pairs a third can -/
/-- two frames side by side -/
def beside {M N : Type} (F : Frame M) (G : Frame N) : Frame (M × N) where
  add m n := (F.add m.1 n.1, G.add m.2 n.2)
  B m n := F.B m.1 n.1 != G.B m.2 n.2
  comm m n := Prod.ext (F.comm _ _) (G.comm _ _)
  assoc m n k := Prod.ext (F.assoc _ _ _) (G.assoc _ _ _)
  back m n := Prod.ext (F.back _ _) (G.back _ _)
  B_add a m n := by simp only [F.B_add, G.B_add]; cases F.B a.1 m.1 <;> cases F.B a.1 n.1 <;> cases G.B a.2 m.2 <;> cases G.B a.2 n.2 <;> rfl
  self a := by show (F.B a.1 a.1 != G.B a.2 a.2) = false; rw [F.self, G.self]; rfl
  symm a b := by show (F.B a.1 b.1 != G.B a.2 b.2) = (F.B b.1 a.1 != G.B b.2 a.2); rw [F.symm a.1, G.symm a.2]
abbrev two := beside one one
/-- a row of four: a - b - c - d, each other to the next only -/
def a : Thing (Fin 4 × Fin 4) := start (1, 0) 0
def b : Thing (Fin 4 × Fin 4) := start (2, 0) 0
def c : Thing (Fin 4 × Fin 4) := start (1, 1) 0
def d : Thing (Fin 4 × Fin 4) := start (0, 2) 0
/-- 1 on each of the four, and on the sum of any two others on which it is 1 -/
def kept (m : Fin 4 × Fin 4) : Bool := m ∈ ([(1, 0), (2, 0), (1, 1), (0, 2), (3, 0), (3, 1), (1, 3), (2, 1), (3, 3), (2, 3)] : List (Fin 4 × Fin 4))
theorem two_pairs_tell : (two.B (mean two a) (mean two b) = true ∧ two.B (mean two b) (mean two c) = true ∧ two.B (mean two c) (mean two d) = true) ∧ two.B (mean two a) (mean two c) = false ∧
    All [a, b, c, d] (made a c) ∧ two.B (mean two (made a c)) (mean two d) = true ∧ ∀ t, From two [a, b, c, d] t → mean two t ≠ mean two (made a c) := by
  refine ⟨by decide, by decide, .made (.there (by simp)) (.there (by simp)), by decide, fun t h => ?_⟩
  have step : ∀ m1 m2 n1 n2 : Fin 4, kept (m1, m2) = true → kept (n1, n2) = true → two.B (m1, m2) (n1, n2) = true → kept (two.add (m1, m2) (n1, n2)) = true := by decide
  have : kept (mean two t) = true := by
    induction h with
    | there h => simp only [List.mem_cons, List.not_mem_nil, or_false] at h; rcases h with rfl | rfl | rfl | rfl <;> decide
    | made _ _ o iu iv => exact step _ _ _ _ iu iv o
  intro e; rw [e] at this; exact absurd this (by decide)
/-! ## 4. The outcome in what is there -/
variable {W : Type} {p : Past W} {B : W → W → Bool}
/-- **The world tells.** If only others make (`Full.others`), and all of them do, u is other to v just when [u, v] is there. -/
theorem the_world_tells (w : World p B) (u v : W) : B u v = true ↔ ∃ c, p c = some (u, v) := ⟨w.all u v, fun ⟨c, h⟩ => w.full.others c u v h⟩
/-- so with the same things made, who is other to whom can be in one way only -/
theorem one_table {B' : W → W → Bool} (w : World p B) (w' : World p B') : B = B' := by
  funext u v; exact Bool.eq_iff_iff.2 ((the_world_tells w u v).trans (the_world_tells w' u v).symm)
/-- the rules of comparison alone, and that each two things make one, silent or not -/
structure Loud (p : Past W) (B : W → W → Bool) : Prop where
  self : ∀ a, B a a = false
  symm : ∀ a b, B a b = B b a
  adds : ∀ c u v, p c = some (u, v) → ∀ d, B c d = xor (B u d) (B v d)
  all : ∀ u v, ∃ c, p c = some (u, v)
/-- **Silence hides.** If silent ones make too, then with the very same things made it may be that nothing is other to anything. -/
theorem silence_hides (w : Loud p B) : Loud p (fun _ _ => false) := ⟨fun _ => rfl, fun _ _ => rfl, fun _ _ _ _ _ => rfl, w.all⟩
/-- there are such worlds: written-out things over x and y -/
def lp : Past { t : Thing (Fin 4) // All [x, y] t } := fun t => match t with
  | ⟨start _ _, _⟩ => none
  | ⟨made u v, h⟩ => some (⟨u, by cases h with | there h => rcases x_or_y h with h | h <;> cases h | made hu _ => exact hu⟩, ⟨v, by cases h with | there h => rcases x_or_y h with h | h <;> cases h | made _ hv => exact hv⟩)
theorem a_loud_one : Loud lp (fun s t => one.B (mean one s.1) (mean one t.1)) ∧ one.B (mean one x) (mean one y) = true := by
  refine ⟨⟨fun _ => one.self _, fun _ _ => one.symm _ _, fun c u v h d => ?_, fun u v => ⟨⟨made u.1 v.1, .made u.2 v.2⟩, rfl⟩⟩, by decide⟩
  obtain ⟨c, hc⟩ := c
  cases c with
  | start _ _ => cases h
  | made s t => injection h with h; injection h with h1 h2; subst h1; subst h2; simp only [mean, B_add']
/-- **One law.** f says by the outcome whether something is made. It makes something of others; and what is there tells the outcome. Then it makes nothing of silent ones. -/
theorem one_law {f : Bool → Bool} (others : f true = true) (tells : ∀ o o', f o = f o' → o = o') : ∀ o, f o = o := by
  intro o; cases o with
  | true => exact others
  | false => cases h : f false with
    | false => rfl
    | true => exact absurd (tells _ _ (h.trans others.symm)) (by decide)
/-! ## 5. Growth with no difference -/
theorem grows_from_nothing (m : M) (i : Nat) : (∀ n, ∃ t, All [start m i] t ∧ depth t = n) ∧ (∀ s t, All [start m i] s → All [start m i] t → F.B (mean F s) (mean F t) = false) ∧ ∀ t, From F [start m i] t → t = start m i := by
  have m0 : ∀ t, All [start m i] t → ∀ k, F.B k m = false → F.B k (mean F t) = false := fun t h k e => by
    induction h with
    | there h => rw [List.mem_singleton.1 h]; exact e
    | made _ _ iu iv => simp only [mean]; rw [F.B_add, iu, iv]; rfl
  have quiet : ∀ s t, All [start m i] s → All [start m i] t → F.B (mean F s) (mean F t) = false := fun s t hs ht =>
    m0 t ht _ (by rw [F.symm]; exact m0 s hs m (F.self m))
  refine ⟨fun n => ?_, quiet, fun t h => ?_⟩
  · induction n with
    | zero => exact ⟨_, .there (.head _), rfl⟩
    | succ n ih => obtain ⟨t, h, e⟩ := ih; exact ⟨made t t, .made h h, by show max (depth t) (depth t) + 1 = n + 1; rw [Nat.max_self, e]⟩
  · cases h with
    | there h => exact List.mem_singleton.1 h
    | made hu hv o => rw [quiet _ _ (from_all F hu) (from_all F hv)] at o; cases o
/-! ## 6. How far one step reaches -/
theorem joined_at_once {S : Rec M} {s t : Thing M} (hs : s ∈ S) (ht : t ∈ S) (st : ∀ c ∈ S, ∃ m i, c = start m i) : All S (made s t) ∧ (From F S (made s t) ↔ F.B (mean F s) (mean F t) = true) := by
  refine ⟨.made (.there hs) (.there ht), fun h => ?_, fun o => .made (.there hs) (.there ht) o⟩
  cases h with
  | there h => obtain ⟨m, i, e⟩ := st _ h; cases e
  | made _ _ o => exact o
#print axioms its_makers_see
#print axioms on_one_pair
#print axioms two_pairs_tell
#print axioms the_world_tells
#print axioms one_table
#print axioms silence_hides
#print axioms a_loud_one
#print axioms one_law
#print axioms grows_from_nothing
#print axioms joined_at_once
end Silence
