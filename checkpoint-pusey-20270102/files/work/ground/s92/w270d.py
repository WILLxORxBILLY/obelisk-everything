def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
i=c.index("  - *Known before.* B. Chopard, \"A cellular automata model of large-scale moving objects\", 1990 (named by the Maldacena session). Strings that obey"); j=c.index("  - *What it is not.* It does not say that things in nature are strings.",i)
c=c[:i]+"""  - *Known before.* Strings that obey this law of the wave and go as relativity says are an old theory (P. Goddard, J. Goldstone, C. Rebbi and C. B. Thorn, 1973; from memory).
    - *On a net, exactly:* A. G. Smith and A. Vilenkin, "Numerical simulation of cosmic-string evolution in flat spacetime", 1987. "Our algorithm for the string dynamics exactly integrates the Nambu equation of motion. The strings are represented by discrete points on a spatial lattice". [abstract read; whether each bead goes just as here I have not read. It is likely.] So the law is most likely known.
    - B. Chopard, "A cellular automata model of large-scale moving objects", 1990. (Named by the Maldacena session. Exists as named, not read here.)
    New here is that it is the register's turn on the closed row of step 170, and that on a line clock, length and adding of speeds follow from counting ways.
"""+c[j:]
c=r(c,"That keeps all links and all ways, and so N and P. Not looked at.","That keeps all links and all ways, and so N and P. Not looked at here. Smith and Vilenkin have such an act, \"which exactly preserves all relevant quantities\", and find \"that the system evolves to a steady state in which most of the energy is in loops of the smallest size allowed in the simulation\". [abstract, 1987] So bodies would not last by that alone.")
c=r(c,"[on paper; the numbers: same scan] So that is an accident of the plane. (I first took it for a shortening.)","[on paper; the numbers: same scan] So that is an accident of the plane. (I first took it for a shortening.) The Maldacena session has worked it out by itself, for ways alike all round in d directions: the length goes as 1 − ½ (3d/(d + 2) − ½) v² and the width as 1 − (d − 2)/(4 (d + 2)) v². For two directions that is the root up to v², and for three it is the 1 − 0.65 v² and 1 − 0.05 v² of the numbers above. [its formula, by hand and program; it fits the numbers here]")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read(); t=r(t,"a known law (Smith and Vilenkin 1987, from memory)","most likely a known law (Smith and Vilenkin 1987, abstract read)"); open('STATUS.tsv','w',encoding='utf8').write(t)
v=.3; print('d=3 at 0.3: length %.4f width %.4f'%(1-.5*(9/5-.5)*v*v,1-(1/20)*v*v))
