# A forced prefix raises the floor to 2.891205751223328…

Same [contract](../discovery-budget/BREAK.md), same original [comparison, charge and other](../discovery-37/roots.py). [Exact price vector](evidence/quick.out) · [iteration](evidence/quick.log) · [search](quick.cpp) · [kernel](speed.h). This is a lower bound on the uniform long-run mean for **every** warm 24-operation policy.

Follow the [absence adversary](../discovery-joint/ADVERSARY.md) to the first hit. It needs 19 readings on this trial. Two turns after that first hit are compulsory by the [two-frame lemma](../discovery-joint/TWO.md). So the first three moves must cover all 270 supports, even if the player skips some tests. An invisible support would still allow a miss. There are only [268 such words](evidence/profile.log) across 89 warm representatives.

Fix this word. Every support invisible at earlier stops follows the same policy to its first visible frame on the word. At that frame give it the complete signed readings, then grant all future readings free. Allow all 4,104 candidate exits, unlimited movement, and independent choices in each observation class. This simulates even a player who skips a possible hit. Its first visible stop need not coincide with its first actual hit. Minimize the sum over the resulting disjoint groups including the prefix movement, then over words. No continuation after the first visibility is tied to the word.

## Removing the finite horizon

Every support sees either zero or two grades per chart (count on the historical chart and transport). After revealing the pair the remaining group has at most six supports. A visible grade outside the known span with nonempty hit set gives an immediate split, summing both branches in support units by [character extension](../discovery-recursion/STATE.md). Remaining states pay one turn per support. For each residual support set and span of rank at least two, solve over all 12,096 charts at once. At zero endpoint bias the first informative charts are sources and reverse shortest paths give the integer minimum d at every chart. The positive edge length is group size n. Informative transitions reduce the set or increase rank, so those source values are already available.

For any bias of spread less than one, the value lies between d + n min(b) and d + n max(b). Moving to a chart with d' ≥ d is strictly dominated. Thus evaluate only strictly descending edges for the bias expression. The final exact solution verifies the spread hypothesis (0.767467 rounded up) and every unrestricted parking inequality. Even a candidate during policy iteration outside this interval cannot invalidate the final checked fixed point. For rank below two the input groups are visible and are immediately split. The code also permits search up to an attained zero-price mean plus two before the next informative stop, enough by the same interval argument.

The [old rational policy iteration](../discovery-budget/exchange.cpp) checks equality for this relaxation on every orbit. Summing the conditional lower inequalities cancels intermediate prices. Only a bounded boundary term and one cold trial remain. No search cutoff on a real controller enters the proof.

## Reproduction

Use the environment and preparation from [the parent replay](../discovery-budget/verify.sh). With OUT pointing at the prepared directory containing input and possible.ids, run `bash go.sh quick` here. Compare quick.out and quick.log to evidence. The ledger includes two early input-path failures, the stopped per-residual search (reveal) and duplicate diagnostic (diag), plus the completed table solver (quick). Timings include compilation. The stronger constraints on paid branches are still open at this checkpoint.
