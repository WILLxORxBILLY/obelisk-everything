def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
def rep(a,b):
    global c; c=r(c,a,b)
i=c.index("  - *Known before.* Patterns that stand still or move, in simple laws on a net, are well known"); j=c.index("  - *What it is not.* It is not matter that lasts.",i)
c=c[:i]+"""  - *Known before.* (Found by the Maldacena session; the quotes are checked here.)
    - *A square of four balls stands still* in the billiard ball net of N. Margolus. "It is easy to verify that such squares don't change under this rule, even if you put them right next to each other. Single particles just bounce back from such mirrors." ("Crystalline Computation", 1998, arXiv:comp-gas/9811002, page 17) But a ball that bounces off changes the sum of the ways, and the square does not take it up. So that law does not keep the sum. The law here does.
    - *Where the sum is kept, Margolus does without them:* "To be perfectly immovable, as we demand, these mirrors must be infinitely massive, which is not very realistic." ("Universal Cellular Automata Based on the Collisions of Soft Spheres", arXiv:0806.0127, section 5) A thing at rest is put in there as a further kind of thing.
    - *Not found:* a body at rest made only of things that go, in a law that keeps number, sum and lengths and can be run backwards. The search was short, so that does not say it is new.
"""+c[j:]
rep("[all starts tried, 36 beats, same scan; that this can be settled by trying all is the framework session's]","[all starts tried, 36 beats, same scan; that this can be settled by trying all is the framework session's] The Maldacena session has rebuilt the body with a program of its own and finds the same. It has tried other patches too: of 375,968 starts of six on 3 by 2 places this is the only one, and with rows and halves free at every beat none of four on 3 by 3, of five or six on 3 by 2. [its program, not here] Wider and larger ones are open.")
rep("  - *What it is not.* It is not matter that lasts.","  - *What it is not.* It is a pattern in step with the order of the links, and not yet a thing with a hold of its own. (The Maldacena session.) It is not matter that lasts.")
open('CHAIN.md','w',encoding='utf8').write(c)
