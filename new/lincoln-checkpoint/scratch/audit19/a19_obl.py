# writes audit19.obl from every world with at most 5 things (one x, one y) and every act in it
m={'x':1,'y':2}
def mk(a,b): m[(a,b)]=m[a]^m[b]; return (a,b)
start=frozenset('xy'); W={start}; lev=[start]; cases=[]
while lev:
    nx=set()
    for S in lev:
        for a in sorted(S,key=str):
            for b in sorted(S,key=str):
                if m[a]!=m[b]:
                    t=mk(a,b); cases.append((S,t)); T=S|{t}
                    if len(T)<=5 and T not in W: W.add(T); nx.add(T)
    lev=list(nx)
cases.sort(key=lambda c:(len(c[0]),str(sorted(map(str,c[0]))),str(c[1])))
def tot(S):
    w=0
    for t in S: w^=m[t]
    return w
bx=lambda w:int(w not in (0,1)); by=lambda w:int(w not in (0,2))
R={'both_there':[int(any(m[t]==3 for t in S)) for S,_ in cases],
 'x_before':[bx(tot(S)) for S,_ in cases],'x_after':[bx(tot(S|{t})) for S,t in cases],
 'y_before':[by(tot(S)) for S,_ in cases],'y_after':[by(tot(S|{t})) for S,t in cases],
 'other_to_x':[bx(m[t]) for S,t in cases],
 'new':[int(t not in S) for S,t in cases]}
o='# Written by a19_obl.py: all %d cases (world with at most 5 things, act), %d worlds. "Which meanings are present" is both_there (x and y always are).\nmodel Pair {\n  port [x, y]\n  compare = [[0, 1], [1, 0]]\n}\n'%(len(cases),len(W))
for k,v in R.items(): o+='read %s = [%s]\n'%(k,', '.join('bit(%d)'%i for i in v))
o+='''# which and the whole say different things
refute covers(both_there, x_before)
refute covers([x_before, y_before], both_there)
# ONE comparison, before and after, does not say for every act whether something new was made (y with [x, y] makes a thing that means x) ...
refute covers([x_before, x_after], new)
# ... the meaning of the whole (both comparisons) does. One comparison says exactly "new, and other to x".
prove covers([x_before, y_before, x_after, y_after], new)
prove covers([x_before, x_after], change(other_to_x, new))
refute covers([both_there, other_to_x], new)
'''
open('audit19.obl','w').write(o); print(len(W),len(cases))
