"""Batch search against a paper-search API. Key read from a private file, never printed."""
import json, sys, time, urllib.request, urllib.error, hashlib, os
KEYFILE = "/private/tmp/claude-501/-Users-will-Developer-obelisk/d4e1903d-3bf1-4bc1-9d3d-f31bea4fa4ad/scratchpad/.em_key"
HERE = os.path.dirname(os.path.abspath(__file__))
RAW = os.path.join(HERE, "..", "raw")
def _key():
    import os
    for n in ("EMERGENT_MIND_API_KEY", "EMERGENTMIND_API_KEY"):
        if os.environ.get(n, "").strip():
            return os.environ[n].strip()
    for f in (os.path.expanduser("~/.config/emergentmind/api_key"), KEYFILE):
        try:
            k = open(f).read().strip()
            if k:
                return k
        except OSError:
            pass
    raise SystemExit("No Emergent Mind key found. Ask the user to run: emergentmind set-key")
key = _key()
BASE = "https://api.emergentmind.com/v1"
def call(method, path, body=None):
    req = urllib.request.Request(BASE + path, data=(json.dumps(body).encode() if body is not None else None), method=method,
        headers={"x-api-key": key, "Content-Type": "application/json", "User-Agent": "research-client/1.0"})
    try:
        with urllib.request.urlopen(req, timeout=90) as r:
            return json.load(r), r.headers.get("X-RateLimit-Remaining"), 200
    except urllib.error.HTTPError as e:
        return {"error": e.read()[:300].decode(errors="ignore")}, e.headers.get("X-RateLimit-Remaining"), e.code
def main():
    kind = sys.argv[1]            # papers | problems | paper
    tag = sys.argv[2]             # output tag
    items = [l.strip() for l in open(sys.argv[3]) if l.strip() and not l.startswith("#")]
    n = int(sys.argv[4]) if len(sys.argv) > 4 else 15
    out = {}
    rem = None
    for q in items:
        if kind == "papers":
            d, rem, code = call("POST", "/papers/search", {"query": q, "num_results": n})
        elif kind == "problems":
            d, rem, code = call("POST", "/open-problems/search", {"query": q, "num_results": n})
        else:
            d, rem, code = call("GET", "/papers/" + q)
        if code != 200:
            print(f"!! HTTP {code} on: {q} :: {d}")
            if code in (401, 429): break
            continue
        out[q] = d.get("results", d)
        print(f"\n## {q}")
        if kind == "papers":
            for x in d.get("results", []):
                print(f"  {x.get('arxiv_paper_id')} | {(x.get('published_at') or '')[:4]} | c{x.get('citations_count')} | {x.get('title','')[:130]}")
        elif kind == "problems":
            for x in d.get("results", []):
                print(f"  {x.get('slug') or x.get('id')} | {str(x.get('title') or x.get('statement') or '')[:200]}")
        time.sleep(0.3)
    json.dump(out, open(os.path.join(RAW, f"em_{kind}_{tag}.json"), "w"))
    print(f"\n[remaining quota: {rem}]")
main()
