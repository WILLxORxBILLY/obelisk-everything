# third part of run 88: readers as shares
open(my $f, '<', '/tmp/claude-0/s/918595366302/scratchpad/joint/w88/block.md') or die; my $b; { local $/; $b = <$f>; } close $f;
s/\*\*The register grows at each layer\. Does this still hold\?\*\*.*?(?=\n## 2\. Time)/$b/s or die 1;
s/\*\*From a finite start this holds though things are made without end\*\* \| \[Lean: `acts_never_grow`, `Carried\.beat`; \.obl: G15\]/**And while things are made without end, news on links grows at most like a line, never by a factor. For any start** | [Lean: `acts_never_grow`, `Shares.no_factor`; .obl: G15]/ or die 2;
s/the start is finite and its register is full, and the numbers on the links are readings of what their ends mean \|/the number on a link is the share of the readers that tell its ends apart, the makers of each layer bring no more than small news, and each beat that the law allows can happen |/ or die 3;
s/- `Time\.lean`: 8 main theorems, and `Carried\.lean`: 6\./- `Time.lean`: 8 main theorems, `Shares.lean`: 8, and `Carried.lean`: 6./ or die 4;
s/(\| `Carried\.lean`, `Carried\.log`, `full\.mjs`, `full\.log` \| Section 1: the growing register \|\n)/| `Shares.lean`, `Shares.log`, `readers.mjs`, `readers.log` | Section 1: readers as shares |\n| `Carried.lean`, `Carried.log`, `full.mjs`, `full.log` | Section 1: things and meanings from a finite start |\n/ or die 5;
s/(- \*\*Strong news\.\*\* All is to first order\.)/$1\n- **Room and a full register.** How long room lasts in three directions is not counted here. In the row of 16 it was gone after some hundreds of layers./ or die 6;
