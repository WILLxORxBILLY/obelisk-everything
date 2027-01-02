def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **446. An asking at a port is the same two acts. Then two who ask the same port agree, and the odds in between are the counts of step 78. What is put in is one thing: an act can be done with counts.** Step 442 put in that a port can be asked, that two who ask the same port agree, and that shares are counts. How much of that is forced?
  - *Admissible.* Signed words, as in step 438. x and z are other, and each squares to 1. An act by w is 1 + w, and done twice it is 2 w (`twice_is_w`). A port (u, v) stands for h = (u² - v²) x + 2uv z, and n = u² + v².
  - *Forced: a port has two answers* (`port_squares`). h squares to n², whatever the counts. So an asking at a port has two answers, and for the same reason as one of a word.
  - *The one new thing: an act with counts* (`counts_turn`). Let w be left alone u times and done v times: u + v w. That carries a thing s, other to w, to (u² - v²) s + 2uv w s. Counts (1, 1) are the act as it always was, and (0, 1) is the act done twice. So with counts (1, 1) and (0, 1) one only gets words. Others give ports.
  - *Forced: then the asking is there* (`brings_the_port`, `port_recorded`). One act with counts by z x carries the made thing q x r to q h r. After that come the two acts of step 438, by q and by q h r. And p becomes p h r, up to sign and size. The proof is the one for words. [Lean, every ring: `checks/PortAsking.lean`]
  - *Forced: who asks the same port agrees.* For two who ask one thing h, step 438's `agree_signed` holds as it stands, for it does not ask that h is a word. For two who share a start, x x' and z z' are facts, and x z' and z x' are names. A reading that adds, with 1 on a fact and 0 on a name, gives the whole for the same port (`same_port_agree`).
  - *Forced: the odds are the counts of step 78* (`facts_give_counts`, `is_the_count`). For two ports that reading is the whole less twice the count of step 78. So that shares are counts is not put in any more, for this case.
  - *Second road, act by act.* Six pairs, whole numbers only. Each of two asks with p, q and r at a port of its own. Only the word p is read at the end. All 24 ports with numbers up to 4 on each side, 576 pairs of ports: when A and B share a start, and when both ask A one after the other, from two starts. No difference from the count of step 78 in any. And the four ports of step 442 give 14/5, by acts. [`checks/PortAskingScan.py`]
  - *So of the three things that step 442 put in, one is left in their place: an act can be done with counts.* Such an act is a sum of ways, so many left alone and so many done. That ways add is how a pool is kept (step 9).
  - *What is put in.* An act with counts. That a reading adds over such sums, and that how often is half of 1 plus the reading. That a name reads 0 is step 64. And the put-in things of step 438.
  - *What it does not say.* Where unequal counts come from. Acts of the register alone are (1, 1), and by acts alone one stays with words, so S stays at 2 (step 442). But the register does make things in unequal numbers by itself: from one x and one y, each meeting acted on once, the numbers of things that mean x, y and x + y are (1, 1, 2), then (5, 5, 2), then (21, 21, 50) (step 58). If such numbers are the counts of an act is the next question, and nothing here shows it. [The two acts: step 438. The count: step 78. Known: that turns by other amounts than a quarter lead out of the words, and that the two acts then give what quantum mechanics gives. Mine: that one act with counts is enough for all three]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-446\tAn asking at a port is the same two acts as one of a word; a port has two answers, two who ask the same port agree, and the odds in between are the counts of step 78; for all of it one thing is put in, an act done with counts\tchecks/PortAsking.lean (port_squares, counts_turn, twice_is_w, brings_the_port, port_recorded, facts_give_counts, is_the_count, same_port_agree); checks/PortAskingScan.py\tLean, Mathlib, every ring; 576 pairs of ports, act by act in whole numbers on six pairs, with a shared start and with two askings one after the other\tan act with counts, that a reading adds over sums with 1 on a fact and 0 on a name, and the put-in things of step 438; where unequal counts come from is open"
i=[i for i,x in enumerate(t) if x.startswith('step-442\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## An asking at a port is the same two acts (Jan 2, Pusey session, step 446)

- **One new thing: an act with counts,** u times left alone and v times done (`checks/PortAsking.lean`, every ring). It carries q x r to q h r, and h is the port.
- **From that it follows:** a port has two answers, two who ask the same port agree, and the odds in between are the counts of step 78.
- **Act by act, in whole numbers:** 576 pairs of ports, no difference (`checks/PortAskingScan.py`).
- **Open, and next:** where unequal counts come from. Acts of the register alone are (1, 1).
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'Asking Between ','Asking Between PortAsking '); s=r(s,'AskingSides BetweenScan','AskingSides BetweenScan PortAskingScan'); open(p,'w',encoding='utf8').write(s)
