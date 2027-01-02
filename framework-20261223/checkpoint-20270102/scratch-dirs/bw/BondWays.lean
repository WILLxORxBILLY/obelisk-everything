/-
BondWays.lean -- can a bond and the ways be kept in one law? Lean 4.15.0 core only. No imports. No `sorry`.
Framework session, Dec 31, 2026, at Billy's "keep going, force the bond and the ways in one law".
Two things on a row: places p, q and ways u, v. A beat: first an act, then each goes by its way (`stream`).
The act is local: if the two are farther apart than its reach R, it does nothing (`loc`).
A kept amount Q = f u + f v + (g u v if the two are within the bond's reach ρ). g is the bond: a pair term.
1. `reach_needed`   if Q is kept in every beat, and the bond is felt by two that meet head on (g 1 (-1) ≠ 0),
                    then the act reaches at least two links farther than the bond: ρ + 2 ≤ R.
                    Why: two lone things that close by two links in one beat come into the bond from outside
                    the act's reach. Nothing can pay for the new pair.
2. `same_way_kept`  two things with one way keep their distance when they go. A bond between such things
                    is kept by going for free.
3. `touch_fails`    so with acts at touch (R = ρ, as for the register's links) no pair term felt head on is kept.
4. `only_one_way`   more: with acts at touch the pair term is 0 for every two ways that differ (by one or two
                    links a beat). So a kept bond can join only things of one way, and those go together (2).
-/
namespace BondWays
structure St where
  p : Int
  u : Int
  q : Int
  v : Int
def dist (s : St) : Int := if s.p ≤ s.q then s.q - s.p else s.p - s.q
def stream (s : St) : St := ⟨s.p + s.u, s.u, s.q + s.v, s.v⟩
def Q (f : Int → Int) (g : Int → Int → Int) (ρ : Int) (s : St) : Int :=
  f s.u + f s.v + (if dist s ≤ ρ then g s.u s.v else 0)
/-- **The act must reach two links farther than the bond.** -/
theorem reach_needed (ρ R : Int) (hρ : 0 ≤ ρ) (act : St → St) (loc : ∀ s, R < dist s → act s = s)
    (f : Int → Int) (g : Int → Int → Int) (hg : g 1 (-1) ≠ 0)
    (kept : ∀ s, Q f g ρ (stream (act s)) = Q f g ρ s) : ρ + 2 ≤ R := by
  apply Classical.byContradiction
  intro h
  have hR : R ≤ ρ + 1 := by omega
  let d : Int := ρ + 2
  let s : St := ⟨0, 1, d, -1⟩
  have hd : dist s = d := by show (if (0 : Int) ≤ ρ + 2 then ρ + 2 - 0 else 0 - (ρ + 2)) = ρ + 2; rw [if_pos (by omega)]; omega
  have a : act s = s := loc s (by rw [hd]; omega)
  have k := kept s
  rw [a] at k
  have before : ¬ dist s ≤ ρ := by rw [hd]; omega
  have da : dist (stream s) = ρ := by
    show (if (0 : Int) + 1 ≤ ρ + 2 + -1 then ρ + 2 + -1 - (0 + 1) else 0 + 1 - (ρ + 2 + -1)) = ρ
    rw [if_pos (by omega)]; omega
  have after : dist (stream s) ≤ ρ := by rw [da]; exact Int.le_refl _
  unfold Q at k
  rw [if_pos after, if_neg before] at k
  have e1 : (stream s).u = 1 := rfl
  have e2 : (stream s).v = -1 := rfl
  have e3 : s.u = 1 := rfl
  have e4 : s.v = -1 := rfl
  rw [e1, e2, e3, e4] at k
  exact hg (by omega)
/-- **Two with one way keep their distance.** -/
theorem same_way_kept (s : St) (h : s.u = s.v) : dist (stream s) = dist s := by
  unfold dist stream; simp only; rw [h]
  by_cases c : s.p ≤ s.q
  · rw [if_pos c, if_pos (by omega)]; omega
  · rw [if_neg c, if_neg (by omega)]; omega
/-- **At touch it fails.** -/
theorem touch_fails (ρ : Int) (hρ : 0 ≤ ρ) (act : St → St) (loc : ∀ s, ρ < dist s → act s = s)
    (f : Int → Int) (g : Int → Int → Int) (hg : g 1 (-1) ≠ 0) :
    ¬ ∀ s, Q f g ρ (stream (act s)) = Q f g ρ s := fun kept => by
  have := reach_needed ρ ρ hρ act loc f g hg kept; omega
/-- **4. With acts at touch the bond can join only things of one way.** For any two ways u ≠ v that close by
one or two links in a beat, the pair term is 0. (Bond within ρ ≥ 1 links.) -/
theorem only_one_way (ρ : Int) (hρ : 1 ≤ ρ) (act : St → St) (loc : ∀ s, ρ < dist s → act s = s)
    (f : Int → Int) (g : Int → Int → Int) (kept : ∀ s, Q f g ρ (stream (act s)) = Q f g ρ s)
    (u v : Int) (near : 1 ≤ u - v ∧ u - v ≤ 2 ∨ 1 ≤ v - u ∧ v - u ≤ 2) : g u v = 0 := by
  rcases near with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · let s : St := ⟨0, u, ρ + 1, v⟩
    have hd : dist s = ρ + 1 := by show (if (0 : Int) ≤ ρ + 1 then ρ + 1 - 0 else 0 - (ρ + 1)) = ρ + 1; rw [if_pos (by omega)]; omega
    have k := kept s; rw [loc s (by rw [hd]; omega)] at k
    have da : dist (stream s) ≤ ρ := by
      show (if (0 : Int) + u ≤ ρ + 1 + v then ρ + 1 + v - (0 + u) else 0 + u - (ρ + 1 + v)) ≤ ρ
      split <;> omega
    unfold Q at k; rw [if_pos da, if_neg (by rw [hd]; omega)] at k
    have e1 : (stream s).u = u := rfl; have e2 : (stream s).v = v := rfl; have e3 : s.u = u := rfl; have e4 : s.v = v := rfl
    rw [e1, e2, e3, e4] at k; omega
  · let s : St := ⟨ρ + 1, u, 0, v⟩
    have hd : dist s = ρ + 1 := by show (if ρ + 1 ≤ (0 : Int) then 0 - (ρ + 1) else ρ + 1 - 0) = ρ + 1; rw [if_neg (by omega)]; omega
    have k := kept s; rw [loc s (by rw [hd]; omega)] at k
    have da : dist (stream s) ≤ ρ := by
      show (if ρ + 1 + u ≤ (0 : Int) + v then 0 + v - (ρ + 1 + u) else ρ + 1 + u - (0 + v)) ≤ ρ
      split <;> omega
    unfold Q at k; rw [if_pos da, if_neg (by rw [hd]; omega)] at k
    have e1 : (stream s).u = u := rfl; have e2 : (stream s).v = v := rfl; have e3 : s.u = u := rfl; have e4 : s.v = v := rfl
    rw [e1, e2, e3, e4] at k; omega
end BondWays
#print axioms BondWays.reach_needed
#print axioms BondWays.same_way_kept
#print axioms BondWays.touch_fails
#print axioms BondWays.only_one_way
