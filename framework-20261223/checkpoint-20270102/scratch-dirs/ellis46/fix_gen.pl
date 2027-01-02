# Turns gen.sh (babbbd76) into the next one: perl -0pi fix_gen.pl gen.sh ; then run it to write K1_tick.obl
s{Two places p and q that are linked, and a clock:}{Four places in a row, p q r s, and a clock:};
s{port \[p, q, h, y\]\n  compare = .*?\n}{port [p, q, r, s, h, y]\n  compare = [[0,1,0,0,0,0], [1,0,1,0,0,0], [0,1,0,1,0,0], [0,0,1,0,0,0], [0,0,0,0,0,1], [0,0,0,0,1,0]]\n};
s{case all = \[p, q, h, y\]\ncase places = \[p, q\]\nread none = \[0, 0, 0, 0\]\nread no = \[0, 0\]}{case all = [p, q, r, s, h, y]\ncase places = [p, q, r, s]\nread none = [0, 0, 0, 0, 0, 0]\nread no = [0, 0, 0, 0]};
s{(prove force\(none, 0, back, 0\)\n)}{$1# two edges on, it does not: r reads otherwise than p\nread on = other(compare(r, all), compare(p, all))\nrefute force(none, 0, on, 0)\n};
s{the two places do not}{the places do not};
