"""Two linked calls and a source-recovery cut using one live return bit."""
from collections import Counter
from check import *


def xor(*terms):
    if len(terms)==1:return terms[0]
    k=len(terms)//2
    return f"other({xor(*terms[:k])},{xor(*terms[k:])})"

def partner(i):
    return min((1<<b for b in range(6) if hit(1<<b,i)),default=0)

def branch(i):
    return int(partner(i) in (2,8,32))

def callback():
    lines=[]
    for y in (2,8,32):
        active=xor(*(f"cbReturn{i}" for i in range(1,64) if partner(i)==y))
        lines.append(f"responded{y} = {active}")
        lines.append(f"proof{y} = other(turn(t{y},responded{y}),turn(other(t{y},cbE),responded{y}))")
    lines.append("ticket = other(proof2,other(proof8,proof32))")
    # From this cut onward there is no mention of the old execution,
    # apart from cbNext and ticket. Prefix cc is a fresh instance of B.
    lines.append(body().replace("cb","cc").replace("handle","cbNext").rstrip())
    rotation="nextMask"
    for a in (1,4,16):
        rotation=f"turn(other(ccKey{a},ccKey{a*2}),{rotation})"
    lines.append("nextMask = other(cbNext,ccNext)")
    lines.append(f"swapped = {rotation}")
    lines.append("deltaKey = other(p1,other(swapped,nextMask))")
    lines.append("deltaApply = other(turn(deltaKey,ticket),other(ticket,turn(ccEF,ticket)))")
    lines.append("sourceRecovered = other(ccNext,deltaApply)")
    return "\n".join(lines)+"\n"

def linked(i):
    d=DATA
    src,a=source(i,d,0)
    # Same tag bits for i=1,2. Their pure source differs.
    j=i^partner(i)
    _,_,b=audits(j,d,0)
    table={k:v for k,v in a.items() if k.startswith("cb")}
    table.update({k.replace("cb","cc"):v for k,v in b.items() if k.startswith("cb")})
    txt=src.decode().split("case traceVector")[0]+callback()
    txt+="case receiptView = [cbNext,ticket,ccNext,sourceRecovered,cbReply,ccReply,cbTag,ccTag]\n"
    expect=[j,64*branch(i),j^partner(j),i,site(i,d)^i,site(j,d)^j,site(i,d),site(j,d)]
    for k,(name,probe) in enumerate([("p1",128),("ccE",64)] + [(f"t{1<<l}",site(1<<l,d)) for l in range(6)]):
        txt+=f"read receiptProbe{k} = compare({name},receiptView)\n"
        table[f"receiptProbe{k}"]=[hit(probe,x) for x in expect]
    return txt.encode(),table

def check_counts():
    for h in range(64):
        fibres=Counter()
        for i in range(64):
            j=i
            for step in range(h+1):
                fibres[j]+=1
                if step:
                    y=partner(j)
                    if step%2==0: z=j^y
                    else:z=j
                    u=partner(z)
                    pred=z^(u if not branch(i) else (u>>1 if u&42 else u<<1))
                    assert pred==i
                j^=partner(j)
        assert max(fibres.values())==1+h+(h+1)//2

def main():
    if not __debug__:raise SystemExit("Assertions required")
    parser=argparse.ArgumentParser()
    parser.add_argument("exe",help="historical executable or - for source replay only")
    parser.add_argument("--write",action="store_true")
    opt=parser.parse_args()
    control={k:v for k,v in price(callback()).items() if k not in ("nominal_lanes","output_read_bits","profile_products")}
    print(json.dumps(control,sort_keys=True))
    check_counts()
    print("Horizon inversion and maximal joint fibres 0..63 verified")
    trials=[]
    for i in range(64):
        src,expected=linked(i)
        name=f"TwoHop{i}.obl"
        if i in (1,2):
            path=HERE/name
            if opt.write:path.write_bytes(src)
            assert path.read_bytes()==src
        result=run(opt.exe,name,src,expected)
        trials.append(result)
        if i in (1,2):print(*result,flush=True)
    print("Sweep",len(trials),"checked bits",sum(z[3] for z in trials),digest(json.dumps(trials).encode()))

if __name__=="__main__":main()
