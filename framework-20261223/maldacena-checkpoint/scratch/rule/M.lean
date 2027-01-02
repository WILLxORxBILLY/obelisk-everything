import Turn
open Turn
def all : List (Fin 18) := (List.range 18).filterMap fun i => if h : i < 18 then some ⟨i, h⟩ else none
def alike (u v c : Fin 18) : Bool := all.all fun w => all.all fun w' => !(moved u w == moved u w' && moved v w == moved v w') || moved c w == moved c w'
def last (u v c : Fin 18) : Bool := all.all fun w => all.all fun w' => !(moved u w && moved u w' && moved v w && moved v w') || moved c w == moved c w'
def isNew (u v c : Fin 18) : Bool := (moved c u || moved c v) && !(moved c u == moved u u && moved c v == moved u v) && !(moved c u == moved v u && moved c v == moved v v)
def pairs := all.flatMap fun u => (all.filter fun v => moved u v).map fun v => (u, v)
#eval (pairs.length, all.all fun u => all.all fun v => moved u v == moved v u)
#eval ((pairs.filter fun p => alike p.1 p.2 (around p.1 p.2)).length, (pairs.filter fun p => last p.1 p.2 (around p.1 p.2)).length)
#eval (pairs.filter fun p => all.any fun c => alike p.1 p.2 c && isNew p.1 p.2 c).length
