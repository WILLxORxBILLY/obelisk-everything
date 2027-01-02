# Two antipodes suffice

Assume exact startup, unchanged storage through last use, nonconsuming access, authenticated wall outcomes, the original six rays and a separately chosen gain in $[l,h]=[.995,1.005]$ before every cap decision thereafter. Gains preserve direction. There is no readout of amplitude. Write $e=\sqrt{108/7}, o=\sqrt{112/27}$ for the even and odd input multipliers, so $eo=8$. Products named by their phases always use the plus neighbor on the left and minus neighbor on the right. A matched product above radius one is refused. Every successful product below clears $1/8$. The [rational checks](antipode.py) use strict outward bounds.

## Start and refresh

Use [Report 48](../floor48/Floor.md). For output phase i interpret a leaf 0,1,2 as the top, middle or low initial slot on that phase. Interpret a pair recursively as the ordered K with children at $i+1,i-1$. Retain permanently

* phase 0, $\alpha=((2,(1,0)),((2,1),(1,0)))$,
* phase 3, $\beta=(2,(2,1))$.

Eight further startup products suffice. Use the initial tops at 1 and 5 as the first transient P,Q. These two will always have radii in $[.916,1]$. In radius formulas the same letters denote radii. Write $T=o\beta\in(.29187,.29189)$ and $\alpha\in(.83754,.83755)$. For P, pairing with $\beta$ gives $U(P)$ of phase 2, then pairing with $\alpha$ returns phase 1. For Q this gives $V(Q)$ of phase 4 then 5. Each double step multiplies the starting radius by a factor in $(d,D)=(.9506,.9699)$ since the nominal factor is $8\alpha\beta$. Write $P_i,Q_j$ for consecutive steps starting at index zero, retaining the addressed intermediate ladder.

Form U and V from $P_6,Q_6$ and W of phase 3 from V,U. Then form $G_2,G_4$ by pairing W with P and Q respectively. The formula for $G_2$ is $8T^2 P_6Q_6P$ times four gains. Both G radii lie in $(.279,.483)$. All intermediates clear the floor and fit.

Shrink P until its product with Q first fits. Denote the winner by p (the shrunk P). Similarly shrink Q against the original P to get q. The first fit is after at least one and at most 24 shrink steps, since $o l(.916)^2>1$ and $o h D^{24}<1$. Both p,q lie in $(.464,.539)$ by the previous refusal and present hit. In particular all intervening U and V clear the floor.

Use $A_0=K(p,Q)$ from the first fit. Continue down the Q ladder forming $A_j=K(p,Q_j)$ as needed. For each G retain the first successful product with $A_j$. These give the next P,Q. Every A fits because $Dh/l<1$. At zero the unconstrained requested radius exceeds $e l(.279)d l/h>.916$. After an overflow the next unconstrained product exceeds $d(l/h)^2>.916$. Both fits occur by index 25 since $8h^2(.483)(.539)D^{25}<1$. While either request still overflows, the current $Q_j>1/(8h^2(.483)(.539))$, sufficient to clear the floor on the next shrink intermediate. All A actually formed clear the floor by the same request bound and $e h(.483)<8$. Stop each request at its first success. This closes the renewal induction with just the two fixed operands.

## Supply all six right roles to a moving payload

For any payload of radius above $1/8$ through one, first try the following high right reference. If refused, try the low. A mismatch never hits. The high multiplier exceeds one and the low multiplier is below one but exceeds one eighth of the high even with separate gains. Thus a match yields a successful output above the floor. The phase 0 low search is specified separately.

* For 2 and 4 use $G_2,G_4$ high and $U(p),V(q)$ low.
* For 1 and 5 use P,Q high. For low, form $M=K(p,q)$ and pair it with $U(p),V(q)$ respectively.
* For 3 use $\beta$ low. Form high by first forming $V(Q),U(P)$ and their phase 3 product. Pair this product with P, then pair that result with $V(Q)$ to obtain the high.

For 0 try $\alpha$ first. After a refusal, for $j=1$ through the index of q form $A_j$ and pair it with $U(p),V(q)$ to obtain two odd operands. Their product $Z_j$ is a right reference at 0. Test it against the payload and stop at success. Finally allow one more candidate by shrinking **both** p and q once, using these as arguments in M and in the U,V expressions of the low construction for 1 and 5. Pair the two new odd results as before. All candidates fit. Each of the two odd radii in the first trial exceeds .36. The last pair is bounded above by the low-1 upper bound in the checker times $D^3$ apiece. Thus the final candidate even against unit payload fits. The ratio between successive Z radii exceeds $d^6(l/h)^7$ by counting two uses of the common phase 0 product and the five other gains. This ensures both the next candidate itself and its successful payload product clear the floor after overflow. The intermediate operands also clear the floor by the lower bounds at the final index in the checker.

**Mismatch guard.** The Z floor argument uses actual overflow. Before running this search, establish a match at phase 0 by excluding the other five possibilities. Probe the five right roles above, keeping the payload intact, and stop at the first hit. If none succeeds only 0 can match. A requested mismatch can then be returned without a Z search. The scan has its own possible successful output and reveals the matching address. This is a priced phase-level implementation.

## Accounting

Renewal needs at most 100 attempts for the two ladders to index 25, 50 first-fit tests, 75 further A and successor attempts, and five for the G pair, in total 230. Compute the ladders lazily. For a full payload scan add ten reference products for the five simple roles, at most eleven payload attempts before the Z search, at most 25 groups of five for Z including contact, and six for the final extra shrinks and their U,V. Thus 400 attempts suffice per renewed scan. Even recording every attempted result in a separate slot uses at most 400 scratch slots plus inputs and a finite controller. Discard all scratch at the end, including old P,Q. An operand created for the next scan retires within two scans. This bounds age in attempts, independent of elapsed physical time. Stopped service stays stopped. An unaltered payload on a logical miss must either retire separately or be accounted as a retained occurrence. For a sequence of successful payload steps every payload is replaced. These are upper bounds on work and storage.
