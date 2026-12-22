import ReadingLimit

/-! A comparison of the two orders, realized using only the original
letters. Existence is derived from reuse. We keep every representative
of the same operation and every ordered pair of distinct letters. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React
open Joint Return Privilege Auxiliary Circuit
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option maxHeartbeats 6000000

abbrev act (m : Machine) (w : Path) (x : X) := Joint.actual m x w
def Swap (m : Machine) (i j : Key) (d : Path) :=
  i ≠ j ∧ ∀ y, act m d (step m j (step m i y)) = step m i (step m j y)

theorem onto (r : Reuse m x) (y z : X) : ∃ w, act m w y = z := by
  rcases some_pass (reusable (unif r) y) with h|h|h
  · exact orbit_full (by unfold perm; decide) h z
  · exact orbit_full (by unfold perm; decide) h z
  · exact orbit_full (by unfold perm; decide) h z

theorem letterOn (m : Machine) (i : Key) (y : X) : ∃ z, step m i z = y := by
  rcases (by decide : ∀ a : Key, a = 0 ∨ a = 1 ∨ a = 2) i with rfl|rfl|rfl
  · exact m.p.2.2 _
  · exact m.q.2.2 _
  · exact m.r.2.2 _

theorem wordOn (m : Machine) (d : Path) (y : X) : ∃ z, act m d z = y := by
  induction d generalizing y with
  | nil => exact ⟨y,rfl⟩
  | cons a w ih =>
    obtain ⟨s,rfl⟩ := letterOn m a y
    obtain ⟨t,rfl⟩ := ih s
    exact ⟨t,rfl⟩

theorem exists_swap (r : Reuse m x) (h : i ≠ j) : ∃ d, Swap m i j d := by
  obtain ⟨w,e⟩ := onto r (step m j (step m i x)) (step m i (step m j x))
  refine ⟨w,h,fun y => ?_⟩
  have a := unif r (w ++ [j,i]) [i,j] x (by rw [at_append]; exact e) y
  rw [at_append] at a
  exact a

theorem unique (p : Swap m i j u) (q : Swap m i j v) (y : X) :
    act m u y = act m v y := by
  obtain ⟨s,rfl⟩ := letterOn m j y
  obtain ⟨t,rfl⟩ := letterOn m i s
  exact (p.2 _).trans (q.2 _).symm

theorem free (h : Swap m i j d) (y : X) : act m d y ≠ y := by
  obtain ⟨s,rfl⟩ := letterOn m j y
  obtain ⟨t,rfl⟩ := letterOn m i s
  rw [h.2]
  obtain ⟨k,g⟩ := (by unfold perm; decide : ∀ a b : Key, a ≠ b → ∃ c, perm a b c) i j h.1
  exact order m g t

theorem visible (m : Machine) (a : Key) (y : X) :
    (step m a y).1 = xor y.1 (if a = 0 then 1 else if a = 1 then 2 else 3) := by
  rcases (by decide : ∀ b : Key, b = 0 ∨ b = 1 ∨ b = 2) a with rfl|rfl|rfl
  · exact m.p.1 _
  · exact m.q.1 _
  · exact m.r.1 _

theorem hidden (h : Swap m i j d) (y : X) : (act m d y).1 = y.1 := by
  obtain ⟨s,rfl⟩ := letterOn m j y
  obtain ⟨t,rfl⟩ := letterOn m i s
  rw [h.2,visible,visible,visible,visible]
  exact (by decide : ∀ a b c : V, xor (xor a b) c = xor (xor a c) b) _ _ _

def change (d : Path) : Path → Path
  | [] => []
  | a::w => d ++ (a :: change d w)
def Works (m : Machine) (x : X) (d : Path) :=
  Reads (Joint.actual m x) (fun w => act m (change d w) x)

theorem next (m : Machine) (d : Path) (a : Key) (w : Path) (x : X) :
    act m (change d (a::w)) x = act m d (step m a (act m (change d w) x)) := by
  rw [change]; exact at_append _ _ _ _

theorem obstruction (h : Swap m i j d) (a b c : Key)
    (e : step m a x = step m b (step m c x)) :
    act m (change d [a]) x ≠ act m (change d [b,c]) x := by
  rw [next,next,next,change]
  change act m d (step m a x) ≠ act m d (step m b (act m d (step m c x)))
  rw [e]
  exact fun f => free h _ ((inj m b _ _ (Back.injective_word m d _ _ f)).symm)

theorem necessary (r : Reuse m x) (h : Swap m i j d) (ok : Works m x d) : m.Regular := by
  have bad (a b c : Key) (e : step m a x = step m b (step m c x)) : False :=
    obstruction h a b c e ((fibres _ _).mp ok [a] [b,c] e)
  have all (a b c : Key) : Pass m x a b c :=
    (decode _ _ _ _).mpr ⟨bad a b c,bad a c b⟩
  exact (classification r).2.1.mp ⟨all _ _ _,all _ _ _,all _ _ _⟩

#print axioms exists_swap
#print axioms unique
#print axioms free
#print axioms hidden
#print axioms obstruction
#print axioms necessary
#print axioms onto
#print axioms letterOn
#print axioms wordOn
#print axioms visible
#print axioms next
end TwistStudy.Memory.React
