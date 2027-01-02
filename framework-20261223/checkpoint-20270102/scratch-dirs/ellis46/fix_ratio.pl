# Turns the first RATIO.md (942e8f19) into the second one: perl -0pi fix_ratio.pl RATIO.md
s{Nothing in the repository was changed\.\n}{Nothing in the repository was changed. Corrected the same day, after a review and by `TICK.md`: sections 1, 2, 3, 5, 6 and 8.\n};
s{It cuts the edge into two, and both have the same gap\.}{It cuts the edge into two, and both have the same gap. (It also makes new edges. They lie inside an old cell or an old face, and there the angles add up to a full turn. So they have no gap.)};
s{(So all that is held there counts 1 − F times: matter, and also what is in the lengths\. \[Mine\])}{$1 (`TICK.md`: this need not be read in. It is the area of a strip.) Physics has this too. In Einstein's law, for a space at rest, the pace of clocks stands before the whole store of the lengths. And that all that is held goes at one pace, also what gravity itself holds, is a form of what is called the strong equivalence principle.};
s{(The test: a closed net of 162 cells, 27 places and 189 edges)\.}{$1 (cubes cut in the way of Freudenthal and Kuhn).};
s{(Then the two do not go at one pace, and γ is not 1\.)}{$1 In the theory of Brans and Dicke γ = (1 + ω)/(2 + ω), and ω must be above 40,000 (Will 2014).};
s{\| One pace for all \| from the reading of time as acts \(`CLOCK\.md`\)\. \[Mine\] \|}{| One pace for all | from the reading of time as acts (`CLOCK.md`). [Mine] It follows, if a tick is an edge (`TICK.md`) |};
s{(\*\*So the question to force is: is a tick just one more edge\?\*\*)}{$1 (`TICK.md`: yes, with the opposite sign.)};
