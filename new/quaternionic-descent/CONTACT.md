# How many of the recorded trials actually reached every socket?

**A finite-sample statement about the observed runs.** Use a fresh independent command at each addressed socket. Five wires suffice for an arbitrary number of sockets. If **100 of 100** predeclared shots pass, the following rule certifies **at least 96 of those shots reached every socket**, with false certification probability at most (121/240)⁵ < 3.3%, even with adaptive quantum memory. The result is conditional on the physical miss model below. One hundred is an example, not recorded data. Conditional guarantees about the actual hidden event count require more than a prediction about the next trial.

## 1. Precisely what must be true of a miss

The tester keeps a private route bit in plus. Only the four data wires enter the slotted apparatus. It can store and feed forward quantum memory with no dimension bound. At each trigger j issue a uniform fresh command xⱼ from the 120 charged actors **solely at that physical socket**, independently of everything before the trigger. Ask for two consecutive positive pulses there, a single grade J_x. There is one bracket around the pair. The command can be pre-sampled only if future settings are kept inaccessible. The purpose is to test a candidate input port by a new intervention. A pair could be implemented by a direct grade. There is also a single-pulse version below.

The device can have any physical instrument of hits and misses per socket, possibly hidden. A miss means a specified classical alternative whose **entire subnormalized map**, including its probability, is independent of the new command. This must hold on arbitrary data and memory inputs given the past. It suffices that the command can enter only via a local coupling and that when the coupling is absent neither its choice nor its absence is affected by the command. A hit may do anything. The maps may otherwise vary with past records, apparatus states or schedules. The experiment needs neither a public exposure flag nor independent misses. A classical record means an actual alternative that can be copied to an inaccessible register without disturbing the experiment. It need not be read.

This assumption is falsifiable and substantial. A gate that opens according to the requested label, timing-dependent erasure, an alternate path for the command, or a coherent superposition of contact and no contact without a classical alternative falls outside the count theorem. Without a physically justified miss decomposition only the operational process statement survives. A nominal address in an untrusted controller cannot provide it.

## 2. Same physical records, same probability

Use the grouped circuit from [Balanced](BALANCED.md) with the *same* unknown slot on both routes. The device cannot touch or read the route. Draw two independent uniform grades uⱼ,vⱼ from all 256 at each call. Apply J_u on route zero, J_v on one, invoke the site once, undo the two grades on their respective arms. All tester gates are independent of x. Use fresh choices throughout. Measure route X once, and score

    Y = X (−1)^Σ B(xⱼ,uⱼ+vⱼ),              pass iff Y=+1.

In an auxiliary experiment give each socket a fresh half Bell input. Read the output and its partner in the grade Bell basis and call the result zⱼ. The device keeps its memory. Do not deliver the result to the device. For every physical record event R, including the first miss at any location, **both identities hold**

    P_screen(R)       = P_aux(R),
    E_screen[Y 1_R]   = P_aux(R and zⱼ=xⱼ for every j).             (★)

These identities hold at fixed command sequence and initial state, conditional on prior trials. In particular for any R of nonzero probability the signed mean conditional on R is a genuine all-slot probability.

**Proof.** Purify the device and copy classical outcomes into orthogonal registers, using their projectors for the event R. Trace the route for the first identity. On either arm and before every call the fresh grade twirl replaces the data by I/16 independently of the current joint state, retaining the memory marginal and all records. Inverse masks on data preserve this marginal. The auxiliary experiment with grade results ignored has exactly that same memory and record recursion. This is why it is possible to speak about occurrences on the screened trials themselves.

For the second identity expand a slot as Σ_g J_g ⊗ A_g. Include the records in the memory. Conjugation by its mask multiplies the g term by (−1)^B(g,u). The signed X expectation is a cross term between the two histories. Independent mask averaging, separately on each side, forces g=x on **both sides at every slot** by nondegeneracy. What remains is the squared norm of the product of the corresponding A_x on the initial memory, projected onto R. The data factors are the same unitary on the two sides. This is precisely the sequential Bell probability. Both identities are linear in the initial state. They also apply to a mixed initial memory and continuing records. ∎

**Exact incidence bound.** Partition the auxiliary event of any miss by its first such slot. Given the preceding history, a miss there gives a subdistribution of grade outcomes independent of the new x. Exactly 1/120 or less of its mass can guess x, by summing the disjoint charged Bell outcomes. Dropping all later correctness demands only increases this bound. Sum and apply (★). If M denotes at least one miss within a shot,

    P(pass and M) ≤ (121/240) P(M),
    P(all reached) ≥ max(0,(120 E Y − 1)/119).

No conditioning on future misses was used. Equality is attained by doing everything correctly except at one missed site, always substituting one fixed charged grade there. An always idle site gives 1/2 pass because grade zero is never requested. A visible closed minus alone gives none of these guarantees.

**Variants.** If there are at least k misses, the auxiliary probability of correctly answering through the kth miss is ≤120^(−k) by iterating the same first-miss argument on the remaining schedule. This bounds the *joint* probability of full correctness and at least k misses. Conditioning on exactly k can select for earlier successes. If a missed site's independence holds only up to a competing classical message of M values and the miss is decided independently of the command, replace 1/120 by min(1,M/120) by the decoder proof in [Balanced §3](BALANCED.md). An unrestricted second route for the command removes the guarantee entirely.

## 3. Actual hidden counts across trials

Fix a trial horizon N, before collecting the data. For i=1,…,N let Mᵢ indicate any missed socket, fᵢ indicate a failed test, and c=121/240. Conditional on all previous history, including hidden classical records, each missed trial passes with probability at most c. For a fixed 0≤t<1, put g=c+(1−c)t. Then

    E[t^fᵢ g^(−Mᵢ) | past] ≤ 1.

On a trial with Mᵢ=0 the factor is at most one. On a trial with Mᵢ=1 the conditional mean numerator is ≤g. Multiply in time order by conditioning and use Markov's inequality. If L is the **actual** number of affected trials and f the observed failure count,

    P(t^f ≥ g^L / α) ≤ α.                                          (2)

Thus exclude every L with g^L ≤ α t^f, simultaneously, at error level α. The choice of t must precede data. It is also possible to fix a mixture of such test factors in advance. At t=0 take 0⁰=1. For an all-pass record the probability of that event *and* at least k affected trials is at most c^k. This is sharp by choosing k predetermined misses with the attaining substitution and running the rest perfectly. At level 5% five missed trials are excluded, four are not. This is a frequentist error guarantee for a rule on the actual record. It is not a posterior probability conditioned on passing.

Independent readout losses scored as failures, or arbitrary erasures of individual passes scored as failures, only weaken the result. The ideal control and isolation assumptions matter. A proven **conditional** excess pass allowance ε on Mᵢ=1 at every past history can be added to c. An unconditional deviation bound by itself does not control rare-event conditioning. Alternatively a uniform total variation bound δ on the **whole joint batch including physical flags** adds δ directly to the error probability in (2). A controller pretending it executed the protected brackets can make any raw record.

## 4. Individual positive pulses

To test a single positive turn per address choose each x independently afresh and use U_x=R_x. Replace each inverse by its signed transported inverse U_x J_u† U_x†, available from the native table. Score X directly. The apparatus still cannot access the command before the slot via a tester gate. The score identity now projects each auxiliary Bell output onto the appropriate pulse vector. The first record identity still holds since the postoperation acts locally and future masks are fresh. The average of the 120 rank-one target projectors has norm 121/240 from their constant pair overlap 1/2. Thus c=361/480 suffices for a missed individual turn. At 5% the all-pass count excludes eleven or more affected trials. This version uses a bound without an optimality claim. Its individual commands are independent. It cannot be inferred from a test that gives the same predicted command twice.

The actual instrument may vary between a double and its two separately audited constituent turns. Only use the result for the trials and physical interface tested.

## 5. Reproduce

Run [contacts.py](contacts.py) and [Contact.lean](Contact.lean) as in replay.sh. The latter checks the rational implication from the auxiliary mass bounds and the all-pass thresholds. The finite simulation includes a memory-dependent miss with a retained quantum bit and a later operation using that bit. No instrument is inferred from code alone.

~~~sh
python3 -B contacts.py "$OBELISK_LANG"
python3 -B contacts.py "$OBELISK_LANG" --new /tmp/occurrence-plan --slots 8 --shots 100
python3 -B contacts.py "$OBELISK_LANG" --new /tmp/turn-plan --slots 8 --shots 100 --single
python3 -B contacts.py "$OBELISK_LANG" --score /tmp/occurrence-plan --csv observed.csv
~~~

The generator exports separate settings and commands under the trusted custodian. Give the apparatus only the current command at its socket. Keep the five-wire OpenQASM programs in the tester. Replace the bodies inside the designated barrier pairs with the physical service, isolating the route. They include an ideal body for simulation. Do not optimize across barriers. Enforce uniform timing and a separately blinded terminal detector. CSV columns are trial,bit starting at zero with raw outcomes 0, 1 or lost. The default scorer uses α=1/20 and a fixed mixture of the nonnegative witnesses in (2). It gives t=0 weight 9/10 and each of 1/8, 1/4, 1/2, 3/4, 7/8 weight 1/50. Their weighted mean still has expectation at most one, and is monotone in a proposed count L. This permits failures while retaining both all-pass thresholds. A single t may instead be fixed with e.g. --weight 1/4 **at generation**. Set --allow to a justified conditional ε if needed. At zero the model assumes exact screening. Keep the plan and shot records separately controlled and compare the expected schedule against independent physical records. A valid file format cannot certify the experiment.
