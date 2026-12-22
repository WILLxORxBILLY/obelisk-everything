# The cost of a promise about the next encounter

The earlier edition asked how quickly an investigator could answer, leave two contacts ready or put the original table back. The stronger question asks whether **one public investigation can do all three on their respective deadlines**. It can in the original case. Changing one promised contact destroys that conclusion.

For task 85 the same plan answers after two requests, makes contacts 1 and 2 available by request three, and restores every comparison by request six. Ask instead that contact 3 be ready. Now there are exactly two best schedules. They have worst-case deadlines **(2,4,6)** and **(3,3,6)** in the order answer, handoff, restoration. Combining their best coordinates gives (2,3,6), which is impossible for this contact.

Task 82 exposes a different incompatibility. Both policies answer on request four. Promising contact 3 by six costs twelve through restoration. Allowing the handoff at seven cuts restoration to nine. A one-request grace period saves three requests on the complete job.

[All schedules](fronts.json) · [Second solver](independent.py) · [Program receipts](duty.json) · [Earlier model](../GrandFinal/Inquiry.md)

## The exact contract

Here task numbers index [the 96 menus](../obl-final-20261220/public.json). The session register has a separate numbering system. Use five positions and the symmetric zero-diagonal comparison table from the original 96 menus. A world is the ten upper-triangle entries in lexicographic order, encoded least significant first. The target q is the original entry at (0,3). Request j reads entry (j,j+1). On zero it is idle. On one the two comparisons of each outside position to this pair transform by

$$ (u,v)\mapsto(u+v,u)\mapsto(v,u+v)\mapsto(u,v) $$

over the binary field. The tested entry stays fixed. Three repetitions return the table. Every enabled step can therefore be reversed with two enabled steps.

The controller chooses from public history alone. Equal answers require identical public histories, including the moment of handoff and the moment of stopping. The complete history must recover q. The handoff is an inspection point after the answer. Every requested contact in a specified set must be positive there. The recipient does not alter the table at that point. An intervention by the recipient would require quantifying over another menu of continuations. Restoration is entrywise for every original world. The retained occurrence and its costs survive.

## Exact composition theorem

Take an ordered tuple of the possible worlds. A common step has reply one on every row. A reply constantly zero can be deleted because it leaves every world unchanged. Let d be shortest directed distance on this common-step graph. The empty path costs zero. Restricting to a branch keeps the original order of its worlds.

**Claim.** For a nonconstant Boolean target, every undominated deadline triple is obtained as follows.

1. Reach a tuple X from the initial tuple W by a shortest common path. Take a request whose reply is q or its complement. Put $a=d(W,X)+1$.
2. Let $Y_b$ be the resulting tuple on reply b and $W_b$ the same rows of W. Choose a reachable ready tuple $Z_b$ for each b. Put $s_b=d(Y_b,Z_b)$ and $r_b=d(Z_b,W_b)$.
3. Keep the componentwise undominated vectors

$$ \left(a,\quad a+\max_b s_b,\quad a+\max_b (s_b+r_b)\right). $$

**Proof.** Each prefix is a function of q by projection. Before the first nonconstant reply all worlds follow the same commands. The first varying Boolean reply must separate the two q classes exactly. Every later reply is constant within its branch. Removing idle steps leaves the three segments above. For fixed endpoints, shortening any segment can only improve its deadlines. The public controller can remember its own branch and select the corresponding paths, attaining the vector. The inverse-step property ensures every reachable ready tuple can return to its original rows. Taking maxima after adding each branch’s two costs matters because the worst handoff and worst recovery can come from different branches.

## Witnesses you can run

The word 12 means ask contact 1, then 2. The slash marks handoff. A dash means no requests. Branches use the actual last reply.

|Task|Contacts|Answer, handoff, return|Prefix|Reply 0|Reply 1|Flip reply to get q|
|---|---|---|---|---|---|---|
|[82](native/Duty82M8P110.obl)|3|(4, 6, 12)|0221|2 / 00|12 / 221002|no|
|[82](native/Duty82M8P111.obl)|3|(4, 7, 9)|0221|2 / 00|112 / 00|no|
|[85](native/Duty85M6P127.obl)|1 and 2|(2, 3, 6)|12|1 / 1|– / 2211|yes|
|[85](native/Duty85M8P128.obl)|3|(2, 4, 6)|12|– / 11|22 / 11|yes|
|[85](native/Duty85M8P129.obl)|3|(3, 3, 6)|112|– / 1|– / 221|no|

## Exhaustion and scope

Of 96 menus times 16 subsets of the four contacts, 226 combinations are feasible. In 223 there is a single undominated cost triple. Three have two. The third conflict is task 82 with both contacts 2 and 3, with the same costs as contact 3 alone. Twenty-six menus admit the answer with restoration. Thirteen admit the central pair at handoff. Six admit all four contacts simultaneously.

The [ordered-world solver](continuation.py) constructs the graph explicitly. The [column solver](independent.py) propagates bit masks and computes return distances on reversed edges. They agree on the [entire set](independent.json). The [native emitter](proof.py) checks the answer, both history implications, the handoff predicates on both branches and all ten restored entries. It uses the pinned executable and existing operations. The 229 witnesses pass 3,731 judgments. Host search establishes exhaustion under the given contract.

## Let the other participant act

Now give a receiver a real choice at the handoff. They can do nothing or once use any one of the promised contacts. The investigator then restores the original table. Count only the investigator's requests. The recipient can spend one more. Treat the receiver's choice as an external input, independent of the hidden world. At fixed answer and authorized receipt every public recovery command, reply and stopping point must coincide. Revealing the recipient's action can itself be a cost. No timing channel or private measurement is available.

For task 85 with contacts 1 and 2 the optimal deadlines become **(2,3,7)**. Take prefix 12. Its last reply is the complement of q. If the last reply is zero, ask 1 again before handoff. After handoff use the following words.

|Last reply|[Idle](native/Use85M6P136A0.obl)|[Use 1](native/Use85M6P136A1.obl)|[Use 2](native/Use85M6P136A2.obl)|
|---|---|---|---|
|0|1|–|221|
|1|2211|21212|211|

The five commands in the second row's middle cell follow the prefix of length two. This is the worst branch. Seeing a contact and being permitted to use it lead to different exact prices.

## What must be recorded about someone else's action

Fix a branch b. Let X index original worlds on the branch and S the table states. For each permitted receiver choice u, including idle, let $P_u:X\to S$ assign its resulting table to each original world. A receipt $L_b(u)$ is available to the restoring investigator. It may depend on the already known answer branch.

**Theorem.** Suppose each choice separately admits an approved injective return operation, and a fixed receipt must be followed by a common recovery operation. Then a receipt suffices exactly when

$$ L_b(u)=L_b(v)\quad\Longrightarrow\quad P_u=P_v. $$

The minimum common alphabet across branches for this handoff is $\max_b |\{P_u:u\text{ allowed on }b\}|$. If a physical receipt must use the same code independently of b, take the classes of the joint vector of effects across branches instead.

**Proof.** Equal receipts select one operation g. For each original world x the two returns must satisfy $g(P_u(x))=W(x)=g(P_v(x))$. Injectivity gives equality for every x. Conversely choose one representative per attained receipt and use its approved return for all choices in that class. Identical ordered tables give identical recovery replies, commands and results. Number the distinct effects separately within each branch to attain the bound. Each request here is a permutation, so the common recovery word is injective. An individual return exists by undoing the recipient's move and then unwinding the earlier word. [General Lean proof](Receipt.lean) · [Axioms used](lean/Receipt.log)

This is the joint-record law with the future recovery map supplying the answer that must be distinguished. It also explains a boundary. If a reset can send two different states to the same original, injectivity fails. A one-world device with a constant reset then needs no receipt. If a later observation is permitted to distinguish the actions, that observation also carries information and must be counted.

**Hidden action.** With only one receipt, each available action must leave every row fixed because idle is available. For a positive pair this requires $(u+v,u)=(u,v)$ against every outside position. It forces $v=0$ and then $u=0$. Each positive offered pair must be isolated. Two adjacent positive contacts share a position, so they can never pass this test. The adjacent-pair obstruction holds beyond the 96 menus. An isolated pair on its own is a counterexample to a universal claim that every action must leave a distinct trace.

**Exhaustive check.** Replace the return distance at each handoff by the maximum return distance after any permitted choice, including idle. The receiver must be able to choose after arrival. Minimizing separately for the different choices would grant the investigator advance knowledge. Both [direct search](agency.py) and [independent column search](recipient.py) find 226 feasible task and menu pairs, 238 undominated schedules and the following sharp receipt sizes even when the choice of handoff is optimized.

|Offered contacts|Feasible pairs|Minimum receipt symbols including idle|Fixed bits|
|---:|---:|---:|---:|
|0|26|1|0|
|1|76|2|1|
|2|81|3|2|
|3|37|4|2|
|4|6|5|3|

Each entry here charges the maximum across reachable branches of a policy. The equality with the number of permitted choices is a property of this bank. Only the empty offers survive with the action entirely hidden. The [native checks](actproof.py) specialize the policy to each allowed external input, giving [624 programs and 10,572 judgments](use.json). The [costs and policies](visible.json), [size search](labels.json) and [independent check](receiver-audit.json) expose all calculations. The search and the choice among policies stay outside the native rules. The action is supplied. No independent discovery or autonomous initiation follows from this result.

## A single native expression

[Receiver85.obl](native/Receiver85.obl) puts every original world alongside all three receiver choices, making 24 cases. The guards for return depend only on the observed split and the two receipt bits. At a scheduled slot the table update is gated by its active predicate using `other` and `change`. Inactive gates have no table effect and their masked replies vanish. The seven-request bound counts enabled requests. It is not the count of Boolean gates or the runtime of the interpreter.

The [23 judgments](policy.json) test both pre-handoff implications, readiness, answer decoding, all ten returned entries, the two implications between the complete public transcript and (q, choice), and failures with the receipt discarded or coarsened. There are exactly three ways to partition three labels into two nonempty parts. Testing each of the three singleton indicators covers them all. [Emitter](policy.py)

## Two more bits after the device is lost

A receipt identifies an action class. It does not specify which world the investigator was in. Task 85 has four possibilities per answer. For each fixed choice the physical transformations are injective, so all four remain distinct. With (q, choice) retained, **two additional private bits** are necessary and sufficient to recover the exact table if the device disappears. If only q is retained and both the original and immediately affected tables must be recovered, each of the four original rows has three different effects. There are twelve pairs, requiring four bits. The effect receipt and the private index address different failures.

We can acquire those two bits from private contacts and put the table back at the same time. Fix the handoff policy above. The diagnostic word is chosen from the public last bit and recipient choice. Keep its replies private. The word must both distinguish the four branch rows and return every row to its own initial table. The minimum lengths **after the action** are as follows.

|Last reply|Wait|Use 1|Use 2|
|---|---:|---:|---:|
|0|[16](native/Diagnose0.obl)|[18](native/Diagnose1.obl)|[17](native/Diagnose2.obl)|
|1|[12](native/Diagnose3.obl)|[11](native/Diagnose4.obl)|[12](native/Diagnose5.obl)|

**Why the search proves minimality.** At each candidate length n, split the word in two. Enumerate the first half forward and the second backward from the required original tuple. Backward steps apply the forward step twice and read the same tested bit. At fixed depth, identical ordered tuples and identical partitions of rows by replies can be merged. A join works exactly when the two middle tuples agree and the intersection of their two equality relations is the identity. Every legal word has this split. Conversely a matching split constructs a legal word. Search in increasing n. The two-bit record stores the four labels only after the diagnostic is finished. It is a storage minimum, with no claim of two-bit workspace during acquisition.

The [search](diagnose.py) produces [words and reply rows](diagnostics.json). The [six programs](diagnostic-runs.json) compute their replies, decode two bits, and verify recovery and ten returned entries. The worst investigator total for this fixed, nonadaptive private recovery is 3 + 18 = 21 requests. If the replies were visible the diagnostic itself would identify the world, violating the original disclosure contract. This is a different operating mode. The result neither grants access to private probes nor guarantees recovery after a loss that occurs before those probes.

An [independent check](certdiag.py) works directly with the ten bit columns and a six-bit set of separated row pairs. Every shorter word also splits within the two tested depth limits. The [second calculation](diagnostic-audit.json) reproduces all six minima.
