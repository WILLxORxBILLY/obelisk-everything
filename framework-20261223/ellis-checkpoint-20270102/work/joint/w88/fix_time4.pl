# fourth part of run 88: while there is room
my $new = <<'E';
- **If each layer is made by itself,** each depth can double the news at most, for any start. [Lean: `at_most_doubled`] But while there is room it does far less. Where an act touches nothing, all cancels. Let one start touch at most the part k of all starts. Then, as long as the starts in a thing are no more than 1/(2k), **all depths together make the news at most e² = 7.4 times as large.** [Lean: `Room.while_there_is_room`] That is as long as a past is small beside the start, and that is also when there is room (run 85).

So it does not matter for this whether a layer of time is an act or a depth. The framework session suggests: a depth, where nothing is supplied that breaks the symmetry. [Not checked by me]

| Each layer made by itself, 64 starts in a row | Depth 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|---|---|
| News, one start changed | 1.00 | 1.03 | 1.06 | 1.09 | 1.11 | 1.13 | 1.15 | 1.17 |
| **News, a slow wave** | **1.00** | **1.00** | **1.00** | **1.00** | **1.00** | **1.00** | **1.00** | **1.00** |
| News, every other start | 1.00 | 1.00 | 1.00 | 0.99 | 0.99 | 0.98 | 0.97 | 0.96 |

[Program: `row.log`; the theorem covers depth 0 to 4 here]
E
s/- If each layer is made by itself, each depth can double the news, and not more\. But it also doubles the starts in each thing\. So counted in starts it is a line again\. \[Lean: `at_most_doubled`\]\n/$new/ or die 1;
s/The makers of each layer are no further apart than e\. And each beat/If the makers of a layer come from outside it, they are no further apart than e. If they come from the layer itself, nothing is put in, but the proof holds only while the past is small beside the start. And each beat/ or die 2;
s/the makers of each layer bring no more than small news, and each beat that the law allows can happen \|/makers from outside a layer bring no more than small news, the past is small beside the start, and each beat that the law allows can happen |/ or die 3;
s/`Shares\.lean`: 8, and `Carried\.lean`: 6\./`Shares.lean`: 8, `Room.lean`: 5, and `Carried.lean`: 6./ or die 4;
s/(\| `Shares\.lean`, `Shares\.log`, `readers\.mjs`, `readers\.log` \| Section 1: readers as shares \|\n)/$1| `Room.lean`, `Room.log`, `row.mjs`, `row.log` | Section 1: each layer made by itself, while there is room |\n/ or die 5;
