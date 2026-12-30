# Turns MOVE.md (8ed21f1c) into the next one: perl -0pi fix_move.pl MOVE.md
s{Nothing in the repository was changed\.\n}{Nothing in the repository was changed. Corrected the same day, after a review: sections 2, 5, 8 and 10.\n};
s{(So a thing may be anywhere in a cell: one puts a place there\. \*\*Then its way can be changed by a little\.\*\*)}{$1 (On the net F is known only at the places. Between them I take it as smooth.)};
s{(It goes on in the same direction and as fast as before\. There is just one next place\. \[Lean: `one_next`\])}{$1 To move the tick of x₁ as well gives nothing new. That is standard, and not proved here.};
s{\*\*So two tests now hang on one thing: what the full rule, area × gap, says at the next power of F\.\*\* For smooth space it is Einstein's law, which gives 3\. On the net it is not shown\.}{**It comes down to one number.** I took a tick as long as 1 − F. Let it be 1 − F + bF². With b = 0 the orbit turns by 3.5 parts, and with b = ½ by 3, as in Einstein's law. [Program: 3.50 and 3.00; and by the usual formula: (2 + 2γ − β), with γ = 1 and β = b + ½] Nature has b = ½ to about one part in ten thousand. The same number is in the test with the neutron star: with b = 0 it would fall differently by about a fifth, and nature allows 2 parts in a million.

**So two tests hang on one number, and the full rule, area × gap, must give b = ½.** For smooth space it is Einstein's law, which does. On the net it is not shown.};
s{- The next power of F, and so Mercury and the neutron star\.}{- That b = ½, and so Mercury and the neutron star.};
s{(two sizes of orbit; both steps give the same to four digits\.)}{$1 The runs with b = ½ have steps of 20.};
