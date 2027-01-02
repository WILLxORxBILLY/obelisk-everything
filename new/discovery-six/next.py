"""Compute every possible fourth action at the sharp triple."""
from blind import *
from discover import native
c=9310
group=(0,12,52)
assert all(L[x]&F[c]=={153,249} for x in group)
menus=[]
for n in range(1,4):
    for g in combinations(group,n):
        moves=[int(win(g,L[0]&F[c],f,2)) for f in to[c]]
        menus.append([list(g),moves])
text='model Next { case 8 }\nread zero = [0,0,0,0,0,0,0,0]\n'
for k,(g,m) in enumerate(menus):text+=f'read w{k} = {m}\n'
# Singleton menus overlap, while two proper subdemands force disjoint next moves.
text+='refute force(zero,0,change(w0,change(w1,w2)),0)\n'
for k in range(6):text+=f'refute force(zero,0,w{k},0)\n'
text+='prove force(zero,0,change(w3,w5),0)\nprove force(zero,0,w6,0)\n'
native('Next',text)
import json
(D/'menus.json').write_text(json.dumps(menus,indent=1)+'\n')
for g,m in menus:print(g,[1<<i for i,u in enumerate(m) if u])
