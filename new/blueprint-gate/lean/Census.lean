import Layout

namespace Gate
open Axis
set_option maxHeartbeats 4000000
set_option maxRecDepth 6000

abbrev Path := List (Nat × Nat)

def walk (v : List G) : Path → Option (List G)
  | [] => some v
  | (i,j) :: w =>
    if i < v.length ∧ j < v.length ∧ i ≠ j ∧ B (readAt v j) (readAt v i) then
      walk (addAt v i j) w
    else none

theorem rankWalk (v z : List G) (w : Path) (rv : full v) (hw : walk v w = some z) : full z := by
  induction w generalizing v with
  | nil =>
    simp [walk] at hw
    exact hw ▸ rv
  | cons ij w ih =>
    obtain ⟨i,j⟩ := ij
    rw [walk] at hw
    split at hw
    · rename_i h
      exact ih _ ((rankStep h.2.1 h.2.2.1).mpr rv) hw
    · contradiction

-- Execute requests by address, rereading the current slots at each step.
def attempts (v : List G) (t : Nat) : List Nat → Option (List G × List Bool)
  | [] => some (v, [])
  | i :: w =>
    if i < v.length ∧ t < v.length ∧ i ≠ t then
      let bit := B (readAt v t) (readAt v i)
      let fresh := if bit then addAt v i t else v
      (attempts fresh t w).map (fun z => (z.1, bit :: z.2))
    else none

theorem rankAttempts (v z : List G) (t : Nat) (w : List Nat) (r : List Bool)
    (rv : full v) (hw : attempts v t w = some (z,r)) : full z := by
  induction w generalizing v r with
  | nil =>
    simp [attempts] at hw
    exact hw.1 ▸ rv
  | cons i w ih =>
    rw [attempts] at hw
    split at hw
    · rename_i h
      let bit := B (readAt v t) (readAt v i)
      let fresh := if bit then addAt v i t else v
      have rf : full fresh := by
        unfold fresh
        split
        · exact (rankStep h.2.1 h.2.2).mpr rv
        · exact rv
      cases hr : attempts fresh t w with
      | none =>
        change Option.map _ (attempts fresh t w) = _ at hw
        rw [hr] at hw
        contradiction
      | some y =>
        obtain ⟨v',r'⟩ := y
        change Option.map _ (attempts fresh t w) = _ at hw
        rw [hr] at hw
        simp at hw
        obtain ⟨rfl, _⟩ := hw
        exact ih _ _ rf hr
    · contradiction

def grade (a₀ b₀ c₀ d₀ e₀ : G) : Axis → G
  | a => a₀ | b => b₀ | c => c₀ | d => d₀ | e => e₀

def contact (v : List G) (t : Nat) (order : List G) : Bool :=
  match order with
  | [a₀,b₀,c₀,d₀,e₀] =>
    let g := grade a₀ b₀ c₀ d₀ e₀
    let x := readAt v t
    t < v.length && !order.contains x && order.all v.contains &&
    [36,96,67,99,100].all order.contains &&
    [true,false].all fun neg =>
      (attempts v t ((ask neg).map (fun i => v.idxOf (g i)))) == some (v,receipts) &&
      (issue g x (ask neg)) == (x, paid neg, receipts) && phase (paid neg) == neg
  | _ => false

def certificate (u : Bool) (s : G) (path : Path) (expected : List G)
    (t : Nat) (prep : Path) (order : List G) (writes : Nat) : Bool :=
  let start := roots u s
  match walk start path with
  | none => false
  | some v =>
    match walk v prep with
    | none => false
    | some w =>
      !q s && s != 0 && v == expected && contact w t order &&
      (prep.isEmpty || (prep == [(v.idxOf 36,0)] && t == 0 && readAt v t == 1 &&
        readAt w t == 37 && v.all (fun x => (order.filter (B x)).length == 4))) &&
      walk w prep.reverse == some v && walk v path.reverse == some start &&
      2 * (path.length + prep.length) + 8 == writes

end Gate
#print axioms Gate.rankWalk
#print axioms Gate.rankAttempts
