# What the original turn bank can move and measure

[Report 27](../README.md) · [Contract.obl](Contract.obl) · [Executed profiles](physical.py) · [Checks](physical.log) · [Native](native.log) · [Independent](independent.log)

## 1. Four delayed slides in two total turns

Use the [prescribed installation](../../prepare/install.py) with its existing listeners. Write $e_j$ for leaves, $\ell_j$ for their probes, $c$ for the active centre, $s$ for the [chronological sign bit](../../cycle/winner.txt), $S$ for advancing its argument and $N=I+S$ over the binary field. Address bit zero is the sum of leaf bits at 0, 3, 6. At phase $i$ the raw code stores $s_i,\ldots,s_{i+8}$. Its bits 2, 4, 6, 8 are leaf bits 1, 3, 5, 11. The second added silent leaf, number 13, carries $N^{10}s$. Thus
$$
 I+S^4+S^6+S^{10}=N^6+N^8+N^{10}
   =S^2+S^4+S^6+S^8+N^{10}.
$$
This gives an actual comparison expression for the [four-slide control](../../triangle/Transport.md). Set
$$
 f=\ell_1+\ell_3+\ell_5+\ell_{11}+\ell_{13},\qquad
 m=e_9,\quad d=e_6+e_9,\quad k=\ell_0+\ell_3+\ell_6 .
$$
On these profiles $B(m,x)$ is one on every active word and zero on the inert summand. The displacement $d$ is silent against every input and changes exactly address bit zero, read by $k$. Each $a$ in $\{f,f+m,m\}$ is silent on $d$. Therefore by [F18](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md)
$$
 T_{a+d}T_a x=x+B(a,x)d .
$$
All three operations preserve the phase and private coordinates. The first realizes the four slides with restored phase. The second toggles on the complementary active subset. The third changes every active address. They fix all flats. Two total turns are minimal for each nontrivial boundary displacement. A single turn would have to use actor $d$ on a moved input, where it misses. These are fixed words with permission to use the named listeners. Intermediates can leave the packet.

There is a real cost to the preparation assumption. At every address the raw codes $0,2,4,6$ at phases $249,247,233,422$ have initial profiles summing to zero. Their first three requested slot bits are zero but the offset-ten bits are $0,0,0,1$. A fixed word of total turns on one unprepared target preserves the cancellation, even with a common auxiliary start. Its output cannot have the requested address change. Every even cancellation among distinct words needs at least four terms. Dropping listener 13 in the displayed construction fails on 96 phases per address. The final five native judgments test this plane, with the offset-ten column supplied as the question and checked separately against the trace.

## 2. A joint comparison can read the two missing parameters

Run the first two commands successively at the same phase. Record the change in address on each, or ask for their product through the third command. As in the December convention, assign each flat its original sign on each signed comparison. Let $X,Y$ denote the two signs. On active words they are opposite and on each flat both equal its sign. Thus for **any** law
$$
 \alpha=(1-E[XY])/2,\qquad d_{\rm flat}=E[(X+Y)/2].
$$
The activity bit is exactly the XOR of the two terminal address readings from a common origin. A single command with the initial address can still conflate an inactive start with an active miss. The joint response is available by explicit operations. Neither its average nor a prescribed value for it follows from an actuation.

The native model uses the three actual hyperbolic pairs $(f,e_{13}),(m,c),(d,k)$. Orthogonal projection in the alternating pairing retains their comparisons. It commutes with all the indicated turns because the actors lie in the span. There are nine projected starts, one inert zero and eight active combinations of initial sign, four-slide bit and initial address bit. Each active combination occurs on 512 words. The original 286 flat names and their signs remain separate external observations. The program uses zero only for their common active projection.

The [replay](physical.py) checks the input digests, embedding, projection multiplicities, all 4,096 executions of the [527-turn advance](../../cycle/native/words.json), each constituent sign slide, compositions, direct controls and inverse. It also evaluates two positive laws constant on the active block and separately on the two flat sign classes. The pairs $(\alpha,d_{\rm flat})$ are $(4/147,6/7)$ and $(12/961,22/31)$. Their active responses balance at every delay for both complementary comparisons, and $3(d_{\rm flat}^2+\alpha)^2=64\alpha$ for both. These checks use explicitly supplied weights after evaluating the actions.

## 3. Even a larger fixed linear bank cannot cross this boundary

Consider any arrangement retaining the actual active profiles in their summand and 286 distinct inactive profiles in a complementary summand. The latter need no specific internal encoding. Suppose a fixed invertible linear map takes the entire packet to itself. This permits even words that leave the packet at intermediate steps and arbitrarily mix the summands there.

Join two distinct boundary points if their sum occurs for another unordered pair of distinct points. An invertible linear map of the packet preserves this graph. All 4,096 active points form a clique. Indeed, translating both endpoints by each of the eight address offsets preserves the sum and gives at least four unordered pairs, since at most two translations give any one pair. This holds on the raw and the prescribed prepared boundary. In contrast, a mixed sum cannot occur on two active or two inactive points. Its active marker $B(m,\cdot)$ equals one. Among mixed pairs the two projections determine the two endpoints. Thus there is no mixed edge.

Consequently **any fixed linear word moving even one active point to the inactive block must move all 4,096 there**. With 286 possible destinations this is impossible. The size bound is sharp in the enlarged class allowing a choice of complementary block and all fixed linear isometries. Take an orthogonal duplicate of the separated active space with a copy of each active state and interchange the two spaces. The exchange is an isometry, hence implementable with the [full total-turn bank](../../action/Control.md#5-the-actual-fixed-word-construction). This enlarged experiment changes the inactive representation and capacity. The proof gives no such permission for the packet. Externally controlled selection, a retained auxiliary output or a nonlinear map of several live profiles changes the linearity or boundary hypothesis.

Run `bash verify.sh` in this directory, or `bash verify.sh --full` after [native preparation](../../native/README.md#reproducing-the-checks). The historical evaluator checks 44 judgments, and reversing any one fails at exactly that index. The independent evaluator agrees on all 44 without skips. Archival certification exits 2 at a missing `StandardComplexity` import. Lean accepts the scratch certificate omitting just that unused import. These finite checks support the expressions and boundary inputs. The general graph argument and law identities above are written proofs.

## 4. The three-output record

The last twelve judgments implement [the new grouping](../Three.md) on its complete local input set. Write $F$ for membership in the chosen flat set, $E$ for membership in the chosen addresses and $Y$ for the minus answer. The two membership flags are disjoint. The three outputs are encoded by
$$
 (F+EY,\ \ Y+FY+EY)
$$
over binary addition. They indicate the mixed cell and the outside minus cell respectively. Two zero bits mean outside plus. Each of the six admissible input triples is attained on the edge settings. The flat-only settings use the same expression with $E=0$. The two products are sufficient and necessary on these inputs with these columns under the native build contract. The tests also reverse the cover claims. The retained name supplies the two membership tests by finite grouping. No operation on the private phase or random choice of setting is used. The output generally forgets both name and answer, so physical reversibility would require keeping other data.
