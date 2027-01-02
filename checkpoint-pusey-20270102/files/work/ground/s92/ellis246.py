def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
def rep(a,b):
    global c; c=r(c,a,b)
rep("    - What the Ellis runs find for long waves of that act holds for the crowd then, as long as its waves are not yet lost. Which of them that is I have not gone through.","    - *Which Ellis runs stand on the crowd then?* (The Ellis session's own list, in its review.) Those that use long waves only: the one speed of run 43 and the tick of run 46, 1/√3 of a link. Not that something is kept, in run 43: for that the act itself is needed. And nothing after run 44. From there on nature has two shapes at each place, and the crowd gives one number. Those runs use area × gap, and not this act.")
rep("    - A crowd in which no thing is ever alone. An even crowd is not such: there a lone thing comes up at every filling but none and full. For other crowds this is not looked at.\n","    - A crowd in which no thing is ever alone. An even crowd is not such: there a lone thing comes up at every filling but none and full. Things that always go together are one thing of another kind, and that one is alone at times. And a law that forbids lone things must look at the places around before a thing goes on. That is an act over many places, and it is covered above. (The Ellis session, by hand.) For other crowds this is not looked at.\n")
open('CHAIN.md','w',encoding='utf8').write(c)
