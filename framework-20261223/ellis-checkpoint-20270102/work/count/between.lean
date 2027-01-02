/- Acts at all whole numbers (t, x, y). Between two acts by waves: inside the round cone of both. Is the count the content, also for a fast clock? Own time T, content = pi T^3 / 12. The clock goes along (0.6, 0.8). -/
def main : IO Unit := do
  let pi := 3.141592653589793; let T := 60.0; let want := pi * T*T*T / 12
  for g in [1.0, 2.0, 5.0, 20.0, 60.0, 200.0, 1000.0] do
    let v := Float.sqrt (1 - 1/(g*g)); let bt := T*g; let bx := T*g*v*0.6; let by_ := T*g*v*0.8
    let mut c := 0
    for ti in [0:(bt.floor.toUInt64.toNat + 1)] do
      let t := ti.toFloat; let r2 := bt - t
      -- x between the two discs of radius t round 0 and r2 round B
      let lo := max (-t) (bx - r2); let hi := min t (bx + r2)
      if lo ≤ hi then
        let mut x := lo.ceil
        while x ≤ hi do
          let h1 := Float.sqrt (max 0 (t*t - x*x)); let h2 := Float.sqrt (max 0 (r2*r2 - (x-bx)*(x-bx)))
          let a := max (-h1) (by_ - h2); let b := min h1 (by_ + h2)
          if a ≤ b then c := c + (b.floor - a.ceil + 1).toUInt64.toNat
          x := x + 1
    IO.println s!"stretch {g}: count {c}, content {want}, ratio {c.toFloat / want}; own time / stretch = {T/g} links"
