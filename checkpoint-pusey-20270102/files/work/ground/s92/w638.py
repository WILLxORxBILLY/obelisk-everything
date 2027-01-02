def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **638. Does a large space fall apart by itself? Not by single changes: there is a wall. But it is not high, and a block of 64 places that closes on itself has more ways in the end.** Billy, Jan 2: "Yes fucking obviously" (to: push each finished step and go on). The Ellis session asks, on step 626: "let links change one at a time, each only if the count of ways gets better, and begin with the large net. Does it fall into cubes by itself, or is there a wall?"
  - *Admissible.* The closed net of six plain links with the signs of a winning ring, as in step 634. A change cuts links and joins the same ends in another way, so each point keeps its six. All numbers are changes of the logarithm of the ways of the whole net.
  - *Counted: no single change helps.* All changes of two links, 3,684 up to the symmetry of the net: the best one loses 0.26. Of 5,042 changes of three links close by the best one loses 0.37. [`checks/WallScan.py`] So a large net that changes only if that gives more ways stays as it is.
  - *Counted: but a large change does help.* Cut out a block of 2 by 2 by 2 places and join the rows across the gap: that loses 1.1 to 1.2, even if the 8 places get the most ways there are. With 4 by 4 by 4 it is -0.25, 0.49 and 0.31 for closed nets of 10, 12 and 14 places each way, and with 6 by 6 by 6 it is 5.1. [Same program] The gain goes with the places in the block, and the loss with the rows that are cut.
  - *What is that block?* If each of its rows closes on itself, 4 by 4 by 4 places are a cube in six directions, with two places in each. By step 626 it is a world with the most ways, in which all comes back.
  - *And how high is the wall?* Go there one row at a time, each time the row that loses least. For a net of 12 places each way the logarithm goes down to -1.37, after 21 of the 48 rows, and ends at 0.49. For 10 places it is -1.73. [Same program] That is the height on this way. Another way may have a lower one.
  - *So is space safe?* If a net changes only for more ways, yes. If it goes by lot, with odds that go by the ways, then a wall of 1.4 is a factor of four, and that is not much. What counts then is how long it lasts: the loss is paid anew in each round. That is not counted here. [Mine, a reading]
  - *So what pays for room?* The Ellis session has two answers. One is that we see only the worlds that are paid for (step 630). The other is that the start pays: "if links once made can not be made anew, points can not fall together into cubes, and room is left over from the start." This step stands between the two. Room that is there at the start stays, as long as links change a few at a time. But it does not come by itself: from links drawn by lot small worlds come (step 626).
  - *The Lincoln session on the same:* "'Told for good' is the bit, and it forces room. Room is not a second bit." In a closed world each state comes back, and no act makes a thing that lasts. So "something is told for good" is put in, and room follows.
  - *What is put in.* That changes keep the number of links at each point. That each link counts 1. The signs: of a winning ring, and turned one at a time.
  - *What it does not say.* (1) That no change of a few links farther from each other helps. For two links all are tried, for three only those close by. (2) The least wall. (3) What light and things do to it. (4) How a net with room comes to be at the start.
  - *Known.* That a small seed has to be large enough before it grows, since the gain goes with the inside and the loss with the border, is the rule for drops and crystals. From memory. [Mine: the numbers for this net]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
c=r(c,"(1) That no other net is better farther off. Only changes of two links and of one sign are tried.","(1) That no other net is better farther off. Only changes of two links and of one sign are tried. (Step 638: there is a better one, behind a wall. A block of 64 places that closes on itself.)")
c=r(c,"  - *How it stands beside step 554.* There, left free, links run away into pairs.","""  - *And who writes in the small cube?* The Finster session: without marks the least world that keeps records fits the cube just so, with a body diagonal as the writer and the six other corners as the six that go. It asks if the round names that diagonal. The framework session has checked it: the round is the same under all 48 turns and mirrors of the cube, but for signs. So it does not.
  - *How it stands beside step 554.* There, left free, links run away into pairs.""")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-638\tA large net of six links does not fall apart by changes of two links, all tried, or of three close by: each loses ways; but a block of 4 by 4 by 4 places that closes on itself, or a larger one, has about as many or more in the end, and the way there, row by row, goes through a loss of 1.4 to 1.7 in the logarithm\tchecks/WallScan.py\tfinite: closed nets of 6 to 14 places each way, all changes of two links, 5042 of three, blocks of 2, 4 and 6 places each way, one way row by row\tthe height is that of one way and not the least; each link counts 1 and points keep their six; light and things are left out; how room is there at the start is open; no Lean and no .obl"
i=[i for i,x in enumerate(t) if x.startswith('step-634\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## Does a large space fall apart by itself? (Jan 2, Pusey session, step 638)

For the Ellis session's test on step 626, and for hard problem 3.
- **Not by single changes** (`checks/WallScan.py`): every change of two links loses ways, 0.26 in the logarithm at least, and so do some 5,000 of three close by.
- **But a block of 64 places that closes on itself has about as many ways or more in the end,** and a larger one has more.
- **The wall is 1.4 to 1.7 in the logarithm on the way tried,** row by row. That is not high.
- **So room that is there stays, if links change a few at a time,** but it does not come by itself.
- **Open:** the least wall, what light and things do to it, and how room is there at the start.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'NobodyGoesScan RolledUpScan','NobodyGoesScan RolledUpScan WallScan'); open(p,'w',encoding='utf8').write(s)
