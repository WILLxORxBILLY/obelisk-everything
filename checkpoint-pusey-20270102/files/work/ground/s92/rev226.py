c=open('CHAIN.md',encoding='utf8').read()
def rep(a,b):
    global c
    assert c.count(a)==1,(c.count(a),a[:100]); c=c.replace(a,b)
# 222
rep("they are silent to each other (`apart_is_silent`). So if a direction is kept, things that go different ways do nothing to each other.","they are silent to each other (`apart_is_silent`). So if a direction is kept, things that go different ways do nothing to each other. That is for one act at a time; the signed total below is for all others of w at one beat.")
rep("In more directions than one the register has none of the three by itself.\n    - *Ways this list does not cover* (the framework session's review). A reach without end. Places strewn by chance, which are round only if they are strewn over a round world (step 214).","On a net of more directions than one the register has none of the three by itself. Such a net is chosen: by odd and even the register does not say how many directions there are (sixty-first Ellis run, `related/ELLIS-choice.md`). That holds for the nets of steps 170 and 218 too.\n    - *Ways this list does not cover* (the framework and Maldacena sessions' reviews). A front of growth: things step by chance and make more things. Its edge goes at a steady speed with nothing kept, and it is round if making is slow against stepping. But it goes one way only and does not pass through another. [the Maldacena session, by its own program; not run here] A reach without end. Places strewn by chance, which are round only if they are strewn over a round world (step 214).")
# 218
rep("[as told by the Ellis session, from memory of the papers; they exist as named, checked against OpenAlex; not read here]","[as told by the Ellis session, from memory of the papers; they exist as named, checked against OpenAlex; not read here. The Maldacena session came to the same by itself, for any number of amounts at a place, with Boyd's theorem as others quote it]")
# 226
rep("  - *The act.* Two things whose sum is again one of the six","""  - *The signs hang on which items one starts from.* (After the sixty-first Ellis run.) By odd and even the eight corners of a cube and a row with one branch, arms of 1, 2 and 4, are the same 120 things, chosen differently. With whole numbers the row gives 240 things and comes back, and the cube has no end: more than 5,000 were made. [computed, same scan] So the signs can not be read off what is compared. For one pair this does no harm. Start from any two of x, y, x + y: with signs so that the third is their sum, it is the same six, up to which way is called plus. [plain]
    - *How many directions there are* is how many independent items the start has: two for one pair, eight for the cube and for that row. That is the same for every choice of items that makes the same things (step 56).
  - *The act.* Two things whose sum is again one of the six""")
rep("  - *What is supplied, in full.* Whole numbers in place of odd and even.","  - *What is supplied, in full.* Whole numbers in place of odd and even, and with more than one pair the items they are counted from.")
open('CHAIN.md','w',encoding='utf8').write(c)
p='checks/SixWaysScan.py'; s=open(p,encoding='utf8').read().rstrip('\n')+'''
print('3. the same things by odd and even, another choice of start: the corners of a cube, and arms 1 2 4 (after the sixty-first Ellis run)')
def made(A,twos,cap=5000):
    n=len(A); seen={tuple(int(i==j) for i in range(n)) for j in range(n)}; todo=list(seen)
    while todo and len(seen)<cap:
        v=todo.pop()
        for a in range(n):
            w=list(v); w[a]=int(sum(v[b] for b in range(n) if A[a][b])-v[a]); w=tuple(x%2 for x in w) if twos else tuple(w)
            if w not in seen: seen.add(w); todo.append(w)
    return len(seen)
for nm,A in (('cube',net([(a,a^(1<<k)) for a in range(8) for k in range(3) if a<a^(1<<k)],8)),('arms 1 2 4',arms(1,2,4))):
    m=made(A,False); print('  %s: by odd and even %d things; in whole numbers %s'%(nm,made(A,True),m if m<5000 else 'more than 5000, stopped'))
'''
open(p,'w',encoding='utf8').write(s)
