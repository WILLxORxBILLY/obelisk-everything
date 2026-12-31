# The two-lag release and the price of one source sweep

[Inputs](pins.tsv) · [Ordered samples](phases.csv) · [Census](audit.log) · [Native example](Tag.obl)

[Audit](audit.py) executes the pinned 527-actuator word by integer F18 arithmetic on each of eight supplied 535-bit starts. All 512 full states on each orbit are distinct. Both complete forward closure and literal reverse traversal restore the start. All 4,382 historical rows including 286 inactive flats agree with [the old partition](input/partition1.csv) and [Entropy 36](../peers/entropy/Bridge.md). The counted mass is 150,528 with either sign mean 6/7. This external source arithmetic is separate from the unchanged native processor, whose scalar installation cannot directly supply 535 independent basis pins.

## Reusing actual samples

Take one private centre tap per position and keep the 512 samples. Assemble each profile in lag order 0,4,2,8,6,10 and append 1,3 at eight. Charge 512 tap writes and, for direct bit-to-axis assembly per rank r, 512r axis choices and 512(r−1) XORs plus offset wiring, placement, fanout and later clearing or retention. On a ring of N distinct states with compulsory visits and exact return by whole blocks, a closed walk of L steps visits at most L distinct points. N forward steps attain the bound. Requiring literal inverse history instead takes at least N−1 steps before undo, attained by a single path and its inverse. These cost 269,824 and 538,594 turns per active address respectively, versus 5,396,480 for independent ten-block excursions and return at every start. Multiply by eight for all actual addresses. Flats have no contacts. Numerical reuse of identical values attests no new visit.

Count 527 installed masks each with 535-bit direct description, live start, centre, reader wiring, order and tap memory. An axis-only builder needs at most weight minus one XOR per nonzero mask. Entropy 24 charges 258 distinct Boolean products for the uniform arbitrary raw-word loader plus physical placement. These trials take already prepared starts. They establish no free new installation.

## Sharp private recovery under delayed fairness

Let X denote the six-bit input and t=(a,b,c,d)=(X0+X1,X2,X3,X4+X5) its tag in binary arithmetic. Every tag has four possible X. Give an observer a deterministic public label of the initial tag and the original name only. Recover X privately with no later source access. Require equal four-slide sign masses separately at each of k consecutive lags starting now, in every public cell. This need not imply joint independence across future answers.

| Tests | Nonempty balanced subsets | Minimum private alternatives | Fixed bits |
|---|---:|---:|---:|
| 1 | 1057 | 16 | 4 |
| 2 | 77 | 16 | 4 |
| 3 | 3 | 48 | 6 |
| 4 | 3 | 48 | 6 |
| 5 or more | 1 | 64 | 6 |

For each tag compute its vector of signed sums at the tested lags, with the true phase multiplicities. A cell is fair exactly when its total vector vanishes. A cell of j tags requires 4j private alternatives by injective recovery. Reusing an index alphabet within each public cell attains this price. The audit exhausts the 65,535 nonempty subsets by removing each subset's least bit and adding its vector. At the first test tag zero fits no balanced cell of size below four. At the second every balanced cell has at least four tags. Recursing on the least unassigned tag gives a unique partition attaining four per cell. This also attains the first test. For three and four tests only the whole set and the split {0,5,11,14} versus its complement survive. The fifth removes that split.

| Label | Tags | Phases | Signed excess at lags 0,1,2 |
|---|---|---:|---|
| 0 | 0,2,7,12 | 122 | 0,0,26 |
| 1 | 3,5,9,15 | 120 | 0,0,−4 |
| 2 | 6,8,10,13 | 134 | 0,0,−18 |
| 3 | 1,4,11,14 | 136 | 0,0,−4 |

Release the two bits C=a+c+c(a+b+d) and B=a+c+d+bC as integer C+2B. Retain b,c,X0,X4 privately. Decode W=B+bC, U=C+c(W+c+b), a=U+c, d=W+U. Indeed W=a+c+d and U=a+c. Hence the code permutes all 64 states. At least two AND gates are necessary for the two public bits in a Boolean XOR-plus-AND circuit from the tag. With one gate some nonzero linear combination cancels its output, yielding a nonconstant affine question since all four labels occur. No such release survives both tests, by the 15 checked masks.

[Native example](Tag.obl) uses ten axes and one actual input. It prepares five actors, lifts, extracts all six bits by comparison, encodes, reverses the lift, checks the full return and independently decodes from the record alone. The 60 assignments include 10 turns, 16 comparisons, 28 XORs, 4 changes (two encode plus two decode), 1 covers and one diagnostic packet. No produce calls. [Codec](codec.py) checks every input and 64 inverted judgments. Diagnostic fields must stay private. The code does not clear the interpreter environment.

## Expiry and refusal

This release expires before age two. An observer cannot forget a public value merely because a register expires. The source service may still be valid. Readers 15 and 60 are separately fair now but together reveal 51 by XOR. Reader 51 is the four-slide bit, reader 1 the isolated sign. The unit product is X on either frame and proves no source association.

Damaging the first return by clearing its tag passes exactly on tag zero. Across independent starts 28 passes are positive, and 484 refusals split 228 versus 256. Normalized surviving area is 1−28²/(512×28)−28²/(512×484)=114/121. In one episode starting at phase zero the first damaged request terminally refuses. Later members of the census require independent trials. Dropping refusals changes the measure.

Run here using Python 3.12, assertions and the original executable.

~~~sh
python3 -B audit.py | diff -u audit.log -
python3 -B codec.py "$exe" | diff -u native.log -
~~~
