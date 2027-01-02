import sys; OUTD=sys.argv[1]; src=open('<repo>/framework-20261223/chain-obl/gen_75_77.py').read().split("# ---- 75a")[0]; exec(src)
import itertools
def same_judgments(name,items,head):
    N=len(items); f=F(name,N,head); Bf=lambda a,b:int(a!=0 and b!=0 and a!=b)
    f.data("one",[1]*N); f.data("nothing_kept",[0]*N); f.data("vs_x",[Bf(1,i) for i in items]); f.data("vs_y",[Bf(2,i) for i in items]); f.r("vs_sum","other(vs_x, vs_y)")
    f.c("the sixteen questions that other, change and the constant can build from the two comparisons"); T=[]
    for c in itertools.product((0,1),repeat=4):
        parts=[p for k,p in zip(c,("one","vs_x","vs_y","change(vs_x, vs_y)")) if k] or ["nothing_kept"]; nm="q"+"".join(map(str,c)); f.r(nm,f.xor(*parts)); T.append((nm,c))
    f.c("each question against each record"); val=lambda c,i:(c[0]+c[1]*Bf(1,i)+c[2]*Bf(2,i)+c[3]*Bf(1,i)*Bf(2,i))%2
    for rn,rec in(("nothing_kept",lambda i:0),("vs_x",lambda i:Bf(1,i)),("vs_y",lambda i:Bf(2,i)),("vs_sum",lambda i:Bf(1,i)^Bf(2,i)),("[vs_x, vs_y]",lambda i:(Bf(1,i),Bf(2,i)))):
        for nm,c in T:
            ok=all(val(c,i)==val(c,j) for i in items for j in items if rec(i)==rec(j)); f.L.append(f"{'prove' if ok else 'refute'} covers({rn}, {nm})")
    f.save()
same_judgments("24a_the_run_that_stops",[1,2,3,3],"""# Steps 79 and 81. From one x and one y, under the law that makes no copy: one x, one y, two items meaning x + y, and then it stops.
# The 80 judgments below are the same text, with the same verdicts, as in 24b, where every comparison is made and the run goes on.""")
same_judgments("24b_the_run_that_goes_on",[1]*5+[2]*5+[3]*2,"""# Steps 58, 79 and 81. From one x and one y, with every comparison made: after two rounds five x, five y, two items meaning x + y.
# The 80 judgments below are the same text, with the same verdicts, as in 24a, where the run stopped at four items.""")
f=F("24c_the_first_step_shows",2,"""# Step 57. Before the first step: one x and one y. "x and y disagree here" is then true of everything present.
# In 24a and 24b, after the first step, it is not. So the first step can be told by a question; later ones can not.""")
f.data("one",[1,1]); f.data("vs_x",[0,1]); f.data("vs_y",[1,0]); f.prove("force(one, 1, other(vs_x, vs_y), 1)"); f.save()
