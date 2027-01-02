s/node beat\.mjs speed > "\$T\/speed\.log" &/node beat.mjs speed > "\$T\/speed.log" &\n(node beat.mjs five > "\$T\/five.log"; node full.mjs > "\$T\/full.log") &/ or die 1;
s/cp kinds\.lean Time\.lean "\$T\/"/cp kinds.lean Time.lean Carried.lean "\$T\/"/ or die 2;
s/\(lean Time\.lean < \/dev\/null; echo "exit \$\?"\) > Time\.log 2>&1\) &/for f in Time Carried; do (lean \$f.lean < \/dev\/null; echo "exit \$?") > \$f.log 2>&1 & done; wait) &/ or die 3;
s/if \[ -f Time\.log \]; then same Time\.log "\$D\/Time\.log" "Time\.lean compiles, axioms as logged"; fi/for f in Time Carried; do [ -f \$f.log ] \&\& same \$f.log "\$D\/\$f.log" "\$f.lean compiles, axioms as logged"; done/ or die 4;
s/for f in exact signs speed; do same "\$T\/\$f\.log" \$f\.log "\$f\.log: gravity on the net"; done/for f in exact signs speed five; do same "\$T\/\$f.log" \$f.log "\$f.log: gravity on the net"; done; same "\$T\/full.log" full.log "full.log: things and meanings"/ or die 5;
