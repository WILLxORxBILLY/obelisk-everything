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
# ---- step 85: what makes an entry a new thing (checks/obl). perp proves that every case is told apart from every other
X,Z=(1,0,0),(0,1,0); mulw=lambda p,q:(p[0]^q[0],p[1]^q[1],p[2]^q[2]^(p[1]&q[0]))
def entry(nm):
    ids={"x":(0,0,0,0),"y":(0,1,0,0),"[x,y]":(1,0,0,1),"[y,x]":(1,1,0,0),"[[x,y],y]":(1,0,1,1)}  # made or start; left (2 bits); right
    w={"x":X,"y":Z,"[x,y]":mulw(X,Z),"[y,x]":mulw(Z,X),"[[x,y],y]":mulw(mulw(X,Z),Z)}[nm]; return w,ids[nm]
def new_file(name,L,head,J):
    f=F(name,len(L),head); E=[entry(n) for n in L]; f.c("the entries, in the order they were made: "+", ".join(L))
    f.c("comparisons with x and with y (F3)"); f.data("vs_x",[w[1] for w,_ in E]); f.data("vs_y",[w[0] for w,_ in E])
    f.c("the order sign (step 26)"); f.data("sign",[w[2] for w,_ in E])
    f.c("how it was built: a start or made, its left part (two bits), its right part"); 
    for k,n in enumerate(("made","left0","left1","right")): f.data(n,[i[k] for _,i in E])
    f.c("when it was made"); 
    for k in range(3): f.data(f"when{k}",[t>>k&1 for t in range(len(L))])
    C="vs_x, vs_y"; lv={"comparisons":C,"sign too":C+", sign","construction too":C+", sign, made, left0, left1, right","when too":C+", sign, made, left0, left1, right, when0, when1, when2"}
    for k,ok in J: f.c(k+(": every entry is told apart" if ok else ": two entries are hidden twins")); (f.prove if ok else f.refute)(f"perp([{lv[k]}])")
    f.save()
new_file("28a_the_first_time",["x","y","[x,y]"],"""# Step 85. Is [x,y] a new thing, the first time x is compared with y? Yes: the comparisons alone tell it from x and from y.""",[("comparisons",1)])
new_file("28b_the_other_order",["x","y","[x,y]","[y,x]"],"""# Step 85. Is [y,x] a new thing beside [x,y]? Not by comparisons. By the order sign it is, and by construction.""",[("comparisons",0),("sign too",1),("construction too",1)])
new_file("28c_the_same_again",["x","y","[x,y]","[y,x]","[x,y]"],"""# Step 85. The same comparison is made again. Is the second [x,y] a new thing?
# Not by comparisons, not by the sign, not by construction. Only a reading of when it was made tells it from the first.""",[("comparisons",0),("sign too",0),("construction too",0),("when too",1)])
new_file("28d_a_correction",["x","y","[x,y]","[[x,y],y]"],"""# Step 85, invariant 14: "A correction creates a new accountable occurrence." x is changed by y and then changed back.
# The result means x again. It is built in another way, so it is a new thing without any reading of when. A correction is not a repeat.""",[("comparisons",0),("sign too",0),("construction too",1)])
# F21: what every future can still tell. Each case is a history: x with y compared n times, y with x m times, 0 to 3 (3 stands for 3 or more)
cs=list(itertools.product(range(4),repeat=2)); f=F("29_what_the_state_keeps",16,"""# Step 85 and F21: "State = the coarsest record R on traces with R |- Q_h for all futures". One x and one y.
# Each case is a history: x with y was compared n times and y with x was compared m times (0 to 3; 3 stands for 3 or more).
# What is seen: which constructions are present. The futures: do nothing more, compare x with y, compare y with x, or both.""")
f.c("how often, in binary")
for k in (0,1): f.data(f"n{k}",[n>>k&1 for n,m in cs])
for k in (0,1): f.data(f"m{k}",[m>>k&1 for n,m in cs])
f.c("how often after one more")
for k in (0,1): f.data(f"n{k}_next",[min(n+1,3)>>k&1 for n,m in cs])
for k in (0,1): f.data(f"m{k}_next",[min(m+1,3)>>k&1 for n,m in cs])
f.c("what is seen now: is [x,y] there, is [y,x] there; and what is seen after one more of each")
def orr(nm,a,b): return f.r(nm,f"other(other({a}, {b}), change({a}, {b}))")
orr("see_xy","n0","n1"); orr("see_yx","m0","m1"); orr("see_xy_next","n0_next","n1_next"); orr("see_yx_next","m0_next","m1_next")
fut="[see_xy, see_yx, see_xy_next, see_yx_next]"
f.c("which constructions are present settles what every future shows")
for t in ("see_xy","see_yx","see_xy_next","see_yx_next"): f.prove(f"covers([see_xy, see_yx], {t})")
f.c("and it is no more than the futures show, so it is the state")
for t in ("see_xy","see_yx"): f.prove(f"covers({fut}, {t})")
f.c("how often is not in the state: no future shows it")
for t in ("n0","n1","m0","m1"): f.refute(f"covers({fut}, {t})")
f.c("where both are present, how often is open"); f.r("both","change(see_xy, see_yx)")
for t in ("n0","n1","m0","m1"): f.prove(f'force(both, 1, {t}, "free")')
f.c("nor whether it was made more than once"); f.prove('force(see_xy, 1, n1, "free")')
f.save()
