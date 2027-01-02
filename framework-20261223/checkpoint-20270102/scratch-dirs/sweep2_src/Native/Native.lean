/-! Standalone definitions for the optional portable replay. The main
replay imports the actual v6 pairing and checks these expressions. -/
namespace ObeliskV6.Cocycles.Z2xZ2
abbrev G := Bool × Bool
def add (x y : G) : G := (xor x.1 y.1, xor x.2 y.2)
def zero : G := (false, false)
def allG : List G := [(false, false), (false, true), (true, false), (true, true)]
end ObeliskV6.Cocycles.Z2xZ2

namespace ObeliskV6.Bridges.RefinementTable
open ObeliskV6.Cocycles.Z2xZ2
def gX : G := (false, true)
def gZ : G := (true, false)
def gXZ : G := (true, true)
def chiB (a b : G) : Bool := (a.1 && b.2) ^^ (a.2 && b.1)
end ObeliskV6.Bridges.RefinementTable
