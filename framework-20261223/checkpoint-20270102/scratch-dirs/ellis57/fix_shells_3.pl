# Turns SHELLS.md (9223009a) into the next one: perl -0pi fix_shells_3.pl SHELLS.md
s{`Shells\.lean`: 9 theorems\.}{`Shells.lean`: 10 theorems.};
s{(`length_gap` and `tick_is_slope` take the two demands as given, for shells close to each other\.)}{$1 They first asked them at all heights. But the shells end at the edge, so `tick_is_slope` held for no body. Now both hold on any stretch.};
