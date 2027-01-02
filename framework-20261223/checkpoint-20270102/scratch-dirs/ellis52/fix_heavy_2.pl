# Turns HEAVY.md (beb22876) into the next one: perl -0pi fix_heavy_2.pl HEAVY.md
s{(A count cannot do that, if each line acts as often as when it is free\.)}{$1 (`BOUND.md`: it does not. Near other lines a line is shorter. So a body that the pull binds does weigh less.)};
s{\*\*A bound body: does not fit\.\*\*}{**A bound body:** ~~does not fit.~~ (Too harsh, see `BOUND.md`: lines can be shorter, and lines can leave. What is missing here is the force that binds a core.)};
s{(\*\*So the question to force is: does a bound body act less often than its parts would, and so weigh less\?\*\*)}{$1 (`BOUND.md`: yes, but not by taking turns. Its lines are shorter.)};
