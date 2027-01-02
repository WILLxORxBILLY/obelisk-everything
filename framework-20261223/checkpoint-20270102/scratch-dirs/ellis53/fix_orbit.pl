# Turns orbit.lean (75d86205) into the next one: perl -0pi fix_orbit.pl orbit.lean
s{F the mean of both ends\.\n}{F the mean of both ends. With b: a tick is as long as 1 - F + b F².\n};
s{def len \(g T k : Float\)}{def len (g T k q : Float)};
s{Float\.sqrt \(\(1 - f\) \* \(1 - f\) \* T \* T - }{let t := 1 - f + q * f * f   -- q = the number b\n  Float.sqrt (t * t * T * T - };
s{def next \(g T k : Float\)}{def next (g T k q : Float)};
s{len g T k a b;}{len g T k q a b;}; s{len g T k b y;}{len g T k q b y;};
s{let c := -\(\(1 - f\) \* T \* T \+ k \* \(1 \+ k \* f\) \* n2 d\)}{let c := -((1 - f + q * f * f) * (1 - 2 * q * f) * T * T + k * (1 + k * f) * n2 d)};
s{let c := -\(\(1 - f\) \* T \* T \+ k \* \(1 \+ k \* f\) \* n2 e\)}{let c := -((1 - f + q * f * f) * (1 - 2 * q * f) * T * T + k * (1 + k * f) * n2 e)};
s{for k in \[1\.0, 0\.0\] do}{for (k, bb) in [(1.0, 0.0), (1.0, 0.5), (0.0, 0.0)] do};
s{next g T k a b\n        -- does}{next g T k bb a b\n        -- does};
s{len g T k a u \+ len g T k u c}{len g T k bb a u + len g T k bb u c};
s{lengths stretch by \{k\} F:}{lengths stretch by \{k\} F, b = \{bb\}:};
s{next g T 1 a b;}{next g T 1 0 a b;};
