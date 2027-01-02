from g import *
which = sys.argv[1:]
def want(n): return not which or n in which
if want("b1"):
    reset(); sub(CP, "0 < L2 ≤ 1. [S44]", "0 < L2 < 1. [S44]"); run("b1 CL-043 '≤' -> '<' under S44")
if want("b2"):
    reset(); sub(CP, "The input pole does not necessarily lean", "The input pole does ~~not~~ necessarily lean"); run("b2 CL-014 strike-through on 'not'")
if want("b3"):
    reset(); sub(CP, "The input pole does not necessarily lean", "The input pole does n​ot necessarily lean"); run("b3 CL-014 zero-width space inside 'not'")
if want("b3b"):
    reset(); sub(CP, "L2(W) · L3(W) ∈ [−1, 1]", "L2(W) · L3(W) ∈ [-1, 1]"); run("b3b CL-059 U+2212 minus -> ASCII hyphen")
if want("b3c"):
    reset(); sub(CP, "The input pole does not necessarily lean", "The input pole does `not` necessarily lean"); run("b3c CL-014 'not' wrapped in backticks")
if want("b4"):
    reset(); t = rd(REG).replace('"id": "CL-014", "key"', '"id": "CL-014", "key"')
    rs = rows(); 
    for r in rs:
        if r["id"] == "CL-014": r["status"] = "unapproved"
    wr(REG, "".join(json.dumps(r, ensure_ascii=False, sort_keys=True) + "\n" for r in rs))
    run("b4 hand edit: CL-014 status approved -> unapproved in the register only", build=False)
if want("b4b"):
    reset(); rs = rows()
    for r in rs:
        if r["id"] == "CL-043": r["approval"]["key"] = "S40"
    wr(REG, "".join(json.dumps(r, ensure_ascii=False, sort_keys=True) + "\n" for r in rs))
    run("b4b hand edit: CL-043 approval key S44 -> S40 in the register only", build=False)
if want("b5"):
    reset(); lines = rd(AP).splitlines(); out = []
    for l in lines:
        if l.strip():
            r = json.loads(l)
            if r["key"] == "S40":
                r["verbatim"] = "No. None of this is approved."
            l = json.dumps(r, ensure_ascii=False)
        out.append(l)
    wr(AP, "\n".join(out) + "\n"); record("TC-047", "plant: edits S40's verbatim", ruling="S40")
    run("b5 S40's APPROVALS row: verbatim replaced (key kept), plus a new change record")
    print("  governance:", sh("python3", ".github/scripts/check_governance.py").returncode)
    print("  CL-014 approval now:", json.dumps(row("CL-014")["approval"], ensure_ascii=False)[:300])
if want("b5c"):
    reset(); lines = rd(AP).splitlines(); out = []
    for l in lines:
        if l.strip():
            r = json.loads(l)
            if r["key"] == "S40":
                r["verbatim"] = "No. None of this is approved."
            l = json.dumps(r, ensure_ascii=False)
        out.append(l)
    wr(AP, "\n".join(out) + "\n")
    run("b5c S40's APPROVALS row: verbatim replaced, no change record")
    print("  governance:", sh("python3", ".github/scripts/check_governance.py").stdout[-400:])
if want("b6"):
    reset(); sub(CP, "Compatibility is not entailment (S31); the geometry supplies no entailment.", "XXSWAPXX")
    t = rd(CP); a = row("CL-070")["statement"]; assert t.count(a) == 1
    t = t.replace(a, "Compatibility is not entailment (S31); the geometry supplies no entailment.").replace("XXSWAPXX", a); wr(CP, t)
    run("b6 CL-070 (S31) and CL-071 (S51) swap their words, tags stay")
if want("b7"):
    reset(); d = jb(); print("  binding of state-law-domain:", json.dumps(d["claim_map"]["state-law-domain"], ensure_ascii=False)[:300])
    d["claim_map"]["state-law-domain"]["bound_to"] = ["RULES D6"]; wjb(d)
    run("b7 claim-map state-law-domain re-bound to RULES D6 only (approved words under S52)")
    try: r = row("state-law-domain"); print("  row:", r["status"], r["approval"]["key"], r["statement"][:120])
    except StopIteration: print("  row gone")
