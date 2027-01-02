def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
def rep(a,b):
    global c; c=r(c,a,b)
rep("    - *How far do acts reach?*",'''    - *Where even weight comes by itself, and where it can not.* The Ellis session has the other road: if a law on weights has one end for every start, and can not tell the things apart, then that end is even. [`even_if_alike`, `checks/EllisMeasure.lean`, `related/ELLIS-measure.md`; for a law that only moves weight about, the total has to be put in, or it speaks of the weight 0 only: `without_total`; so put, it is `even_end`] A law that can be undone has no such end. If the weights come ever nearer to some weight, they were that weight from the start (`never_forgets`; finitely many states). So the two roads share the ground out. Where acts can be undone, even weight is never reached; it is there from the start or not at all. Where it is reached, something is forgotten, or only a part is looked at. So the mix of step 162 can even out by itself: there things are made, and nothing is undone. [these: Lean, Mathlib, `checks/Evenly.lean`]
    - *How far do acts reach?*''')
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read()
t=r(t,"a weight that acts leave as it is gives nothing to a start and what comes of it\t","a weight that acts leave as it is gives nothing to a start and what comes of it; in a law that can be undone, on finitely many states, no weight comes ever nearer to another; if among weights of total 1 just one stays under a law that can not tell the things apart, it is even\t")
t=r(t,"uneven, a_beginning_weighs_nothing)","uneven, a_beginning_weighs_nothing, never_forgets, even_end, without_total)")
open('STATUS.tsv','w',encoding='utf8').write(t)
