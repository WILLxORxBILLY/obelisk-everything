"""Writes the .obl files for steps 75 and 77 (chain-obl) and for the Maldacena session's recovery and area results (checks/obl).
Agent-written, Dec 26, 2026. It decides nothing: obelisk-lang does. Usage: python3 gen_75_77.py OUTDIR"""
import itertools,os,sys
OUT=sys.argv[1]; os.makedirs(OUT,exist_ok=True)
col=lambda v:"["+", ".join(str(int(x)) for x in v)+"]"
class F:
    def __init__(s,name,n,head): s.n=n; s.k=0; s.name=name; s.L=[l for l in head.strip().split("\n")]+[f"model {name.split('_',1)[1].title().replace('_','')} {{ case {n} }}"]
    def c(s,t): s.L.append("# "+t)
    def data(s,nm,v): s.L.append(f"read {nm} = {col(v)}"); return nm
    def r(s,nm,e): s.L.append(f"read {nm} = {e}"); return nm
    def t(s,e): s.k+=1; return s.r(f"t{s.k}",e)
    def xor(s,*a):
        a=list(a); x=a[0]
        for y in a[1:]: x=f"other({x}, {y})"
        return x
    def AND(s,a): 
        x=a[0]
        for y in a[1:]: x=f"change({x}, {y})"
        return x
    def OR(s,a):
        x=a[0]
        for y in a[1:]: x=s.t(f"other(other({x}, {y}), change({x}, {y}))")
        return x
    def prove(s,e): s.L.append("prove "+e)
    def refute(s,e): s.L.append("refute "+e)
    def save(s): open(f"{OUT}/{s.name}.obl","w").write("\n".join(s.L)+"\n")
# ---- steps 26e, 54 and 89: what counts as a step (checks/obl)
f=F("32_there_and_back",5,"""# Steps 26e and 89. x is changed by y, and then changed back by y. Is the result the same as x?
# By comparisons: yes, now and after every later turn (26e). By how it was built: no (89). F13, O13.1: "In the pure fragment no
# observable distinguishes a from [[a,b],b] except cost and trace." The entries: x, y, [x,y], [y,x], [[x,y],y].""")
M=[1,2,3,3,1]; Bq=lambda a,b:int(a!=0 and b!=0 and a!=b); Tq=lambda a,v:v^a if Bq(a,v) else v
f.c("comparisons with x and with y, now"); f.data("vs_x",[Bq(1,v) for v in M]); f.data("vs_y",[Bq(2,v) for v in M])
f.c("the same two comparisons after a turn by x, by y, by x then y, and by y then x")
seqs=(("x",(1,)),("y",(2,)),("xy",(1,2)),("yx",(2,1)))
for nm,s in seqs:
    N=M
    for a in s: N=[Tq(a,v) for v in N]
    for k,an in ((1,"x"),(2,"y")): f.data(f"vs_{an}_after_{nm}",[Bq(k,v) for v in N])
f.c("how it was built: a start or made, left part (two bits), right part"); 
for nm,v in zip(("made","left0","left1","right"),([0,0,1,1,1],[0,1,0,1,0],[0,0,0,0,1],[0,0,1,0,1])): f.data(nm,v)
f.data("is_back",[0,0,0,0,1])
f.c("what the comparisons say now settles what they say after every turn")
allc=["vs_x","vs_y"]+[f"vs_{an}_after_{nm}" for nm,_ in seqs for an in "xy"]
for c in allc[2:]: f.prove(f"covers([vs_x, vs_y], {c})")
f.c("so no comparison, now or later, tells the thing that came back from x"); f.refute(f"covers([{', '.join(allc)}], is_back)"); f.data("one",[1]*5); f.r("like_x","change(other(one, vs_x), vs_y)"); f.prove('force(like_x, 1, is_back, "free")'); f.refute("perp([vs_x, vs_y])")
f.c("how it was built does"); f.prove("covers([made, left0, left1, right], is_back)"); f.prove("perp([made, left0, left1, right])")
f.save()
cs=list(itertools.product((0,1),repeat=10)); f=F("33_two_readings_five_things",1024,"""# Step 54 and the state. Each case is a way to answer two yes-or-no questions about five things: p1 and q1 are the answers for the first, and so on.
# Whatever the answers are, two of the five things are twins: this is forced. For four things it is not. So by two readings at most
# four things are ever told apart, and a run by two readings has few steps. WhatIsAStep.lean has every number of readings.""")
f.data("one",[1]*1024)
for i in range(5): f.data(f"p{i+1}",[c[2*i] for c in cs]); f.data(f"q{i+1}",[c[2*i+1] for c in cs])
f.c("things i and j get the same two answers")
def tw(i,j): return f.r(f"same{i}{j}",f"change(other(one, other(p{i}, p{j})), other(one, other(q{i}, q{j})))")
P=[tw(i,j) for i,j in itertools.combinations(range(1,6),2)]
f.r("twins_among_five",f.OR(P)); f.r("twins_among_four",f.OR([p for p in P if "5" not in p]))
f.prove("force(one, 1, twins_among_five, 1)"); f.prove('force(one, 1, twins_among_four, "free")'); f.refute("covers(one, twins_among_four)"); f.prove("covers(one, twins_among_five)")
f.save()
