# Turns shell.lean (f02dd749) into the next one: perl -0pi fix_shell.pl shell.lean
s{and how often all places move in the end, 10 if not given\)}{how often all places move in the end, 10 if not given; and how often the near ones move after each cut, 2 if not given)};
s{read as in the start\? -/}{read as in the start? "Inside" counts only the cells in the inner half of the ball, far from the change between fine and coarse. -/};
s{for k in \[0:if way == "round" then 12 else 2\]}{for k in [0:if way == "round" then 12 else (args[5]?.bind (·.toNat?)).getD 2]};
s{let mut m := 0; let mut thin := 0\n}{let mut m := 0; let mut thin := 0; let mut inWorst := 9.0; let mut inSum := 0.0; let mut inM := 0\n};
s{m := m \+ 1; if q < 0\.05 then}{m := m + 1; let deep := decide (sq (sub (s.cells[t]!.foldl (fun m u => add m (mul 0.25 s.pos[u]!)) (0,0,0)) mid) < rad * rad / 4); inWorst := (if deep then min inWorst q else inWorst); inSum := (if deep then inSum + q else inSum); inM := (if deep then inM + 1 else inM); if q < 0.05 then};
s{below 0\.05: \{thin\};}{below 0.05: {thin}; inside {inM} cells, worst {inWorst}, mean {inSum / inM.toFloat};};
