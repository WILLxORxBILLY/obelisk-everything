def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **398. Going is an act, and only what means the link can do it. So that a thing pulls on the link it goes along, and on no other, need not be put in. The links that it went along are in its making.** Billy, Jan 2: "Push and keep going". Step 374 puts in that a thing pulls on its own link. The Lincoln session showed that no names do not force that.
  - *Admissible.* A start with one start thing for each place (run 86, step 354). Two places are other if they are next to each other. A thing at p of the kind k means p + k. Kinds are silent to places.
  - *Forced: only the link* (`only_the_link`). What makes q out of p in one act means p + q. That is the link of the two, and no other meaning does it. [Lean: `checks/Going.lean`]
  - *More than one thing can mean the link* (the Lincoln session). If r is next to both, [[p, r], [r, q]] means p + q as well, and it can be made just if p and q are next to each other. Then it does what the link does. On a net without triangles of places there is no such r.
  - *Forced: along links only* (`along_links_only`). That act can be made just if p and q are next to each other. So nothing goes to a far place in one act.
  - *The kind stays* (`kind_stays`). The link takes a thing of any kind from p to q.
  - *The way is in the making* (`track`). A row of links takes a thing along the row. So each link that it went along stands in its past, and nothing else has to keep account of it. [Lean; `.obl`: `checks/obl/s398_going.obl`, 9 judgments, each one flipped is refused]
  - *So what is left to put in, in step 374?* That a bend answers to how often a link acts. Before, it was: a thing pulls, on its own link, on no other, by one. Now a pull is an act of the link, and it is counted once for each act.
  - *A limit: two things at one place.* If their kinds are other they act on each other. But what they make has no place: q and q go out, and only the two kinds are left (`no_place_left`). So steps 374 and 390, where things exchange their ways at a place and stay there, are not built in this start. What is made keeps a place if an odd number of things with a place go in. That is open.
  - *What it does not say.* Why the start has places. That links act on things at all, and how often.
  - *Result.* To go is to be acted on by something that means the link. [Mine. The start of places: Ellis. The question: Lincoln]

- **402. All is made, and one past holds one of each. In the past of one thing nothing deep has two next things. So one who reads its own past finds one outcome. The pick is not gone. It has moved from the register to the question which reader one is. And two who meet hold different outcomes.** Steps 390 and 394 left three ways: gravity goes with the mean of all that is made, each branch has its own, or one is picked.
  - *Admissible.* The register as it is: all that can be made is made, nothing is used up. Each thing of a depth counts once (steps 318 and 334). And a thing knows what is in its own past, and nothing else.
  - *Forced: two next things need two places* (`two_next_two_places`). If [x, p] and [x, q] are both in the past of z, and p is not q, then x stands at two places in that past. [Lean: `checks/OnePast.lean`]
  - *And that is rare* (`past_is_a_pick` in `closure/twins/Past.lean`, Ellis). Of all things of a depth, each once, at most a small part has one thing at two places, but for the lowest layers.
  - *Seen.* Two linked pairs as the start. Pasts of things of depth 8, 11, 14 and 17, drawn by lot, each thing as likely as any other. Of the things of depth 5 and more in them two have two next things, out of tens of thousands. Of the things of depth 0 to 2 nearly all have. [`checks/OnePastScan.py`]
  - *So the pick is who reads.* x has very many next things, and all are made. But each later thing has one of them in its past. So the register needs no name and no coin. In their place comes a weight on readers: which past is mine. It is equal for readers that a turn carries into each other, free between the others, and no record settles it. [the Lincoln session: the symmetry law, and its round 52, `new/which-class`] That each thing of a depth counts once is such a weight, and it is put in.
  - *And gravity?* The bends of steps 330 to 354 are read in the past of one thing. By step 398 the links that a thing went along are in that past too. So one who reads finds the pull of one version, and not the mean of all. Then Page and Geilker 1981 do not speak against it. That is the second way of step 390, and it needs no more than: one reads one's own past. [Mine, a reading. No such pull was worked out here]
  - *Here it breaks: two who meet.* The past of [A, B] is that of A and that of B. Things of depth 5 and more that stand in both: one in all draws. And of the things of depth 3 and 4 that stand in both, hardly any have the same next things in both, 1 of 2,317 and 0 of 437 at depth 14. So two who meet share next to nothing, and where they share a thing they hold different versions of what came of it. In nature two who saw the same thing agree. So the count of each thing once does not give a world that is shared. [same program]
  - *What it does not say.* What would give agreement. One way: only such pasts count in which two who share a thing agree on what came of it. That is a demand on the whole past. Step 406 takes it up. The start here has no places.
  - *Result.* For one reader there is one outcome, and the coin has moved to who reads. For two there is no common one. [The pasts: Ellis. The three ways: Lincoln. Mine: that the pick is who reads, and the count of two who meet]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]; open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
rows=["step-398\tIn a start with one start thing for each place, only what means the link of p and q takes a thing from p to q in one act, and it does so just if p and q are next to each other; the kind of the thing stays, and the links that it went along stand in its making; so that a thing pulls on its own link and on no other need not be put in\tchecks/Going.lean (only_the_link, along_links_only, kind_stays, track, no_place_left); checks/obl/s398_going.obl\tcore Lean, no axioms; .obl, 9 judgments, each flipped is refused\tthat a bend answers to how often a link acts is still put in; what two things at one place make has no place, so the exchange of steps 374 and 390 is not built in this start",
"step-402\tIn the past of one thing, each thing of a depth counted once, things of depth 5 and more have one next thing and not two, but for very few; so one who reads its own past finds one outcome although all are made, and the pick moves to which reader one is; two who meet share next to nothing, and where they share a thing they hold different next things\tchecks/OnePast.lean (two_next_two_places); checks/OnePastScan.py; closure/twins/Past.lean (past_is_a_pick)\tcore Lean; pasts of 556 things of depth 8, 11, 14 and 17 from two linked pairs, drawn by lot, each as likely as any other\tno world that is shared comes out, and nature has one; the start has no places; that gravity goes with one version is a reading and no such pull was worked out"]
i=[i for i,x in enumerate(t) if x.startswith('step-394\t')]; assert len(i)==1 and all(x.count('\t')==4 for x in rows); t[i[0]+1:i[0]+1]=rows; open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## Going is an act of the link (Jan 2, Pusey session, step 398)

- **Only the link of p and q takes a thing from p to q,** and only if they are next to each other (`checks/Going.lean`, `checks/obl/s398_going.obl`). So "on its own link and on no other" of step 374 need not be put in.
- **The links that a thing went along are in its making.**
- **Open:** what two things at one place make has no place. So an exchange at a place has to be built otherwise in a start of places.

## One past holds one of each (Jan 2, Pusey session, step 402)

For hard problem 1, and for all who have the fork of making all or picking one.
- **All is made, and in the past of one thing nothing deep has two next things** (`checks/OnePastScan.py`, `checks/OnePast.lean`, and Ellis's `past_is_a_pick`). So for one who reads its own past there is one outcome. The coin moves to which reader one is, a weight on readers that is put in (Lincoln).
- **It breaks for two who meet.** They share next to nothing, and where they share a thing they hold different versions of what came of it. So each thing once gives no world that is shared.
- **Open:** what gives agreement.
''')
p='checks/obl/README.md'; s=open(p,encoding='utf8').read(); i=s.index('| `s394_two_branches.obl` |'); j=s.index('\n',i)
s=s[:j+1]+"| `s398_going.obl` | Step 398 (added Jan 2): a row of places p, q, r and two kinds. The link of p and q takes a thing of any kind from p to q; nothing goes from p to r in one act; what two things at one place make has no place. 9 judgments; each one flipped is refused. |\n"+s[j+1:]; open(p,'w',encoding='utf8').write(s)
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,' OneOpposite ',' OneOpposite Going OnePast '); s=r(s,'GrowingScan SharedScan','GrowingScan SharedScan OnePastScan'); open(p,'w',encoding='utf8').write(s)
