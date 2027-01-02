import FrameBase
open Matrix
namespace Frame
/-! ## E. The 24 translations are made of quarter turns (so each has a frame, by `a_turn_is_a_frame`) -/
/-- a translation as a list: where each of the three meanings goes, and whether its sign flips -/
abbrev Tr := List (Fin 3 × Bool)
/-- the quarter turn by k: k stays, the other two trade places, one with a flip -/
def q : Fin 3 → Tr := ![[(0,false),(2,false),(1,true)], [(2,true),(1,false),(0,false)], [(1,false),(0,true),(2,false)]]
def after (s t : Tr) : Tr := t.map fun p => let r := s.getD p.1.val (0, false); (r.1, xor r.2 p.2)
def grow (l : List Tr) : List Tr := (l ++ l.flatMap fun t => [after (q 0) t, after (q 1) t, after (q 2) t]).dedup
def start : List Tr := [[(0,false),(1,false),(2,false)]]
theorem turns_make_twenty_four : (grow (grow (grow (grow start)))).length = 24 ∧ (grow (grow (grow (grow (grow start))))).length = 24 := by
  constructor <;> decide +kernel
end Frame
