namespace Branch27
def eval (p k c s a : Bool) : Bool × Bool :=
  let x7 := c && a
  let x8 := a ^^ x7
  let x9 := x7 ^^ x8
  let x10 := k && x9
  let x11 := x7 ^^ x10
  let x12 := x8 ^^ x10
  let x13 := x11 ^^ x12
  let x14 := p && x13
  let x15 := x11 ^^ x14
  let x16 := s && a
  let x17 := c && x16
  let x18 := x16 ^^ x17
  let x19 := x17 ^^ x18
  let x20 := k && x19
  let x21 := x17 ^^ x20
  let x22 := x18 ^^ x20
  let x23 := x21 ^^ x22
  let x24 := p && x23
  let x25 := x21 ^^ x24
  (x15,x25)
theorem correct (p k c s a : Bool) :
    eval p k c s a = (((p ^^ k ^^ c) && a), ((p ^^ k ^^ c) && a && s)) := by
  cases p <;> cases k <;> cases c <;> cases s <;> cases a <;> rfl
end Branch27
