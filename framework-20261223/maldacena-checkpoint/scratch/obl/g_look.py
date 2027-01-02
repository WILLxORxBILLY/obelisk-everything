import sys; sys.argv=['g',sys.argv[1]]; exec(open('<repo>/framework-20261223/chain-obl/gen_75_77.py').read().split("# ---- 75a")[0])
import itertools
eq=lambda p,q:f"other(one, other({p}, {q}))"
cs=list(itertools.product((0,1),repeat=6)); f=F("23_refusing_comes_after_performing",64,"""# Step 79. The law noCopy refuses the pair (u, v) when they are other and some item already means u + v. One pair, items u, v, w.
# Claim: it cannot know that without having performed the comparison of u and v, and finding it positive. So it has fired what it refuses.""")
f.data("one",[1]*64)
for i,z in enumerate(["u1","u2","v1","v2","w1","w2"]): f.data(z,[c[i] for c in cs])
for p,q in("uv","uw","vw"): f.r(f"b_{p}{q}",f"other(change({p}1, {q}2), change({p}2, {q}1))")
f.r("refuses",f.AND(["b_uv",eq("w1","other(u1, v1)"),eq("w2","other(u2, v2)")]))
f.c("the three comparisons are enough to know when it refuses, and the whole of what it needs"); f.prove("covers([b_uv, b_uw, b_vw], refuses)")
f.c("before anything is read it cannot tell"); f.data("nothing_read",[0]*64); f.refute("covers(nothing_read, refuses)")
f.c("from silent answers alone it never refuses"); f.r("all_silent",f.AND(["other(one, b_uv)","other(one, b_uw)","other(one, b_vw)"])); f.prove("force(all_silent, 1, refuses, 0)")
f.c("whenever it refuses, all three comparisons are positive, the refused one among them")
for p in("uv","uw","vw"): f.prove(f"force(refuses, 1, b_{p}, 1)")
f.c("it does not help to skip the refused pair: the other two do not say that u and v were never compared, they already say u and v are other")
f.r("found_w","change(b_uw, b_vw)"); f.r("differ",f"other(one, {f.AND([eq('u1','v1'),eq('u2','v2')])})"); f.r("found_and_differ","change(found_w, differ)"); f.prove("force(found_and_differ, 1, b_uv, 1)")
f.save()
