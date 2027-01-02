import re
def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
p='checks/StillScan.py'; s=open(p,encoding='utf8').read()
a="    c=collections.Counter(); miss=0\n"; assert s.count(a)==1
s=s.replace(a,'''    rot=lambda s:{(x-y,x,(i+1)%6) for x,y,i in s}; mir=lambda s:{(y,x,(2-i)%6) for x,y,i in s}; R=[]
    for o in itertools.permutations((0,1,2)):
        n=[]
        for m in (0,1):
            z=mir(s0) if m else s0
            for a in range(6): n.append(sum((lambda q:go(links(q,o))==q)({(x+a,y+b,i) for x,y,i in z}) for a in (0,1) for b in (0,1))); z=rot(z)
        R.append(n)
    print('   turned by 60 degrees and mirrored it has 12 forms; how many stand still, by order of the rows:',[sum(k==4 for k in n) for n in R],'; each form for just one order:',all(sum(n[f]==4 for n in R)==1 for f in range(12)))
    c=collections.Counter()
''')
s=r(s,"2. The one that stands still, beat by beat, and in each order of the rows.","2. The one that stands still, and its turned and mirrored forms, in each order of the rows."); open(p,'w',encoding='utf8').write(s)
c=open('CHAIN.md',encoding='utf8').read()
def rep(a,b):
    global c; c=r(c,a,b)
rep("None of these bodies stands still, and none is slow. [same scan]","None of these bodies stands still, and none is slow. [same scan] (With six things there is one that stands still: step 262.)")
rep("What is missing is a body that is slow and one that lasts in a crowd. [Mine:","What is missing is a body that is slow and one that lasts in a crowd. (Step 262 has one that stands still. It does not last in a crowd either.) [Mine:")
new='''- **262. With the law of step 258 there is a body that stands still: six things, one for each way, on four places. All its things go on at every beat, and yet after every beat the whole is the same. It comes about by itself in a heap. It needs that the links act in an order that stays. And one thing that hits it can break it.** Billy, Dec 31: "Push and keep going". Step 258 finds bodies of two, three and five things, all nearly as fast as a single thing. It leaves open whether a body can be slow, or whether there is a reason why not.
  - *Admissible.* The law of step 258 as it is, with nothing added. Links turn what is other to them at both ends, if the parts along the link add up to nothing. The rows of links act in the order 0, 1, 2, that is, the rows along x, x + y and y. Then each thing goes one link along its way.
  - *It is there.* Take places (0, 0), (0, 1), (1, 0) and (1, 1), a diamond. At (0, 0) are two things, with the ways −x and −x − y. At (0, 1) is one with y. At (1, 0) is one with −y. At (1, 1) are two, with x and x + y. After one beat the state is this again, at the same place (`one_beat`). So it is so for ever (`stands_still`). [Lean, core, no axioms: `checks/Still.lean`; the four kinds of place, by even and odd]
    - *Nothing in it stands* (`none_stands`). Each thing leaves its place at each beat, and another comes with the same way. Six ways, one of each, add up to nothing.
    - So a body can be slower than its parts, down to rest, though each part has only the one speed. The reason why not that was looked for is not there.
  - *It comes about by itself.* Heaps of nine things by chance on a place and its six neighbours, 60 beats: in 400,000 heaps it came about 5 times. Each time it was the same 300 beats later. In the same heaps there were 539,449 pairs. Nothing else slower than 0.8 was found. [`checks/StillScan.py`; larger heaps were looked at only in a first search, with nothing new that is slow]
  - *What it needs: an order that stays.* The links of the three rows meet at a place and are other to each other. So the order in which they act matters (step 24), and it is supplied (step 258).
    - *In any other order this body parts,* after three beats (`other_order`; same scan).
    - *But each order has its own.* Turned and mirrored the body has 12 forms. Each of the six orders lets just two of them stand still, and each form stands still for just one order. So the order need not be a special one. It must only stay. And the form of the body shows which order it is.
    - *If the order turns round from beat to beat,* there are bodies of three and five, and none at rest was found in 200,000 heaps. *If chance picks the order at each beat,* only pairs are left, alone or side by side.
    - *Where can such an order be?* Each link can wait till the ones before it at its two places have acted, as in step 238. Then no beat that all share is needed. But which row comes first is one more thing that has to stand in the start or in the law.
  - *It does not last in a crowd.* One thing that comes within a link of it: in 4 of 32 cases the body stays, in 28 it breaks, into pairs, a triple and single things. In a crowd with 0.018 things for each place it is gone after 9 beats in the middle run, though in some runs it is still there after 600. With 0.06 it is 5 beats, with 0.18 it is 4. [60 runs each]
    - *Why.* Nothing is gained by being a body. Each thing has the same length in it and out of it, and all that is kept (the number, the direction, the turning, the fourth) is the same for the body and for its parts gone asunder. So nothing stands in the way of breaking. It is held by its pattern alone. A body that lasts would need something kept that comes out other for the body than for its parts. [plain; what the direction is before and after is the same by step 258]
  - *Each premise removed.*
    - *The order stays:* above.
    - *Only what is other is turned.* If the link also turns what goes along it, two things are enough for a body at rest: the pair of the Ellis session (step 254). That is not the register's turn.
    - *One seat for each way at a place.* Used. More seats were not examined.
    - *A plane.* Three directions were not looked at.
  - *Known before.* Patterns that stand still or move, in simple laws on a net, are well known (the "Game of Life" for one, from memory). Whether this one is known I have not looked up. New here is that it is made by the register's turn alone, out of things that never stand.
  - *What it is not.* It is not matter that lasts. And it says nothing on how heavy such a body is.
  - *Result.* Rest is not one more thing to be put in. It can be made of going, if the links have an order that stays. What is still missing is something that makes it cost to break a body. [Mine: the question, the search, the proof. That rest and slowness may come from two that go different ways is the Ellis session's. The Lean and the runs are checked here. No `.obl`: the language has no word for a place on a net]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'
c=c[:k]+new+c[k:]; open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-262\tWith the law of step 258 and the rows of links in one order, a state of six things, one for each way, on four places is the same after every beat, though each of its things goes on at every beat; in each of the five other orders it parts; turned and mirrored it has 12 forms, two for each order; it comes about by itself in heaps of nine things; with an order by chance only pairs hold; one thing that hits it breaks it in 28 of 32 cases\tchecks/Still.lean (turn_is, one_beat, fixed, stands_still, none_stands, other_order); checks/StillScan.py\tLean, core, no axioms, at the four kinds of place by even and odd; 800,000 heaps of nine things, 60 beats, and 60 runs at each of three fillings, computed\twhat step 258 supplies, and an order of the rows that stays; that nothing else is slow is only for the heaps looked at; what would make it cost to break a body is open"
i=[i for i,x in enumerate(t) if x.startswith('step-258\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('tools/run_all.sh',encoding='utf8').read(); s,n=re.subn(r'(?<![\w/])LinkTurnsScan(?!\w)','LinkTurnsScan StillScan',s,count=1); assert n==1; open('tools/run_all.sh','w',encoding='utf8').write(s)
