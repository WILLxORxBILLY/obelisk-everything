namespace Panel
abbrev G := Fin 8
def mul (g a : G) : Nat :=
  let x := g.val % 2
  let y := g.val / 2 % 2
  let u := a.val % 2
  let v := a.val / 2 % 2
  (x ^^^ u) + 2 * (y ^^^ v) + 4 * (g.val / 4 ^^^ a.val / 4 ^^^ x*u ^^^ y*v ^^^ y*u)
def pair (g h : G) : Bool :=
  decide (g.val % 4 = 0 ∨ h.val % 4 = 0 ∨ g.val % 4 = h.val % 4)
theorem commute : ∀ g h, pair g h = decide (mul g h = mul h g) := by decide +kernel
def panel (g h k : G) : Bool := pair g h && pair g k && pair h k
def axis (g : G) : Bool := decide (g.val % 4 < 2)
def center (g : G) : Bool := decide (g.val % 4 = 0)
def tip (g : G) : Bool := decide (g.val % 4 = 1)
def live (g h k : G) := tip g && axis h && !axis k
-- Four unnormalized path counts from the two independent contractions.
def raw (g h k : G) : ℤ :=
  16 * (if axis g && axis h && axis k then 16 else 0)
  - 4 * (if axis g && axis h then 64 else 0)
  - 4 * (if center g && axis h && axis k then 64 else 0)
  + (if center g && axis h then 256 else 0)
theorem factor : ∀ g h k, raw g h k = if live g h k then -256 else 0 := by decide +kernel
theorem repair : ∀ g h k, live g h k = (!panel g h k && tip g && axis h) := by decide +kernel
theorem dark : ∀ g h k, panel g h k → raw g h k = 0 := by
  intro g h k hp
  simp [factor,repair,hp]
theorem escape : raw 1 0 2 = -256 ∧ (raw 1 0 2 : ZMod 5) = 4 ∧
    (raw 1 0 2 : ZMod 3) = 2 := by decide +kernel
def size (f : G → G → G → Bool) : Nat :=
  ((List.finRange 8).map fun g => ((List.finRange 8).map fun h =>
     ((List.finRange 8).filter (f g h)).length).sum).sum
theorem census : size panel = 176 ∧ size live = 32 := by decide +kernel
def rate : ℚ := (size live : ℚ) * (-256 / (8192*4*4*8*2^3))^2
theorem rate_value : rate = 1 / 33554432 := by rw [rate,census.2];norm_num

-- A commuting history projects to a commuting prefix. A fixed surviving
-- prefix is a unit over the integers' fraction field and at both odd primes.
variable {T F : Type} [Field F]
def pref (u : T → F) (g h k : G) (t : T) : F := (raw g h k : F) * u t
theorem panelSplice (u : T → F) (g h k : G) (t : T) (p : panel g h k) :
    pref u g h k t = 0 := by simp [pref,dark g h k p]
theorem splice (u : T → F) (unit : (-256 : F) ≠ 0) :
    (∀ g h k t, pref u g h k t = 0) ↔ (∀ t, u t = 0) := by
  constructor
  · intro h t
    have e := h 1 0 2 t
    apply (mul_eq_zero.mp (show (-256 : F) * u t = 0 by simpa only [pref,escape.1,Int.cast_neg,Int.cast_ofNat] using e)).resolve_left unit
  · intro h g i k t
    simp [pref,h]
def gated (t : Bool) : ℚ := rate * BareContinuation.click t
theorem rates : gated false = 49521 / 2^54 ∧ gated true = 49265 / 2^54 ∧
    gated false - gated true = 1 / 2^46 := by
  obtain ⟨a,b,_⟩ := BareContinuation.normalizedRates
  norm_num [gated,rate_value,a,b]
theorem recovery : ∃ decode : {y // ∃ t, gated t = y} → Bool,
    ∀ t, decode ⟨gated t, t, rfl⟩ = t := by
  refine (Obelisk.recovery_iff_constant_on_fibres gated id).2 ?_
  intro a b h
  cases a <;> cases b <;> first | rfl | exfalso; norm_num [rates.1,rates.2.1] at h
end Panel
