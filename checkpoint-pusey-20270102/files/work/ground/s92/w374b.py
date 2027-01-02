def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
def line(s,start,new):
    i=s.index(start); assert s.count(start)==1,start; j=s.index('\n',i); return s[:i]+new+s[j:]
c=open('CHAIN.md',encoding='utf8').read()
c=r(c,"Gravity and the crowd ask the same of an act, and each can be got from the other. [Lean]","(Corrected Jan 2, after the Maldacena session's step 280. I had written that each can be got from the other. The way back is not proved. For long waves there are five changes that this law does not notice, the four moves of points and one more. News of things and of links in space never meets the fifth, so there an answer exists. A balanced pull on other links can meet it, and then there is none. Checked again here: my seven bodies meet it by 6 in 10 to the 12 at most.) [Lean, for the way that holds]")
c=line(c,"  - *The name of step 270 gets its meaning.*","  - *What the law sees of a body: N and P together, and not M alone.* (Corrected Jan 2, after step 280. I had written that M² = N² - P² of step 270 is what the law sees.) All 28 pulls are (2 (P1·P2)² - M1² M2²) over N1 N2, with P1·P2 = N1 N2 less p1·p2. [Maldacena; checked here with my own program] So two things at full speed, both with M = 0, pull each other with 0, 2 or 8, by how they go. Only for bodies that go alike does M do by itself: two alike pairs that go side by side by half a place for a beat, N = 2 and P = 1, pull with 2.25, and that is 3 × 3 over N × N.")
c=line(c,"  - *Falling alike.*","  - *Falling alike, for bodies at rest.* (Corrected Jan 2, after step 280. I had written it for all bodies.) At rest, what a body keeps in acts and what it pulls with is one count. And since the law is alike both ways, it is pulled with the same count as it pulls. A body that goes pulls a thing at rest with N + P²/N, and not with N.")
open('CHAIN.md','w',encoding='utf8').write(c)
s=open('SHARED.md',encoding='utf8').read()
s=line(s,"- **M² = N² - P² of step 270** is what the law sees.","- **What the law sees of a body is N and P together** (corrected after Maldacena's step 280; I had written M² = N² - P²). All 28 pulls are (2 (P1·P2)² - M1² M2²) over N1 N2.")
s=line(s,"- **All bodies fall alike,** for what is kept and what pulls is one count.","- **Bodies at rest fall alike,** for there what is kept and what pulls is one count. (Corrected: I had written all bodies.)")
open('SHARED.md','w',encoding='utf8').write(s)
t=open('STATUS.tsv',encoding='utf8').read(); i=t.index('\nstep-374\t'); j=t.index('\n',i+1); row=t[i+1:j]; assert row.count('\t')==4
t=t[:j]+"; corrected after step-280: the law sees N and P together and not M alone, falling alike is shown at rest only, and that balanced news has an answer is not proved"+t[j:]; open('STATUS.tsv','w',encoding='utf8').write(t)
