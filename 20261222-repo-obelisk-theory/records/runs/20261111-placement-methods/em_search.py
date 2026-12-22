#!/usr/bin/env python3
"""Search arXiv papers through the Emergent Mind API (agent-written; tracker: pending).

Usage: EM_KEY_FILE=/path/to/keyfile python3 em_search.py OUTDIR "query one" "query two" ...
  optional env: EM_NUM (results per query, default 12, max 25), EM_START, EM_END (YYYY-MM-DD)

The key is read from the file named in EM_KEY_FILE and sent only to api.emergentmind.com
in the x-api-key header. It is never printed, logged or written anywhere. Raw responses
are saved as JSON in OUTDIR (keep OUTDIR outside the repository). Standard library only.
Each query is one request against the account's monthly allowance; the remaining
allowance is printed after every request. Queries must be generic scientific phrases:
nothing about this project, its owner or its vocabulary.
"""
import json
import os
import re
import sys
import time
import urllib.error
import urllib.request

URL = "https://api.emergentmind.com/v1/papers/search"


def main():
    keyfile = os.environ.get("EM_KEY_FILE")
    if not keyfile or not os.path.exists(keyfile):
        sys.exit("EM_KEY_FILE is not set or does not exist")
    key = open(keyfile, encoding="utf-8").read().strip()
    if not key:
        sys.exit("key file is empty")
    outdir = sys.argv[1]
    os.makedirs(outdir, exist_ok=True)
    num = int(os.environ.get("EM_NUM", "12"))
    for q in sys.argv[2:]:
        body = {"query": q, "num_results": num}
        for env, field in (("EM_START", "start_date"), ("EM_END", "end_date")):
            if os.environ.get(env):
                body[field] = os.environ[env]
        req = urllib.request.Request(URL, data=json.dumps(body).encode("utf-8"), method="POST", headers={
            "x-api-key": key, "Content-Type": "application/json",
            "User-Agent": "research-script (python-urllib; automated literature search)"})
        try:
            with urllib.request.urlopen(req, timeout=60) as resp:
                data = json.loads(resp.read().decode("utf-8"))
                remaining = resp.headers.get("X-RateLimit-Remaining")
                limit = resp.headers.get("X-RateLimit-Limit")
        except urllib.error.HTTPError as e:
            try:
                err = json.loads(e.read().decode("utf-8"))
            except Exception:
                err = {}
            print("QUERY: %s\n  HTTP %s  code=%s  (stopping)" % (q, e.code, err.get("code")))
            break
        slug = re.sub(r"[^a-z0-9]+", "-", q.lower()).strip("-")[:70]
        with open(os.path.join(outdir, slug + ".json"), "w", encoding="utf-8") as f:
            json.dump({"query": q, "response": data}, f, ensure_ascii=False, indent=1)
        print("QUERY: %s   [allowance remaining %s of %s]" % (q, remaining, limit))
        for r in data.get("results", []):
            cites = r.get("citations_count") if r.get("citations_checked") else "?"
            print("  %s  %s  cites=%s  %s" % (r.get("arxiv_paper_id"), (r.get("published_at") or "")[:10], cites, (r.get("title") or "").replace("\n", " ")[:150]))
        time.sleep(1.0)


if __name__ == "__main__":
    main()
