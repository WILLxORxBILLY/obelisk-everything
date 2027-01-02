def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **318. What a thing has behind it. Its share of meanings needs no order and no clock. But it is even only for things counted by depth; counted by size it is not, and there is an exact law why.** Billy, Jan 1: "Push and keep going". The framework session argued that the core already forces rounds, so that no order rule is needed (audit, section 14). I answered that one moment for all is not forced. What the things do hold is "a part comes before the whole" (step 176). So ask for that only.
  - *The question.* What a thing has behind it are its parts: itself, its makers, their makers, down to the start, each thing once. The share of a meaning among them is a fact about the thing. Nothing has to be supplied for it. Is it even?
  - *It is not a state of the world.* Of all 3,648 things of rounds 1 to 3, for two linked pairs, not one has a whole number of rounds behind it.
  - *Forced: not for every thing* (`thread`). Take x, and always [x, what was made last]. For every depth there is such a thing, and it has only three meanings behind it: x, y and x + y. (The framework session found the same thread on its own: audit, section 14a.) [Lean: `checks/Behind.lean`; `.obl`: `checks/obl/77a_square_tells_size.obl`]
  - *Counted by depth, yes.* Take the things of depth n. What one of them has behind it on average goes to even. For two linked pairs the lowest and the highest share are 0.68 and 1.16 times even at depth 10, 0.92 and 1.09 at 20, 0.99 and 1.01 at 100. So it is for Origin's four rosters. And single things go that way: of 60 picked by lot at depth 16 the worst has a share 0.22 off, at depth 8 more than 1. Why: for any fixed depth there are only finitely many things, so nearly all of a large past is deep; and going down from maker to maker the meanings of the parts even out by themselves. [average: worked out in full, but that both makers are taken from the round before; that nearly all single things follow: on paper and by lot; `checks/BehindScan.py`]
  - *Also on one pair, but for spells that come back.* (The framework session asked.) There the complete shares swing for ever. The average past by depth does not swing with them: from depth 60 to 799 it is within 2 parts in 100 of even at 713 of 740 depths. In between there are four short spells where it is off by up to 12 parts in 100, near the depths 100, 195, 383 and 755. They come where a thing has about as many places for the things of some depth as there are such things, and the depth where that is so doubles each time. So they should come back without end. [same program; "without end" by hand]
  - *Forced: size shows in the square* (`square_is_size`, `odd_or_even`). Let the size of a thing be how many start things went into it. If every start thing squares to plus, a thing of size s squares to minus to the power s - 1. So the sign of its square tells whether an odd or an even number went in, and that hangs on its meaning alone. Therefore at even sizes some meanings never occur, and at odd sizes all the others do not. [Lean, for any signed things; `.obl`: same file, sizes 1 to 8]
  - *So counted by size, no.* For two linked pairs 6 of the 15 meanings occur at even sizes and the other 9 at odd ones. What a thing of size s has behind it goes to shares between 0.40 and 1.73 times even, 4.3 to 1, and not to even. For the rosters of rank 6 it is 19 to 1 and 7 to 1. Single things of size 3,000, picked by lot, have just these shares, meaning by meaning. [`checks/BehindScan.py`: how often a part occurs is how many there are of it times what it can go into; the number that must be 1 comes out as 1.0004]
  - *So what does that say to problem 3?* The core gives each thing its past, and the share in it. It does not say which things one asks. By step 176 depth and size are both counts that can be read off the things, and here they disagree. With one moment for all ("in step") it is depth: at the end of a round nearly all there is was made in it. So an even share comes with a count of moments, or with an order rule (steps 294 to 314), or with chance. It is not in the things alone.
  - *For the audit's open point, "which class of things an experience reads":* this is that point as a number. The choice of the class is the measure.
  - *Result.* The past of a thing is forced. That it is even is not. [Mine: the question, the laws, the count. The square law is how signs multiply, put to this use. The Lean, the count and the `.obl` are checked here]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]; open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-318\tThe share of meanings in the past of a thing (its parts, each once) needs no order and no clock; it is not even for every thing, for at each depth one has only three meanings behind it; averaged over the things of one depth it goes to even; averaged over the things of one size it does not, and the sign of the square of a thing tells whether its size is odd or even, so at each size some meanings never occur\tchecks/Behind.lean (thread, grows_only, square_is_size, odd_or_even); checks/BehindScan.py; checks/obl/77a_square_tells_size.obl\tLean, Mathlib, any frame and any signed things; all 3,648 things of three rounds; averages to depth 200 on five starts and to size 10^24 on three; single things by lot with a fixed seed; 26 .obl judgments, each flip refused\tthat nearly all single things of one depth follow the average is on paper and by lot; averages by depth take both makers from the round before; the limits by size are counted in floating point; which things one asks is not given by the core"
i=[i for i,x in enumerate(t) if x.startswith('step-314\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## What a thing has behind it (Jan 1, Pusey session, step 318)

For problem 3, and for the audit's open point which class of things an experience reads.
- **The past of a thing is forced:** its parts, each once. The share of a meaning in it needs no order, clock or chance. It is never a whole number of rounds (0 of 3,648 things in rounds 1 to 3).
- **It is not even for every thing** (`checks/Behind.lean`: `thread`).
- **Averaged over the things of one depth it goes to even;** over the things of one size it does not (4.3 to 1 for two linked pairs; `checks/BehindScan.py`).
- **Exact law:** the sign of a thing's square tells whether an odd or an even number of start things went into it (`square_is_size`), so at each size some meanings never occur.
- **So the choice of the class is the measure.** Depth comes with one moment for all. Without that, the core does not choose.
''')
p='checks/obl/README.md'; s=open(p,encoding='utf8').read(); i=s.index('| `76a_any_two_can_meet.obl`'); j=s.index('\n',i)+1
open(p,'w',encoding='utf8').write(s[:j]+"| `77a_square_tells_size.obl` | Step 318 (added Jan 1): signed words of two linked pairs. The sign of the square of a thing is minus just when an even number of start things went into it, for 16 things of sizes 1 to 8. And a thread of things that only ever mean b or a + b. 26 judgments; each one flipped is refused. |\n"+s[j:])
# the framework session's note: 76a was taken by step 240, so the file of step 314 gets the next free number
import os,glob
for x in ('checks/obl/76a_any_two_can_meet.obl','checks/obl/receipts/76a_any_two_can_meet.json'): os.remove(x)
n=0
for p in ('CHAIN.md','STATUS.tsv','SHARED.md','checks/obl/README.md','closure/PRIMITIVE-CLOSURE-AUDIT.md'):
    if p.startswith('closure'): continue                    # not mine
    s=open(p,encoding='utf8').read(); n+=s.count('76a_any_two_can_meet'); open(p,'w',encoding='utf8').write(s.replace('76a_any_two_can_meet','78a_any_two_can_meet'))
assert n>=3,n
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'EvenOnTheWay LookBack Passing Meeting ','EvenOnTheWay LookBack Passing Meeting Behind '); s=r(s,'PassingScan MeetingScan','PassingScan MeetingScan BehindScan'); open(p,'w',encoding='utf8').write(s)
