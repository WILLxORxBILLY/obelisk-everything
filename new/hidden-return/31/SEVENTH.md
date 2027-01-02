# 31.23 · Six is a sharp horizon, even after extra processing

Take the 35-level preparation family of 31.13. Supply one more experiment across the same inputs. Apply
$$
            1,\ 2,\ 4,\ 32,\ 64,\quad
            \text{read},\quad 4,\ 2,\quad \text{read}.
$$
**No apparatus on those writes and turns can also pass this word for any $tu>0$.** This is already a linear impossibility. The construction in 31.11 therefore attains the exact maximum horizon six for its certified positive pairs.

Indeed 31.14–15 force the score on $N$ for the common suffix. Denote the five-letter prelude by $g$. On projected column $x=6$, dividing the new constraint by $tu$ requires
$$
 \langle M_1,V_g Z_6 V_g^*\rangle=16R_{6,g6}=16R_{96,6}.
$$
Here $g6=102$. The pullback sequence from label 6 is $6,70,102,98,96,96$. Both sides are rational, with denominators prime to 1009 by the same checked Gram inverse. [Python](tomography.py) pulls the effect back and [Rust](checks/cross.rs) pushes the projected column forward. Both give residues **188 on the left and 748 on the right**. The residue is for a linear combination of preparations. It is not a probability on input 6. The contrast factors were cancelled before reduction, so this also excludes nonzero irrational contrasts.

**Extension.** At any width let $X_{g,x}$ be the actual states after a prelude. Suppose on the 23 old prefixes and this extra one the projected columns $\sum_y R_{xy}X_{g,y}$ equal $L(V_g Z_x V_g^*)$ for a common real linear map $L$ on $N$. Any physical pair score would pull back through $L$ to a single functional on $N$. The old prefixes uniquely determine it as $tu M_1$. The new one contradicts that value. This covers arbitrary visible additions and common linear postprocessing of the projected history, even without injectivity. Extra private directions carrying independent blind input could escape this hypothesis.

The seventh turn is a deliberate change of the budget. Its failure gives no stronger lower bound at six.
