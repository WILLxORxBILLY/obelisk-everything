import Exchange

namespace ForcedContinuation
open ObeliskChain ForceDiscovery
variable {X : Type}
abbrev Bank (X : Type) := List (Wire X)
def mul (a b : Wire X) : Wire X := fun x => a x && b x

theorem transport (V W : Bank X) (a : Wire X) (ha : Aff W a)
    (gen : ∀ b ∈ V, Aff W (mul a b)) (b : Wire X) (hb : Aff V b) :
    Aff W (mul a b) := by
  obtain ⟨c,U,sub,eq⟩ := hb
  rw [funext eq]
  clear eq
  induction U with
  | nil =>
    cases c
    · exact ⟨false,[],by simp,by simp [affv,xs,mul]⟩
    · rw [show mul a (affv true []) = a by funext x; simp [mul,affv,xs]]; exact ha
  | cons z zs ih =>
    have tail := ih (fun w hw => sub w (List.mem_cons_of_mem z hw))
    have step : mul a (affv c (z::zs)) =
        fun x => xor (mul a z x) (mul a (affv c zs) x) := by
      funext x
      simp only [mul,affv,xs,List.foldr_cons]
      generalize List.foldr _ _ zs = y
      cases c <;> cases a x <;> cases z x <;> cases y <;> rfl
    rw [step]
    exact aff_xor _ _ _ (gen z (sub z (by simp))) tail

theorem flip (W : Bank X) (a b : Wire X) (h : Aff W (mul a b)) :
    Aff W (mul b a) := by
  rw [show mul b a = mul a b from funext (fun _ => Bool.and_comm _ _)]
  exact h

theorem rectangle (V U W : Bank X)
    (left : ∀ a ∈ V, Aff W a) (right : ∀ b ∈ U, Aff W b)
    (cross : ∀ a ∈ V, ∀ b ∈ U, Aff W (mul a b))
    (a b : Wire X) (ha : Aff V a) (hb : Aff U b) : Aff W (mul a b) := by
  apply transport V W b (weaken U W right b hb) _ a ha |> flip W b a
  intro z hz
  exact flip W z b (transport U W z (left z hz) (cross z hz) b hb)

/-- D contains products of available generators. C includes one further
    multiplication by the original bank. Squaring the first paid wire is free. -/
theorem two_in_cubic (V D C T : Bank X)
    (vd : ∀ a ∈ V, Aff D a)
    (vv : ∀ a ∈ V, ∀ b ∈ V, Aff D (mul a b))
    (dc : ∀ a ∈ D, Aff C a)
    (dv : ∀ a ∈ D, ∀ b ∈ V, Aff C (mul a b))
    (sol : Build 2 V T) : ∀ t ∈ T, Aff C t := by
  obtain ⟨a,b,ha,hb,u,v,hu,hv,rest⟩ := sol
  let g := mul a b
  have gd : Aff D g := rectangle V V D vd vd vv a b ha hb
  have gc := weaken D C dc g gd
  have vc : ∀ z ∈ V, Aff C z := fun z hz => weaken D C dc _ (vd z hz)
  have sub : ∀ z ∈ V ++ [g], Aff C z := by
    intro z hz
    simp only [List.mem_append,List.mem_singleton] at hz
    exact hz.elim (vc z) (fun e => e.symm ▸ gc)
  have cross : ∀ z ∈ V ++ [g], ∀ w ∈ V ++ [g], Aff C (mul z w) := by
    intro z hz w hw
    simp only [List.mem_append,List.mem_singleton] at hz hw
    rcases hz with hz|rfl <;> rcases hw with hw|rfl
    · exact weaken D C dc _ (vv z hz w hw)
    · exact flip C _ _ (rectangle D V C dc vc dv g z gd (raw hz))
    · exact rectangle D V C dc vc dv g w gd (raw hw)
    · rw [show mul g g = g by funext x; simp [mul]]; exact gc
  have uv := rectangle _ _ C sub sub cross u v hu hv
  intro t ht
  refine weaken ((V ++ [g]) ++ [mul u v]) C ?_ t (rest t ht)
  intro z hz
  rw [List.mem_append,List.mem_singleton] at hz
  exact hz.elim (sub z) (fun e => e.symm ▸ uv)

-- A chain whose first gate enters both factors of the last gate admits
-- a two-branch realization, with an affine correction gamma*L.
theorem reroute (g c d m l alpha gamma : Bool) :
    let h := (g ^^ c) && d
    (((h ^^ m ^^ (alpha && g)) && (g ^^ l)) ^^ (gamma && g)) =
    (((g ^^ l) && ((d && (true ^^ c ^^ l)) ^^ m ^^ (alpha && (true ^^ l)) ^^ gamma)) ^^ (gamma && l)) := by
  decide +revert

#print axioms two_in_cubic
#print axioms reroute
end ForcedContinuation
