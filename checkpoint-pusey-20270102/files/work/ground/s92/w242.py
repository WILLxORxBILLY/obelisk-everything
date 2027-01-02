import re
def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
c=r(c,"    Beside these only the register's turn is used.","    Beside these only the register's turn is used. But in two roles, links that turn where a thing is and things that turn what it is, and one comparison can not hold both (step 242).")
new='''- **242. One comparison can not say both what a thing is and where it is. If the same frame is to hold both, then on every net, also on one without end, everything repeats after twelve places, and at most 48 places can be told apart. So the crowd of step 238 is not in the bare register. It needs two comparisons side by side.** Billy, Dec 31: "Push and keep going". In step 238 only the register's turn is used, but in two roles. Links turn where a thing is. Things turn what it is. Is that one frame or two? (The question was put to the Ellis and framework sessions with step 238.) If one is enough, the round wave of crowding is a part of what the bare register makes anyway.
  - *Admissible.* One frame for all meanings, by odd and even, and one comparison. Things of the kinds x, y and x + y, in the even or the odd seat of a place. What a thing means may hang on its kind, its seat and its place, in any way that is alike at every place. Asked is what step 238 does:
    - The going on is made of turns by fixed items, the links. So it adds up: what it does to a sum is the sum of what it does to each. x in an even seat goes one place on along x, in an odd seat one back; the same for y and for x + y.
    - What x and y make at a place is a thing of the third kind at that place.
  - *Forced: places repeat.* An x-thing four places on along x means the same as one four places on along y (`four_and_four`). And twelve places on, everything is as before (`twelve_on`). So by where an x-thing is, at most 12 × 4 = 48 places can be told apart. [Lean, Mathlib: `checks/OneFrame.lean`]
    - *Why, in one line.* x goes along x and y along y. What the two make together would then have to go along both at once from two different places, and the going on, which only adds, can not know that they were at one place.
  - *Second road.* Take free meanings for all seats of a net of rings, add all these demands and what follows from them by going on, and count what is left. On nets of 4 by 4 up to 36 by 36 places never more than 12 independent items are left and never more than 192 meanings, for up to 7,776 seats. It is the same if x and y make the third thing in the odd seat. [`checks/OneFrameScan.py`]
  - *What two comparisons do.* One says what a thing is to another, as at a place. The other says which links touch the seat where it is. Then nothing has to add up across the two, and step 238 is that. Two comparisons side by side are not new here: by step 188 three ways of being other are just that, and more ways than one come in no other way without names.
    - *And a tie between them.* What a thing is says which row it is on. No turn makes that; it is in the start (step 238; the Ellis session's point).
  - *So what does it say of the bare register?* It compares in one way. So in it alone there is no such crowd on a net larger than 48 places, whatever start one takes. Beside step 222 that is the second reason: there makers stay, and here there is no room for \"where\".
  - *Each premise removed.*
    - *A small net.* Up to 48 places are not shut out. Whether there is a start whose links do this going on there is not looked at.
    - *Two kinds only,* x and y, and nothing made of them. Then nothing has to add up, and both go on in one frame (step 170 on each row). But then there is no act at a place.
    - *The going on not made by fixed items.* If what turns a thing hangs on the thing, it need not add up. Then it is not a turn by links.
    - *Not alike at every place.* If at some places x and y make the third thing in the even seat and at others in the odd one, by no pattern, the argument does not hold as it stands. Not looked at.
  - *Known before.* I have not looked for this in print. The steps are plain algebra of sums that move.
  - *What it is not.* It does not say that a second comparison is there. It says that a crowd with this act asks for one.
  - *Result.* \"What\" and \"where\" are two. For a round wave of crowding the register's turn is enough, but not the register's one comparison. [Mine: the question in this form, the argument. The Lean and the counts are checked here. No `.obl`: the language has no word for \"at every place\"]

'''.replace('\\"','"')
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'
c=c[:k]+new+c[k:]; open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-242\tLet one frame of meanings, by odd and even and alike at every place of a net, hold both what a thing is and where it is, let the going on be made of turns by fixed items, so that it adds up, and let what x and y make at a place be the third thing there; then an x-thing four places on along x means the same as one four places on along y, and twelve places on everything repeats, also on a net without end; so at most 48 places can be told apart, and the crowd of step 238 needs two comparisons side by side\tchecks/OneFrame.lean (four_and_four, twelve_on); checks/OneFrameScan.py\tLean, Mathlib, any frame and any net alike at every place; all meanings that are left, on ring nets of up to 36 by 36 places\tthat the places are alike and that the third thing sits in the same seat at every place are premises; small nets are not shut out; the case of the odd seat is computed, not proved"
i=[i for i,l in enumerate(t) if l.startswith('step-238\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('tools/run_all.sh',encoding='utf8').read(); s,n=re.subn(r'(?<![\w/])NoSignScan(?!\w)','NoSignScan OneFrameScan',s,count=1); s,m=re.subn(r'(?<![\w/])AllOfIt(?!\w)','AllOfIt OneFrame',s,count=1); assert n==m==1; open('tools/run_all.sh','w',encoding='utf8').write(s)
