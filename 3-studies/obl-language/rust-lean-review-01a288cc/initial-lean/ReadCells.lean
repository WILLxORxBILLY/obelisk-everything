import Kernel.Step
open ObeliskCore
def cells := [Cell4.neither,Cell4.is,Cell4.isNot,Cell4.both]
def net := (Diagram.seq (.atom latch) (.atom (gate Cell4.isNot))).compile
#eval do
  for s in cells do
    for x in cells do
      for r in cells do
        let a := net.act ((),s) x
        let (b,(_,t)) := net.upd ((),s) x r
        IO.println s!"NET {replyName s} {replyName x} {replyName r} {replyName a} {replyName b} {replyName t}"
