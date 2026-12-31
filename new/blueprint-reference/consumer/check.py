"""Historical engine replay for consumer B. No module from the producer."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
from consumer import body, price

def digest(raw):
    return sha256(raw).hexdigest()

def hit(a, b):
    return (((((a & 85) << 1) | ((a & 170) >> 1)) & b).bit_count() & 1)

def site(i, data):
    return i + 64 * ((data >> i) & 1)

def sensor(data):
    assert (data & 254).bit_count() % 2 == 1
    names = ["p1"] + [f"t{i}" for i in range(1,64)]
    tags = [128] + [site(i,data) for i in range(1,64)]
    matrix = [[hit(a,b) for b in tags] for a in tags]
    return ("model Receiver {\n port [" + ",".join(names) + "]\n compare = "
            + json.dumps(matrix, separators=(",",":")) + "\n}\n")

def audits(i, data, bonus):
    # Fixture only. The interface is a generated profile, optionally shifted by e.
    prefix = "feed = other(t1,other(t2,other(t3,other(t4,other(t5,other(t6,t7))))))\n"
    prefix += "nullFeed = other(p1,p1)\nupFeed = other(p1,feed)\n"
    # Fixed pin assignments, independent of the receiver. The mask bits
    # enter on seven separate bindings. No selected name is substituted.
    pins = i | (bonus << 6)
    for k in range(7):
        name = ("nullFeed", "feed")[(pins >> k) & 1]
        prefix += f"pin{k} = {name}\n"
    expr = "pin6"
    value = 64 * bonus
    for k in range(6):
        x = 1 << k
        value ^= ((i >> k) & 1) * site(x,data)
        prefix += f"part{k} = other(turn(other(p1,t{x}),pin{k}),other(pin{k},turn(upFeed,pin{k})))\n"
        expr = f"other({expr},part{k})"
    prefix += f"handle = {expr}\n"
    touched, receipt, mask, active, returned = [], [], [], [], []
    y = min((1 << k for k in range(6) if hit(1 << k,i)), default=0)
    tag = site(i,data) if i else 0
    for j in range(1,64):
        t = site(j,data)
        g = y if i == j else 0
        touched.append(g)
        mask.append(64 * (i == j))
        active.append(t ^ g)
        returned.append(t)
        receipt.append(t if i == j else 0)
    expected = [value, tag, tag ^ i, i ^ y, 64] + touched + mask + active + returned + receipt
    names = ["handle","cbTag","cbReply","cbNext","cbE"]
    names.extend(f"cb{stem}{j}" for stem in ("Pulse","Select","Active","Site","Return") for j in range(1,64))
    suffix = "case traceVector = [" + ",".join(names) + "]\n"
    reads = {}
    for k,(name,probe) in enumerate([("p1",128),("cbE",64)] + [(f"t{1<<j}",site(1<<j,data)) for j in range(6)]):
        suffix += f"read traceProbe{k} = compare({name},traceVector)\n"
        reads[f"traceProbe{k}"] = [hit(probe,x) for x in expected]
    reads["cbLive"] = [int(j == i) for j in range(1,64)]
    for k in range(1,64):
        reads[f"cbAt{k}"] = [int(j == i and k in (i, i ^ y)) for j in range(1,64)]
    return prefix, suffix, reads

def source(i,data,bonus):
    prefix,suffix,expected = audits(i,data,bonus)
    return (sensor(data)+prefix+body()+suffix).encode(), expected

ALIASES=b"""model Aliases {
 port [a,b,c,d]
 compare = [[0,1,1,1],[1,0,0,1],[1,0,0,1],[1,1,1,0]]
}
line ab = line(a,b)
line bd = line(b,d)
line cd = line(c,d)
prove compose(ab,bd)
refute compose(ab,cd)
case nominal = [bd,cd]
case op = [b,c]
read sep = compare(b,nominal)
read common = compare(a,op)
refute covers(common,sep)
"""
DATA = 0x92AC084734E500FE
assert not site(15, DATA) & 64

def tests():
    """Primary specimens and independent single-change controls."""
    for i in (0,1):
        src,expected = source(15,DATA | (i<<15),0)
        yield f"Sample{i}.obl",src,expected
    yield "Aliases.obl",ALIASES,{"sep":[1,0],"common":[1,1]}
    src, expected = source(15,DATA | (1<<15),0)
    front, trace = src.split(b"case traceVector")
    yield "Cast.obl.reject",front+b"line invalidCast = line(cbTag,t1)\n",None
    skip = front.replace(b"cbActive15 = turn(cbPulse15,t15)",b"cbActive15 = other(t15,nullFeed)")
    skip = skip.replace(b"cbSite15 = turn(cbPulse15,cbActive15)",b"cbSite15 = other(t15,nullFeed)")
    assert skip != front
    dropped = front.replace(b"cbReturn15 = other(turn(cbSite15,cbPulse15),cbPulse15)",b"cbReturn15 = other(cbPulse15,cbPulse15)")
    assert dropped != front
    for label,payload,changes in [
          ("Bypass",skip,{5+2*63+14:1}),
          ("NoReturn",dropped,{1:79,2:64,3:15,5+4*63+14:79})]:
        updated=dict(expected)
        for k,x in enumerate([128,64]+[site(1<<j,DATA) for j in range(6)]):
            key=f"traceProbe{k}"
            updated[key]=expected[key].copy()
            for loc,d in changes.items(): updated[key][loc]^=hit(x,d)
        yield f"{label}.obl",payload+b"case traceVector"+trace,updated

def run(exe,name,src,expected):
    if exe != "-":
        with tempfile.TemporaryDirectory() as folder:
            file=Path(folder)/"Consumer.obl";file.write_bytes(src)
            proc=subprocess.run([exe,"run",file],capture_output=True)
        if expected is None:
            assert proc.returncode != 0 and b"generated profiles are not boundary ports" in proc.stderr + proc.stdout
        else:
            assert proc.returncode==0,(name,proc.stderr[:512])
            p=json.loads(proc.stdout)["payload"]
            assert p["input"]["source_sha256"]==digest(src)
            result=p["result"]
            assert result["all_satisfied"]
            for key,want in expected.items():
                v=result["values"][key]
                assert v==want,(name,key,[j for j,(x,y) in enumerate(zip(v,want)) if x!=y][:12])
            if "cbLive" in expected:
                for j in range(1,64):
                    y=min(1<<k for k in range(6) if hit(1<<k,j))
                    assert result["values"][f"cbRoute{j}"]["ends"]==[f"t{j}",f"t{j^y}"]
    size = sum(map(len,expected.values())) if expected is not None else 0
    return name,len(src),digest(src),size,digest(json.dumps(expected,sort_keys=True).encode())

def main():
    if not __debug__:raise SystemExit("Assertions required")
    parser=argparse.ArgumentParser()
    parser.add_argument("exe",help="original obelisk-lang executable, or - for source replay only")
    parser.add_argument("--write",action="store_true",help="regenerate local evidence")
    opt=parser.parse_args()
    print(json.dumps(price(body()),sort_keys=True))
    for name,src,expected in tests():
        path=HERE/name
        if opt.write:path.write_bytes(src)
        assert path.read_bytes()==src
        print(*run(opt.exe,name,src,expected),flush=True)
    lines=[]
    for i in range(64):
        for answer in [0,1]:
            # Two installations per address. At 1..7 restore seed parity
            # with a distinct companion bit. At zero test a spare name.
            target=i or 63
            d=((DATA ^ (0x13B8E69093712006 * (1+i))) % 2**64) & ~1
            d=(d & ~(1<<target)) | (answer<<target)
            if (d & 254).bit_count()%2==0:
                d ^= 1<<(6 if target==7 else 7)
            assert (d >> target)&1 == answer
            for shift in [0,1]:
                src,expected=source(i,d,shift)
                lines.append(run(opt.exe,f"{i}/{answer}/{shift}",src,expected))
    print("Sweep",len(lines),"checked bits",sum(z[3] for z in lines),digest(json.dumps(lines).encode()))
if __name__=="__main__":main()
