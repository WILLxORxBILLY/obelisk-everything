# How far can repeated otherness go with one hidden qubit?

## 1. Forced bounds

Keep [Closed](Closed.md)'s exact hypotheses. There is a **single stationary two-dimensional** reversible performer on which no finite positive comparison word alternating with known simultaneous flips restores both histories exactly for every starting memory. This remains true if an arbitrary fixed relative phase correction is available. Yet at each fixed finite D the *length of a sufficient word* for squared error ε grows slower than any positive power of $1/\epsilon$, at fixed target. Below we also give a blind algorithm and charge the much larger cost of discovering a usable output.

**The exact obstruction.** In either parity sector let the conditional operations on private memory according to the first input be
$$A=(1+2i)/\sqrt5,\qquad B=(1+2j)/\sqrt5$$
in unit quaternions acting as two-dimensional complex unitaries. Every comparison preserves the sharp inputs and reports the correct XOR. Within an answer, a positive sequence with simultaneous flips gives two complementary words in A and B. It can depend on that answer. Exact preservation for all memory states, even with a phase correction, requires the products to agree projectively. Unit determinant permits only a sign.

Remove the common denominator. Reduce the integral quaternions modulo five by sending i to diag(2,−2) and j to the matrix with rows (0,1),(−1,0). These square to −I and anticommute. The two numerator matrices become

~~~text
A' = [0 0]    B' = [1 2]
     [0 2]         [3 1]
~~~

Both have rank one. The image lines are respectively (0,1) and (1,3). Neither kills either line. Every product therefore has the image line of its leftmost letter. Complementary words have distinct lines, ruling out equality up to sign at **every** positive length. More generally successive cancellation shows injectivity up to sign at each fixed length. No limiting argument or genericity assumption enters.

For length l, unit quaternion products P and R have $\|P\pm R\|\ge5^{-l/2}$ by integrality, in quaternion length or operator norm. On maximally mixed initial memory the visibility optimized over a phase correction is $|\mathrm{Tr}(P^\dagger R)|/2=|\langle P,R\rangle_{\mathbb R^4}|$. The crossing error is thus at least $1/(4·5^l)$. A mixture of schedules with a finite upper bound on length retains this lower bound at the maximum length. D=1 always admits the exact two-call complement echo, so the first failing private dimension is sharp. This result covers the positive echo family. It leaves open more general circuits that coherently combine paths or read additional systems.

**Faster positive construction.** In each answer sector use the two possible hidden unitaries A,B, now arbitrary. Begin with the chronological pair A then B, repeated n times. Its complementary history exchanges A,B. Put
$$ X_0=(BA)^n,\quad Y_0=(AB)^n,\qquad X_{j+1}=Y_j X_j,\qquad Y_{j+1}=X_j Y_j.$$
These are the binary Thue–Morse substitution on blocks. A known pair flip changes which history starts a block. Restore its frame at the end. No inverse hidden operation is used. Consecutive identical settings need no flip. A word of length l needs at most l+1 pair flips.

The spectra of BA and AB coincide by conjugation. Apply the positive torus pigeonhole argument in [Closed](Closed.md) to the two BA spectra, with $Q=8·2^s$. For one common
$$1\le n\le N=Q^{2(D-1)}$$
both $X_0,Y_0$ are within $\rho=2^{-s}$ of the **same** scalar in each sector, since $2\pi/Q\le\rho$. Their distance to the corresponding scalar raised to $2^j$ is at most $2^j\rho$ at depth j. Put $\delta_j=\|X_j-Y_j\|/2$. Subtract that scalar from $X_j$ inside the commutator with $Y_j-X_j$. Submultiplicativity gives
$$\delta_{j+1}\le2^{j+1}\rho\delta_j,\qquad
\delta_s\le 2^{s(s+1)/2}\rho^{s+1}=2^{-s(s+1)/2}.$$
Use the same n and depth on all m edges of the factory. Telescoping across edges gives
$$p_{\rm cat}\le m^2 2^{-s(s+1)},\qquad
\text{calls}\le m\,2^{s+1} N.$$
This holds for any input memory and reference. For $m\ge1$ choose the least nonnegative s making the displayed bound at most the desired error. The sufficient length is $\exp(O(D(1+\sqrt{\log(m^2/\epsilon)})))$ per edge. There is no promise of monotone improvement with arbitrary n. The bound concerns data visibility, including correlations with other systems. A private update common to both histories may persist.

## 2. Supplied access

Knowledge of the good n is a resource. So are source closure, isolated paired preparations and secret reserve choices. No numerical search with access to A or B is used in the following blind algorithm. An example in [echo.py](echo.py) checks the arithmetic with the two explicit noncommuting maps above.

## 3. Cost of discovering and using the word

Here is a faster schedule for [Closed](Closed.md)'s randomized reserve test. Set $q=\epsilon/2$ and choose s for $m^2 2^{-s(s+1)}\le q/64$. Visit rounds $h=0,1,\ldots$ with $H=2^h$. In a round test every n from 1 through H until acceptance. For each n prepare
$$ T_h=\lceil 4H(h+1)^2/\epsilon\rceil $$
isolated candidates of that exponent and depth s. Keep one random reserve, measure the others and use the same independent uniform cutoff from 0 to $\lfloor q T_h\rfloor$. By the reserve inequality the probability of delivering a bad state is at most
$$q+\sum_h H/T_h\le q+(\epsilon/4)\sum_{i\ge1} i^{-2}<\epsilon.$$
Once $H\ge N$, rejection of a full round conditional on reaching it has probability at most 1/64. This follows from the expected failure count at the good n, even given previous measurement results. There is no need to know D to run this search. Summing $2^{s+1}m T_h H(H+1)/2$ over rounds with their reach probabilities gives expected raw calls
$$O\left(m\,2^s N^3(1+\log N)^2/\epsilon\right).$$
Indeed before the first covering round the bills grow geometrically, and beyond it the geometric factor per round is $8/64$ times a quadratic in the number of excess rounds. Peak live batch size at round h is $kT_h$ modes plus storage for classical records. Charge up to one report per raw call, $O(k)$ other pair work per candidate beyond the echo and its flips, and a depth-s binary recursion stack or a parity-of-index counter for the substitution. The expected cost still contains an inverse-error factor. This is a guarantee on the delivered mixture, without certification of a particular n or of private reset. Stopping after r covering rounds costs at most $64^{-r}$ in abort probability, with the conditional error divided by the acceptance probability.

## 4. Next reduction

The two-dimensional obstruction concerns a precise instruction set, and the return upper bound uses that very same instruction set. Whether arbitrary interleaved paired ancillas and selective measurements admit an exact universal protocol for this larger finite-unitary class is open here. Neither result can identify an unobservable replaced carrier.
