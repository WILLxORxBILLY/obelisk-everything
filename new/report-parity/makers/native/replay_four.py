"""Check Four.obl on one alternating path and enumerate all simple paths.
Run python3 -IB replay_four.py KERNEL BINARY with Lean 4.36 on PATH.
Use --record only when producing the Four evidence files.
"""
from importlib.util import module_from_spec, spec_from_file_location
from itertools import combinations, permutations, product
import json
from pathlib import Path
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
PRIOR = HERE.parents[1] / "six" / "native"
spec = spec_from_file_location("signed", PRIOR/"replay_signed.py")
signed = module_from_spec(spec)
spec.loader.exec_module(signed)
common = signed.common
common.HERE = HERE
check, mul, one, minus = common.check, signed.mul, signed.ORIGIN, signed.MINUS


def drop(w):
    x,z,s = w
    check(x%2==z%2,"last wire I or J")
    return x>>1,z>>1,s


def cross(i,j):
    return (i<3)!=(j<3)


def turn(bits,i,j,k,x,y):
    # x and y are signed words over edges ij and jk. The extra sign
    # depends only on the edges, even when one input is itself a product.
    w = mul(x,y)
    if cross(i,j) and cross(j,k) and bits[i//3]:
        w = mul(minus,w)
    return w


def verify(run,data):
    (run.work/"Volume.obl").write_bytes((HERE/"Volume.obl").read_bytes())
    raw,_ = run.run(run.binary,"run","Volume.obl")
    check(raw==(HERE/"Volume.json").read_bytes(),"Volume receipt")
    base = json.loads(raw)["payload"]["result"]["values"]
    sites = range(6)
    edges = {}
    for i,j in combinations(sites,2):
        w = signed.unpack(base[f"e{i}{j}"])
        edges[i,j],edges[j,i] = w,mul(minus,w)
    compact = {a:drop(w) for a,w in edges.items()}
    for i,j,k in permutations(sites,3):
        x,y = edges[i,j],edges[j,k]
        check(mul(x,y)==edges[i,k] and mul(y,x)==edges[k,i],(i,j,k))
        check(mul(drop(x),drop(y))==drop(turn((1,1),i,j,k,x,y)),(i,j,k,"projection"))
    print("120 ordered incident pairs. Volume gives 00. Dropping the last wire gives 11.")

    expected = {f"e{i}{j}":edges[i,j] for i,j in [(0,1),(0,2),(0,3),(0,4),(0,5),(3,1),(1,4)]}
    expected.update({"f"+key[1:]:drop(v) for key,v in expected.items()})
    expected.update(f13=compact[1,3],minus=minus)
    readings = {"test":[0],"actual":[],"parity":[],"switchA":[],"switchB":[]}

    def scalar(key,w):
        check(w in (one,minus),(key,w))
        expected[key] = w
        readings["s"+(key[5:] if key.startswith("ratio") else key)] = w[2]

    for a,b in product(range(2),repeat=2):
        bits = a,b
        bad = 0
        for i,j,k,l in permutations(sites,4):
            x,y,z = edges[i,j],edges[j,k],edges[k,l]
            u,v = turn(bits,i,j,k,x,y),turn(bits,j,k,l,y,z)
            left = turn(bits,i,k,l,u,z)
            right = turn(bits,i,j,l,x,v)
            alternate = cross(i,j) and cross(j,k) and cross(k,l)
            check((left!=right)==(alternate and a!=b),(bits,i,j,k,l))
            bad += int(left!=right)
            if (i,j,k,l)==(0,3,1,4):
                expected[f"a{a}"],expected[f"b{b}"] = u,v
                expected[f"left{a}"],expected[f"right{b}"] = left,right
                scalar(f"l{a}",mul(left,edges[4,0]))
                scalar(f"r{b}",mul(right,edges[4,0]))
                scalar(f"ratio{a}{b}",mul(left,mul(minus,right)))
                readings["switchA"].append(a)
                readings["switchB"].append(b)
                readings["actual"].append(int(left!=right))
                readings["parity"].append(a^b)
                check(readings[f"s{a}{b}"]==a^b,"ratio")
        print(f"{a}{b}  relative to e04: {readings[f'sl{a}']}, {readings[f'sr{b}']}. "
              f"Ratio bit {a^b}. Disagreements {bad}/360.")
    x,y,z = compact[0,3],compact[3,1],compact[1,4]
    fl,fr = mul(mul(x,y),z),mul(x,mul(y,z))
    check(fl==drop(expected["left1"]) and fr==drop(expected["right1"]),"both switches")
    expected.update(fLeft=fl,fRight=fr)
    # Cross edges in the two-wire model square to +I, so use the actual
    # inverse here. It is the word itself, not its negative.
    check(mul(fl,fl)==mul(fr,fr)==mul(compact[0,4],compact[0,4])==one,"compact inverses")
    scalar("fL",mul(fl,compact[0,4]))
    scalar("fR",mul(fr,compact[0,4]))
    scalar("fRatio",mul(fl,fr))
    check(set(data)==set(expected)|set(readings),"reading names")
    for key,w in expected.items():
        n = 2 if key.startswith("f") or key=="minus" else 3
        check(len(data[key]["x"])==len(data[key]["z"])==n and signed.unpack(data[key])==w,key)
    for key,v in readings.items():
        check(data[key]==v,key)
    print(len(expected),"signed words and",len(readings),"other values match the independent calculation.")


if __name__=="__main__":
    parser = common.parser()
    parser.description = __doc__
    args = parser.parse_args()
    with TemporaryDirectory() as tmp:
        run = common.Replay(args,tmp)
        verify(run,run.native("Four"))
    print("PASS")
