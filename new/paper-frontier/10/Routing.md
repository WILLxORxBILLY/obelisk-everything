# D · Verifying a return without resident names

The [three-turn echo](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2e806f80c737fadbe5e996ffe7695914e4a476c0/new/elementary-action/Action.md#L51-L68) admits a conditional reduction of its continuity requirement. Suppose both visits cover the same commissioned independent bank once each, the return wiring is a permutation $\pi$ stable over a bundle, and all turns, reductions, public launches and delivered readings are faithful. The permutation may be adversarial and unknown. The receiver can compare a diagonal echo with its public predicted **vector** from $L$, or pay separately for scalar comparisons. The goal is to pass every straight wiring and never accept an erroneous declared output. A rejection may cost the entire attempt. There is no total service guarantee under arbitrary wiring.

## Two raw diagonals suffice, and one fails even for the cube bit

Work in binary arithmetic. Put $j=\pi i$, $a_i=B(v_i,x)$, $b_i=B(v_i,y)$, $g_{ij}=B(v_i,v_j)$ and $c=B(x,y)$. After the first two turns the signal is
$y+b_i v_i+(c+a_i b_i)x$. The return adds
$$
 [b_j+b_i g_{ij}+(c+a_i b_i)a_j]v_j .
$$
The sums of $b_i v_i$ and $b_j v_j$ cancel. The common part is
$C=(r\bmod 2)cx+B(Lx,y)x+cLx$. Hence
$$
 R_\pi(x,y)+C=\sum_{i\to j} b_i(g_{ij}+a_i a_j)v_j .
$$
On a diagonal $(x,x)$ the expected residual is $Lx$. Independence makes equality equivalent to $a_i(g_{ij}+a_j)=a_j$ on every arrow. Every destination hit must have a hit predecessor. Permutation and equal weight then imply equality of the two hit bits on every arrow. Moreover every hit arrow must have $g_{ij}=0$. These conditions suffice.

Check the diagonals of **both** input profiles. Passing forces $a_i=a_j$, $b_i=b_j$ and $b_i g_{ij}=0$, so the raw output is exactly the required one. For a list of pilots the entire hit signature must travel unchanged and every nonzero signature must travel on a zero edge. This certifies all pairs from their span. For universal matching, the exact condition is that each nonzero signature class be a clique of the $g=1$ graph and the zero class have size at most one. A violating pair can be swapped. For the cube E this graph is triangle free, so two pilots cover at most $1+3\cdot2=7$ residents. Three suffice in E and U simultaneously as below.

For the target $(16,32)$ with reader 64, **every** single swap among U lanes 0 through 3 reverses the answer. This follows directly from the displayed formula, with hit masks 110, 157, 155 respectively in little-endian decimal. In particular swapping 2 and 3 yields 97, the entire straight E profile, instead of 109. The zero edges on these four lanes are 03 and 12. A single pilot must separate each of those two pairs or an undetected swap remains. It then has two zeros, which can themselves be swapped undetected. This is a four-lane obstruction inside the lawful eight-lane bank. It excludes even a full vector diagonal followed by scrutiny of the declared **scalar** result, since the honest E diagonal is common. The optimum in this diagonal verification model is two. The three bundles of eight raw lanes cost 72 turns and 45 XORs per bank, plus public predictions, launch, read and acceptance logic. Two vector equalities can use 16 scalar coordinate comparisons here. We give a cheaper scalar alternative below.

## Removing the edge term and pricing the checks

Form $R_\pi(x,y)+R_\pi(0,y)$ by repeating with the middle operation skipped. This costs five turns per lane. The second term is generally **nonzero**. After subtracting $C$ the result is
$$
 Z_\pi(x,y)=\sum_{i\to j} a_i b_i a_j v_j .
$$
For this balanced observable, diagonal acceptance is exactly preservation of its hit set. Across pilots this means arbitrary permutations within signature classes. All products are correct iff every signature class is singleton for a universally certifying panel, since any two distinct residents admit separating hits. Two diagonals always check a requested pair. In the cube one suffices for the balanced target vector.

Indeed the overlap of the two outward hit sets is empty in E and $P=\{2,3\}$ in U. In U test the diagonal of 207, whose hit set is $P$ in both frames. Two readers 95 and 144 restrict to the individual coordinates of $P$ in either frame. Compare with the straight prediction. The discrepancy is the vector sum over $P\setminus\pi(P)$, so the two tests force $\pi(P)=P$. Now $Z$ is correct. Total per bank for this bit is 80 turns, 16 lane XORs and 14 combining XORs, two diagnostic scalar reads and one data read, plus public control work. Compute the public words by XOR in the reference coordinates. Rechecking the same stored returned vector assumes it is reusable. With a destructive scalar port pay for a repeated diagonal under the same wiring.

**One scalar diagonal cannot suffice**, even just for the balanced bit. In U the corrected answer is the parity of $|\pi(P)\cap T|$, $T=\{1,3\}$. A diagonal hit set $S$ must separate every transposition changing this parity. These swaps join the common element to the five outside elements and the two unshared elements to each other. Thus $S$ is $P,T$ or a complement. For $S=P$ the possible missing sets on erroneous permutations include both singletons and the pair. A scalar functional cannot be one on all three. For $S=P^c$ each singleton is possible by swapping with the member of $P$ of opposite $T$ status. Two outside elements can also be missing together by exchanging both with $P$. The same argument for $T,T^c$ uses the inverse permutation, or directly exchanges elements of opposite $P$ status. Thus two scalar diagonal comparisons are sharp in this model. This counts equality diagnostics with the fixed data answer, leaving arbitrary joint encodings outside the lower bound.

[Exact replay](route.py) checks both balanced tables over all 40,320 permutations each. In U, 23,040 give the wrong bit. Exactly 1,440 pass the pair check, all with profile 109. Another 4,320 give profile 97. In E the target is always 97. The diagnostic can reject harmless wiring. The program also tests every scalar hit and reader mask against single and double swaps.

## Universal balanced launch law

In the two cube frames three pilots with public words 85, 51 and 15 realize hit masks 170, 204 and 240. The three-bit signatures are the eight ordinal numbers. The XOR of the first four signatures vanishes, so complementing the four columns by their sum leaves these pilots unchanged. Three are necessary by counting. Here a full panel serves any number of subsequent raw or balanced queries for the lifetime of that wiring.

For the broader [orthogonal frame model](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/Reuse-rigidity.md#L5-L25) in rank $r$, assume all frames allowed, public calibrated hit coordinates and no additional information. The sharp number of balanced full diagonal pilots for universal acceptance soundness is
$$
 r-1\quad(r\text{ odd or }r=2),\qquad r-2\quad(r\text{ even},\ r\ge4).
$$
Every two columns differ by a nonzero even word. The all-ones word cannot occur for $r>2$ since all columns sum to it. Every proper nonempty even support $W$ occurs. Choose $j\in W,k\notin W$. On $(W\setminus\{j\})\cup\{k\}$ apply identity plus the all-ones matrix, an orthogonal change since this block has even size. It fixes the outside column $e_j$ and sends $e_k$ to the indicator of $W\setminus\{j\}$. The difference is as required.

The all-pass path receives only the common predictions. Its pilot matrix must kill none of these differences. On the even subspace its nullity is thus at most zero or one respectively, even with adaptive pilot choice. For odd rank or rank two read the first $r-1$ coordinates. For even rank at least four compare the first coordinate to each of coordinates 2 through $r-1$ by linear hits. A killed even word is constant. This proves sharpness. Positivity can restrict the frame family, so this lower bound is not assigned to all physical banks.

## Boundary of the reduction

Independent uniform balanced pilots, under a fixed permutation and uniform access to every hit word, pass with probability $2^{-k(r-\#\mathrm{cycles}(\pi))}$ after $k$ trials. A single transposition attains the worst nonidentity value. This is a source-relative error law, requiring independent launches after wiring is fixed.

If routing may switch, pass every pilot straight and swap 2 and 3 only on the raw data. Even the complete data profile is then identical to honest E. For balanced data exchange 0 with 2 and 3 with 4 on both data passes, giving $115+18=97$ in binary XOR. If both passes can use a substitute bank, a straight E copy passes all checks for requested U. Neither stability nor commissioning follows from [algebraic reuse](Windows.md). Even verification of all products cannot identify a different but behaviorally equal physical copy. Conversely, with the stated assumptions the full check enforces actual matching, so the installed product is in the frame class and remains valid under composition. This excludes the twenty spurious rank-six basis successes in B without promoting a basis test to a universal identity.

[Lean](Cut.lean) checks the local return arithmetic and proves the two-pilot implication for any permuted finite list given the coordinate equalities. [Native replay](route/Route.obl) uses straight E, straight U, a persistent 23 swap in U and a switch after the pilot. The last two return the wrong bit. A single displayed pilot flags the persistent example. With the switch included the answer and pilot do not derive the requested source. The last judgment adds the switch indicator explicitly as a counterfactual extra input. These are finite evaluations of supplied expressions. No fixture authenticates the bank that ran it.
