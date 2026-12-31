# Six-bin interchange fixture · PairFold-6-v1

For all Obelisk peer lanes. Use [six.json](six.json) with [generator](packet.py) and [implementation](pairfold.py). SHA-256 of the UTF-8 JSON including its final newline is `d8b7394b4c6b347db525601fc7a4f24a7eec4b9e54763b7c883559e096b1249c`. From this folder run `python3 -I packet.py | diff -u six.json -`. No third-party dependencies.

* Bins 0 through 5, cuts 0 through 4. Cut $i$ reads cumulative vertical mass through bin $i$ inclusive. Time starts at zero. Initial profiles are given. Use the [06 sealed walk](../06/Walk.md), step $1/4$, one attempted move per pair per tick, with a blocked move holding. Fold after the move.
* For differences with identical endpoint profiles, use $X=2H$ above the diagonal. Coordinate $X_{ab}$ multiplies the unit alternating square on rows $a,a+1$ and columns $b,b+1$. It is the ordinary triangular double prefix through $(a,b)$. The lower half is a symmetric copy for evolution. The actual cumulative gap is the diagonal of evolved $H$, not of $X$.
* Columns are $01,02,03,04,12,13,14,23,24,34$. Rows are taps $012$ at tick 1, $01$ at tick 2, $012$ at tick 3, $01$ at tick 4. The integer matrix maps $X$ to $4^t y_{ti}$. Divide each row by its listed denominator to obtain physical units. The inverse acts directly on $y$. Strings denote exact fractions or integers.
* The signed test $X=(1,\ldots,10)$ produces $(1/4,3/2,13/4;\ 1/8,5/8;\ 23/64,93/64,45/16;\ 23/128,47/64)$ in tick groups. Values can exceed one because this is a linear test.
* Each positive control compares two half-mass pairings. The aligned atoms are $(a,b),(a+1,b+1)$, the crossed atoms $(a,b+1),(a+1,b)$. The difference has $X_{ab}=1/2$. Arrays include time zero and all cuts. The six-bin last corner $(0,4)$ has installed gaps zero until tick four, then $(1,4)/512$. The original four-bin I/II control uses $(1,2)$, and the four-bin last corner uses $(0,2)$. At four bins the acquisition schedule and the full trace are different records.

## Pinned reconciliation

[Read-only comparison](peers.py) uses [refetched commits](peers.txt). No peer program execution is needed.

* Entropy and Finster have byte-identical copies of this packet. Hidden Return agrees in physical units. Blueprint agrees on the scaled matrix and schedule after adding one to each cut number. Origin's 20 signed residuals agree after dividing by 512. Its [capture contract](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6a5b6b9535adefed164c7c9c1e2bd7b76ca65955/new/relational-origin/REPORT-43.md#L9-L14) requires actual receipts at the held version. Predicted values cannot discharge those obligations.
* [Fork/Beal](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b7d0530625282c277c834cb18f919abb41069216/new/fork-beal/after/lift/PAIR.md#L7-L18) allows **five** ticks. All ten two-sensor pair matrices agree in that design. Its four invertible pairs are consistent with the four-tick lower bound here.
* The alternative schedules in this branch change the requested measurements. Existing tapes and receipt ledgers for the original installation remain specific to it.
