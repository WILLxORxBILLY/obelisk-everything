# Audit of fork/CLAIMS.md: links or places (round 58; Jan 2, 2027 UTC)

`Fork.lean` compiles with exit 0, `Fork.obl` is satisfied. All five theorems are right. Own check: `fork48.py`, `fork48.txt`.

**In one line: the claw does not decide. Links that share both ends have it too, and a claw start makes the same meanings as a start of links. The pattern that does decide is six start things, and then the answer is stronger: what is made tells links from places, whatever the start.**

## The break
- **Six acts do not refute links.** Let x be a link ab, and y, z, w three start links between the SAME two points, a and c. By Ellis (run 85) two are other "if they have one point in common", and a thing "means its two ends". So y, z, w are silent to each other: a claw. All six acts can be made, and one thing holds them all behind it (`fork48.py`, 3). Nothing in the core forbids start things that mean the same. His grids have no such links; `Other` in the Lean says "share an end" and leaves the case to a comment.
- **The same meanings from both starts.** Put [y, x] in the start for y. Then the claw x; y, z, w becomes a pattern that links do have, and it makes the same 12 meanings. This is chain step 110, "Starts that make the same": "the start's net is not supplied as a net, but only as its kind".

## What decides
The claw with two arms one longer: x with y, z, w; y with y'; z with z'; all others silent (E6).
- No links have it, also if several run between the same two points (search over all ways to give ends). All patterns of up to five start things can be had by links in that wider sense.
- The square net of places has it at every place (x = 0; y, z = one step right and left; w = one step up; y', z' = two steps right and left).
- It stays when the start is changed as above: step 116 has the theorem (Brown and Humphries): a linked start that turns into a tree with E6 makes every charged meaning that is not silent; else it is a row with copies. Six start things: 36 meanings against 21 for a row of six links.
- So: **a start of links only ever makes ways between two points. A start of places on the square net makes more, and no change of start hides it.** It takes the 15 comparisons among six start things. That each of these silences shows as an act is by hand (go along the row that joins the two).

## Claim by claim
**1. Right, old.** Step 110 goes further: only the kind is supplied.

**2. Right if no two start links have the same two ends.** Put that in the theorem's words.

**3. Right for the square net. Not for Ellis's cut nets** (runs 75 to 82, which his section 3 names). Places with an odd sum have 6 neighbours and no claw; the even ones have 18 and many. The six-thing pattern is there at even places.

**4. Right.** "Comparing adds up" is how the runs use it. All six acts can be behind one thing, for example [[[[[[x,y],z],y],[[x,y],w]],[[x,z],w]],x],[x,w]].

**5. Half.** "Places here" is not shown by six acts (see the break). "Found wrong by one act" holds for the square net only, where all neighbours are silent. In the cut nets neighbours can be other. And "no claw" does not make links: Beineke has nine patterns, the claw is one. "Never shown right by a finite past" is right.

**6. Whitney is right (connected nets), its use is not.** [x, y] is made, and by Ellis's `two_ends` it means its two ends. With x = ab and y = bc that is ac: the third side of the triangle. A third link at b would not add up with x and y to nothing. So the core does tell them apart, by how the third was made. Drop the note.

**Already in run 89:** "the neighbours of a place are silent to each other. That is a difference that the core can see." You say so.

## Wording
- **Answer:** "The core does not pick. But what is made tells. From links only ways between two points are ever made. Six start things in the pattern x-y-y', x-z-z', x-w can not be links, and the square net of places has them everywhere."
- **2, 5:** "If no two start links have the same two ends, six acts refute links."
- **3:** "On the square net at every place; on the cut nets at the even places only."
