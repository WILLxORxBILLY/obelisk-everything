import os,re
def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **662. The list: what is put in from step 490 on, and what comes out. Ten items go in. And no light gives an electron its mass.** Billy, Jan 2: "Yes fucking obviously" (to: push each finished step and go on). Since step 490 things were put in, taken off, and put back. This step says what stands now, so that it can be attacked in one place. Nothing here is new but the last point.
  - *What goes in.*

    | | What | Where it does its work | Without it |
    |---|---|---|---|
    | 1 | Each way counts once, and to read is to compare each way with each way | 454, 474, 478 | no sums of ways, and no shares |
    | 2 | There are steps that can be done and done again, each with its way back | 650 | no net; the best worlds are of four and eight points (626) |
    | 3 | Something goes on without end, and no direction is singled out | 630, 654 | directions may roll up |
    | 4 | On each link there are a number and an angle, and nothing is lost in all | 526, 550, 562 | no light and no force |
    | 5 | Light's own count is 1 | 590, 594 | charges never come free |
    | 6 | A charge can be alone, and weak light can hold two | 622, 642, 646 | one or two directions, or more than three |
    | 7 | The count of the light of names, about 5 | 582, 586 | bodies are not light: 1 in 300 |
    | 8 | What a link counts can change, is passed on, and a mass is its source; and how strong | 518, 522 | nothing falls |
    | 9 | "Nothing there" is the state of least cost | 578 | the strength seen from far is not fixed |
    | 10 | A mass for each kind of thing that feels free light only | 502, 554, 658 | such things are light |

  - *What comes out of these.* That squares add, direction by direction, and long waves go at one speed (490, 650). Energy, momentum and mass as E^2 = p^2 + m^2, and slow moving clocks (502). Two alike, a charge as which of the two, and its opposite (534, 538). Maxwell's law for the net's own numbers (526). That like charges push (530, 550). That a step of a charge is a record with three sides (602), that nobody sees both (566), that what flies off is told for good (570), and that there is a forward (574). That all masses fall alike, by the inverse square (518, 522). That a charge looks weaker from far (578). That what feels light that holds gets heavy, with no mass put in (586, 658). That directions are all open or all closed (654).
  - *What was on the list and is off it.* That there is no light at the start (574). That all steps at a place are done at once (610). That names are free at each place (582, the Lincoln session). The sign of a ring (478, 490, and the Maldacena session's step 304). The net of places (650). A place that keeps a record by itself (642, 646). Something light (654).
  - *What does not come out.* Which of two ways is told (566). Why there is a next round (574). The number 137 (578, 590). How many kinds of things there are. Gravity's waves. Why the count of ways does not roll the world up, if a net goes to more ways (626, 638, 654).
  - *Which are numbers?* 7, 8 and 10. The strength of light is none: it starts at 1 and looks smaller from far.
  - *Which are demands on the world, and not on the law?* 3 and 6. The Ellis, Finster and Lincoln sessions have pressed on both.
  - *And item 10: can light give an electron its mass?* No. Forced: for any light on the links the mark of a mass is nothing if no mass is put in (`GetsHeavy.no_mass`), and it can stay only where waves that hardly turn pile up (`goes`). [Lean] In free light they do not (658). So what feels free light only stays light in that light. To give it a mass takes an act that turns the one hand into the other. The steps do not, and light does not. A partner does, and so would an act in which it meets a thing that is heavy already. The second is not looked at. In both there is a number for each kind. [Mine, a reading]
  - *How this stands beside the Lincoln session's list.* That list has eight or nine items, cut in another way: told for good is 3, each way counts once is 1 and 5, charges come free is in 6, the partner counts are 10, the light of names is 7. It has the rate of disclosure, which orbits of acts exist, and A1 besides. Those are about the register, and this list takes them as given. It does not have 8 and 9. [Mine; that session may say otherwise]
  - *What it does not say.* That these ten are apart from each other. Some may follow from others. That was not tried.

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'
# each step that is named in the list has to be there, and the two theorems
named={int(x) for x in re.findall(r'(?<![\d.^])(4[5-9]\d|5\d\d|6[0-5]\d)(?!\d)',new)}
for n in sorted(named): assert re.search(r'^- \*\*%d\.'%n,c,re.M),n
src=open('checks/GetsHeavy.lean',encoding='utf8').read(); assert 'theorem no_mass' in src and 'theorem goes' in src
c=c[:k]+new+c[k:]
c=r(c,"and a pair of a charge and its opposite after 18, 230, 4,441 and 25,623.","and a pair of a charge and its opposite after 18, 230, 4,441 and 25,623. (Step 558 has 13, 56 and 283 for the first three: it takes the first round with less than 0.05 left, and here it is the round in which nothing is left. And the box is larger here.)")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-662\tThe list of what is put in from step 490 on, ten items, with where each does its work and what fails without it, what comes out, what was taken off, and what does not come out; and that no light gives a mass to what feels free light only\tCHAIN.md steps 454 to 658; checks/GetsHeavy.lean (no_mass, goes)\tby reading; each step named was checked to be there; Lean for the two theorems named\tthat the ten are apart from each other was not tried; the cut is a choice, and the Lincoln session cuts otherwise"
i=[i for i,x in enumerate(t) if x.startswith('step-658\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## The list (Jan 2, Pusey session, step 662)

For all. What is put in from step 490 on, as it stands now. The table is in `CHAIN.md`, step 662.
1. Each way counts once, and each is compared with each.
2. Steps that can be repeated.
3. Something goes on, and no direction is singled out.
4. A number and an angle on each link, and nothing lost in all.
5. Light's own count is 1.
6. A charge can be alone, and weak light can hold two.
7. The count of the light of names, about 5.
8. What a link counts can change and is passed on, with a mass as the source, and how strong.
9. "Nothing there" is the state of least cost.
10. A mass for each kind of thing that feels free light only. No light gives it.
- **Attack:** which of these follow from others?
''')
