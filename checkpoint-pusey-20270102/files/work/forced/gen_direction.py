"""Writes 26_direction.obl: the order sign put through the Obelisk algorithm, in the language's own words."""
import itertools
L=[];P=L.append
rd=lambda n,v:P(f"read {n} = [{', '.join(map(str,v))}]")
P("# Steps 26a to 26e, as the algorithm's six steps. Cases are the 16 ordered pairs (u, v) of items on one other pair,")
P("# each item written on F5's frame as (u1, u2): neither 00, is 10, isn't 01, both 11.")
C=[(u,v) for v in range(4) for u in range(4)]
P("model Pairs {\n  case ["+", ".join(f"c{i}" for i in range(16))+"]\n}")
u1=[u&1 for u,v in C];u2=[u>>1 for u,v in C];v1=[v&1 for u,v in C];v2=[v>>1 for u,v in C]
rd('u1',u1);rd('u2',u2);rd('v1',v1);rd('v2',v2)
B=[(a&d)^(b&c) for a,b,c,d in zip(u1,u2,v1,v2)];s=[a&d for a,d in zip(u1,v2)];t=[c&b for c,b in zip(v1,u2)]
P("# F8: the comparison of the pair");rd('B',B)
P("# a sign: one change on the ordered frame (is of u, isn't of v), and the same read the other way round");rd('s',s);rd('t',t)
P("# everything that reads the pair the same both ways round")
rd('m1',[a^c for a,c in zip(u1,v1)]);rd('m2',[a&c for a,c in zip(u1,v1)]);rd('m3',[a^c for a,c in zip(u2,v2)]);rd('m4',[a&c for a,c in zip(u2,v2)])
P("# steps 1 to 4. Record: the comparison. Question: the sign. Two orders of one other pair collide, and they disagree.")
P("refute covers([B], s)");P("refute covers([m1, m2, m3, m4, B], s)");P("refute derive([m1, m2, m3, m4, B], s)")
P('prove force(B, 1, s, "free")')
P("# step 5. The least repair: the ordered frame and one change. Not zero changes.")
P("prove covers([u1, v2], s)");P("prove build([u1, u2, v1, v2], [s], 1)");P("refute build([u1, u2, v1, v2], [s], 0)")
P("# the sign is half of the comparison: both ways round together give B, which costs two changes")
P("prove covers([s, t], B)");P("refute covers([s], B)")
P("prove build([s, t], [B], 0)");P("prove build([u1, u2, v1, v2], [B], 2)");P("refute build([u1, u2, v1, v2], [B], 1)")
P("prove covers([s, B], t)")
open("26_direction.obl","w").write("\n".join(L)+"\n");L.clear()
P("# Step 26c as a recovery judgment, one model per file.")
P("# step 6. Repeat after composition: the runs nothing, a, aa, aaa from one item x other to a.")
P("model Runs {\n  case [r0, r1, r2, r3]\n}")
P("# comparisons of the result with the two frame items (x = 10, a = 01), and whether a turn fired")
lab=[(1,0),(1,1),(1,0),(1,1)]
rd('d1',[l[1] for l in lab]);rd('d2',[l[0] for l in lab]);rd('fired',[0,1,1,1])
P("refute covers([d1, d2], fired)");P('prove force(d1, 0, fired, "free")')
P("# keep one bit: how many firings went with the direction, mod 2. Along one repeated turn it reads 0, 0, 1, 1 (forced.py, 3)")
rd('sg',[0,0,1,1]);P("prove covers([d1, d2, sg], fired)")
open('26_runs.obl','w').write("\n".join(L)+"\n")
