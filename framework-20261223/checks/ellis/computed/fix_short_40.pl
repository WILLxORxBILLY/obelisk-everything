# Turns SHORT.md (00342c45) into the next one: perl -0pi fix_short_40.pl SHORT.md
s{And by the thirty-second to fifty-fifth runs \((.*?)`EDGE\.md`\)}{And by the thirty-second to fifty-sixth runs ($1`EDGE.md`, `LOSS.md`)};
s{\*\*The question to force now is: is what falls past the edge of a black hole lost\?\*\* There it acts only a finite number of times, and nothing of it comes back\. But items are kept \(55\)\.}{**The question to force now is: does the edge of a black hole shine, and what would that cost?** What falls in is not lost, and the hole stays for good, since nothing here makes it shine (56).};
s{\| \| \| 55 \| `EDGE\.md` \|}{| | | 55 | `EDGE.md` |\n| | | 56 | `LOSS.md` |};
