def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **482. What lets a world of links keep a record? A thing that touches the border of a region. On a net of squares, of any size, three points of one colour will do: then there is a record, and the round is still a turn. But only one such thing for each net.** Step 478 ends there: links move by themselves on every net, but keep no record (Ellis's run 94), and a record needs a branch, which may turn a ring sign.
  - *Admissible.* The start things are the links of a net, and one thing f more, other to some of the links.
  - *Forced: f leaves all ring signs alone just where it touches a border* (`crossings`). That is, where it is other to the links with one end in a region S and one outside, and to no others. For a closed way crosses a border an even number of times. [Lean, every net and region] And the other way round: cross a link that f is other to, and change the colour. If f is silent to each ring that fits everywhere, and the colours are the region. [Known: cuts and cycles; counted for seven nets, `checks/RegionScan.py`] f tells the border, and not which side of it is the region (the Lincoln session). A link is the case of a region of two points. So a start thing can be seen as a region, and two are other where they share an odd number of points.
  - *On nets without odd rings nothing else helps.* Of 299 ways to add f to a row, to squares and to a ring of six, 86 leave the round a turn, and all are borders. 16 let a record be kept as well, and all have three points or more on each side. [`checks/RegionScan.py`]
  - *My first wording was too strong.* I had it for all nets. In a ring of five 11 things that are no border give a turn and a record, for an odd ring does no harm (step 474). So: f has to leave the even rings alone.
  - *Forced: points of one colour are enough* (`same_colour`). Take a net without odd rings, as squares have it, and colour the points like a chess board. Let all points of S have one colour. A way from one to another has an even number of links, so with f it makes an odd ring. So there is no even ring with f in it, the even rings are those of the links, and these are silent to all. Then the round is a turn, for every size of the net and of S. [Lean for the two parts; joined on paper, with step 474's argument] Counted: three points of one colour in nets of 2 by 4, 3 by 3 and 2 by 5 points, 42 of 42, and 8 of 8 tried in 3 by 4. Three points of two colours, no two linked: 0 of 30. [`checks/RegionScan.py`]
  - *And then a record can be kept:* in 8 of 8 in the net of 2 by 4 points. [Same program; `.obl`: `checks/obl/s482_region.obl`, two squares and such a thing, 11 judgments, each flipped is refused]
  - *So it goes on without end.* A net of squares, as large as one likes, with one thing that touches the border of three points of one colour, anywhere in it: all ring signs are facts, the world moves by itself by turns, and a record can be kept.
  - *But just one.* Two such things in one net, 28 pairs in the net of 2 by 4 points: no round is a turn. There is then an even ring that goes through both, and the third point of each can turn its sign. So nets with many records are not had in this way.
  - *A reading.* A record in such a world is no thing at a place. It belongs to a border: what has gone across it, by odd and even. [Mine] Billy, Dec 10: "ports and knots on the boundary that more than one agent happen to wire into simultaneously" (Gemini PDF, p. 216, as found by a reader of this session, not opened by me).
  - *What is put in.* The net and its links, f, and what step 478 puts in.
  - *What it does not say.* Why there is such a thing f. How a world has many records: with borders of another kind, or in nets that hang together by single links, or not at all with one round for all. That is the next question.

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
c=r(c,"Whether the 21 go on to nets without end, with places and records in them. That is the next question.","Whether the 21 go on to nets without end, with places and records in them. (Step 482: yes, with one thing that touches a border, and not with two.)")
c=r(c,"  - *What is put in.* That each pair of others counts both orders, whatever the others do.","  - *Looked at from outside* (the Lincoln session, by matrices, Jan 2). For a square the sign that wins is the one for which the four, one after the other round the ring, make -1. In physics that is a flux of π, and it is the one of Lieb's theorem, which gets it from the lowest energy. That is a match and no proof. And that each pair counts both orders, whatever the others do, need not be put in under P2: a law for two reads just the two, and both [u, v] and [v, u] are made.\n  - *What is put in.* That each pair of others counts both orders, whatever the others do (or P2).")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-482\tIn a world of links one more thing leaves all ring signs alone just where it touches the border of a region; if all points of the region have one colour, in a net without odd rings of any size, the round stays a turn, and with three such points a record can be kept; two such things in one net do not do it\tchecks/Region.lean (crossings, same_colour); checks/RegionScan.py; checks/obl/s482_region.obl\tLean, Mathlib, for the two parts, every net and region; seven nets with every way to add a thing; all regions of three points in three nets of squares; .obl, 11 judgments, each flipped is refused\tthe net, its links and the thing that touches the border, and what step 478 puts in; that the two parts give a turn for every size is joined on paper; that a record can be kept is counted for 8 regions; worlds with many records are open"
i=[i for i,x in enumerate(t) if x.startswith('step-478\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
s=r(s,"- **Open:** do these 21 go on to nets without end.","- **Nets without end with a record:** step 482.")
open('SHARED.md','w',encoding='utf8').write(s+'''

## A record belongs to a border (Jan 2, Pusey session, step 482)

- **One more thing in a world of links leaves all ring signs alone just where it touches the border of a region** (`checks/Region.lean`, `crossings`).
- **Three points of one colour, as on a chess board, will do:** the round stays a turn and a record can be kept, in a net of squares of any size (`same_colour`; `checks/RegionScan.py`).
- **Only one such thing for each net:** with two, 0 of 28.
- **Open:** worlds with many records.
''')
p='checks/obl/README.md'; s=open(p,encoding='utf8').read(); i=s.index('| `s478_square.obl` |'); j=s.index('\n',i)
s=s[:j+1]+"| `s482_region.obl` | Step 482 (added Jan 2): two squares of links and a thing that touches the border of three points of one colour. It turns no ring sign, and a record can be kept. 11 judgments; each one flipped is refused. |\n"+s[j+1:]; open(p,'w',encoding='utf8').write(s)
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'AllWays EvenRing ','AllWays EvenRing Region '); s=r(s,'AllWaysScan EvenRingScan','AllWaysScan EvenRingScan RegionScan'); open(p,'w',encoding='utf8').write(s)
