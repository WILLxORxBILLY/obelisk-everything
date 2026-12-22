import json, sys
a = open(sys.argv[1]).read().splitlines(); b = open(sys.argv[2]).read().splitlines()
for i in (35, 166, 203, 216):
    o, n = json.loads(a[i-1]), json.loads(b[i-1])
    t = n["tc_applied"]
    if "earlier" in t:
        print(i, "earlier == old tc_applied:", t["earlier"] == o["tc_applied"])
        print(i, "statement_before == old statement:", t.get("statement_before") == o["statement"])
        if "carrier_note_before" in t: print(i, "carrier_note_before == old:", t["carrier_note_before"] == o.get("carrier_note"))
        print(i, "status/approval same:", o.get("status")==n.get("status"), o.get("approval")==n.get("approval"), o.get("revised_from")==n.get("revised_from"))
        print(i, "OLD stmt:", o["statement"]); print(i, "NEW stmt:", n["statement"])
        print(i, "authority:", json.dumps(t["authority"]))
    else:
        rest = {k:v for k,v in t.items() if k!="addendum"}
        print(i, "tc_applied minus addendum == old:", rest == o["tc_applied"], "; other fields same:", {k:v for k,v in n.items() if k!="tc_applied"} == {k:v for k,v in o.items() if k!="tc_applied"})
        print(i, "addendum:", json.dumps(t["addendum"], ensure_ascii=False))
        print(i, "stmt:", n["statement"])
