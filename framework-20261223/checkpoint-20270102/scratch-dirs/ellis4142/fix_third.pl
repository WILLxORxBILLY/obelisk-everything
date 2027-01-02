# Turns the first THIRD.md (4ecac9b2) into the second one: perl -0pi fix_third.pl THIRD.md
s{Nothing in the repository was changed\.\n}{Nothing in the repository was changed. Corrected the same day by `FALL.md`: sections 4, 5 and 7.\n};
s{(Then a whole row of numbers is free, one for each distance\.)}{$1 (`FALL.md`: none of them is free, if each place reads only its neighbours.)};
s{(- \*\*Light from far away would not\.\*\*) (Things are kept, so there are more near things everywhere as time goes on\. So all clocks would get slower and slower, and old signals would arrive squeezed\.)}{$1 ~~$2~~ (`FALL.md`: what grows evenly everywhere does not count. So the law does nothing to the light of far sources.)};
s{\*\*So the question to force is: how must the pull of a near thing fall off with distance\?\*\*}{**So the question was: how must the pull of a near thing fall off with distance?** `FALL.md`: in three dimensions as in nature, if each place reads only its neighbours.};
