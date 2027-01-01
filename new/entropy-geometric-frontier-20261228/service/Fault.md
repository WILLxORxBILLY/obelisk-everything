# Recovering a sign and locating its cause

## E.1 What survives a reference fault

The [joint integrity proof](https://github.com/WILLxORxBILLY/obelisk-everything/blob/63d61ad024ff21806a6f0e07f2515deccda819a0/new/joint-acquisition-frontier/REFERENCE-FAULT-PRICE-20270101.md) sharpens the trusted-child result. Grant three births with held partners $36,67,p$ where $p=8$ in E and 11 in U. The children are $164,195,128+p$. Work at the returned cut, relative to the expected unchanged references, with an arbitrary target sign change $\theta$ and no fault or one further resident sign error. The errors here describe **final deviations** after the births. Do not use a changing actor during service to predict $\theta$ by word parity. The old H relation contributes its baseline change $h$. The three new relations have replies $r_i=\theta$ except for at most one error. A majority therefore identifies $\theta$. A product reading $r_1+r_2$ followed by $r_1$ on agreement or $r_3$ otherwise also suffices. Both require reliable invariant measurements.

For the lower bound, the nine original slots have the one relation H. Use each additional birth relation as a new binary coordinate. The submatrix on children is triangular with unit diagonal. Change coordinates so child faults are unit vectors without affecting H. The target difference vanishes on H, so at most two new births give overlapping single-error balls even if every invariant is read. This recovers the three-child minimum in this menu. If at most one flip total is possible, two separate direct children suffice, since both replies one imply a target change. One would confuse a target with its child. The trusted case needs one. Thus the separated tariffs before correction are 24, 26 and 28 respectively, plus the refusal and actual reads. A corrupted reference is unsafe for discharge.

Consider the 24 allowed deviations per layout. Encode the four terminal bits by $h+2r_1+4r_2+8r_3$ as an integer. Order the original nine slots by grades
$$
 (a,16,96,99,100,36,67,p,128),\qquad a=1\text{ in E or }14\text{ in U}.
$$
The one-error columns in that order are $0,0,1,1,1,3,5,8,14$, and the extra children give $2,4,8$. No error adds zero. XOR the target column on a change. The [replay](fault.py) independently checks the entire kernel on both rosters.

With only the three replies the remaining class sizes at each target value are $6,2,2,2$. Adding H splits them into $3,3,2,1,1,1,1$. The target defect and conditional entropy are already zero in both cases. For the **full error** use the actual relative counts in each class in A.3. For example, on the explicit test listing every possibility once, the mean normalized all-character defects are $1-8/24$ and $1-14/24$, since a uniform class of size $s$ contributes $(s-1)/24$. Conditional entropies there are $1+\tfrac12\log_2 3$ and $\tfrac12\log_2 3+\tfrac16$ bits respectively. Arbitrary attained counts can give smaller cell entropies, or a change in the class weights. A reversible return clearing every deviation must still distinguish up to six or three cases respectively given those reports, even if a suitable correcting actuator is available.

## E.2 A sharp hybrid diagnostic

Permit two additional temporal parities of the original nine changes, obtained by taking section samples at both cuts of each used original slot with a stable convention. Count a sampled slot once per cut. With all four invariant replies the exact minimum is **five sampled slots** per cut. The no-fault class forces both outside slots $a,16$. The three indistinguishable H actors require at least two sampled slots. The third partner versus child forces $p$. To attain this use the following two-bit columns in the displayed original order, encoded by integers from zero to three,
$$
 (1,2,0,1,2,0,0,1,0).
$$
Sum them by XOR for all changed originals. Each residual class is separated. At least two carried comparison bits are needed because the largest class has size three. This counts fixed parity data, with the initial samples compressed before the gap.

Now allow only **three** fixed linear invariant replies with the same two temporal parities. The exact minimum becomes **seven sampled slots**. Five binary results in total are information-minimal because $16<24$. Use $h+r_1,r_2,r_1+r_3$ over the binary field and temporal columns
$$
 (1,2,0,1,2,1,0,2,3).
$$
Here is a short finite lower certificate. Every rank-three invariant map drops exactly one nonzero direction $k$ in the four-bit code. Smaller ranks fail by cardinality. Enumerate temporal columns $u_i\in\{0,1,2,3\}$. The first two must be different and nonzero, the next three distinct, and $u_8$ at position eight counting from one must be nonzero by the same collisions as above. For each allowed deviation form $(d,z)$ consisting of the four-bit syndrome and temporal XOR. Reject duplicates. For each pair with equal $z$ forbid dropping $d\oplus d'$. Minimize the number of nonzero columns among surviving maps. The only directions left are $3,5,11,13$ with costs $8,8,7,7$ respectively. [All minima and witnesses](fault.json) are regenerated from these loops. This is a fixed linear design bound. It allows products of invariant relations and reliable section access. It supplies neither permission nor a controller to repair the newly diagnosed damage. A source replacement with every signed value intact lies outside this fault alphabet and defeats the whole design.
