import Init
set_option autoImplicit false

/- A proposed local profile. Worlds are two-bit tables, held here as lists.
   The policy receives only the two scores and the declared mode. -/
namespace Encounter

def worlds (s : Nat) : List Nat :=
  [0,1,2,3].filter fun w => (s / 2^w) % 2 == 1

def restrictTo (ws : List Nat) (key reply : Nat) : List Nat :=
  ws.filter fun w => (w / 2^key) % 2 == reply

def pack (ws : List Nat) : Nat := (ws.map fun w => 2^w).sum

def rank (ws : List Nat) (o : Nat) : Nat :=
  if o = 0 then 0 else
  let k := (o-1) % 2
  let price := ((o-1) / 2) % 2
  let worst := max (restrictTo ws k 0).length (restrictTo ws k 1).length
  worst * 2 + price

def choose (ra rb mode : Nat) : Nat :=
  if mode = 3 then 1 else
  if mode = 4 then 2 else
  if ra = 0 then (if rb = 0 then 0 else 2) else
  if rb = 0 then 1 else
  if ra = rb then mode else if ra < rb then 1 else 2

theorem anonymous_tie (r : Nat) : choose r r 0 = 0 := by
  by_cases h : r = 0 <;> simp [choose, h]

theorem score_private (ws : List Nat) (k p : Nat) :
    rank ws (1+k+2*p) = rank ws (1+k+2*p+4) := by
  have hk : (1+k+2*p-1)%2 = (1+k+2*p+4-1)%2 := by omega
  have hp : ((1+k+2*p-1)/2)%2 = ((1+k+2*p+4-1)/2)%2 := by omega
  have h1 : 1+k+2*p ≠ 0 := by omega
  have h2 : 1+k+2*p+4 ≠ 0 := by omega
  unfold rank
  rw [ite_eq_right h1, ite_eq_right h2]
  simp only [hk, hp]

-- The trace is a private verification packet. No rejected answer is made public.
def encounter (s a b mode : Nat) : String :=
  let ws := worlds s
  let ra := rank ws a
  let rb := rank ws b
  let choice := choose ra rb mode
  let lead := s!"Meet1 {s} {a} {b} {mode} {ra} {rb} {choice} "
  if choice = 0 then
    if a = 0 ∧ b = 0 then lead ++ s!"0 {s} 0"
    else lead ++ s!"1 {s} 0"
  else
    let offer := if choice = 1 then a else b
    if offer = 0 then lead ++ s!"2 {s} 0" else
      let packed := offer-1
      let p := (packed/2)%2
      let result := restrictTo ws (packed%2) (packed/4)
      if result.isEmpty then lead ++ s!"3 {s} {p}"
      else lead ++ s!"4 {pack result} {p}"
end Encounter

def main : IO Unit := do
  for s in [1:16] do
    for a in [0:9] do
      for b in [0:9] do
        for m in [0:5] do
          IO.println (Encounter.encounter s a b m)

