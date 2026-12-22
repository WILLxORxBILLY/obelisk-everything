# C. Entropy and information: cone or horn?

Agent-written, 2026-11-07. Research only, nothing edited. Claims are marked "verified live" (checked on the web today) or "from memory" (standard result, not re-checked).

## 1. Boltzmann: a constraint leaves exponentially many states

A macrostate fixes a few numbers. The microstates are every arrangement that fits them. Boltzmann's relation is S = k log W, so W = exp(S/k). The formula is on his Vienna grave; the Stanford Encyclopedia notes he never wrote it in that form, Planck did around 1900 (verified live, plato.stanford.edu/entries/statphys-boltzmann). Textbooks: Pathria, Statistical Mechanics, ch. 1; Sethna, Entropy, Order Parameters, and Complexity, ch. 3 and 5 (from memory).

Counting argument. Take N two-state parts. Unconstrained: 2^N arrangements. Fix the fraction p in state 1. Stirling's formula on the binomial coefficient gives exp(N h), with h = -p ln p - (1-p) ln(1-p) (from memory; standard in Pathria ch. 1 and Cover and Thomas ch. 11). A constraint does not stop exponential growth. It lowers the rate from ln 2 to h. Only a constraint that pins every part (p = 0 or 1) gives h = 0.

Mapping: the axiom at the apex is the macrostate. The material facts that enact it are the microstates. h is how much the axiom leaves open per degree of freedom.

## 2. Information theory: one short description, exponentially many strings

Shannon's asymptotic equipartition property: a source with entropy H has about 2^(nH) typical sequences of length n, each of probability about 2^(-nH) (verified live, Cover and Thomas, Elements of Information Theory, ch. 3).

Kolmogorov complexity. Of the 2^n strings of length n, at least 2^n - 2^(n-c) + 1 cannot be described in fewer than n - c bits (verified live, Buhrman, Li and Vitanyi, "New Applications of the Incompressibility Method", arXiv cs/9809060, restating the textbook argument).

Mapping: the axiom is the short description. Each representation is the axiom plus the detail it does not fix: who, where, when, in what form. N grows as 2^(n h), with n the amount of free detail and h how open the axiom leaves each unit.

## 3. Logic: models and theorems grow exponentially

Finite models. The spectrum of a first-order sentence is the set of sizes of its finite models. Jones and Selman (1974) showed spectra are exactly the sets accepted by nondeterministic Turing machines in time 2^(cx) (verified live, J. Symbolic Logic 39(1)). Survey: Durand, Jones, Makowsky, More, "Fifty Years of the Spectrum Problem", Bull. Symbolic Logic 18(4), 2012 (verified live, arXiv 0907.5495).

Proof search. With branching factor b and depth d, the search tree has on the order of b^d nodes (verified live, Russell and Norvig's framework as summarised in Tinelli's Iowa course notes).

## 4. Saturation: maximum entropy and its social reading

In a bounded state space growth stops at the maximum entropy state: all allowed microstates equally likely, nothing more distinguishable (from memory; Jaynes 1957).

Cube analogue. The cross-section at level y is the unit square of firmness (x) and bearer (z). Representations fill it when every (x, z) cell is occupied: the axiom is enacted contingently and necessarily, by one and by many. Below that level N(y) is flat.

Social reading (interpretation, two anchors). Bourdieu's doxa: what "goes without saying because it comes without saying" (verified live, Outline of a Theory of Practice, 1977, p. 167). At saturation the rule is everywhere and nowhere stated. Kuran's preference falsification: a public preference that differs from the private one (verified live, Private Truths, Public Lies, 1995, via secondary summaries). A saturated plane of conforming acts carries no information about private states. That is maximum entropy with a social face.

## 5. Counterpoint: constraints with only polynomial growth

Two conditions give polynomial counts.

(a) The constraint fixes all but a bounded number k of degrees of freedom. The count is then a constant, or a polynomial in n if the k free positions can move (from memory; elementary).

(b) The constraint confines states to a low-dimensional set inside a high-dimensional space. Sourced example: Morse and Hedlund (1938). A word with at most n distinct blocks of length n, for some n, is eventually periodic; Sturmian words have exactly n + 1 blocks of every length (verified live, MathWorld "Morse-Hedlund Theorem"; arXiv 0903.1627). A rule as tight as "rotate by a fixed irrational angle" leaves linearly many representations; an open binary rule leaves 2^n. Polynomial growth is the signature of a rule with zero entropy rate, one that fixes almost everything.

## 6. Conclusion: a horn that saturates

By this angle the shape is a horn, not a cone. Any axiom that leaves positive freedom per unit of descent gives N(y) = exp(lambda (1 - y)) until the bounded plane fills, then flat. The cone is the degenerate case: an axiom with zero entropy rate, dictating almost every detail of its enactment.

Lambda is an entropy rate per unit of descent: how many bits of free detail the axiom opens per step toward the material. To estimate it: count distinct representations at two depths and take the log of the ratio; or estimate the Shannon entropy of the distribution of enactments (who, where, what form) per layer of application, as Shannon (1951) estimated the entropy rate of English (from memory). High lambda: loose axiom, fast saturation, doxa. Low lambda: strict axiom, slow growth, near-cone.
