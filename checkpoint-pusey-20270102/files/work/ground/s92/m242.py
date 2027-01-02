def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
def rep(a,b):
    global c; c=r(c,a,b)
rep("Then nothing has to add up across the two, and step 238 is that. Two comparisons side by side are not new here: by step 188 three ways of being other are just that, and more ways than one come in no other way without names.","Then nothing has to add up across the two, and step 238 is that. It is not the case of step 188. There two comparisons side by side are joined by \"or\": two things are other if either says so. Here the act at a place asks for \"at the same place, and other\". That is an \"and\", and \"at the same place\" is not a way of being other. (The Maldacena session's correction; the step first cited 188 for it.)".replace('\\"','"'))
rep("  - *Second road.* Take free meanings for all seats","    - *Why twelve.* 12 is 3 × 4. The 3 is the round of x, y and x + y. The 4 comes from odd and even: a move that is nothing after four steps of what it changes is, by twos, back after four. So a thing in one frame is a wave along the net that repeats after 3, 4 or 12 places. (The Maldacena session.)\n  - *Second road.* Take free meanings for all seats")
rep("\"What\" and \"where\" are two.","\"What\" and \"where\" are two, and the act at a place needs them together.")
rep("[Mine: the question in this form, the argument. The Lean and the counts are checked here. No `.obl`: the language has no word for \"at every place\"]","[Mine: the question in this form, the argument. Why twelve, and that this is not step 188, are the Maldacena session's. The Lean and the counts are checked here. No `.obl`: the language has no word for \"at every place\"]")
open('CHAIN.md','w',encoding='utf8').write(c)
