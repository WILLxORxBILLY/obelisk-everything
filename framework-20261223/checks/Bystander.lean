/-
Bystander.lean -- step 196 with three answers or more: it holds even if the one who notices is a bystander, anyone anywhere, nobody made. Lean 4.15.0 core only. No `sorry`. Imports Someone.
The claim is the Maldacena session's, found by hand. Here `noticed`, `first` and `second` ask only for some w at all. For two answers this is false (`SameAndOther.someone_is_not_enough`).
Why: the ways have no names, so what the table gives on (s, s) is the same sort of answer for each way s: always silence, always s, or always the third. Then what z and z make is silent to all, or is z again; or, in the third case, what z and [z, z] make is silent to all.
-/
import Someone
namespace Bystander
open SameAndOther Someone
variable {U A : Type} {o : A} {D : U → U → A} {G : A → A → A}
/-- c is what u and v make, and somebody anywhere tells it from nothing, from u and from v -/
structure Anyone (o : A) (D : U → U → A) (G : A → A → A) (u v c : U) : Prop where
  goes : By D G u v c
  noticed : ∃ w, D c w ≠ o ∨ D w c ≠ o
  first : ∃ w, D c w ≠ D u w ∨ D w c ≠ D w u
  second : ∃ w, D c w ≠ D v w ∨ D w c ≠ D w v
theorem three_or_more (makes : ∀ u v, D u v ≠ o → ∃ c, Anyone o D G u v c) (fair : ∀ s t, G s t = G t s) (nameless : ∀ p q, p ≠ o → q ≠ o → ∀ s t, G (swap p q s) (swap p q t) = swap p q (G s t))
    {p q : A} (p0 : p ≠ o) (q0 : q ≠ o) (pq : p ≠ q) (z : U) : D z z = o := by
  have quiet : G o o = o := by
    apply Classical.byContradiction; intro r
    have key : ∀ s, s ≠ o → s ≠ G o o → False := fun s s0 sr => by
      have e := nameless (G o o) s r s0 o o
      rw [swap_n (Ne.symm r) (Ne.symm s0), swap_l] at e; exact sr e.symm
    by_cases e : p = G o o
    · exact key q q0 fun k => pq (e.trans k.symm)
    · exact key p p0 e
  apply Classical.byContradiction; intro zz
  obtain ⟨c, m⟩ := makes z z zz
  have each : ∀ s, s ≠ o → G s s = swap (D z z) s (G (D z z) (D z z)) := fun s s0 => by
    have e := nameless (D z z) s zz s0 (D z z) (D z z); rwa [swap_l] at e
  by_cases b0 : G (D z z) (D z z) = o
  · have no : ∀ s, G s s = o := fun s => by
      by_cases s0 : s = o
      · rw [s0]; exact quiet
      · rw [each s s0, b0, swap_n (Ne.symm zz) (Ne.symm s0)]
    obtain ⟨w, n⟩ := m.noticed
    exact n.elim (fun n => n (by rw [m.goes.1]; exact no _)) fun n => n (by rw [m.goes.2]; exact no _)
  by_cases ba : G (D z z) (D z z) = D z z
  · have same : ∀ s, G s s = s := fun s => by
      by_cases s0 : s = o
      · rw [s0]; exact quiet
      · rw [each s s0, ba, swap_l]
    obtain ⟨w, n⟩ := m.first
    exact n.elim (fun n => n (by rw [m.goes.1]; exact same _)) fun n => n (by rw [m.goes.2]; exact same _)
  -- a third answer, b: then there are only o, a and b
  have only : ∀ r, r = o ∨ r = D z z ∨ r = G (D z z) (D z z) := fun r => by
    by_cases r0 : r = o
    · exact .inl r0
    by_cases ra : r = D z z
    · exact .inr (.inl ra)
    by_cases rb : r = G (D z z) (D z z)
    · exact .inr (.inr rb)
    have e := nameless (G (D z z) (D z z)) r b0 r0 (D z z) (D z z)
    rw [swap_n (Ne.symm ba) (Ne.symm ra), swap_l] at e; exact absurd e.symm rb
  have ab : G (D z z) (G (D z z) (D z z)) = o := by
    have e := nameless (D z z) (G (D z z) (D z z)) zz b0 (D z z) (G (D z z) (D z z))
    rw [swap_l, swap_r, fair] at e
    rcases only (G (D z z) (G (D z z) (D z z))) with k | k | k
    · exact k
    · rw [k, swap_l] at e; exact absurd e.symm ba
    · rw [k, swap_r] at e; exact absurd e ba
  have none : ∀ s, G s (G s s) = o := fun s => by
    rcases only s with k | k | k
    · rw [k, quiet, quiet]
    · rw [k]; exact ab
    · have bb : G s s = D z z := by rw [k, each _ b0, swap_r]
      rw [bb, k, fair]; exact ab
  have zc : D z c ≠ o := by rw [m.goes.2]; exact b0
  obtain ⟨d, k⟩ := makes z c zc
  obtain ⟨w, n⟩ := k.noticed
  exact n.elim (fun n => n (by rw [k.goes.1, m.goes.1]; exact none _)) fun n => n (by rw [k.goes.2, m.goes.2]; exact none _)
#print axioms three_or_more
end Bystander
