import Majority
set_option autoImplicit false
namespace Antichain
open Enacted Persistence

variable {V : Type} {add : V → V → V} {B : V → V → Bool} {all : List V} {zero : V}

def refines (add : V → V → V) (B : V → V → Bool) (all : List V)
    (h k : List (V × V)) :=
  ∀ s t, live B s → live B t →
    Q add B all (k ++ s) = Q add B all (k ++ t) →
    Q add B all (h ++ s) = Q add B all (h ++ t)

def score (add : V → V → V) (B : V → V → Bool) (h : List (V × V)) (y : V) :=
  margin B (made add h) y

theorem app {h k : List (V × V)} (a : live B h) (b : live B k) : live B (h ++ k) :=
  fun p hp => (List.mem_append.mp hp).elim (a p) (b p)

theorem sum (h k : List (V × V)) (y : V) :
    score add B (h ++ k) y = score add B h y + score add B k y := by
  unfold score margin made
  rw [List.map_append,others_app,silents_app]
  omega

theorem shiftable (W : World add B all zero) (h0 : ∀ s, B s zero = false)
    {y : V} (hy : y ≠ zero) (j : Int) :
    ∃ s, live B s ∧ score add B s y = j := by
  obtain ⟨u,_,b⟩ := W.tell zero y hy hy
  have hu : u ≠ zero := by intro e; rw [e,W.sym,h0] at b; contradiction
  have aux : ∀ z : V, z ≠ zero → ∀ n : Nat, ∃ s, live B s ∧
      score add B s y = (if B z y then (n:Int) else -(n:Int)) := by
    intro z hz n
    obtain ⟨r,l,e⟩ := realize W (l := [z]) (by simpa [nz] using hz)
    induction n with
    | zero => exact ⟨[],by simp [live],by simp [score,made,margin,others,silents]⟩
    | succ n ih =>
      obtain ⟨s,a,t⟩ := ih
      refine ⟨r++s, app l a, ?_⟩
      rw [sum,t]
      unfold score margin
      rw [e]
      cases v : B z y <;> simp [v,others,silents] <;> omega
  by_cases pos : 0 ≤ j
  · obtain ⟨s,a,t⟩ := aux u hu j.toNat
    rw [b] at t
    exact ⟨s,a,by simp at t; omega⟩
  · obtain ⟨s,a,t⟩ := aux y hy (-j).toNat
    rw [W.silent] at t
    exact ⟨s,a,by simp at t; omega⟩

theorem pulse (W : World add B all zero) (h0 : ∀ s, B s zero = false)
    {y : V} (hy : y ≠ zero) :
    ∃ p, live B p ∧ 0 < score add B p y ∧
      ∀ z, z ≠ zero → z ≠ y → score add B p z = 0 := by
  have nzp : nz zero (added add B all y) := by
    intro z hz e
    have f := (mem_added W y z).mp hz
    rw [e,W.sym,h0] at f
    contradiction
  obtain ⟨p,a,e⟩ := realize W nzp
  refine ⟨p,a,?_,?_⟩
  · have k := (balance W y hy [y]).2.mp (by simp)
    simp only [List.flatMap_cons,List.flatMap_nil,List.append_nil] at k
    unfold score margin
    rw [e]
    omega
  · intro z nz ne
    unfold score margin
    rw [e,added_other W y z ne nz]
    omega

theorem splits (W : World add B all zero) (h0 : ∀ s, B s zero = false)
    {y : V} (hy : y ≠ zero) {p : List (V × V)} (a : live B p)
    (pos : 0 < score add B p y) (flat : ∀ z, z ≠ zero → z ≠ y → score add B p z = 0)
    {h s : List (V × V)} (b : live B h) (c : live B s) :
    Q add B all (h ++ s) ≠ Q add B all (h ++ (s ++ p)) ↔
      score add B h y + score add B s y ≤ 0 ∧
      0 < score add B h y + score add B s y + score add B p y := by
  have atZ (z : V) (nz : z ≠ zero) :
      Q add B all (h ++ s) z = Q add B all (h ++ (s ++ p)) z ↔
      ((0 < score add B h z + score add B s z) ↔
        (0 < score add B h z + score add B s z + score add B p z)) := by
    rw [Bool.eq_iff_iff,answer W (app b c) nz,answer W (app b (app c a)) nz]
    change (0 < score add B (h ++ s) z ↔ 0 < score add B (h ++ (s ++ p)) z) ↔ _
    rw [sum,sum h,sum s,Int.add_assoc]
  constructor
  · intro ne
    have diff : ¬(0 < score add B h y + score add B s y ↔
         0 < score add B h y + score add B s y + score add B p y) := by
      intro e
      apply ne
      funext z
      by_cases z0 : z = zero
      · subst z; rw [nothing_no h0,nothing_no h0]
      rw [atZ z z0]
      by_cases eq : z = y
      · subst z; exact e
      · rw [flat z z0 eq,Int.add_zero]
    omega
  · intro t e
    have := (atZ y hy).mp (congrFun e y)
    omega

theorem identical (W : World add B all zero) (h0 : ∀ s, B s zero = false)
    {h k : List (V × V)} (b : live B h) (c : live B k) :
    refines add B all h k ↔
      ∀ z, z ≠ zero → score add B h z = score add B k z := by
  constructor
  · intro keep y hy
    obtain ⟨p,a,pos,flat⟩ := pulse W h0 hy
    have inc : ∀ j : Int, score add B h y + j ≤ 0 →
        0 < score add B h y + j + score add B p y →
        score add B k y + j ≤ 0 ∧ 0 < score add B k y + j + score add B p y := by
      intro j low high
      obtain ⟨s,d,e⟩ := shiftable W h0 hy j
      have ne := (splits W h0 hy a pos flat b d).mpr (by rw [e]; exact ⟨low,high⟩)
      have t := (splits W h0 hy a pos flat c d).mp (fun eq => ne (keep s (s++p) d (app d a) eq))
      omega
    have hi := inc (-score add B h y) (by omega) (by omega)
    have lo := inc (1-score add B h y-score add B p y) (by omega) (by omega)
    omega
  · intro eq
    have same : ∀ s, live B s → Q add B all (h ++ s) = Q add B all (k ++ s) := by
      intro s ok
      funext z
      by_cases nz : z = zero
      · subst z; rw [nothing_no h0,nothing_no h0]
      rw [Bool.eq_iff_iff,answer W (app b ok) nz,answer W (app c ok) nz]
      change 0 < score add B (h++s) z ↔ 0 < score add B (k++s) z
      rw [sum,sum,eq z nz]
    intro s t hs ht a
    rw [same s hs,same t ht,a]

#print axioms identical

theorem loss_gain (W : World add B all zero) (h0 : ∀ s, B s zero = false)
    {h k : List (V × V)} (b : live B h) (c : live B k) (pos : k ≠ []) :
    ¬ refines add B all h (h++k) ∧ ¬ refines add B all (h++k) h := by
  obtain ⟨y,yes⟩ := (detect W h0 c).mpr pos
  have hy : y ≠ zero := by
    intro e
    rw [e,nothing_no h0] at yes
    contradiction
  have p : 0 < score add B k y := (answer W c hy).mp yes
  rw [identical W h0 b (app b c), identical W h0 (app b c) b]
  constructor <;> intro eq <;> have e := eq y hy <;> rw [sum] at e <;> omega

#print axioms loss_gain
end Antichain
