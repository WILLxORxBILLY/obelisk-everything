# Turns TICK.md (ebbb1b94) into the next one: perl -0pi fix_tick_2.pl TICK.md
s{(- Strong pulls\. Area × gap is a rule for them too, but nothing here tests it\.)}{$1 (`EXPAND.md` tests it for closed spaces of equal cells.)};
s{(- The cells with the opposite sign\.)}{$1 (`EXPAND.md` has them.)};
s{(\*\*So the question to force is: does a closed space of cells grow, by this rule\?\*\*)}{$1 (`EXPAND.md`: yes, it cannot stand still. In fine cells it obeys Friedmann's law.)};
