"""Replay Returns.obl with the same kernel and obelisk-lang as replay.py.

Use python3 -IB replay_returns.py KERNEL BINARY with Lean 4.36 on PATH.
Only --record writes evidence. The additional Python checks use the existing
TwoLifts receipt to compare full words and cover every mixed-label extension.
"""
from importlib.util import module_from_spec, spec_from_file_location
from itertools import permutations
import json
from pathlib import Path
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
spec = spec_from_file_location("signed", HERE/"replay_signed.py")
signed = module_from_spec(spec)
spec.loader.exec_module(signed)
common = signed.common
check, mul, unpack = common.check, signed.mul, signed.unpack


def control(data):
    earlier = json.loads((HERE/"TwoLifts.json").read_bytes())["payload"]
    check(earlier["input"]["source_sha256"] == common.sha((HERE/"TwoLifts.obl").read_bytes()),
          "TwoLifts source mismatch")
    prior = earlier["result"]["values"]
    for name in ("qL","qR","qB","qC","dL","dR","dB","dC","qLB"):
        check(data[name]==prior[name],name)
    for pre,a,b in [("q","L","R"),("q","B","C"),("d","L","R"),("d","B","C"),("q","LB","R")]:
        x,y = unpack(data[pre+a]),unpack(data[pre+b])
        o = unpack(data[pre+"Order"+a+b])
        r = unpack(data[pre+"Return"+a+b])
        s = unpack(data[pre+"Return"+b+a])
        check(o==signed.MINUS and mul(x,y)==mul(o,mul(y,x)),(pre,a,b,"order"))
        check(r[:2]==s[:2]==(0,0), (pre,a,b,"scalar masks"))
        check(mul(mul(x,y),x)==mul(r,y), (pre,a,b,"xyx"))
        check(mul(mul(y,x),y)==mul(s,x), (pre,a,b,"yxy"))
        print(f"{pre}  x={a}, y={b}  (xyx)y^-1 and (yxy)x^-1 sign bits {r[2]}, {s[2]}.")
    check(unpack(data["qSquareLB"])==signed.ORIGIN, "mixed square")
    bank = [unpack(prior["q"+signed.name(i)]) for i in range(16)]
    six = [i for i in range(16) if common.Q(i)]
    active = [(i,j) for i,j in permutations(six,2) if common.B(i,j)]
    def returns(i,j):
        u,v = bank[i],bank[j]
        return mul(mul(u,v),u)==v
    check(len(active)==12 and all(returns(i,j) for i,j in active),"six active returns")
    mixed = [i for i in range(1,16) if i not in six]
    check(len(mixed)==9,"mixed count")
    for i in mixed:
        targets = [j for j in six if common.B(i,j)]
        check(len(targets)==4 and all(not returns(i,j) and returns(j,i) for j in targets),i)
    print("Independent Python check on TwoLifts. All 12 active directed returns on the six succeed.")
    print("Each of the nine extra nonzero charges fails all four of its active returns to the six.")
    print("The reverse returns succeed.")


if __name__=="__main__":
    parser = common.parser()
    parser.description = __doc__
    args = parser.parse_args()
    with TemporaryDirectory() as tmp:
        run = common.Replay(args,tmp)
        control(run.native("Returns"))
    print("PASS")
