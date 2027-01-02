# The Two-Source Pairing Theorem

[Explore the three pairings](PairedSource.html) · [Main Lean proof](PairedSource.lean) · [Reference collisions](verdict/Probe.lean) · [Verification](evidence/audit.log)

**Charge and otherness permit a second independent logical source.** The step that moves the unsigned charge on A can serve as the whole reference rule. That one rule creates two indispensable histories, A and BAB. A one-source record actually requires the reference to identify distinct positions and distinguish two visits to the same position.

## 1. What the record forced

### The Two-Source Pairing Theorem

Histories are finite words in A and B. Use the common-square equations $AA\equiv BB\equiv ABAB$ in every context. A source $s$ generates all $w\equiv st$ for arbitrary continuations $t$. A generating set must cover exactly the marked histories. Independence here means indispensability in every such set. These are statements about counterfactual continuations as well as the actual path.

Take two distinct nonzero two-bit charges $x,y$, and let $a=F(x,y)=x\oplus y$. The unsigned places are $0,a,y,x$. Start at $0$ with a vacant record. A brings $x$ and adds $a$ to the place. B brings $a$ and adds $y$. All additions are XOR. Before moving, compare the incoming charge to the current place's partner under a fixed perfect matching $p$. Record whether any mismatch has occurred.

For **every** such matching the record respects the common-square equations, and its unique irredundant generating set has size two.

| Partners | Vacant histories | Indispensable sources |
|---|---|---|
| $0\leftrightarrow a,\ x\leftrightarrow y$ | $\epsilon,B,BA$ | $A,\ BAB$ |
| $0\leftrightarrow y,\ a\leftrightarrow x$ | $\epsilon$ | $A,\ B$ |
| $0\leftrightarrow x,\ a\leftrightarrow y$ | $\epsilon,A$ | $B,\ AB$ |

Only the first pairing keeps the initial B silent. The other rows classify the wider comparison family. The table uses a mathematical inequality test on all four places. The first row also has a fully checked native implementation with an active reference at every vacant comparison.

**Proof.** A matching on four places is determined by the partner of zero. Follow the agreeing contact in each row until no agreement is available. In row one the only silent path starts B, then A. In row two both initial contacts write. In row three only A is silent, followed by the partner $y$ at place $a$, so either next arrival writes. This gives the vacancy sets. Every vacant spelling is isolated under the equations. No substitution can start there or end there. Thus all three records respect the equations in every context.

For row one, the only minimal marked prefixes are A, BB, BAA and BAB. Use $BB\equiv AA$ and $BAA\equiv BBB\equiv AAB$ to eliminate two. Row two needs A and B. Row three needs B and AB because $AA\equiv BB$. In each case the remaining two spellings permit no substitution and all proper prefixes are vacant. A generator covering either must be that word itself. This proves both sufficiency and necessity for unbounded finite histories. [Lean proof](PairedSource.lean#L166)

In the first row $p(v)=v\oplus a$ is **exactly the unsigned A step**. The following comparisons explain where the second origin comes from.

| Prior word | Place | Partner | Contact | Incoming charge | Effect |
|---|---|---|---|---|---|
| $\epsilon$ | $0$ | $a$ | A | $x$ | Write at A |
| $\epsilon$ | $0$ | $a$ | B | $a$ | Stay vacant |
| B | $y$ | $x$ | A | $x$ | Stay vacant |
| BA | $x$ | $y$ | B | $a$ | Write at BAB |

The same comparator handles all four rows. It never queries the accumulated sign. The signed bank remains present in the physical implementation. The comparator uses the visible displacement. With the inherited feedback selector the closed run starts BABB, so BAB occurs on that run. A is the alternative first input. Both ABAB and BABA are marked and stay marked forever, so the mark fails to distinguish their futures. [Feedback and continuation result](PairedSource.lean#L291)

### The Reference Collision Theorem

Allow the active common reference $r(w)$ to depend arbitrarily on the history. Require the binary record $m$ to start vacant, write on A, stay vacant on B, persist, and respect the common squares. While vacant the native comparison with $r(w)\ne0$ decides each next mark. No pairing condition is needed here.

Write $u\sim_r v$ for distinct vacant histories using the same reference. The complete list of possible unordered collisions is

$$
\begin{aligned}
\epsilon\sim_r BA &\iff m(BAB)=0,\\
B\sim_r BAB &\iff m(BABA)=0 \iff m\text{ has one source}.
\end{aligned}
$$

Thus a single logical source forces **both** identifications. In particular, even a history-dependent implementation that keeps the references of B and BAB different whenever both are vacant necessarily has a second source.

**Proof.** The vacant response pair on A and B distinguishes all three active charges. Reference $a$ gives $(1,0)$, $x$ gives $(0,1)$ and $y$ gives $(1,1)$. The [earlier classification](../Vacancy.lean#L206) leaves only the initial segment of $\epsilon,B,BA,BAB,BABA$ vacant. The segment ends with an unavoidable write on either input. Hence the following list is exhaustive.

| Last vacant word | References in order | Minimal sources | Extra bits to predict all marks from place and mark | Extra bits to recover place from vacant reference |
|---|---|---|---:|---:|
| B | $a,y$ | A, BA | 0 | 0 |
| BA | $a,x,y$ | A, BAB | 0 | 0 |
| BAB | $a,x,a,y$ | A, BABA | 0 | 1 |
| BABA | $a,x,a,x,y$ | A | 1 | 1 |

The reference sequences give the two equivalences by inspection. The last row is the only one where the silent path reaches BABA. [All collisions](verdict/Probe.lean#L53) · [Equivalence](verdict/Probe.lean#L67)

## 2. What it did NOT force

### The Guarded Port Countermodel

For any three distinct selected ports $o,a,x$ of a model of Obelisk.One.Axiom, put $y=s_{o,a}(x)$. The guarded fourth-port law makes the four distinct. On this quartet $s_{x,y}\circ s_{o,a}$ exchanges $o$ with $a$ and $x$ with $y$. This follows because each exchange fixes its two defining ports and swaps the opposite pair. The resulting comparison agrees on every word with row one. Lean instantiates the theorem on the rational projective line with the three chosen ports $\infty,0,1$ and connects the observable to a concrete native seed. [Port proof](PairedSource.lean#L341) · [Model and device](PairedSource.lean#L675)

This refutes a universal ban on the two-source extension. The raw guarded axiom does not specify a word, a latch, or a schedule. With only two named ports, every term made from the guarded exchange on those names remains one of the two. [Two-name closure](PairedSource.lean#L395) The selected triple in the port interpretation, or the start and charge roles in the device, must be supplied. The contact convention, comparison, persistent mark, available test words, initialized work registers and feedback policy are also choices. The native model and the port interpretation agree on the observation. This is an equality of records and does not identify the full physical device with a term of the port language.

The physical witness computes the visible partner with three forward writes on two blank scratch registers,

$$
L\gets F(v,y),\qquad R\gets F(x,y),\qquad R\gets R\oplus F(L,y)=a\oplus v .
$$

It compares, restores the scratch space and uses the existing guarded stamp and eight-tick routing. Three is minimal for the ten allowed forward writes with fixed left inputs $x,v,f$, fixed right input $y$, blank targets $L,R$ and the final reference on $R$. The proof excludes every pair of instructions including identity padding on the vacant probes. It places no lower bound on arbitrary hardware. [Scratch restoration](PairedSource.lean#L426) · [All words](PairedSource.lean#L555) · [Autonomous run](PairedSource.lean#L564) · [Cost](PairedSource.lean#L637)

## 3. Exact minimum repair

### The Unsigned Prediction Theorem

For every admissible record, even without specifying a comparator, the following three statements are equivalent.

1. The unsigned place and current mark determine the mark after B.
2. They determine the mark after every finite continuation.
3. The marked histories need exactly two logical sources.

For a single source, A must generate everything. The empty word and BABA are both vacant at $0$. B stays vacant from the start. The same B after BABA must write since $BABAB\equiv BAA\equiv BBB\equiv AAB$. The two histories therefore collide for the unsigned record. Every repair must separate them. One bit giving the quaternion sign suffices, because the signed product and mark determine the entire future. In the other three cases all vacant places are distinct, and marked histories remain marked. This proves the equivalence and the first bit column. [Lean dichotomy](PairedSource.lean#L243) · [Sharp repair](PairedSource.lean#L263)

In the reverse direction, restrict to vacant histories. An auxiliary label $g$ suffices to recover the unsigned place from the reference exactly when it separates **each** of the two listed collisions that occurs. One bit indicating membership of the place in $\{a,x\}$ handles both. This proves the last bit column. Each recovery statement applies Obelisk.recovery_iff_constant_on_fibres directly. The two columns describe different decoding problems and should not be added. [Arbitrary repair criterion](verdict/Probe.lean#L82) · [One-bit decoder witness](verdict/Probe.lean#L104)

## 4. Next foundational reduction

The proposed universal prohibition is false. The exact restriction that would select the one-source branch is that B and BAB both remain vacant and use the same reference. A fixed perfect pairing excludes that restriction by injectivity. In the reverse direction, a single origin requires distinct references $a$ and $y$ at the initial and returning visits to place zero. The accumulated sign is sufficient to supply that distinction. Charge and otherness alone do not require its use.

**Verification.** Lean 4.36.0 checked [PairedSource.lean](PairedSource.lean) and [verdict/Probe.lean](verdict/Probe.lean) individually with one worker and warnings as errors, using existing read-only dependencies. The [first log](PairedSource.log) and [second log](verdict/Probe.log) cover 47 new theorems and seven dependency inspections with only standard axioms. Zero Lake builds. [Native replay](evidence/native.log) covers 1,632 open microsteps across six charge orientations and the closed cycle in each. Nine [checked SHA-256 jobs](evidence/pins.json) agree with local recovery. The [diagram tests](evidence/diagram.log) run the interaction logic in Node. The [parent receipts](evidence/unchanged.log) verify earlier inputs.

Run `bash check.sh` in this folder for the full check or `bash check.sh --receipts-only` to replay the finite jobs and audit the saved logs without compiling. [Manifest](SHA256SUMS) · [Dependencies](dependencies.sha256)
