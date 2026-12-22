# Answer, leave ready, restore

In task 85 two shortest inquiries settle the same question while leaving different next requests available. This pass asks what it costs to leave both requests available or to put the original table back. **The exact worst-case depths are 2, 3 and 6.** The public transcript in each case discloses only the answer. The occurrence remains in the history even after a restoration.

## The model

A world is a symmetric binary comparison table on five ordered slots with zero diagonal. Its ten bits are the upper triangle in lexicographic order, least significant first. The observer knows eight possible initial tables and seeks the original comparison between positions 0 and 3. Request j tests positions j,j+1 and reports the bit. Zero leaves the pair in place. On one replace the pair of profiles $(x,y)$ by $(x+y,x)$ over the binary field, transporting comparisons.

If a third slot compares to the pair as $(u,v)$, a positive request changes this to $(u+v,u)$. This map cubed is identity. The tested bit stays fixed. Two further requests undo a positive request without new uncertainty about their replies. This relies on the specified guarded crossing. The involution on an individual target is a different operation.

Each decision depends only on public history. The true row is unavailable to the decision maker. History includes visible order, replies, branch and stopping. We charge one per request including restoration. Latency, hardware realization and the cost of obtaining the menu are outside this unit.

## The first informative reply

Let the required bit q be nonconstant on the menu. Any two worlds with equal q must give identical histories. Each prefix therefore depends only on q. Before the first varying reply, all decisions and replies are common. A varying binary reply then has only two possibilities, q or its complement. Every later reply must be constant within its branch.

Traverse the ordered tuple of possible worlds through common replies. For each allowed first split, traverse the two successor tuples separately through replies constant within each. Keep original row identities. Sorting the tuple could certify a permutation as a restoration.

For a prefix p ending with a clean split, write $d_b$ for the shortest common-reply path on branch b to the promised terminal condition. Then

$$D=\min_p\{|p|+\max(d_0,d_1)\}.$$

Necessity follows by cutting any successful policy at its first split. Sufficiency follows by joining that prefix to two shortest continuations. Reaching the same ordered tuple later with the same obligation cannot improve the shortest length. A common zero can be dropped since it changes nothing.

## The eight worlds

Task 85 uses 726, 1018, 760, 924, 946, 1016, 916 and 734. Contacts 1 and 2 both start positive. Calling 1 then 2 gives second bit b equal to the complement of q. Calling 2 then 1 gives q. The first order leaves contact 1 available on every row. The second guarantees contact 2.

|Promise|If b is zero|If b is one|Worst depth|
|---|---|---|---:|
|Answer|12|12|2|
|Answer and leave both ready|121|12|3|
|Answer and restore the original table|1211|122211|6|

Each string lists successive request indices. When b is zero the pair of readiness bits after 12 is (1,0). The nonadjacent comparison between slots 1 and 3 is one, so making request 1 again moves a positive comparison into the right adjacent slot. When b is one both are already ready. Neither two-step ordering guarantees both. For restoration, when b is zero the second request was idle. Two further 1 requests undo the first. Otherwise unwind both positive requests in reverse order. The [compiled restore policy](native/Restore85.obl) uses an equally optimal alternative, prefix 112 with continuations 1 and 221. [Both-ready circuit](native/Ready85.obl)

In world 726 orders 12 and 21 leave tables 885 and 404. Request 0 immediately distinguishes them. This is a concrete answer to the selection question. Promising a future contact can choose between two tied shortest plans. The next experiment can make historical order observable.

## Every public success in the 96-task bank

|Original menu|Tasks|Shortest answer|Shortest exact table restoration including answer|
|---|---:|---:|---:|
|Private intermediates insufficient|25|Unavailable|Unavailable|
|Solvable privately, answer-only public history impossible|45|Unavailable publicly|Unavailable publicly|
|Strict public success, short case|3|2|6|
|Strict public success, longer case|23|4|9|

The first two counts rely on the [private and public study](../obl-final-20261220/exposure.json). The new search reproduced all 26 strict successes and the common-prefix closure sizes for all 96. A four-step inquiry can always be undone here in at most twelve total steps. The sharp nine improves that bound. [Shortest words and branches](contact.json)

The [first solver](return_contact.py) works on ordered state tuples. An [independent bounded solver](audit.py) works directly on columns of bit masks and rejects one fewer step for each of the 26 restoration claims and the both-ready claim. It tests both branches without assuming the first solver's decomposition. The [native programs](contact-receipts.json) check branch replies, both transcript implications and the ten restored comparisons or two promised contacts. The host supplies the hypothetical menu and selects policies. The circuits compute the consequences.

**What is restored?** The table. The clock, the fact that the question was asked, the investigator's memory of the answer and consumed resources are outside that table. Requiring their return would change the task. Clearing the log would defeat the Observatory's duty to preserve an occurrence.
