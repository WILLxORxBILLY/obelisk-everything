"""Emergent Mind paper search, logged. Agent-written 2026-11-09. Standard library only.

Usage:  python3 -E -s -B em.py STRAND "query one" "query two" ...   [-n 8]
Prints, per query, one line per paper: arXiv id | year | citations | title, then the first 300 characters of the
abstract. Appends every call (strand, query, time, the ids and titles returned) to em-calls.jsonl beside this file.
`python3 em.py --paper 1234.56789` prints one paper's record. The key is read from ~/.keys/emergentmind and is never
printed or logged.
"""
import json
import os
import sys
import time
import urllib.request

HERE = os.path.dirname(os.path.abspath(__file__))
KEY = open(os.path.expanduser("~/.keys/emergentmind")).read().strip()
LOG = os.path.join(HERE, "em-calls.jsonl")


def call(url, body=None):
    req = urllib.request.Request(url, data=json.dumps(body).encode() if body is not None else None,
                                 headers={"x-api-key": KEY, "content-type": "application/json",
                                          "user-agent": "research-client"},
                                 method="POST" if body is not None else "GET")
    for attempt in range(3):
        try:
            with urllib.request.urlopen(req, timeout=90) as r:
                return json.loads(r.read().decode())
        except Exception as e:                                   # noqa: BLE001
            err = "%s: %s" % (type(e).__name__, str(e)[:200])
            time.sleep(2 + 3 * attempt)
    return {"error": err}


def search(strand, query, n=8, full=False):
    d = call("https://api.emergentmind.com/v1/papers/search", {"query": query, "num_results": n})
    res = d.get("results", [])
    with open(LOG, "a") as f:
        f.write(json.dumps({"strand": strand, "query": query, "time": time.strftime("%Y-%m-%d %H:%M:%S"),
                            "error": d.get("error"),
                            "results": [[p.get("arxiv_paper_id"), p.get("title")] for p in res]}) + "\n")
    print("\n## " + query)
    if d.get("error"):
        print("ERROR", d["error"])
    for p in res:
        print("- %s | %s | cites %s | %s" % (p.get("arxiv_paper_id"), (p.get("published_at") or "")[:4],
                                              p.get("citations_count"), p.get("title")))
        ab = " ".join((p.get("abstract") or "").split())
        print("    " + (ab if full else ab[:300]))


if __name__ == "__main__":
    args = sys.argv[1:]
    if args and args[0] == "--paper":
        print(json.dumps(call("https://api.emergentmind.com/v1/papers/" + args[1]), indent=1)[:6000])
        sys.exit(0)
    n, full = 8, False
    if "-n" in args:
        k = args.index("-n")
        n = int(args[k + 1])
        del args[k:k + 2]
    if "--full" in args:
        args.remove("--full")
        full = True
    strand, queries = args[0], args[1:]
    for q in queries:
        search(strand, q, n, full)
