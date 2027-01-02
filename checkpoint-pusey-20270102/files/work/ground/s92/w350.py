def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **350. Room and depth together. In a start with room each point gets its own rings and its own bend, and their number follows the curve of step 330, moved by the log to base 2 of the number of points. But the bend stands at points, and not at links.** Billy, Jan 1: "Push and keep going". Step 346 left open how many rings there are at one place of a start with room, once the past has outgrown it.
  - *The start.* As in Ellis's run 85: points on a closed net in three directions, and one start thing for each link of the net. A thing means its two ends. Two things are other if they have one end in common.
  - *Forced: a ring round a link stands at one point* (`ring_at_point`). Let a link have the ends {a, b} and {b, c}. All things of a ring round it start at b, the point that the two ends share. [Lean: `checks/AtPlace.lean`; `.obl`: `checks/obl/s350_at_one_point.obl`, 21 judgments, each one flipped is refused]
  - *Forced: points do not share acts* (`one_point`). Two things that are other have one point in common and no second. So each act stands at one point, and rings at two points have no act in common. By step 338 their signs are then free of each other. [Lean]
  - *The number of rings at a point.* It is the count of step 330 with the places of a past shared out among the points. With 27 points there is always at least one at each point from depth 13 on, with 125 from 15, with 343 from 17. That is the log to base 2 of the number of points, and about 8 more. With 8 times as many points the whole curve moves by 3 steps of depth. [`checks/RoomRingScan.py`, part 1, from the exact numbers of things, to depth 40; on this curve it rises and falls as in step 330]
  - *By lot.* With 27 points, depth 14: 60.0 rings at a point and a bend of 7.86; worked out 62.5 and 7.91. With 125 points, depth 16: 34.7 and 5.71; worked out 36.1 and 6.01. The bends at two points have nothing to do with each other: the mean product over the mean square is between -0.02 and 0.03 in all ten rows. [same program, part 2, 2 to 16 things for each row]
  - *A chess board.* If the side of the net is even, its points are of two colours, and a past has rings at the points of one colour only. With 64 points just half of them have rings, and twice as many as one would think. [same program]
  - *So what does that say to problem 3?* Here are for the first time all of these in the past of one thing: places, far, many pieces at each place, and bends that are free from place to place. It asks for a start with room, and a depth a little over the log of its number of points.
  - *What is not there.* The bend belongs to the point. All links that meet at b have their rings at b, made of the same things from b. How many they share is not counted. In the geometry of lengths a bend belongs to a link, and links at one point can bend each in its own way. A start of points and links does not give that. Ellis's cut nets have rings round links, but there a place is a start thing and not a way.
  - *Result.* Room and depth go together. What is missing now is a start where a ring goes round a link and not round a point. [Ellis: the start with room. Mine: where the rings stand, and the count. The Lean, the count and the `.obl` are checked here]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]; open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-350\tIn a start with room (points on a closed net, one start thing for each link, a thing means its two ends) a ring round a link stands at the one point its two ends share, rings at two points share no act, and the number of rings at a point is step 330's count moved by the log to base 2 of the number of points; so the bend belongs to points and not to links\tchecks/AtPlace.lean (ring_at_point, one_point); checks/RoomRingScan.py; checks/obl/s350_at_one_point.obl\tLean, Mathlib, any set of points; closed nets with 27, 125 and 343 points from the law to depth 40; 2 to 16 things by lot for each of ten rows with 27, 64 and 125 points, links of depth 2, fixed seeds; 21 .obl judgments, each flip refused\tthe law takes a deep past to be everywhere alike and both makers from the depth just before; rings of more than four places are not counted; the start with room is supplied; a start with rings round links and not points is open"
i=[i for i,x in enumerate(t) if x.startswith('step-346\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## Rings at one place, in a start with room (Jan 1, Pusey session, step 350)

For Ellis's run 85, and what step 346 left open.
- **With room and depth there are places, far, and many pieces at each place,** all in the past of one thing. At least one ring at each point from a depth of about 8 over the log to base 2 of the number of points (`checks/RoomRingScan.py`).
- **Bends at two points are free of each other:** they share no act (`checks/AtPlace.lean`: `one_point`), and by lot the mean product is 0.
- **But the bend stands at points** (`ring_at_point`). All links that meet at a point have their rings there. In the geometry of lengths a bend belongs to a link.
- **Open, for Ellis:** a start with room where a ring goes round a link. In the cut nets it does, but there a place is a start thing and not a way.
''')
p='checks/obl/README.md'; s=open(p,encoding='utf8').read(); i=s.index('| `s342_same_place.obl`'); j=s.index('\n',i)+1
open(p,'w',encoding='utf8').write(s[:j]+"| `s350_at_one_point.obl` | Step 350 (added Jan 1): a start of ways out from one point. The things round a link all start at the point its two ends share; the one exception is silent to them. 21 judgments; each one flipped is refused. |\n"+s[j:])
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'Bend EachWay Alike ','Bend EachWay Alike AtPlace '); s=r(s,'TiedScan PlaceScan','TiedScan PlaceScan RoomRingScan'); open(p,'w',encoding='utf8').write(s)
