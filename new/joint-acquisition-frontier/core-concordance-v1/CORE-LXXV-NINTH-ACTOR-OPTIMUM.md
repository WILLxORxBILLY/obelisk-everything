# Core LXXV — optimize the ninth charged actor (both actual charts completed)

Core LXXIII proves exact 21-turn central-return price with the original eight plus the charged lift of neutral grade 6. We now optimize over all 135 nonzero neutral grades as the ninth actor, retaining the original eight and denying direct e actuator access.

Relabelings of the eight basis axes preserving B also preserve q (all eight basis axes are charged), conjugate the original actuator menu to itself, and map one neutral candidate to another. We enumerate all graph automorphisms by exact backtracking on the eight basis indices. The 135 neutral candidates have 13 orbits in E (48 basis automorphisms) and 11 in U (128), with representatives:
E: 6,15,24,25,30,31,60,105,107,111,126,127,255.
U: 6,15,25,26,27,31,60,102,111,127,255.
The independent orbit script verifies coverage and disjointness. Every same-orbit candidate has identical shortest central word length.

For each representative, use the exact Cayley-graph layer test of LXXIII. An odd identity word of length ≤19 forces a same-layer edge at distance ≤9. The complete E search across all 13 representative balls reached **19,093,633** total matrices, counting across the separate menus, and found no such edge. Since grade 6 realizes 21, 21 is the global optimum among all choices of one additional neutral-lift actor in E. This is a strict optimization result, not only one fixed fixture.

The complete U search across all 11 representative balls reached **53,858,168** total matrices and found no equal-layer edge through distance 9. Grade 6 also realizes 21 in U. Thus the global minimum is **21 in both charts across all 135 ninth neutral-actor choices**. The aggregate orbit-reduced verification covered 72,951,801 matrix placements across the distinct candidate menus. This proves the optimum value, not that all choices attain it or the number of optimal menus.

Replay: core75-basis-orbits.js; core75-all-menu-bound.cpp; fixed grade 6 upper witnesses in LXXIII. The code enumerates all layer balls up to 9 for each representative. It uses exact matrix composition, not native .obl or physical operations. No global minimal hardware pulse count or priority claim.