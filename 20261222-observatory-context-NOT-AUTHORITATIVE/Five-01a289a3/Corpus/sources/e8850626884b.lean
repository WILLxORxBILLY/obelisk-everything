import FaceDihedral

/-! The second arm of a faithful untwisted experiment cannot be
arbitrary. Its rotation parity records whether the first arm is in the
reflection coset. The proof uses the two erased repeats and a failed
single-letter test in the reusable history. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian
open Privilege Joint Circuit.Routes
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {m : Return.Machine} {x : Point} {c e : Kit} {t : Bool} {s : Send}
variable {A : Dec} {u v w : Path}
variable {P : Chart} {f h : Depth}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}
open Auxiliary
variable {s' : Send}

theorem echo (r : Reuse m x) (q : Models e false s') (k : FromKit e h) (z : ReadsState m x h)
    {i j l : Key} (fail : ¬Pass m x j i l) (n : h [j,j] ≠ h [])
    (v : s' l = 1 ∨ s' l = 3) (rot : (s' i).val < 4) :
    (s' i).val % 2 = 0 := by
  have repeatPair (w : Path) (t : Joint.actual m x [j] = Joint.actual m x w)
      (a : D (away false s' w) (away false s' w) = 0) : False := by
    have eq := (Return.fibres _ _).mp r ([j],[j]) (w,w) (Prod.ext t t)
    have b : Equivalent e (w++w) [] := (q _ _).mpr (((Joint.append _ _ _ _).2).trans a)
    exact n ((z _ _ eq).trans (k _ _ b))
  apply Classical.byContradiction
  intro ne
  have sq := (by decide +kernel : ∀ a b : E, a.val < 4 → a.val%2 ≠ 0 →
    (b = 1 ∨ b = 3) → D (D a b) (D a b) = 0 ∧ D (D b a) (D b a) = 0) _ _ rot ne v
  exact fail ((decode _ _ _ _).mpr ⟨fun t => repeatPair [i,l] t (by
    simp only [away,(unitE _ _).2.1]; exact sq.1),fun t => repeatPair [l,i] t (by
    simp only [away,(unitE _ _).2.1]; exact sq.2)⟩)

theorem synchronized (r : Reuse m x) (p : Models c false s) (q : Models e false s')
    (a : CommonBit m x c) (z : ReadsState m x h) (d : FromKit c f) (b : FromKit e h)
    (rep : Repeats f h) :
    (∀ w, Sync (away false s w) (away false s' w)) ∧
    (∀ w, away false s' w = 2 → h w ≠ h []) := by
  obtain ⟨i,j,k,o,l,u,v,bad⟩ := pivot r p a
  have eq (j : Key) (u : ¬persists c j) := Classical.byContradiction u
  have nq := rep j (d _ _ (eq j u))
  have n := second_quiet r p q a z b j (eq j u) nq
  have tr := flipSquare q b j nq
  have sk := flipSquare q b k (rep k (d _ _ (eq k v)))
  have rot : (s' i).val < 4 := by
    have h : away false s' ([i]++[j]) = away false s' ([j]++[i]) :=
      Classical.byContradiction fun h => n ⟨[i],[j],h⟩
    simp only [List.cons_append,List.nil_append,away,(unitE _ _).2.1] at h
    exact (by decide : ∀ x y : E, (y = 1 ∨ y = 3) → D x y = D y x → x.val < 4)
      _ _ tr.2 h
  have even := echo r q b z bad nq sk.2 rot
  have erased (l : Key) (h : ¬persists c l) (y : s' l = 1 ∨ s' l = 3) : Sync (s l) (s' l) :=
    (by unfold Sync; decide : ∀ a b, (a ≠ 0 ∧ a ≠ 2) → ¬D a a ≠ 0 →
      (b = 1 ∨ b = 3) → Sync a b) _ _ (noncentral p (orders r p a) l)
      (mt (repeated_letter p l).mpr h) y
  have first : Sync (s i) (s' i) := (by unfold Sync; decide :
    ∀ a b : E, D a a ≠ 0 → b.val < 4 → b.val%2 = 0 → Sync a b) _ _
    ((repeated_letter p _).mp l) rot even
  have each (y : Key) : Sync (s y) (s' y) := by
    rcases (by unfold perm; decide : ∀ i j k y, perm i j k → y = i ∨ y = j ∨ y = k)
      _ _ _ y o with rfl|rfl|rfl
    · exact first
    · exact erased _ u tr.2
    · exact erased _ v sk.2
  constructor
  · intro w
    induction w with
    | nil => exact (by unfold Sync; decide : Sync 0 0)
    | cons y w ih =>
      exact (by unfold Sync; decide +kernel : ∀ a b x y, Sync a b → Sync x y →
        Sync (D a x) (D b y)) _ _ _ _ (each y) ih
  · intro w k t
    apply nq
    refine (b [j,j] w ((q _ _).mpr ?_)).trans t
    simp only [away,(unitE _ _).2.1,k]; exact tr.1

#print axioms echo
#print axioms synchronized
end TwistStudy.Memory.React.Formation.Handoff.Meridian
