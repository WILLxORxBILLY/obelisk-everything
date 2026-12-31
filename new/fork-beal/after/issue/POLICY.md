# When an instruction discloses a solution

[Report 13](REPORT.md) · [Lean](Issue.lean) · [Five receipts](OBSERVER.md)

## I1. Complete instructions

Fix the code, access model, parser and clock before the instance. Initialize with the entire disclosed bit string, public parameters and clean scratch space. In a public coin experiment include the realized coin sequence. Commands include all wiring, selected literals, names, factorization, basis, addresses, ordering, branch and stopping decisions. Replies include every actual external input used, including exceptions, receipts, lengths and timing signals. Persistent state needs a preparation trace or an explicit input contract. A program specialized by the solution, a hidden choice of proof to deliver or an informed initialization is an additional channel.

The initialization and full ordered replies recover all instructions, work states, deterministic receipts and output by forward simulation. [Issue.no_extra](Issue.lean) checks the induction on actual command and reply pairs with the state update. A projection of the replies need not suffice. The policy can carry earlier observations in later addresses. With initialization fixed, $b$ bits of outside data in a binary decision tree including framing and stopping give at most $2^b$ transcripts. A variable-length word with free length is a different channel.

Charge preparation, command construction and bit writes, actual invocation time at that length, receipt handling and checking, updates, compilation, decoding and final verification. Include inner executions. A short loop or table generator need not be cheap. A fixed clocked polynomial implementation can be inlined at polynomially many polynomial-size sites. This simulates an implementation already obtained. It does not construct one.

## I2. Finite robust selection

Fix one public record and finite remaining worlds $W$ with valid output sets $V_w$. Questions have stable meanings. Let $f_q(w)$ be the common colour on a legal query, or $\bot$ otherwise. Any dependence on a hidden world requires specified ports. Ordinary disclosed queries with no hidden port have identical answer constraints across worlds with the same disclosure. Reply $c$ retains
$$W_{q,c}=\{w\in W:f_q(w)\ne c\}.$$
Cache repeats to a fixed oracle. Answers at distinct strings are independently permissible subject to the promise. Any finite compatible assignment extends to a total lawful function. Given one polynomial solution the assignment on a fixed finite run also extends by finitely many hardcoded exceptions to some polynomial implementation. There is no uniform clock across those tables.

A nonempty set is bad if its worlds have no common valid witness. With unrestricted finite precomputation and all questions always available, the following are equivalent.

1. An adaptive issuer can succeed against all permitted replies.
2. For every inclusion-minimal bad subset $B$ some question has **all $m+1$ forced colours** on $B$.

If this fails, every command admits a reply retaining the entire bad subset. Repeats keep their previous answer. Conversely choose a minimal bad subset in a bad current set and ask its splitting question. Every reply strictly shrinks the set, and no previously answered question can do this. Stop with a common witness. [Issue.progress](Issue.lean) checks strict shrinkage. For general measurements substitute “each reply removes a member.”

**Exact information price.** Form a hypergraph with vertices the worlds and edges the minimal bad subsets lacking a splitting question. An informed initialization with $k$ possible values suffices precisely if its fibres can colour the vertices with $k$ colours without a monochromatic edge. Apply the theorem inside each fibre. This prices external information with no claim of efficient encoding. In particular two worlds with disjoint required outputs cannot be distinguished by arbitrary compliant exclusion replies alone when $m\ge2$. The adversary can preserve both. This does not apply to visibly different circuit inputs.

**Costed version.** Include observed state, preconditions, paid preparation, cache and spent budget. A state succeeds with budget $b$ iff an affordable checked common output exists or an affordable command has every nonempty branch succeeding within its residual budget. Induct on budget charging positive cost for nonterminal moves. For uniform polynomial time stopping, output and next command must come from **one** clocked code on the actual public state. The proof's world set is not supplied. A given issuer succeeds iff every failing full path is inconsistent with initialization, command generation, repeats or the existence of one world permitting all replies and witnessing failure. For a particular implementation use its actual graph instead. [W1–W4](WINDOWS.md) give an independent algorithmic characterization.

## I3. December 21

The [T04-B0013 and G00557 quantifiers](../../PROVENANCE.md#what-the-transfer-actually-says) concern one attained record of a fixed finite polynomial question panel on the entire syntax. Each promised formula has one extendible prefix of fixed length, possibly many completions. If a polynomial plan produces that prefix, its output bits themselves are admissible panel questions. A decoder given the whole syntax has extra input. Polynomially many observations growing with input length are not a fixed finite panel.

A verified assignment proves support. Force needs nonempty support and exclusion of the rival. Positive multiplicity can be even. The [word-cube reconstruction](../../Cube.lean) requires a minimum nonzero joint product moment on a record to obtain odd cell sums. The [shared bank](../../Algorithm.lean) charges formation separately from execution. Many models under one label do not give a cube of labels. The [finite-cap equivalence](../sensitivity/COLOURS.md) retains its own hypotheses.
