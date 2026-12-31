# 05 · A joint guessing game for the ten independent taps

## First specify the statistic

Use the **81-unit cube** of Chapter 03, with independent fair signs $\epsilon_j$ for the information calculation and every sign string legal for the worst-case game. No such law is imposed on the 21- or 24-unit fibres. Suppose a separate preparation has ten pairwise anticommuting Hermitian involutions $\Gamma_i$ on dimension $D$, and the conditional means are $m_i=\operatorname{tr}\rho\Gamma_i$. With $A(m)=\sum_i m_i\Gamma_i$, one has $A(m)^2=\|m\|^2 I$ and $\|m\|\le1$. Define $\omega_m=(I+A(m))/D$.

The [sharp conditional bound](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af9dbf8e/new/entropy-geometric-frontier-20261228/sync/Spin.md) applies to a genuine disintegration of states with a classical old record $R$ and refinement $J$. Let $a$ be the child mean vector, $b=E[a\mid R]$, $g(u)=h_2((1+u)/2)$ and $F(s)=1-g(\sqrt s)$. Then
$$
 \chi(B:J\mid R)\ge E[F(\|a\|^2)-F(\|b\|^2)]
 \ge F(E\|a-b\|^2).
$$
Indeed the spin projection $X\mapsto([X]I+\sum_i[X\Gamma_i]\Gamma_i)/D$, with brackets denoting trace here, is positive and trace preserving by the ball bound. Apply [relative entropy monotonicity under positive trace-preserving maps](https://arxiv.org/abs/1512.06117) to each child and its actual parent. Canonical states have entropy $\log_2 D-F(\|m\|^2)$ and give equality in the first bound. Conditional Jensen and the nonnegative power series of $F$ give the second using $E[\|a\|^2\mid R]=\|b\|^2+E[\|a-b\|^2\mid R]$. This calculation does not install the projection as a physical channel. No loss for a new decision follows solely from that scalar.

For the canonical code $m=\epsilon/\sqrt{10}$, learning $j$ distinct signs gives a conditional mean of squared length $j/10$. The accumulated Holevo quantity of these classical disclosures against the associated spin state is $F(j/10)$, reaching one bit. Ten orthogonal answer bits remain necessary for exact classical history. A separate old record is side access. No copy of a disclosure is supplied to an unassisted decoder.

## Theorem 16.6 · From one sign to a joint subword

Condition on $10-l$ authenticated signs with fixed positions and values. Ask for any selected $r$ of the $l$ remaining signs **all correct**, $1\le r\le l\le10$. The only additional system is one canonical spin state. The two exact worst-case success values are
$$
 \boxed{p_{\rm chosen}=2^{-r}(1+\sqrt{r/10}),\qquad
        p_{\rm late}=2^{-r}(1+r/\sqrt{10l}).}
$$
In the first game the subset arrives before measurement. In the second one common classical result must be obtained first. The second game permits a paid classical storage channel for that outcome. These extend the [one-question measurements](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af9dbf8e/new/entropy-geometric-frontier-20261228/sync/Access.md).

For a known subset $S$, use a POVM indexed by its $2^r$ possible signs $v$ with effects
$$
              2^{-r}\left(I+\sum_{i\in S}v_i\Gamma_i/\sqrt r\right).
$$
They are positive, sum to identity and give the first formula on every input. To bound any measurement, average over fair unknown signs. The constant part of all conditioned states contributes $2^{-r}$ since the effects sum to identity. Each signed sum of $r$ axes has norm $\sqrt r$, giving the remaining term by trace.

For late selection use the same measurement on all $l$ unknown positions and report the selected restriction. Summing over the other signs gives the second formula. It uses $2^l$ possible classical outcome names. To prove optimality choose the subset uniformly and the unknown signs fairly. For any initial effect $E$ with positive trace let $x_i=\operatorname{tr}(E\Gamma_i)/\operatorname{tr}E$. This vector is in the unit ball. Whichever label is reported for subset $S$, the signed contribution is at most $\sum_{i\in S}|x_i|/\sqrt{10}$. Its subset average is at most $r/\sqrt{10l}$. Sum with weights $\operatorname{tr}E/D$. The constant part again contributes $2^{-r}$, even with known nonzero means outside the unknown set. Randomized postprocessing is included. The formula prices success with the stated access. It does not establish minimum classical outcome memory for the late game.

For all ten bits at once, the exact spin success is **1/512**. One can attain the spin code as a closed loader by using the signed Pauli axes on five qubits. On axis $j$ put $X$ or $Y$ at its position and $Z$ on earlier qubits. Start with the all-positive canonical blank of rank 16, paying dimension 32 and four bits of seed entropy. Conjugation by the product of the other nine axes negates just the chosen axis. Apply that gate when its calibrated tap sign is negative. The gates use actual addressed input, without a retained choice flag. [service.py](service.py) verifies the algebra. The final POVM is one read of an incompatibly encoded system. It is not a simultaneous measurement of ten sharp anticommuting observables.

## What happens without the spin constraint?

On exactly the same ten clean, addressed classical read ports, ask only for the whole binary word. One unrestricted closed quantum device of dimension $d$ achieves
$$
       p_Q(d)=\min(1,d/1024),\qquad
       p_C(d)=1/\lceil1024/d\rceil .
$$
Retain any $d\le1024$ Walsh characters in a uniform superposition. Each arriving bit multiplies each component by the corresponding character factor. The scaled projectors of these final states sum to identity by row orthogonality and give $d/1024$. The trace bound proves optimality. On $d$ classical points accumulate the binary number modulo $d$ by reversible additions with the supplied tap identities. Guess evenly within the residue. At success $p$ every true word must have a point giving it probability at least $p$, and a point can support at most $\lfloor1/p\rfloor$ such words. The converse includes mixed blanks. No choice among installed encoders is retained. For $d=32$ these two unrestricted prices agree at $1/32$, sixteen times the constrained spin success. For $d=600$ they differ, $75/128$ versus $1/2$. If every query must be answered without error the prices coincide at 1,024. None of those word codes by itself certifies genuine service.

Finally on a declared classical law, for the next required binary sign with posterior mean $u$, the pointwise optimal decision error is $(1-|u|)/2$. The December defect $L^*L$ for multiplication by that sign and projection onto the observation cells is multiplication on the cells by $1-u^2$. The spin information increment, decision error and signed defect therefore belong to different tests. In the independent cube the next unqueried classical bit has mean zero despite a nonzero accumulated spin Holevo quantity. The pair of opposite unqueried signs is the physical ambiguity unless a coupled state or additional tap is actually supplied.
