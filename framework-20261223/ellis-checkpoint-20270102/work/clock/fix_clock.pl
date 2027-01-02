# Turns the first CLOCK.md (f8c5f86d) into the second one: perl -0pi fix_clock.pl CLOCK.md
s{Nothing in the repository was changed\.\n}{Nothing in the repository was changed. Corrected the same day by `CROWD.md`: sections 4, 5 and 7.\n};
s{(In 800 of them the clock at the crowded place was ahead\.)}{$1 (Corrected, `CROWD.md`: this holds for a line that goes on with whoever comes, as in this program. A clock that keeps to its own partner does not feel the crowd.)};
s{If a crowded place is like a mass, then it is the other way round here\. That likeness is only a guess of mine\.}{If a crowded place is like a mass, then no clock slows here: a pair does not feel the crowd, and an open line goes faster (`CROWD.md`). That likeness is only a guess of mine.};
s{A clock ticks faster where more is other to it\. That is a fact about crowds, and so far only a program shows it\.}{A line that goes on with whoever comes ticks faster where more is other to it.};
s{\*\*So the question to force is: what does a crowd do to a clock\?\*\*}{**So the question was: what does a crowd do to a clock?** `CROWD.md`: nothing, if the clock keeps to itself.};
