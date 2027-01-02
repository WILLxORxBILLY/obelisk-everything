import Solve
namespace Compatibility
open ObeliskV6.Bridges.QuaternionFourClass (G gmul pq aa)
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads)
set_option maxHeartbeats 9000000

-- A central residual history is acceptable if it is a member of the
-- chosen set. An exact refactorization must pass. The sign cannot pass.
def compatible (u : Bool) (g : G) : Bool :=
  decide (g = 0 ∨ g = if u then 12 else 8)
def residue (s : T) := gmul 4 (total s)
def permits (u : Bool) (s : T) := compatible u (residue s)
def subgroup (f : G → Bool) :=
  f 0 = true ∧ f 4 = false ∧
  (∀ x, f x → gmul x x = 0) ∧
  (∀ x y, f x → f y → f (gmul x y)) ∧
  (∀ x y, f x → gmul x y = gmul y x)

theorem subgroups (u : Bool) : subgroup (compatible u) := by
  unfold subgroup
  cases u <;> decide +kernel

theorem residual (s : T) (a : ok s) :
    gmul (residue s) s.z = gmul s.x s.y ∧
    (∀ u, permits u s = rule (fun b => !(u && b)) s) := by
  obtain ⟨x,y,z⟩ := s
  exact (by decide +kernel : ∀ x y z : G, ok ⟨x,y,z⟩ →
    gmul (residue ⟨x,y,z⟩) z = gmul x y ∧
    (∀ u, permits u ⟨x,y,z⟩ = rule (fun b => !(u && b)) ⟨x,y,z⟩)) x y z a

theorem identityEnough {p : T → Bool} (h : Slides p) (e : Anonymous p)
    (unit : p (base false) = true) :
    ∃ u, ∀ s, ok s → p s = permits u s := by
  refine ⟨!(p (base true)),?_⟩
  intro s a
  rw [classify h e s a,(residual s a).2]
  have w : (fun b => p (base b)) = (fun b => !((!p (base true)) && b)) := by
    funext b;cases b <;> simp [unit]
  rw [w]

theorem candidates (u : Bool) :
    Slides (permits u) ∧ Anonymous (permits u) ∧ Steady (permits u) := by
  have r := realize (fun b => !(u && b))
  refine ⟨?_,?_,?_⟩
  · intro s a k
    have v := ((valid s.x s.y s.z a).1 k).2.1
    unfold permits residue
    exact congrArg (fun g => compatible u (gmul 4 g)) v
  · rintro ⟨x,y,z⟩ a
    have b : ok (swap ⟨x,y,z⟩) := by
      simp only [swap,ok,Bool.and_eq_true,bne_iff_ne] at *
      exact ⟨⟨⟨⟨⟨a.1.1.1.1.2,a.1.1.1.1.1⟩,a.1.1.1.2⟩,Ne.symm a.1.1.2⟩,a.2⟩,a.1.2⟩
    rw [(residual _ b).2,(residual _ a).2]
    exact r.2.1 _ a
  · rintro ⟨x,y,z⟩ a i
    have b : ok (flip ⟨x,y,z⟩ i) :=
      (by decide +kernel : ∀ x y z : G, ok ⟨x,y,z⟩ → ∀ i, ok (flip ⟨x,y,z⟩ i)) x y z a i
    rw [(residual _ b).2,(residual _ a).2]
    exact r.2.2 _ a i

theorem exactMatch : ∀ u, permits u (base false) = true ∧
    permits u (base true) = !u ∧ (gmul 1 2 : G) = 3 ∧
    (gmul 1 2 : G) ≠ 11 ∧ (gmul 2 1 : G) ≠ 11 := by decide

-- After the unit calibration the two rules have identical reversible
-- structure. A single response distinguishes their entire profiles.
theorem remaining :
    let profile := fun u => fun s : {s : T // ok s} => permits u s.val
    let read := fun u => permits u (base false)
    let probe := fun u => permits u (base true)
    ¬ Reads read profile ∧ Reads (fun u => (read u,probe u)) profile ∧
    ∀ (Z : Type) (tag : Bool → Z), Reads (fun u => (read u,tag u)) profile →
      tag true ≠ tag false := by
  intro profile read probe
  have d : profile true ≠ profile false := by
    intro h
    exact (by decide : permits true (base true) ≠ permits false (base true))
      (congrFun h ⟨base true,by decide⟩)
  have e : read true = read false := by decide
  refine ⟨fun h => d ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ e),?_,?_⟩
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j a
    have v : probe i = probe j := congrArg Prod.snd a
    apply congrArg profile
    exact (by decide : ∀ i j, permits i (base true) = permits j (base true) → i = j) i j v
  · intro Z tag h eq
    exact d ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ (Prod.ext e eq))
