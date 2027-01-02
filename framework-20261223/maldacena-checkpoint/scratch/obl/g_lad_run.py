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
# ---- the supplied list: which reading settles which item (checks/obl)
def ladder():
    mulw=lambda p,q:(p[0]^q[0],p[1]^q[1],p[2]^q[2]^(p[1]&q[0])); com=lambda p,q:(p[0]&q[1])^(p[1]&q[0])
    st=[("x",(1,0,0)),("y",(0,1,0))]; runs=[((),st)]; out=[]
    def nm(c): return c if isinstance(c,str) else "["+nm(c[0])+","+nm(c[1])+"]"
    allr=[runs[0]]; layer=runs
    for _ in range(3):
        nxt=[]
        for acts,items in layer:
            uniq={c:w for c,w in items}
            for a,u in uniq.items():
                for b,v in uniq.items():
                    if com(u,v): nxt.append((acts+((a,b),),items+[((a,b),mulw(u,v))]))
        allr+=nxt; layer=nxt
    E=[]
    for acts,items in allr:
        for t,(c,w) in enumerate(items): E.append(dict(c=c,w=w,t=t,often=sum(1 for d,_ in items if d==c)))
    seen={}; U=[]
    for e in E:
        k=(e["c"],e["t"],e["often"])
        if k not in seen: seen[k]=1; U.append(e)
    ids={c:i for i,c in enumerate(dict.fromkeys(e["c"] for e in U))}; bits=lambda n:max(1,(n-1).bit_length()); kb=bits(len(ids))
    acts_n=lambda c:0 if isinstance(c,str) else 1+acts_n(c[0])+acts_n(c[1])
    f=F("34_what_each_reading_settles",len(U),f"""# The supplied list and the view (F21). Every run of up to three comparisons from one x and one y ({len(allr)} runs).
# Each case is a thing in such a run, with when it was made and how often it was made by then ({len(U)} different cases).
# Four levels of reading: comparisons (F3); the order sign too (step 26); how it was built too (F13); when it was made and how often too (F20).
# For each item that a step calls supplied, which level is the first that settles it?""")
    f.c("level 1: comparisons with x and with y"); f.data("vs_x",[e["w"][1] for e in U]); f.data("vs_y",[e["w"][0] for e in U])
    f.c("level 2: the order sign"); f.data("sign",[e["w"][2] for e in U])
    f.c("level 3: how it was built, as a number in binary (one number for each construction)")
    for k in range(kb): f.data(f"built{k}",[ids[e["c"]]>>k&1 for e in U])
    f.c("level 4: when it was made (its place in the run), and how often it was made")
    for k in range(3): f.data(f"when{k}",[e["t"]>>k&1 for e in U])
    f.data("made_again",[int(e["often"]>1) for e in U])
    f.c("the items: is it a trace (step 59: what a second pair needs)"); f.data("is_a_trace",[int(not isinstance(e["c"],str)) for e in U])
    f.c("which of its two makers came first in the pair (26f, 47): does its first maker compare as x does?")
    f.data("first_maker_is_like_x",[0 if isinstance(e["c"],str) else int(dict((c["c"],c["w"]) for c in U)[e["c"][0]][:2]==(1,0)) for e in U])
    f.c("how many comparisons are behind it: is the number odd, is it more than one"); f.data("odd_behind",[acts_n(e["c"])%2 for e in U]); f.data("more_than_one_behind",[int(acts_n(e["c"])>1) for e in U])
    L=[["vs_x","vs_y"]]; L.append(L[0]+["sign"]); L.append(L[1]+[f"built{k}" for k in range(kb)]); L.append(L[2]+["when0","when1","when2","made_again"])
    names=("comparisons","the sign too","how it was built too","when and how often too")
    T=["sign","is_a_trace","first_maker_is_like_x","odd_behind","more_than_one_behind","when0","when1","when2","made_again"]
    val=lambda r,i:next(l for l in f.L if l.startswith(f"read {r} = ")).split("[")[1].rstrip("]").split(", ")[i]
    cols={r:next(l for l in f.L if l.startswith(f"read {r} = ")).split("[")[1].rstrip("]").split(", ") for r in set(sum(L,[])+T)}
    tab={}
    for n,lv in zip(names,L):
        f.c("kept: "+n)
        for t in T:
            s={}; ok=all(s.setdefault(tuple(cols[r][i] for r in lv),cols[t][i])==cols[t][i] for i in range(len(U))); tab[(n,t)]=ok
            (f.prove if ok else f.refute)(f"covers([{', '.join(lv)}], {t})")
    f.save(); return tab,len(allr),len(U),names,T
LAD=ladder()

tab,r,u,names,T=LAD; print(r,"runs",u,"cases")
for t in T: print(f"{t:24s}"," ".join("yes" if tab[(n,t)] else " no" for n in names))
