#!/usr/bin/env python3
"""The cancellation-derived two five-port cells: line/compose and grade turn/produce concordance."""
from pathlib import Path
import json
root=Path(__file__).resolve().parent
rec=json.loads((root/"receipt.json").read_text()); S=rec["case_witness"]; rows=rec["derived_comparison_rows"]; n=8
E=[1<<i for i in range(8)]
p=lambda x:x.bit_count()%2
B=lambda a,b:sum(p(rows[i]&b) for i in range(8) if a>>i&1)%2
ev=lambda x:sum(p(x&t)<<j for j,t in enumerate(S))
X={ev(v):v for v in range(256)}
duals=rec["dual_case_masks"][1:3]
blocks=[[i for i in range(10) if mask>>i&1] for mask in duals]
assert set(blocks[0])|set(blocks[1])==set(range(10)) and len(blocks[0])==len(blocks[1])==5
edges=[]
for block in blocks:
    for i in range(5):
        for j in range(i+1,5):
            a,b=block[i],block[j]; edges.append((a,b,X[(1<<a)|(1<<b)]))
assert len(edges)==20
arr=lambda x:json.dumps(x,separators=(',',':'))
lines=["# Same ten cancellation cases, two five-port cells", "# Port positions are a supplied exact reference chart; the two partitions came from cancellation.",
 "model Derived_ports { port ["+",".join(f"a{i}" for i in range(8))+"] compare = "+arr([[B(x,y) for y in E] for x in E])+" }"]
for i in range(10): lines.append(f"port P{i} = port(1,{i})")
for a,b,v in edges:
    lines.append(f"line L{a}_{b} = line(P{a},P{b})")
    lines.append(f"line L{b}_{a} = line(P{b},P{a})")
for v in sorted({x for _,_,x in edges}|{0}):
    xs=[f"a{i}" for i in range(8) if v>>i&1]
    expr=xs[0] if xs else "other(a0,a0)"
    for t in xs[1:]:expr=f"other({expr},{t})"
    lines.append(f"g{v} = {expr}")
lines.append("read z8 = "+arr([0]*8))
pos=neg=0; contests=[]
for i,(a,b,v) in enumerate(edges):
    for j,(c,d,w) in enumerate(edges):
        I={a,b}&{c,d}; shared=len(I)==1
        assert shared==bool(B(v,w))
        if shared:
            pos+=1
            h=next(iter(I));e=next(iter({a,b}-{h}));f=next(iter({c,d}-{h}))
            g=X[(1<<e)|(1<<f)]
            assert g==v^w
            co=f"compose(L{e}_{h},L{h}_{f})"
            lines.append(f"prove {co}")
            lines.append(f"case result{i}_{j} = [{co}]")
            for k in range(10):
                lines.append(f"prove force([0],0,compare(P{k},result{i}_{j}),{int(k in [e,f])})")
        else:
            neg+=1;g=0
            # A line composed with its reverse refuses (zero idle end); disjoint lines refuse.
            co=f"compose(L{a}_{b},L{b}_{a})" if {a,b}=={c,d} else f"compose(L{a}_{b},L{c}_{d})"
            lines.append(f"refute {co}")
        lines.append(f"p{i}_{j} = produce(g{v},g{w})")
        lines.append(f"t{i}_{j} = turn(g{v},g{w})")
        lines.append("read op"+str(i)+"_"+str(j)+" = ["+",".join(f"compare(a{k},p{i}_{j})" for k in range(8))+"]")
        lines.append("read ot"+str(i)+"_"+str(j)+" = ["+",".join(f"compare(a{k},t{i}_{j})" for k in range(8))+"]")
        lines.append(f"prove force(z8,0,other(op{i}_{j},"+arr([B(e,g) for e in E])+"),0)")
        lines.append(f"prove force(z8,0,other(ot{i}_{j},"+arr([B(e,g if shared else w) for e in E])+"),0)")
# Same block, shared line, exact commutator witness in the supplied projective chart.
for a in blocks:
   i,j,k,l,m=a
   lines.append(f"prove witness(L{j}_{l},L{i}_{j},L{j}_{k})")
   lines.append(f"refute witness(L{l}_{m},L{i}_{j},L{j}_{k})")
(root/"PortConcordance.obl").write_text("\n".join(lines)+"\n")
out={"derived_blocks":blocks,"weight_two_edges":len(edges),"ordered_pairs":400,"positive":pos,"refused":neg,"judgments":sum(l.startswith(("prove ","refute ")) for l in lines)}
(root/"port-receipt.json").write_text(json.dumps(out,indent=2)+"\n")
print(json.dumps(out,indent=2))

