import Four
namespace LoopPair
open Device Four
set_option autoImplicit false
/-- Used by both cells. Inputs are own charge and the other visible bit. -/
def pick : X → Bool → X
  | (true,false,false,false,false,false), _ => B
  | (false,true,false,false,false,false), r => if r then A else C
  | (false,false,true,false,false,false), _ => linked
  | (false,true,true,false,false,false), _ => B
  | (true,true,true,false,false,false), _ => linked
  | (false,false,false,true,false,false), r => if r then B else A
  | (true,false,false,true,false,false), _ => linked
  | (false,true,false,true,false,false), _ => B
  | (true,true,false,true,false,false), _ => C
  | (false,false,true,true,false,false), _ => C
  | (true,false,true,true,false,false), _ => B
  | (false,false,false,false,true,false), _ => e
  | (true,false,false,false,true,false), _ => C
  | (true,true,false,false,true,false), _ => e
  | (false,false,true,false,true,false), _ => linked
  | (true,false,true,false,true,false), _ => e
  | (false,true,true,false,true,false), _ => B
  | (true,true,true,false,true,false), _ => linked
  | (false,false,false,true,true,false), r => if r then A else e
  | (true,false,false,true,true,false), r => if r then e else linked
  | (false,true,false,true,true,false), _ => linked
  | (true,true,false,true,true,false), _ => C
  | (false,false,true,true,true,false), _ => C
  | (true,false,true,true,true,false), _ => B
  | (false,false,false,false,false,true), _ => linked
  | (true,false,false,false,false,true), _ => B
  | (false,true,true,false,false,true), _ => B
  | (false,true,false,true,false,true), _ => B
  | (true,true,false,true,false,true), _ => C
  | (false,false,true,true,false,true), _ => C
  | (true,false,true,true,false,true), _ => B
  | (false,true,true,true,false,true), _ => linked
  | (true,true,true,true,false,true), r => if r then A else B
  | (false,false,false,false,true,true), _ => linked
  | (true,false,false,false,true,true), _ => B
  | (false,true,false,false,true,true), _ => e
  | (true,true,false,false,true,true), _ => linked
  | (false,false,true,false,true,true), _ => e
  | (false,true,true,false,true,true), _ => C
  | (true,true,true,false,true,true), _ => e
  | (false,false,false,true,true,true), _ => B
  | (true,false,false,true,true,true), _ => e
  | (false,true,false,true,true,true), _ => e
  | (true,true,false,true,true,true), _ => C
  | (false,false,true,true,true,true), _ => C
  | (true,false,true,true,true,true), _ => B
  | _, _ => A

/-- Reference trajectories only. Neither is available to the selector. -/
def left : Fin 10 → Bool → X
  | 0, h => if h then (true,false,false,false,true,false) else (true,false,false,false,false,false)
  | 1, h => if h then (true,false,true,false,true,false) else (true,true,false,false,false,false)
  | 2, h => if h then (true,false,true,false,true,true) else (false,true,false,false,false,false)
  | 3, h => if h then (false,false,true,false,true,true) else (false,true,true,false,false,false)
  | 4, h => if h then (false,false,true,false,true,false) else (false,false,true,false,false,false)
  | 5, h => if h then (false,false,true,true,false,false) else (false,false,true,true,true,false)
  | 6, h => if h then (false,false,false,true,false,false) else (false,false,false,true,true,false)
  | 7, h => if h then (false,true,false,true,false,false) else (true,false,false,true,true,false)
  | 8, h => if h then (false,false,false,true,false,false) else (true,false,false,true,true,true)
  | 9, h => if h then (true,false,false,true,false,false) else (true,false,false,true,true,false)

def right : Fin 10 → Bool → X
  | 0, h => if h then (false,true,false,false,true,false) else (false,true,false,false,false,false)
  | 1, h => if h then (true,true,false,false,true,false) else (false,true,true,false,false,false)
  | 2, h => if h then (true,true,false,false,true,true) else (false,false,true,false,false,false)
  | 3, h => if h then (true,true,false,true,false,true) else (false,false,true,true,true,false)
  | 4, h => if h then (true,true,true,true,false,true) else (false,false,false,true,true,false)
  | 5, h => if h then (true,false,true,true,false,true) else (false,false,false,true,true,true)
  | 6, h => if h then (true,true,true,true,false,true) else (false,true,false,true,true,true)
  | 7, h => if h then (false,true,true,true,false,true) else (false,true,false,true,true,false)
  | 8, h => if h then (false,true,true,false,true,true) else (false,true,false,false,false,false)
  | 9, h => if h then (false,true,false,false,true,true) else (true,true,false,false,false,false)
end LoopPair
