import sys; OUTD=sys.argv[1]; src=open('<repo>/framework-20261223/chain-obl/gen_75_77.py').read().split("# ---- 75a")[0]; exec(src)
import itertools
# ---- step 81, several pairs: four things in a row, each other to the next one only (checks/obl)
def row_run(rule,rounds):
    b=lambda n,i:(n>>i)&1
    Bf=lambda x,y:(b(x,0)&b(y,1))^(b(x,1)&b(y,0))^(b(x,2)&b(y,3))^(b(x,3)&b(y,2))
    R=[1,2,5,8]
    for _ in range(rounds): R=R+[u^v for u in R for v in R if Bf(u,v) and rule(R,u,v)]
    return R,Bf
def row_file(name,rule,head):
    R,Bf=row_run(rule,2); f=F(name,len(R),head); an=dict(zip("abcd",(1,2,5,8))); f.data("nothing_kept",[0]*len(R))
    for k,a in an.items(): f.data("vs_"+k,[Bf(a,m) for m in R])
    f.c("231 judgments: 11 things to keep against 21 questions. The text of the questions is the same in 25a, 25b and 25c")
    qs=[]
    for r in (1,2,3,4):
        for c in itertools.combinations("abcd",r): qs.append((f.xor(*["vs_"+k for k in c]),lambda m,c=c:sum(Bf(an[k],m) for k in c)%2))
    for i,j in itertools.combinations("abcd",2): qs.append((f"change(vs_{i}, vs_{j})",lambda m,i=i,j=j:Bf(an[i],m)&Bf(an[j],m)))
    for K in [()]+[(k,) for k in "abcd"]+list(itertools.combinations("abcd",2)):
        kn="nothing_kept" if not K else ("vs_"+K[0] if len(K)==1 else "["+", ".join("vs_"+k for k in K)+"]")
        for e,q in qs:
            seen={}; ok=all(seen.setdefault(tuple(Bf(an[k],m) for k in K),q(m))==q(m) for m in R)
            (f.prove if ok else f.refute)(f"covers({kn}, {e})")
    f.save()
row_file("25a_row_a_sum_left_out",lambda R,u,v:len(R)<5,"""# Step 81 with two pairs. Start: four things a, b, c, d in a row, each other to the next one only.
# Rule: make comparisons while fewer than five things are present. It names nothing, and it stops after one round.
# a + (b + c) and two more sums of others are left out. 6 of the 231 verdicts differ from 25b and 25c.""")
row_file("25b_row_copies_refused",lambda R,u,v:(u^v) not in R,"""# Step 81 with two pairs. Start: four things a, b, c, d in a row, each other to the next one only.
# Rule: refuse a comparison whose sum is already there (noCopy). After two rounds, 34 things. No sum is left out.
# All 231 verdicts are the same as in 25c, where every comparison is made.""")
row_file("25c_row_all_made",lambda R,u,v:True,"""# Step 81 with two pairs. Start: four things a, b, c, d in a row, each other to the next one only.
# Rule: make every comparison. After two rounds, 64 things.
# All 231 verdicts are the same as in 25b, where copies are refused.""")
