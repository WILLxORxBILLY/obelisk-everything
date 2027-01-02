**The register grows at each layer. Does this still hold?** The framework session and I both called this the weakest joint. It holds, **for any start, and no full register is needed.**

Know a layer by its shares: which part of its things means v. The next layer is made when makers act on those things. The number on a link is a share too: of all readers, which part tells its two ends apart? Now take two worlds, with and without some small news.

- One layer more adds no more news than its makers bring. [Lean: `Shares.layer_news`]
- So if the first layer and the makers of each layer are at most e apart, then after t layers all is at most (t + 1) e apart. **News can grow like a line, and never by a factor.** Any makers, other ones at each layer. [Lean: `at_most_a_line`, `no_factor`]
- A thing that means what nothing meant before brings no surprise. The number on its links changes by no more than the readers do. [Lean: `link_news`]
- If each layer is made by itself, each depth can double the news, and not more. But it also doubles the starts in each thing. So counted in starts it is a line again. [Lean: `at_most_doubled`]

Measured on a row of 16 starts, both ways of making: the news on links never went above 1.16 times the news in the starts, and then it fell. [Program: `readers.log`]

**Do the shares settle?** The framework session asked this. **Yes.** From the depth on at which each meaning is there, all meanings that acts carry into each other come to equal shares. [Lean: `settles`] Each such class keeps the part that it has from the starts. [Lean: `part_kept`]

**But then the readers forget all distance.** Once the shares are even, the number on a link stays the same when any act moves both its ends. [Lean: `even_forgets`] So a row leaves no trace in it:

| Readers that tell start 1 from start 1 + k | k = 1 | 2 | 3 | 4 | 6 | 8 | 12 |
|---|---|---|---|---|---|---|---|
| After 16 layers | 16 % | 13 % | 21 % | 27 % | 32 % | 33 % | 32 % |
| After 1,024 layers | 22 % | 38 % | 38 % | 38 % | 38 % | 38 % | 38 % |

[Program: `readers.log`, 16 starts in a row, layers made by the starts]

**So there is room only while the register is far from full.** When all is made that can be meant, all places are equally far from each other, but for next neighbours.

**A correction of my own.** In the second part of this run I closed the joint in another way: a finite start, and a register that is full. That is proved (`Carried.lean`): things are made without end, but from a finite start only finitely many meanings can ever be made, so news that is small on all of them stays small. But it had a price that I had not seen. A full register has time and no space. So that condition is out. The proof here does not use it. And `Carried.new_is_free`, that news on a new meaning can be anything, holds for any number one likes to put on meanings. It does not hold for shares of readers.

**What is put in:** the number on a link is the share of the readers that tell its ends apart. The makers of each layer are no further apart than e. And each beat that the law allows can also happen, so that no growing one can hide. For an endless start each finite stretch is treated by itself: the bounds do not name the number of meanings. [Mine]
