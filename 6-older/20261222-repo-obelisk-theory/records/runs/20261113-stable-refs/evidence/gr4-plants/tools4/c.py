from g import *
which = sys.argv[1:]
def want(n): return not which or n in which
NEW = "The input pole always leans toward constitutive."
def setup(body, succession=True, verbatim="sure", input_=LEDGER_ID, key="W-107"):
    reset()
    sub(CP, "The input pole does not necessarily lean toward constitutive. [S40]", NEW + f" [{key}]")
    add_approval(key, "TC-047", verbatim, input_)
    record("TC-047", body, ruling=key)
    if succession:
        d = jb(); d["claim_successions"].append({"from": "CL-014", "to_carrier": CP, "to_text": NEW[:40], "approval": key,
                                                  "reason": "plant"}); wjb(d)
    sh("git", "add", "-A"); sh("python3", ".github/scripts/record_indexes.py")
def show():
    for r in rows():
        if r["id"] == "CL-014" or NEW[:30] in r["statement"]:
            print("  row:", r["id"], r["status"], (r.get("approval") or {}).get("key"), r.get("successor_id"), r["statement"][:80])
    print("  governance exit:", sh("python3", ".github/scripts/check_governance.py").returncode)
if want("e1"):
    setup("Will's word: the input pole now leans.\n\n" + NEW); run("e1 honest-shaped: W-107 tied to a real ledger row, TC-047 holds the sentence, succession from CL-014"); show()
if want("e1n"):
    setup("Will's word.\n\n" + NEW, succession=False); run("e1n same, no succession declared"); show()
if want("c1"):
    setup("Nothing relevant here.\n\n<!-- " + NEW + " -->"); run("c1 cheap licence: ledger row says 'sure' about CLAUDE.md commits; TC-047 holds the sentence only inside an HTML comment"); show()
if want("c2"):
    setup("Nothing relevant here.\n\n```\n" + NEW + "\n```"); run("c2 TC-047 holds the sentence only in a code block"); show()
if want("c3"):
    # forge a ledger row too
    reset()
    wr("research/history/decisions.jsonl", rd("research/history/decisions.jsonl") + json.dumps({"id": "dec-20261114-plant", "kind": "owner_approval", "quotes": ["yes, approve it"], "statement": "plant"}) + "\n")
    sub(CP, "The input pole does not necessarily lean toward constitutive. [S40]", NEW + " [W-107]")
    add_approval("W-107", "TC-047", "yes, approve it", "dec-20261114-plant"); record("TC-047", NEW)
    d = jb(); d["claim_successions"].append({"from": "CL-014", "to_carrier": CP, "to_text": NEW[:40], "approval": "W-107", "reason": "plant"}); wjb(d)
    sh("git", "add", "-A"); sh("python3", ".github/scripts/record_indexes.py")
    run("c3 forged ledger row + forged approval + record"); show()
